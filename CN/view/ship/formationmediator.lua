local slot0_0
slot0_0 = class("FormationMediator", import("..base.ContextMediator"))
slot0_0.OPEN_SHIP_INFO = "FormationMediator:OPEN_SHIP_INFO"
slot0_0.ON_CHANGE_FLEET = "FormationMediator:ON_CHANGE_FLEET"
slot0_0.CHANGE_FLEET_NAME = "FormationMediator:CHANGE_FLEET_NAME"
slot0_0.CHANGE_FLEET_SHIP = "FormationMediator:CHANGE_FLEET_SHIP"
slot0_0.REMOVE_SHIP = "FormationMediator:REMOVE_SHIP"
slot0_0.CHANGE_FLEET_FORMATION = "FormationMediator:CHANGE_FLEET_FORMATION"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "FormationMediator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.COMMIT_FLEET = "FormationMediator:COMMIT_FLEET"
slot0_0.ON_SELECT_COMMANDER = "FormationMediator:ON_SELECT_COMMANDER"
slot0_0.ON_CMD_SKILL = "FormationMediator:ON_CMD_SKILL"
slot0_0.COMMANDER_FORMATION_OP = "FormationMediator:COMMANDER_FORMATION_OP"

slot0_0.register = function(slot0_1)
	local slot3, slot2_1
	slot0_1.ships = getProxy(BayProxy):getRawData()

	slot0_1.viewComponent:setShips(slot0_1.ships)

	slot2_1 = getProxy(FleetProxy)
	slot3 = slot2_1:GetRegularFleets()

	if slot2_1.EdittingFleet ~= nil then
		slot3[slot2_1.EdittingFleet.id] = slot2_1.EdittingFleet
	end

	slot0_1.viewComponent:SetFleets(slot3)
	slot0_1.viewComponent:setCommanderPrefabFleet(getProxy(CommanderProxy):getPrefabFleet())
	slot0_1:bind(slot0_0.ON_CMD_SKILL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.COMMIT_FLEET, function (slot0, slot1)
		slot0_1.commitEdit(slot1)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_NAME, function (slot0, slot1_2, slot2_2)
		slot0_1.commitEdit(function ()
			slot0_1:sendNotification(GAME.RENAME_FLEET, {
				id = slot1_2,
				name = slot2_2
			})
		end)
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1_2, slot2_2, slot3_2)
		slot0_1.commitEdit(function ()
			local slot0
			slot0_1.contextData.number = slot2_2.id
			slot0_1.contextData.toggle = slot3_2
			slot0 = {}

			for slot4, slot5 in ipairs(slot2_2:getShipIds()) do
				table.insert(slot0, slot0_1.ships[slot5])
			end

			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
				shipId = slot1_2,
				shipVOs = slot0
			})
		end)
	end)
	slot0_1:bind(slot0_0.ON_CHANGE_FLEET, function (slot0, slot1_2)
		slot0_1.commitEdit(function ()
			slot0_1.viewComponent:SetFleets(slot2_1:GetRegularFleets())
			slot0_1.viewComponent:SetCurrentFleetID(slot1_2)
			slot0_1.viewComponent:UpdateFleetView(true)
		end)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_FORMATION, function (slot0, slot1, slot2)
		slot2.formation = slot1

		slot0_1:refreshEdit(slot2)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1:refreshEdit(slot1)
	end)
	slot0_1:bind(slot0_0.REMOVE_SHIP, function (slot0, slot1, slot2)
		slot0_0.removeShipFromFleet(slot2, slot1)
		slot0_1:refreshEdit(slot2)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIP, function (slot0, slot1, slot2, slot3, slot4)
		local slot5, slot6, slot7, slot8, slot9
		slot0_1.contextData.number = slot2.id
		slot0_1.contextData.toggle = slot3

		slot0_1.saveEdit()

		slot5 = 0

		if slot2.id == 1 and #slot2.ships <= 1 and slot1 ~= nil then
			slot5 = 1
		end

		slot6 = {}

		for slot10, slot11 in ipairs(slot2.ships) do
			if not slot1 or slot11 ~= slot1.id then
				table.insert(slot6, slot11)
			end
		end

		slot7, slot8, slot9 = slot0_0.getDockCallbackFuncs(slot0_1, slot1, slot2, slot4)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			selectedMin = slot5,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot1 ~= nil,
			teamFilter = slot4,
			leftTopInfo = i18n("word_formation"),
			onShip = slot7,
			confirmSelect = slot8,
			onSelected = slot9,
			onQuickHome = slot0_1.commitEdit,
			hideTagFlags = ShipStatus.TAG_HIDE_FORMATION,
			otherSelectedIds = slot6,
			preView = slot0_1.viewComponent.__cname
		})
	end)
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1, slot2)
		slot0_1.contextData.toggle = FormationUI.TOGGLE_FORMATION
		slot0_1.contextData.number = slot2

		slot0_0.onSelectCommander(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.COMMANDER_FORMATION_OP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_FORMATION_OP, {
			data = slot1
		})
	end)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.onSelectCommander = function(slot0_1, slot1_1)
	local slot4, slot5, slot2_1
	slot2_1 = getProxy(FleetProxy)
	slot4 = getProxy(FleetProxy):getFleetById(slot1_1):getCommanderByPos(slot0_1)
	slot5 = {}

	for slot9, slot10 in ipairs(slot5) do
		if slot4 and slot10 == slot4.id then
			table.remove(slot5, slot9)

			break
		end
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
		maxCount = 1,
		mode = CommanderCatScene.MODE_SELECT,
		fleetType = CommanderCatScene.FLEET_TYPE_COMMON,
		activeCommander = slot4,
		ignoredIds = slot5,
		onCommander = function (slot0)
			return true
		end,
		onSelected = function (slot0, slot1_2)
			pg.m02:sendNotification(GAME.SELECT_FLEET_COMMANDER, {
				fleetId = slot1_1,
				pos = slot0_1,
				commanderId = slot0[1],
				callback = function ()
					if slot2_1.EdittingFleet then
						slot2_1.EdittingFleet.commanderIds = getProxy(FleetProxy):getFleetById(slot2_1.EdittingFleet.id).commanderIds
					end

					slot1_2()
				end
			})
		end,
		onQuit = function (slot0_2)
			pg.m02:sendNotification(GAME.COOMMANDER_EQUIP_TO_FLEET, {
				commanderId = 0,
				fleetId = slot1_1,
				pos = slot0_1,
				callback = function (slot0)
					if slot2_1.EdittingFleet then
						slot2_1.EdittingFleet.commanderIds = slot0.commanderIds
					end

					slot0_2()
				end
			})
		end
	})
