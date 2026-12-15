local slot0_0
slot0_0 = class("DefenseFormationMedator", import("..base.ContextMediator"))
slot0_0.OPEN_SHIP_INFO = "DefenseFormationMedator:OPEN_SHIP_INFO"
slot0_0.ON_CHANGE_FLEET = "DefenseFormationMedator:ON_CHANGE_FLEET"
slot0_0.CHANGE_FLEET_NAME = "DefenseFormationMedator:CHANGE_FLEET_NAME"
slot0_0.CHANGE_FLEET_SHIP = "DefenseFormationMedator:CHANGE_FLEET_SHIP"
slot0_0.REMOVE_SHIP = "DefenseFormationMedator:REMOVE_SHIP"
slot0_0.CHANGE_FLEET_FORMATION = "DefenseFormationMedator:CHANGE_FLEET_FORMATION"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "DefenseFormationMedator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.COMMIT_FLEET = "DefenseFormationMedator:COMMIT_FLEET"

slot0_0.register = function(slot0_1)
	local slot1, slot4, slot5, slot6, slot2_1
	slot1 = getProxy(BayProxy)
	slot0_1.ships = slot1:getRawData()
	slot2_1 = slot0_1.viewComponent

	slot2_1:setShips(slot0_1.ships)

	slot2_1 = getProxy(MilitaryExerciseProxy)
	slot4 = getProxy(FleetProxy)
	slot5 = slot4:getFleetById(1)
	slot6 = slot0_1.viewComponent

	slot6:SetFleet(slot2_1:getExerciseFleet())
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2, slot3)
		local slot4
		slot0_1.contextData.number = slot2.id
		slot0_1.contextData.toggle = slot3
		slot4 = {}

		for slot8, slot9 in ipairs(slot2:getShipIds()) do
			table.insert(slot4, slot0_1.ships[slot9])
		end

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1,
			shipVOs = slot4
		})
	end)
	slot0_1:bind(slot0_0.COMMIT_FLEET, function (slot0, slot1)
		slot0_1:save(nil, slot1)
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIPS_ORDER, function (slot0, slot1)
		slot0_1:save(slot1)
		slot0_1:refreshView()
	end)
	slot0_1:bind(slot0_0.REMOVE_SHIP, function (slot0, slot1, slot2)
		slot2:removeShip(slot1)
		slot0_1:save(slot2)
		slot0_1:refreshView()
	end)
	slot0_1:bind(slot0_0.CHANGE_FLEET_SHIP, function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9
		slot3 = slot1 and slot1.id
		slot3 = slot3 or nil
		slot4 = slot2_1:getSeasonInfo()
		slot5 = slot4:getMainShipIds()
		slot6 = slot4:getVanguardShipIds()
		slot7 = pg.ShipFlagMgr.GetInstance():FilterShips({
			isActivityNpc = true,
			inExercise = true
		})

		for slot11 = #slot7, 1, -1 do
			if slot7[slot11] == slot3 then
				table.remove(slot7, slot11)

				break
			end
		end

		slot8, slot9 = slot0_1.configDockYardFunc(slot0_1.ships, slot5, slot6, slot3, slot2, function (slot0, slot1)
			slot0_1:sendNotification(GAME.UPDATE_EXERCISE_FLEET, {
				fleet = slot0,
				callback = slot1
			})

			slot0 = nil
		end)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			callbackQuit = true,
			selectedMax = 1,
			quitTeam = slot1 ~= nil,
			teamFilter = slot2,
			ignoredIds = slot7,
			hideTagFlags = ShipStatus.TAG_HIDE_DEFENSE,
			leftTopInfo = i18n("word_formation"),
			onShip = slot9,
			onSelected = slot8
		})
	end)
end

slot0_0.refreshView = function(slot0, slot1)
	slot0.viewComponent:UpdateFleetView(slot1)
end

slot0_0.save = function(slot0, slot1, slot2)
	if slot1 then
		slot0:sendNotification(GAME.UPDATE_EXERCISE_FLEET, {
			fleet = slot1,
			callback = slot2
		})
	elseif slot2 then
		slot2()
	end
end

slot0_0.configDockYardFunc = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1)
	return function (slot0_2, slot1_2)
		local slot3, slot6, slot2_2, slot4_2, slot5_2
		slot2_2 = {}

		slot3 = function(slot0)
			if not slot3_1 then
				for slot4, slot5 in ipairs(_.reverse(slot0)) do
					if not table.contains(slot0_2, slot5) then
						table.insert(slot0_2, 1, slot5)
					end
				end
			elseif slot3_1 and table.getCount(slot0_2) == 0 then
				for slot4, slot5 in ipairs(slot0) do
					if slot5 ~= slot3_1 and not table.contains(slot0_2, slot5) then
						table.insert(slot0_2, slot5)
					end
				end
			elseif slot3_1 then
				for slot4, slot5 in ipairs(slot0) do
					if slot5 == slot3_1 then
						slot0[slot4] = slot0_2[1]
					end
				end

				slot0_2 = slot0
			end
		end

		slot4_2 = function(slot0)
			local slot1, slot2
			if slot4_1 == TeamType.Main then
				slot1 = slot2_2
				slot2 = slot0 and slot0_2
				slot1.mainShips = slot2 or slot1_1
				slot2_2.vanguardShips = slot2_1
			elseif slot4_1 == TeamType.Vanguard then
				slot2_2.mainShips = slot1_1
				slot1 = slot2_2
				slot2 = slot0 and slot0_2
				slot1.vanguardShips = slot2 or slot2_1
			end

			if slot5_1 then
				slot5_1(slot2_2, slot1_2)
			end
		end

		if slot4_1 == TeamType.Main then
			slot3(slot1_1)
		elseif slot4_1 == TeamType.Vanguard then
			slot3(slot2_1)
		end

		slot5_2 = function()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("defense_formation_tip_npc"),
				onYes = function ()
					slot4_2(false)
				end,
				onNo = function ()
					slot4_2(false)
				end
			})
		end

		if #slot0_2 > 0 then
			slot4_2(true)
		else
			slot6 = pg.MsgboxMgr.GetInstance()

			slot6:ShowMsgBox({
				content = i18n("exercise_clear_fleet_tip"),
				onYes = function ()
					if not getProxy(FleetProxy):getFleetById(1):ExistActNpcShip() then
						slot4_2(true)
					else
						slot5_2()
					end
				end,
				onNo = function ()
					slot4_2(false)
				end
			})
		end
	end, function (slot0, slot1, slot2)
		local slot4, slot3_2
		slot3_2 = pg.ship_data_template[slot0.configId].group_type

		slot4 = function(slot0)
			local slot6
			for slot4, slot5 in ipairs(slot0) do
				slot6 = pg.ship_data_template[slot0_1[slot5].configId].group_type

				if (not slot3_1 or slot3_1 ~= slot5 or slot6 ~= slot3_2) and slot6 == slot3_2 then
					return false
				end
			end

			return true
		end

		if slot4_1 == TeamType.Main then
			if not slot4(slot1_1) then
				return false, i18n("ship_vo_mainFleet_exist_same_ship")
			end
		elseif slot4_1 == TeamType.Vanguard and not slot4(slot2_1) then
			return false, i18n("ship_vo_vanguardFleet_exist_same_ship")
		end

		return true
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.EXERCISE_FLEET_RESET
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if GAME.EXERCISE_FLEET_RESET == slot1:getName() then
		slot0.viewComponent:SetFleet(slot3)
		slot0.viewComponent:UpdateFleetView(true)
	end
end

return slot0_0
