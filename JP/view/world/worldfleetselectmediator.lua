local slot0_0
slot0_0 = class("WorldFleetSelectMediator", import("..base.ContextMediator"))
slot0_0.OnSelectShip = "WorldFleetSelectMediator.OnSelectShip"
slot0_0.OnGO = "WorldFleetSelectMediator.OnGO"
slot0_0.OnShipDetail = "WorldFleetSelectMediator.OnShipDetail"
slot0_0.OnSelectEliteCommander = "WorldFleetSelectMediator.OnSelectEliteCommander"
slot0_0.OnCommanderFormationOp = "WorldFleetSelectMediator.OnCommanderFormationOp"
slot0_0.OnCommanderSkill = "WorldFleetSelectMediator.OnCommanderSkill"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnSelectShip, function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8
		slot4 = tobool(slot2[slot3])
		slot5 = {}

		for slot9, slot10 in pairs(slot0_1.contextData.fleets) do
			for slot14, slot15 in ipairs(slot10) do
				for slot19 = 1, 3 do
					if slot15[slot1][slot19] then
						table.insert(slot5, slot15[slot1][slot19])
					end
				end
			end
		end

		slot6, slot7, slot8 = slot0_1:GetDockCallbackFuncs(slot2, slot3, slot5)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot4,
			teamFilter = slot1,
			leftTopInfo = i18n("word_formation"),
			onShip = slot6,
			confirmSelect = slot7,
			onSelected = slot8,
			hideTagFlags = ShipStatus.TAG_HIDE_WORLD,
			otherSelectedIds = slot5
		})
	end)
	slot0_1:bind(slot0_0.OnGO, function (slot0)
		local slot3, slot1_2, slot2_2
		slot1_2 = nowWorld()
		slot2_2 = slot0_1.contextData.fleets

		if slot0_1.contextData.mapId then
			slot0_1:sendNotification(GAME.WORLD_ACTIVATE, {
				id = slot0_1.contextData.mapId,
				enter_map_id = slot0_1.contextData.entranceId,
				elite_fleet_list = slot1_2:FormationIds2NetIds(slot2_2),
				camp = slot1_2:GetRealm()
			})
		else
			slot3 = {}

			if not slot1_2:CompareRedeploy(slot2_2) then
				table.insert(slot3, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("world_redeploy_not_change"),
						onYes = slot0
					})
				end)
			end

			table.insert(slot3, function (slot0_3)
				local slot2, slot3, slot1_3
				slot1_3 = slot1_2:CalcOrderCost(WorldConst.OpReqRedeploy)
				slot2 = slot1_2.staminaMgr:GetTotalStamina()
				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					content = i18n("world_redeploy_cost_tip", setColorStr(slot1_3, COLOR_GREEN), setColorStr(slot2, slot1_3 <= slot2 and COLOR_GREEN or COLOR_RED)),
					onYes = function ()
						if slot1_2.staminaMgr:GetTotalStamina() < slot1_3 then
							slot1_2.staminaMgr:Show()
						else
							slot0_3()
						end
					end
				})
			end)
			seriesAsync(slot3, function ()
				slot0_1:sendNotification(GAME.WORLD_FLEET_REDEPLOY, {
					elite_fleet_list = slot1_2:FormationIds2NetIds(slot2_2)
				})
			end)
		end
	end)
	slot0_1:bind(slot0_0.OnShipDetail, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})
	end)
	slot0_1:bind(slot0_0.OnCommanderFormationOp, function (slot0, slot1)
		slot0_1:sendNotification(GAME.COMMANDER_FORMATION_OP, {
			data = slot1
		})
	end)
	slot0_1:bind(slot0_0.OnCommanderSkill, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				isWorld = true,
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.OnSelectEliteCommander, function (slot0, slot1_2, slot2_2, slot3_2)
		local slot4_2, slot5_2, slot6_2
		slot4_2 = slot0_1.contextData.fleets[slot1_2][slot2_2]
		slot5_2 = Fleet.New({
			ship_list = {},
			commanders = slot4_2.commanders
		})
		slot6_2 = slot5_2:getCommanders()

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			fleetType = CommanderCatScene.FLEET_TYPE_WORLD,
			fleets = slot0_1.contextData.fleets,
			activeCommander = slot6_2[slot3_2],
			ignoredIds = {},
			onCommander = function (slot0)
				return true
			end,
			onSelected = function (slot0, slot1)
				local slot2, slot4
				slot2 = slot0[1]
				slot4 = getProxy(CommanderProxy):getCommanderById(slot2)

				for slot8, slot9 in pairs(slot0_1.contextData.fleets) do
					for slot13, slot14 in ipairs(slot9) do
						if slot8 == slot1_2 and slot13 == slot2_2 then
							for slot18, slot19 in pairs(slot6_2) do
								if slot19.groupId == slot4.groupId and slot18 ~= slot3_2 then
									pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

									return
								end
							end
						else
							for slot18, slot19 in pairs(slot14.commanders) do
								if slot2 == slot19.id then
									pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_fleet_already"))

									return
								end
							end
						end
					end
				end

				slot5_2:updateCommanderByPos(slot3_2, slot4)

				slot4_2.commanders = slot5_2:outputCommanders()

				slot1()
			end,
			onQuit = function (slot0)
				slot5_2:updateCommanderByPos(slot3_2, nil)

				slot4_2.commanders = slot5_2:outputCommanders()

				slot0()
			end
		})

		slot0_1.contextData.editFleet = true
	end)
	slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.WORLD_ACTIVATE_DONE,
		GAME.WORLD_FLEET_REDEPLOY_DONE,
		CommanderProxy.PREFAB_FLEET_UPDATE,
		GAME.COMMANDER_WORLD_FORMATION_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot5
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.WORLD_ACTIVATE_DONE then
		local slot4_1
		slot4_1 = nowWorld()
		slot5 = {}

		if slot4_1:IsSystemOpen(WorldConst.SystemDailyTask) then
			table.insert(slot5, function (slot0)
				slot4_1:GetTaskProxy():checkDailyTask(slot0)
			end)
		end

		seriesAsync(slot5, function ()
			slot0_1:SetFleetSuccess()
		end)

		return
	end

	if slot2 == GAME.WORLD_FLEET_REDEPLOY_DONE then
		slot0_1:SetFleetSuccess()
	elseif slot2 == CommanderProxy.PREFAB_FLEET_UPDATE then
		slot0_1.viewComponent:setCommanderPrefabs(getProxy(CommanderProxy):getPrefabFleet())
		slot0_1.viewComponent:updateCommanderPrefab()
	elseif slot2 == GAME.COMMANDER_WORLD_FORMATION_OP_DONE then
		slot0_1.viewComponent:UpdateFleets()
		slot0_1.viewComponent:updateCommanderFleet(slot3.fleet)
	end