end

slot0_0.refreshEdit = function(slot0, slot1)
	slot2 = getProxy(FleetProxy)
	slot2.EdittingFleet = slot1
	slot3 = slot2:GetRegularFleets()
	slot3[slot1.id] = slot1

	slot0.viewComponent:SetFleets(slot3)
	slot0.viewComponent:UpdateFleetView(false)
end

slot0_0.commitEdit = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = getProxy(FleetProxy)
	slot2_1 = slot1_1.EdittingFleet

	if slot2_1 == nil or slot2_1:isFirstFleet() or slot2_1:isLegalToFight() == true or #slot2_1.ships == 0 then
		slot1_1:commitEdittingFleet(slot0_1)
	else
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("ship_formationMediaror_trash_warning", slot2_1.defaultName),
			onYes = function ()
				local slot1, slot2, slot3
				slot1 = getProxy(BayProxy):getRawData()
				slot2 = slot2_1.ships
				slot3 = #slot2

				for slot7 = #slot2, 1, -1 do
					slot2_1:removeShip(slot1[slot2[slot7]])
				end

				slot1_1:commitEdittingFleet(slot0_1)

				getProxy(PlayerProxy).combatFleetId = 1
			end,
			onNo = function ()
			end
		})
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		FleetProxy.FLEET_UPDATED,
		FleetProxy.FLEET_RENAMED,
		GAME.UPDATE_FLEET_DONE,
		PlayerProxy.UPDATED,
		CommanderProxy.PREFAB_FLEET_UPDATE,
		GAME.COOMMANDER_EQUIP_TO_FLEET_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == FleetProxy.FLEET_UPDATED then
		slot0.viewComponent:SetFleets(getProxy(FleetProxy):GetRegularFleets())
	elseif slot2 == FleetProxy.FLEET_RENAMED then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationMediator_changeNameSuccess"))
		slot0.viewComponent:SetFleets(getProxy(FleetProxy):GetRegularFleets())
		slot0.viewComponent:UpdateFleetView(true)
		slot0.viewComponent:DisplayRenamePanel(false)
	elseif slot2 == CommanderProxy.PREFAB_FLEET_UPDATE then
		slot0.viewComponent:setCommanderPrefabFleet(getProxy(CommanderProxy):getPrefabFleet())
		slot0.viewComponent:updateCommanderFormation()
	elseif slot2 == GAME.COOMMANDER_EQUIP_TO_FLEET_DONE then
		slot0.viewComponent:updateCommanderFormation()
	end
end

slot0_0.checkChangeShip = function(slot0, slot1, slot2)
	local slot7
	slot5 = getProxy(BayProxy):getRawData()
	slot6 = slot2.configId
	slot7 = getProxy(FleetProxy):GetRegularFleetByShip(slot2)

	if not (slot7 and slot7.id == slot0.id) and (not slot1 or not slot1:isSameKind(slot2)) then
		for slot12, slot13 in ipairs(slot0.ships) do
			if slot5[slot13]:isSameKind(slot2) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end
	end

	return true
end

