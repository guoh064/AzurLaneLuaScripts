local slot0_0
slot0_0 = class("WorldBossFormationMediator", import("..base.ContextMediator"))
slot0_0.ON_START = "WorldBossFormationMediator:ON_START"
slot0_0.ON_COMMIT_EDIT = "WorldBossFormationMediator:ON_COMMIT_EDIT"
slot0_0.OPEN_SHIP_INFO = "WorldBossFormationMediator:OPEN_SHIP_INFO"
slot0_0.REMOVE_SHIP = "WorldBossFormationMediator:REMOVE_SHIP"
slot0_0.CHANGE_FLEET_SHIP = "WorldBossFormationMediator:CHANGE_FLEET_SHIPs"
slot0_0.ON_AUTO = "WorldBossFormationMediator:ON_AUTO"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "WorldBossFormationMediator:CHANGE_FLEET_SHIPS_ORDER"

slot0_0.register = function(slot0_1)
	local slot1_1, slot3_1, slot4_1
	slot1_1 = getProxy(BayProxy)
	slot0_1.ships = slot1_1:getRawData()

	slot0_1.viewComponent:SetShips(slot0_1.ships)

	slot3_1 = nowWorld():GetBossProxy()
	slot4_1 = slot0_1.contextData.editingFleetVO
	slot4_1 = slot4_1 or Clone(slot3_1:GetFleet(slot0_1.contextData.bossId))

	slot0_1.viewComponent:SetBossProxy(slot3_1, slot0_1.contextData.bossId)
	slot3_1:LockCacheBoss(slot0_1.contextData.bossId)
	slot0_1.viewComponent:SetCurrentFleet(slot4_1)
	slot0_1.viewComponent:SetPlayerInfo(getProxy(PlayerProxy):getData())
	slot0_1:bind(slot0_0.REMOVE_SHIP, function (slot0, slot1, slot2)
		local slot3, slot4
		if not slot2:canRemove(slot1) then
			slot3, slot4 = slot2:getShipPos(slot1)

			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot1:getConfigTable().name, slot2.name, Fleet.C_TEAM_NAME[slot4]))

			return
		end

		slot2:removeShip(slot1)
		slot0_1.viewComponent:UpdateFleetView(true)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1.viewComponent:UpdateFleetView()
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2)
		local slot3, slot4
		slot0_1.contextData.form = PreCombatLayer.FORM_EDIT
		slot3 = slot0_1.viewComponent._currentFleetVO
		slot4 = {}

		for slot8, slot9 in ipairs(slot2.ships) do
			table.insert(slot4, slot0_1.ships[slot9])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1,
			shipVOs = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_EDIT, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.viewComponent._currentFleetVO

		slot3_1:UpdateFleet(slot0_1.contextData.bossId, slot2)
		slot3_1:SavaCacheShips(slot0_1.contextData.bossId, slot2)
		slot1()
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0)
		local slot1, slot2, slot3, slot5
		slot1 = SYSTEM_WORLD_BOSS

		if not slot0_1.contextData.isSimulate then
			slot2, slot3 = slot3_1:GetFleet(slot0_1.contextData.bossId):isLegalToFight()

			if slot2 ~= true then
				pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_no_fleet"))

				return
			end

			slot5 = nowWorld():GetBossProxy():GetBossById(slot0_1.contextData.bossId)

			if not slot5 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_not_found"))

				return
			end

			if slot0_1.contextData.isOther and slot3_1:GetPt() <= 0 and WorldBossConst._IsCurrBoss(slot5) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_count_no_enough"))

				return
			end

			if slot0_1.contextData.isOther then
				WorldBossScene.inOtherBossBattle = slot0_1.contextData.bossId
			end
		else
			slot1 = SYSTEM_WORLD_BOSS_SIMULATE
		end

		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			actId = 0,
			bossId = slot0_1.contextData.bossId,
			system = slot1,
			hpRate = slot0_1.contextData.hpRate,
			isSimulate = isSimulate
		})
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIP, function (slot0, slot1_2, slot2_2, slot3_2)
		local slot5_2
		slot0_1.contextData.form = WorldBossFormationLayer.FORM_EDIT
		CurrentWorldBossDetailPage.formDock = true
		slot5_2 = slot1_2 and slot1_2.id or nil

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 1,
			selectedMax = 1,
			ignoredIds = slot2_2.ships or {},
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = tobool(slot1_2),
			teamFilter = slot3_2,
			leftTopInfo = i18n("word_formation"),
			onShip = function (slot0_3)
				if _.any(slot2_2.ships, function (slot0)
					return slot0_3:isSameKind(slot1_1:getShipById(slot0))
				end) then
					return false, i18n("event_same_type_not_allowed")
				end

				return true
			end,
			onSelected = function (slot0)
				local slot2, slot3
				slot2 = getProxy(BayProxy):getShipById(slot0[1])

				if slot2 and slot4_1:containShip(slot2) then
					return
				end

				if slot5_2 == nil then
					slot2_2:insertShip(slot2, nil, slot3_2)
				else
					slot3 = slot4_1:getShipPos(slot1_2)

					slot2_2:removeShipById(slot5_2)

					if slot2 and slot3 then
						slot2_2:insertShip(slot2, slot3, slot3_2)
					end
				end
			end,
			preView = slot0_1.viewComponent.__cname,
			hideTagFlags = ShipStatus.TAG_HIDE_ALL
		})
	end)
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle,
		system = SYSTEM_WORLD
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		GAME.WORLD_BOSS_START_BATTLE_FIALED,
		PlayerProxy.UPDATED,
		GAME.END_GUIDE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.WORLD_BOSS_START_BATTLE_FIALED then
		slot0.viewComponent:emit(BaseUI.ON_CLOSE)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:SetPlayerInfo(getProxy(PlayerProxy):getData())
	elseif slot2 == GAME.END_GUIDE then
		slot0.viewComponent:TryPlayGuide()
	end
end

return slot0_0
