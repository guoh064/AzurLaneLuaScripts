local slot0_0
slot0_0 = class("ExercisePreCombatMediator", import("..base.ContextMediator"))
slot0_0.ON_START = "ExercisePreCombatMediator:ON_START"
slot0_0.ON_CHANGE_FLEET = "ExercisePreCombatMediator:ON_CHANGE_FLEET"
slot0_0.ON_COMMIT_EDIT = "ExercisePreCombatMediator:ON_COMMIT_EDIT"
slot0_0.OPEN_SHIP_INFO = "ExercisePreCombatMediator:OPEN_SHIP_INFO"
slot0_0.REMOVE_SHIP = "ExercisePreCombatMediator:REMOVE_SHIP"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "ExercisePreCombatMediator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.CHANGE_FLEET_SHIP = "ExercisePreCombatMediator:CHANGE_FLEET_SHIP"
slot0_0.ON_AUTO = "ExercisePreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "ExercisePreCombatMediator:ON_SUB_AUTO"

slot0_0.register = function(slot0_1)
	local slot3, slot4, slot5, slot7, slot2_1
	slot0_1.ships = getProxy(BayProxy):getRawData()

	slot0_1.viewComponent:SetShips(slot0_1.ships)

	slot2_1 = slot0_1.contextData.system
	slot3 = getProxy(FleetProxy)
	slot4 = nil
	slot4 = slot3:getData()

	if slot0_1.contextData.EdittingFleet then
		slot3.EdittingFleet = slot0_1.contextData.EdittingFleet
		slot0_1.contextData.EdittingFleet = nil
	end

	if slot3.EdittingFleet ~= nil then
		slot4[slot3.EdittingFleet.id] = slot3.EdittingFleet
	end

	slot5 = slot0_1.viewComponent

	slot5:SetFleets(slot4)

	slot5 = getProxy(PlayerProxy)
	slot7 = slot0_1.viewComponent

	slot7:SetPlayerInfo(slot5:getData())

	slot7 = slot0_1.viewComponent

	slot7:SetCurrentFleet(FleetProxy.PVP_FLEET_ID)
	slot0_1:bind(slot0_0.ON_CHANGE_FLEET, function (slot0, slot1)
		slot0_1:changeFleet(slot1)
	end)
	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUB_AUTO, function (slot0, slot1)
		slot0_1:onAutoSubBtn(slot1)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1:refreshEdit(slot1)
	end)
	slot0_1:bind(slot0_0.REMOVE_SHIP, function (slot0, slot1, slot2)
		slot2:removeShip(slot1)

		getProxy(FleetProxy).EdittingFleet = slot2

		slot0_1:refreshEdit(slot2)
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2)
		local slot3
		slot0_1.contextData.form = ExercisePreCombatLayer.FORM_EDIT
		slot3 = {}

		for slot7, slot8 in ipairs(slot2:getShipIds()) do
			table.insert(slot3, slot0_1.ships[slot8])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1,
			shipVOs = slot3
		})
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIP, function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot10
		assert(slot2.id == FleetProxy.PVP_FLEET_ID, "fleet type error")

		slot0_1.contextData.form = ExercisePreCombatLayer.FORM_EDIT

		FormationMediator.saveEdit()

		slot4 = slot2_1 == SYSTEM_DUEL
		slot5 = slot4 and ShipStatus.TAG_HIDE_PVP or ShipStatus.TAG_HIDE_NORMAL
		slot6 = slot4 and ShipStatus.TAG_BLOCK_PVP or nil
		slot7, slot8, slot9 = slot0_1:getDockCallbackFuncsForExercise(slot1, slot2, slot3)
		slot10 = {}

		for slot14, slot15 in ipairs(slot2.ships) do
			if not slot1 or slot15 ~= slot1.id then
				table.insert(slot10, slot15)
			end
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
				isActivityNpc = true
			}),
			leastLimitMsg = i18n("battle_preCombatMediator_leastLimit"),
			quitTeam = slot1 ~= nil,
			teamFilter = slot3,
			onShip = slot7,
			confirmSelect = slot8,
			onSelected = slot9,
			hideTagFlags = slot5,
			blockTagFlags = slot6,
			otherSelectedIds = slot10
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMIT_EDIT, function (slot0, slot1)
		slot0_1:commitEdit(slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1_2)
		local slot2_2
		slot2_2 = nil
		slot2_2 = (not slot0_1.contextData.rivalId or slot0_1.contextData.rivalId) and slot0_1.contextData.stageId

		seriesAsync({
			function (slot0)
				if slot0_1.contextData.OnConfirm then
					slot0_1.contextData.OnConfirm(slot0)
				else
					slot0()
				end
			end,
			function ()
				slot0_1:sendNotification(GAME.BEGIN_STAGE, {
					stageId = slot2_2,
					mainFleetId = slot1_2,
					system = slot0_1.contextData.system,
					actId = slot0_1.contextData.actId,
					rivalId = slot0_1.contextData.rivalId
				})
			end
		})
	end)