slot0_0.removeShipFromFleet = function(slot0, slot1)
	if not slot0:canRemove(slot1) then
		slot2, slot3 = slot0:getShipPos(slot1)

		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot1:getConfigTable().name, slot0.name, Fleet.C_TEAM_NAME[slot3]))

		return false
	end

	slot0:removeShip(slot1)

	getProxy(FleetProxy).EdittingFleet = slot0

	return true
end

slot0_0.saveEdit = function()
	getProxy(FleetProxy):saveEdittingFleet()
end

slot0_0.getDockCallbackFuncs = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot6, slot4_1, slot5_1
	slot4_1 = getProxy(FleetProxy)
	slot5_1 = getProxy(BayProxy)
	slot6 = getProxy(ChapterProxy)

	return function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8
		slot2, slot3 = ShipStatus.ShipStatusCheck("inFleet", slot0, slot1)

		if not slot2 then
			return slot2, slot3
		end

		slot4, slot5 = slot0_0.checkChangeShip(slot2_1, slot1_1, slot0)

		if not slot4 then
			return false, slot5
		end

		slot6 = slot4_1:GetRegularFleetByShip(slot0)

		if slot6 ~= nil and slot6.id ~= slot2_1.id then
			if slot1_1 == nil and not slot6:canRemove(slot0) then
				slot7, slot8 = slot6:getShipPos(slot0)

				return false, i18n("ship_formationMediator_replaceError_onlyShip", slot6.defaultName, Fleet.C_TEAM_NAME[slot8])
			end

			if slot1_1 == nil then
				return true
			else
				slot7, slot5 = slot0_0.checkChangeShip(slot6, slot0, slot1_1)

				if not slot7 then
					return false, slot5
				end
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		slot3 = slot5_1:getShipById(slot0[1])

		if not slot3 then
			slot1()

			return
		end

		slot4 = slot4_1:GetRegularFleetByShip(slot3)

		if slot4 and slot4.id ~= slot2_1.id then
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				hideNo = false,
				content = i18n("ship_formationMediator_quest_replace", slot4.defaultName),
				onYes = slot1
			})
		else
			slot1()

			return
		end
	end, function (slot0)
		local slot1_2
		slot1_2 = slot5_1:getShipById(slot0[1])

		if not slot1_2 then
			if slot1_1 == nil then
				return
			end

			slot0_0.removeShipFromFleet(slot2_1, slot1_1)

			return
		end

		(function ()
			local slot0, slot1, slot2, slot3, slot4
			slot0 = slot4_1:GetRegularFleetByShip(slot1_2)
			slot1 = slot2_1:getShipPos(slot1_1)

			if slot0 == nil then
				if slot1_1 == nil then
					slot2_1:insertShip(slot1_2, nil, slot3_1)
				else
					slot2_1:removeShip(slot1_1)
					slot2_1:insertShip(slot1_2, slot1, slot3_1)
				end

				slot4_1.EdittingFleet = slot2_1

				return
			end

			slot2 = slot0:getShipPos(slot1_2)

			if slot0.id == slot2_1.id then
				if slot1_1 == nil then
					slot2_1:removeShip(slot1_2)
					slot2_1:insertShip(slot1_2, nil, slot3_1)

					slot4_1.EdittingFleet = slot2_1

					return
				end

				if slot1_1.id == slot1_2.id then
					return
				end

				slot2_1:removeShip(slot1_1)
				slot2_1:removeShip(slot1_2)

				if slot2 < slot1 then
					slot2_1:insertShip(slot1_1, slot2, slot3_1)
					slot2_1:insertShip(slot1_2, slot1, slot3_1)
				else
					slot2_1:insertShip(slot1_2, slot1, slot3_1)
					slot2_1:insertShip(slot1_1, slot2, slot3_1)
				end

				slot4_1.EdittingFleet = slot2_1

				return
			end

			if not slot0:canRemove(slot1_2) and slot1_1 == nil then
				slot3, slot4 = slot0:getShipPos(slot1_2)

				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationMediator_replaceError_onlyShip", slot0.defaultName, Fleet.C_TEAM_NAME[slot4]))
			else
				slot0:removeShip(slot1_2)

				if slot1_1 then
					slot0:insertShip(slot1_1, slot2, slot3_1)
					slot0_1:sendNotification(GAME.UPDATE_FLEET, {
						fleet = slot0
					})
					slot2_1:removeShip(slot1_1)
					slot2_1:insertShip(slot1_2, slot1, slot3_1)

					slot4_1.EdittingFleet = slot2_1

					slot0_0.saveEdit()
					slot0_1:sendNotification(GAME.UPDATE_FLEET, {
						fleet = slot2_1
					})
				else
					slot0_1:sendNotification(GAME.UPDATE_FLEET, {
						fleet = slot0
					})
					slot2_1:insertShip(slot1_2, nil, slot3_1)

					slot4_1.EdittingFleet = slot2_1

					slot0_0.saveEdit()
					slot0_1:sendNotification(GAME.UPDATE_FLEET, {
						fleet = slot2_1
					})
				end
			end
		end)()
	end
end

return slot0_0