end

slot0_0.GetDockCallbackFuncs = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = getProxy(BayProxy)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inWorld", slot0, slot1)

		if not slot2 then
			return slot2, slot3
		end

		for slot7, slot8 in ipairs(slot3_1) do
			if slot0.id ~= slot8 and slot0:isSameKind(slot4_1:getShipById(slot8)) then
				return false, i18n("event_same_type_not_allowed")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		for slot4, slot5 in pairs(slot0_1.contextData.fleets) do
			for slot9, slot10 in ipairs(slot5) do
				for slot14, slot15 in pairs(slot10) do
					for slot19 = 3, 1, -1 do
						if slot1_1 == slot15 and slot19 == slot2_1 then
							slot15[slot19] = slot0[1]
						elseif slot15[slot19] == slot0[1] then
							slot15[slot19] = nil
						end
					end
				end
			end
		end
	end
end

slot0_0.SetFleetSuccess = function(slot0)
	local slot1, slot2
	slot1 = {
		inPort = true
	}

	if slot0.contextData.mapId and nowWorld():IsReseted() then
		slot1 = {
			inShop = true
		}
	end

	slot2 = getProxy(ContextProxy):getContextByMediator(WorldMediator)

	if slot2 then
		slot2:extendData(slot1)
		slot0.viewComponent:closeView()
	else
		slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.WORLD, slot1)
	end
end

return slot0_0