end

slot0_0.changeFleet = function(slot0, slot1)
	if slot0.contextData.system == SYSTEM_SUB_ROUTINE then
		slot0.contextData.subFleetId = slot1
	else
		getProxy(PlayerProxy).combatFleetId = slot1
	end

	slot0.viewComponent:SetCurrentFleet(slot1)
	slot0.viewComponent:UpdateFleetView(true)
end

slot0_0.refreshEdit = function(slot0, slot1)
	local slot2
	slot2 = getProxy(FleetProxy)
	slot2.EdittingFleet = slot1

	if slot0.contextData.system ~= SYSTEM_SUB_ROUTINE then
		slot3 = slot2:getData()
		slot3[slot1.id] = slot1

		slot0.viewComponent:SetFleets(slot3)
	end

	slot0.viewComponent:UpdateFleetView(false)
end

slot0_0.commitEdit = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot2_1 = getProxy(FleetProxy)
	slot3_1 = slot2_1.EdittingFleet

	if slot3_1 == nil or slot3_1:isFirstFleet() or slot3_1:isLegalToFight() == true then
		slot2_1:commitEdittingFleet(slot1_1)
	elseif #slot3_1.ships == 0 then
		slot2_1:commitEdittingFleet(slot1_1)

		if slot0_1.contextData.system == SYSTEM_SUB_ROUTINE then
			-- Nothing
		end
	else
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			content = i18n("ship_formationMediaror_trash_warning", slot3_1.defaultName),
			onYes = function ()
				local slot1, slot2
				slot1 = getProxy(BayProxy):getRawData()
				slot2 = slot3_1.ships

				for slot6 = #slot2, 1, -1 do
					slot3_1:removeShip(slot1[slot2[slot6]])
				end

				if slot3_1.id == FleetProxy.PVP_FLEET_ID then
					slot2_1:commitEdittingFleet()
					slot0_1:changeFleet(FleetProxy.PVP_FLEET_ID)
				else
					slot2_1:commitEdittingFleet(slot1_1)
				end
			end
		})
	end
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_ERRO
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:SetPlayerInfo(getProxy(PlayerProxy):getData())
	elseif slot2 == GAME.BEGIN_STAGE_ERRO and slot3 == 3 then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			hideNo = true,
			content = i18n("battle_preCombatMediator_timeout"),
			onYes = function ()
				slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
			end
		})
	end
end

slot0_0.getDockCallbackFuncsForExercise = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = getProxy(BayProxy)

	return function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2, slot3 = ShipStatus.ShipStatusCheck("inFleet", slot0, slot1)

		if not slot2 then
			return slot2, slot3
		end

		slot4, slot5 = FormationMediator.checkChangeShip(slot2_1, slot1_1, slot0)

		if not slot4 then
			return false, slot5
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1 = slot5_1:getShipById(slot0[1])
		slot2 = slot2_1:getShipPos(slot1_1)
		slot2 = slot2 or -1

		if slot2 > 0 then
			slot2_1:removeShip(slot1_1)
		end

		slot3 = slot2_1:getShipPos(slot1)
		slot3 = slot3 or -1

		if slot3 > 0 then
			slot2_1:removeShip(slot1)
		end

		slot4 = {}

		if slot1_1 and slot3 > 0 then
			table.insert(slot4, {
				slot3,
				slot1_1
			})
		end

		if slot1 then
			table.insert(slot4, {
				slot2,
				slot1
			})
		end

		table.sort(slot4, function (slot0, slot1)
			return slot0[1] < slot1[1]
		end)

		for slot8, slot9 in ipairs(slot4) do
			slot2_1:insertShip(slot9[2], slot9[1] > 0 and slot9[1] or nil, slot3_1)
		end

		slot4_1.EdittingFleet = slot2_1
	end
end

return slot0_0
