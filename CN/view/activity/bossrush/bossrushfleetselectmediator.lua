local slot0_0
slot0_0 = class("BossRushFleetSelectMediator", import("view.base.ContextMediator"))
slot0_0.ON_OPEN_DECK = "BossRushFleetSelectMediator:ON_OPEN_DECK"
slot0_0.ON_FLEET_SHIPINFO = "BossRushFleetSelectMediator:ON_FLEET_SHIPINFO"
slot0_0.ON_TRACE = "BossRushFleetSelectMediator:ON_TRACE"
slot0_0.ON_UPDATE_CUSTOM_FLEET = "BossRushFleetSelectMediator:ON_UPDATE_CUSTOM_FLEET"
slot0_0.ON_PRECOMBAT = "BossRushFleetSelectMediator:ON_PRECOMBAT"
slot0_0.ON_ELITE_RECOMMEND = "BossRushFleetSelectMediator:ON_ELITE_RECOMMEND"
slot0_0.ON_ELITE_CLEAR = "BossRushFleetSelectMediator:ON_ELITE_CLEAR"
slot0_0.OPEN_COMMANDER_PANEL = "BossRushFleetSelectMediator:OPEN_COMMANDER_PANEL"
slot0_0.ON_SELECT_COMMANDER = "BossRushFleetSelectMediator:ON_SELECT_COMMANDER"
slot0_0.ON_COMMANDER_SKILL = "BossRushFleetSelectMediator:ON_COMMANDER_SKILL"
slot0_0.ON_SWITCH_MODE = "BossRushFleetSelectMediator:ON_SWITCH_MODE"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1:bind(slot0_0.ON_OPEN_DECK, function (slot0, slot1)
		local slot3, slot4, slot5, slot6, slot7, slot8
		slot3 = slot1.shipVO
		slot4 = _.flatten(_.map(slot0_1.contextData.fleets, function (slot0)
			return slot0:GetRawShipIds()
		end))
		slot5 = slot1.teamType
		slot6, slot7, slot8 = slot0_1.getDockCallbackFuncs(slot3, slot0_1.contextData.fleets[slot1.fleetIndex], slot5, slot4, slot0_1.contextData.actId)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			leastLimitMsg = i18n("ship_formationMediator_leastLimit"),
			quitTeam = slot3 ~= nil,
			teamFilter = slot5,
			leftTopInfo = i18n("word_formation"),
			onShip = slot6,
			confirmSelect = slot7,
			onSelected = slot8,
			hideTagFlags = setmetatable({
				inActivity = slot0_1.contextData.actId
			}, {
				__index = ShipStatus.TAG_HIDE_ACTIVITY_BOSS
			}),
			otherSelectedIds = slot4
		})
	end)
	slot0_1:bind(slot0_0.ON_FLEET_SHIPINFO, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.contextData.fleet

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot1.shipId,
			shipVOs = slot1.shipVOs
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_CUSTOM_FLEET, function (slot0)
		local slot1_2
		_.each(slot0_1.contextData.fullFleets, function (slot0)
			getProxy(FleetProxy):updateActivityFleet(slot0_1.contextData.actId, slot0.id, slot0)
		end)

		slot1_2 = {}

		_.each(slot0_1.contextData.fullFleets, function (slot0)
			slot1_2[slot0.id] = slot0
		end)
		slot0_1:sendNotification(GAME.EDIT_ACTIVITY_FLEET, {
			actID = slot0_1.contextData.actId,
			fleets = slot1_2
		})
	end)
	slot0_1:bind(slot0_0.ON_TRACE, function (slot0)
		slot0_1.viewComponent:emit(slot0_0.ON_UPDATE_CUSTOM_FLEET)
		slot0_1:sendNotification(GAME.BOSSRUSH_TRACE, {
			actId = slot0_1.contextData.actId,
			seriesId = slot0_1.contextData.seriesData.id,
			mode = slot0_1.contextData.mode
		})
	end)
	slot0_1:bind(slot0_0.ON_ELITE_RECOMMEND, function (slot0, slot1)
		local slot2, slot4, slot8, slot9, slot3_2, slot5_2, slot6_2, slot7_2
		slot2 = slot1.index
		slot3_2 = slot0_1.contextData.fleets[slot2]
		slot4 = slot2 == #slot0_1.contextData.fleets
		slot5_2 = table.shallowCopy(slot3_2:GetRawShipIds())
		slot6_2 = underscore(slot0_1.contextData.fleets):chain():map(function (slot0)
			return slot0:GetRawShipIds()
		end):flatten():value()
		slot7_2 = getProxy(BayProxy):getRawData()

		slot8 = function(slot0, slot1_3)
			local slot2, slot7, slot8
			slot2 = TeamType.GetTeamShipMax(slot1_3) - #underscore.filter(slot3_2:GetRawShipIds(), function (slot0)
				return slot7_2[slot0]:getTeamType() == slot1_3
			end)
			slot7 = slot2
			slot8 = slot0_1.contextData.actId

			for slot7, slot8 in ipairs(getProxy(BayProxy):getActivityRecommendShips(slot0, slot6_2, slot7, slot8)) do
				slot3_2:insertShip(slot8, nil, slot8:getTeamType())
				table.insert(slot5_2, slot8.id)
				table.insert(slot6_2, slot8.id)
			end
		end

		slot9 = nil

		if slot2 == #slot0_1.contextData.fleets then
			slot8(ShipType.SubShipType, TeamType.Submarine)
		else
			slot8(ShipType.MainShipType, TeamType.Main)
			slot8(ShipType.VanguardShipType, TeamType.Vanguard)
		end

		slot0_1.viewComponent:updateEliteFleets()
	end)
	slot0_1:bind(slot0_0.ON_ELITE_CLEAR, function (slot0, slot1)
		slot0_1.contextData.fleets[slot1.index]:clearFleet()
		slot0_1.viewComponent:updateEliteFleets()
	end)
	slot0_1:bind(slot0_0.ON_PRECOMBAT, function (slot0)
		local slot1
		slot1 = table.shallowCopy(slot0_1.contextData.fleets)

		slot0_1:addSubLayers(Context.New({
			mediator = BossRushPreCombatMediator,
			viewComponent = BossRushPreCombatLayer,
			data = {
				seriesData = slot0_1.contextData.seriesData,
				actId = slot0_1.contextData.actId,
				system = slot0_1.contextData.system,
				mode = slot0_1.contextData.mode,
				stageIds = slot0_1.contextData.stageIds,
				fleets = slot1,
				fleetIndex = slot0_1.contextData.fleetIndex
			}
		}), true)
	end)
	slot0_1:bind(slot0_0.OPEN_COMMANDER_PANEL, function (slot0, slot1)
		slot0_1:openCommanderPanel(slot1, slot0_1.contextData.fleetIndex)
	end)
	slot0_1:bind(slot0_0.ON_SELECT_COMMANDER, function (slot0, slot1_2, slot2_2)
		local slot3_2, slot4_2, slot5_2
		slot3_2 = slot0_1.contextData.fleets
		slot4_2 = slot3_2[slot1_2]
		slot5_2 = slot4_2:getCommanders()

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMMANDERCAT, {
			maxCount = 1,
			mode = CommanderCatScene.MODE_SELECT,
			activeCommander = slot5_2[slot2_2],
			fleetType = CommanderCatScene.FLEET_TYPE_BOSSRUSH,
			fleets = slot3_2,
			ignoredIds = {},
			onCommander = function (slot0)
				return true
			end,
			onSelected = function (slot0, slot1)
				local slot2, slot4
				slot2 = slot0[1]
				slot4 = getProxy(CommanderProxy):getCommanderById(slot2)

				for slot8, slot9 in pairs(slot3_2) do
					if slot8 == slot1_2 then
						for slot13, slot14 in pairs(slot5_2) do
							if slot14.groupId == slot4.groupId and slot13 ~= slot2_2 then
								pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_select_same_group"))

								return
							end
						end
					else
						for slot14, slot15 in pairs(slot9:getCommanders()) do
							if slot2 == slot15.id then
								pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_fleet_already"))

								return
							end
						end
					end
				end

				slot4_2:updateCommanderByPos(slot2_2, slot4)
				slot1()
			end,
			onQuit = function (slot0)
				slot4_2:updateCommanderByPos(slot2_2, nil)
				slot0()
			end
		})
	end)
	slot0_1:bind(slot0_0.ON_COMMANDER_SKILL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				skill = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_SWITCH_MODE, function (slot0, slot1)
		slot0_1:OnSwitchMode(slot1)
	end)

	slot1 = slot0_1.contextData.seriesData
	slot0_1.contextData.stageIds = slot1:GetExpeditionIds()
	slot0_1.contextData.fullFleets = slot1:GetFleets()

	if not slot0_1.contextData.mode then
		slot3 = PlayerPrefs.GetInt("series_mode_flag" .. slot1.id, -1)

		if slot3 ~= -1 then
			slot0_1.contextData.mode = slot3
		end
	end

	slot0_1.contextData.mode = slot0_1.contextData.mode or BossRushSeriesData.MODE.MULTIPLE

	if not slot1:IsSingleFight() then
		slot0_1.contextData.mode = BossRushSeriesData.MODE.MULTIPLE
	end

	slot2 = slot0_1.contextData.fullFleets

	if slot0_1.contextData.mode == BossRushSeriesData.MODE.SINGLE then
		slot0_1.contextData.fleets = {
			slot2[1],
			slot2[#slot2]
		}
	else
		slot0_1.contextData.fleets = slot0_1.contextData.fleets or underscore.rest(slot2)
	end

	slot0_1.contextData.fleetIndex = slot0_1.contextData.fleetIndex or 1

	if slot0_1.contextData.fleetIndex > #slot0_1.contextData.fleets then
		slot0_1.contextData.fleetIndex = 1
	end

	if slot1.__cname == "CollabrateBossRushSeriesData" then
		slot0_1.contextData.system = SYSTEM_BOSS_RUSH_COLLABRATE
	else
		slot0_1.contextData.system = not (slot1:GetType() == BossRushSeriesData.TYPE.EXTRA) and SYSTEM_BOSS_RUSH or SYSTEM_BOSS_RUSH_EX
	end

	slot0_1.contextData.actId = slot1.actId

	slot0_1.viewComponent:setHardShipVOs(getProxy(BayProxy):getRawData())
end

slot0_0.OnSwitchMode = function(slot0, slot1)
	local slot2, slot3
	assert(slot1)

	slot2 = slot0.contextData.mode
	slot0.contextData.mode = slot1
	slot3 = slot0.contextData.fullFleets

	if slot0.contextData.mode == BossRushSeriesData.MODE.SINGLE then
		if slot1 ~= slot2 then
			if slot0.contextData.fleetIndex < #slot0.contextData.fleets then
				slot0.contextData.fleetIndex = 1
			else
				slot0.contextData.fleetIndex = 2
			end
		end

		slot0.contextData.fleets = {
			slot3[1],
			slot3[#slot3]
		}
	else
		slot0.contextData.fleets = underscore.rest(slot3)

		if slot1 ~= slot2 and slot0.contextData.fleetIndex == 2 then
			slot0.contextData.fleetIndex = #slot0.contextData.fleets
		end
	end

	PlayerPrefs.SetInt("series_mode_flag" .. slot0.contextData.seriesData.id, slot1)
end

slot0_0.openCommanderPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1.contextData.actId

	slot0_1:addSubLayers(Context.New({
		mediator = BossRushCMDFormationMediator,
		viewComponent = BossRushCMDFormationView,
		data = {
			fleet = slot1_1,
			callback = function (slot0)
				if slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
					slot0_1.viewComponent:emit(slot0_0.ON_COMMANDER_SKILL, slot0.skill)
				elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
					slot0_1:closeCommanderPanel()
					slot0_1.viewComponent:emit(slot0_0.ON_SELECT_COMMANDER, slot2_1, slot0.pos)
				else
					slot0_1:sendNotification(GAME.COMMANDER_FORMATION_OP, {
						data = {
							FleetType = LevelUIConst.FLEET_TYPE_BOSSRUSH,
							data = slot0,
							fleetId = slot1_1.id,
							actId = slot3_1,
							fleets = slot0_1.contextData.fleets
						}
					})
				end
			end
		}
	}))
end

slot0_0.closeCommanderPanel = function(slot0)
	local slot3
	slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossRushCMDFormationMediator)

	if slot3 then
		slot0:sendNotification(GAME.REMOVE_LAYERS, {
			context = slot3
		})
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE,
		BossRushPreCombatMediator.ON_FLEET_REFRESHED,
		GAME.START_CHAPTER_AUTO_DONE,
		GAME.END_CHAPTER_AUTO_DONE,
		GAME.ADD_CHAPTER_AUTO_TIME_DONE,
		GAME.ZERO_HOUR_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == nil then
		-- Nothing
	elseif slot2 == GAME.COMMANDER_ACTIVITY_FORMATION_OP_DONE then
		slot0.viewComponent:updateEliteFleets()
	elseif slot2 == BossRushPreCombatMediator.ON_FLEET_REFRESHED then
		slot0.viewComponent:updateEliteFleets()
	elseif slot2 == GAME.START_CHAPTER_AUTO_DONE then
		slot0.viewComponent:closeView()
	elseif slot2 == GAME.ADD_CHAPTER_AUTO_TIME_DONE then
		slot0.viewComponent:RefreshChapterAutoPanel()
	elseif slot2 == GAME.ZERO_HOUR_OP_DONE then
		slot0.viewComponent:RefreshChapterAutoPanel()
	end
end

slot0_0.remove = function(slot0)
end

slot0_0.getDockCallbackFuncs = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1
	slot5_1 = getProxy(BayProxy)

	return function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot0, slot1, {
			inActivity = slot4_1
		})

		if not slot2 then
			return slot2, slot3
		end

		if slot0_1 and slot0_1:isSameKind(slot0) then
			return true
		end

		for slot7, slot8 in ipairs(slot3_1) do
			if slot0:isSameKind(slot5_1:getShipById(slot8)) then
				return false, i18n("ship_formationMediator_changeNameError_sameShip")
			end
		end

		return true
	end, function (slot0, slot1, slot2)
		slot1()
	end, function (slot0)
		local slot1
		if slot0_1 then
			slot1_1:removeShip(slot0_1)
		end

		if #slot0 > 0 then
			slot1 = slot5_1:getShipById(slot0[1])

			if not slot1_1:containShip(slot1) then
				slot1_1:insertShip(slot1, nil, slot2_1)
			elseif slot0_1 then
				slot1_1:insertShip(slot0_1, nil, slot2_1)
			end

			slot1_1:RemoveUnusedItems()
		end

		getProxy(FleetProxy):updateActivityFleet(slot4_1, slot1_1.id, slot1_1)
	end
end

return slot0_0
