local slot0_0
slot0_0 = class("BossRushPreCombatMediator", import("view.base.ContextMediator"))
slot0_0.ON_UPDATE_CUSTOM_FLEET = "BossRushPreCombatMediator:ON_UPDATE_CUSTOM_FLEET"
slot0_0.ON_START = "BossRushPreCombatMediator:ON_START"
slot0_0.BEGIN_STAGE = "BossRushPreCombatMediator:BEGIN_STAGE"
slot0_0.SHOW_CONTINUOUS_OPERATION_WINDOW = "BossRushPreCombatMediator:SHOW_CONTINUOUS_OPERATION_WINDOW"
slot0_0.CONTINUOUS_OPERATION = "BossRushPreCombatMediator:CONTINUOUS_OPERATION"
slot0_0.OPEN_SHIP_INFO = "BossRushPreCombatMediator:OPEN_SHIP_INFO"
slot0_0.CHANGE_FLEET_SHIP = "BossRushPreCombatMediator:CHANGE_FLEET_SHIP"
slot0_0.CHANGE_FLEET_SHIPS_ORDER = "BossRushPreCombatMediator:CHANGE_FLEET_SHIPS_ORDER"
slot0_0.REMOVE_SHIP = "BossRushPreCombatMediator:REMOVE_SHIP"
slot0_0.ON_AUTO = "BossRushPreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "BossRushPreCombatMediator:ON_SUB_AUTO"
slot0_0.ON_FLEET_REFRESHED = "BossRushPreCombatMediator:ON_FLEET_REFRESHED"
slot0_0.ON_CHANGE_FLEET = "BossRushPreCombatMediator:ON_CHANGE_FLEET"

slot0_0.register = function(slot0)
	slot0:bindEvent()

	slot0.ships = getProxy(BayProxy):getRawData()

	slot0.viewComponent:SetShips(slot0.ships)

	slot2 = slot0.contextData.fleets
	slot0.fleets = slot2

	slot0.viewComponent:SetFleets(slot2)
	slot0.viewComponent:SetCurrentFleet(slot2[slot0.contextData.fleetIndex].id)

	slot4 = slot0.contextData.fleets

	slot0.viewComponent:SetSubFlag(slot4[#slot4]:isLegalToFight() == true)
end

slot0_0.bindEvent = function(slot0_1)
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
		(function (slot0, slot1)
			if not slot0:canRemove(slot1) then
				slot2, slot3 = slot0:getShipPos(slot1)

				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot1:getConfigTable().name, slot0.name, Fleet.C_TEAM_NAME[slot3]))

				return false
			end

			slot0:removeShip(slot1)

			return true
		end)(slot2, slot1)
		slot0_1:refreshEdit(slot2)
	end)
	slot0_1:bind(slot0_0.OPEN_SHIP_INFO, function (slot0, slot1, slot2)
		local slot3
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
		local slot5, slot6, slot7, slot8
		slot5 = _.flatten(_.map(slot0_1.contextData.fleets, function (slot0)
			return slot0:GetRawShipIds()
		end))
		slot6, slot7, slot8 = BossRushFleetSelectMediator.getDockCallbackFuncs(slot1, slot2, slot3, slot5, slot0_1.contextData.actId)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
			selectedMin = 0,
			useBlackBlock = true,
			selectedMax = 1,
			energyDisplay = true,
			leastLimitMsg = i18n("battle_preCombatMediator_leastLimit"),
			quitTeam = slot1 ~= nil,
			teamFilter = slot3,
			onShip = slot6,
			confirmSelect = slot7,
			onSelected = slot8,
			hideTagFlags = setmetatable({
				inActivity = slot0_1.contextData.actId
			}, {
				__index = ShipStatus.TAG_HIDE_ACTIVITY_BOSS
			}),
			blockTagFlags = nil,
			otherSelectedIds = slot5
		})
	end)
	slot0_1:bind(slot0_0.ON_UPDATE_CUSTOM_FLEET, function (slot0)
		local slot1_2
		_.each(slot0_1.contextData.fleets, function (slot0)
			getProxy(FleetProxy):updateActivityFleet(slot0_1.contextData.actId, slot0.id, slot0)
		end)

		slot1_2 = {}

		_.each(slot0_1.contextData.fleets, function (slot0)
			slot1_2[slot0.id] = slot0
		end)
		slot0_1:sendNotification(GAME.EDIT_ACTIVITY_FLEET, {
			actID = slot0_1.contextData.actId,
			fleets = slot1_2
		})
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0, slot1_2)
		local slot2
		slot2 = slot0_1.viewComponent

		slot2:emit(slot0_0.ON_UPDATE_CUSTOM_FLEET)
		seriesAsync({
			function (slot0)
				local slot1_3
				for slot4 = 1, #slot0_1.contextData.fleets - 1 do
					if slot0_1.contextData.fleets[slot4]:isLegalToFight() ~= true then
						pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_team_notenough"))

						return
					end
				end

				slot1_3 = {}

				if _.any(slot0_1.contextData.fleets, function (slot0)
					return _.any(slot0:GetRawShipIds(), function (slot0)
						local slot1
						slot1 = getProxy(BayProxy):RawGetShipById(slot0)

						if slot1_3[slot1:getGroupId()] then
							return true
						end

						slot1_3[slot1:getGroupId()] = true
					end)
				end) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_exist_same_kind_ship"))

					return
				end

				slot0()
			end,
			function (slot0)
				table.SerialIpairsAsync(slot0_1.contextData.fleets, function (slot0, slot1, slot2)
					local slot3, slot4, slot5_4
					slot3, slot4 = slot1:HaveShipsInEvent()

					if slot3 then
						pg.TipsMgr.GetInstance():ShowTips(slot4)

						return
					end

					slot5_4 = slot0_1.contextData.actId

					if _.any(slot1:getShipIds(), function (slot0)
						local slot1, slot2, slot3
						slot1 = getProxy(BayProxy):RawGetShipById(slot0)

						if not slot1 then
							return
						end

						slot2, slot3 = ShipStatus.ShipStatusCheck("inActivity", slot1, nil, {
							inActivity = slot5_4
						})

						if not slot2 then
							pg.TipsMgr.GetInstance():ShowTips(slot3)

							return true
						end
					end) then
						return
					end

					slot2()
				end, slot0)
			end,
			function (slot0)
				if slot0_1.contextData.mode == BossRushSeriesData.MODE.SINGLE then
					if _.any(slot0_1.contextData.fleets, function (slot0)
						return _.any(slot0:GetRawShipIds(), function (slot0)
							return getProxy(BayProxy):RawGetShipById(slot0):getEnergy() <= pg.gameset.series_enemy_mood_limit.key_value
						end)
					end) then
						pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_mood_error"))

						return
					else
						slot0()
					end
				else
					table.SerialIpairsAsync(slot0_1.contextData.fleets, function (slot0, slot1, slot2_4)
						Fleet.EnergyCheck(_.map(_.values(slot1.ships), function (slot0)
							return getProxy(BayProxy):getShipById(slot0)
						end), Fleet.DEFAULT_NAME[slot0], function (slot0)
							if slot0 then
								slot2_4()
							end
						end)
					end, slot0)
				end
			end,
			function (slot0)
				local slot3
				if getProxy(PlayerProxy):getRawData():GoldMax(1) then
					getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.GOLD_MAX)

					slot3 = pg.MsgboxMgr.GetInstance()

					slot3:ShowMsgBox({
						content = i18n("gold_max_tip_title") .. i18n("resource_max_tip_battle"),
						onYes = slot0
					})
				else
					slot0()
				end
			end,
			function (slot0)
				local slot1, slot3
				slot1 = BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot0_1.contextData.actId, slot0_1.contextData.seriesData.id)

				if slot1 <= 0 then
					slot0()

					return
				end

				if getProxy(ChapterProxy).remasterTickets < slot1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))

					return
				end

				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					content = i18n("levelScene_activate_remaster_1", slot1),
					onYes = slot0
				})
			end,
			function (slot0)
				local slot1
				slot1 = BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot0_1.contextData.actId, slot0_1.contextData.seriesData.id)

				getProxy(ActivityProxy):InitContinuousTime(slot1_2)
				slot0_1:sendNotification(GAME.BOSSRUSH_TRACE, {
					actId = slot0_1.contextData.actId,
					seriesId = slot0_1.contextData.seriesData.id,
					mode = slot0_1.contextData.mode,
					remasterTicketCost = slot1
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.SHOW_CONTINUOUS_OPERATION_WINDOW, function (slot0)
		local slot2, slot1_2, slot3_2, slot4_2
		slot1_2 = slot0_1.contextData.seriesData
		slot2 = slot1_2.mode
		slot3_2 = underscore.to_array(slot0_1.contextData.fleets)
		slot4_2 = table.remove(slot3_2)

		slot0_1:addSubLayers(Context.New({
			mediator = BossRushContinuousOperationWindowMediator,
			viewComponent = BossRushContinuousOperationWindow,
			data = {
				system = slot0_1.contextData.system,
				maxCount = pg.gameset.series_enemy_multiple_limit.key_value,
				oilCost = (function ()
					local slot0, slot1, slot3, slot5, slot6, slot4_3
					slot0 = 0
					slot1 = nil
					slot3 = slot1_2:GetOilLimit()
					slot4_3 = pg.battle_cost_template[(slot1_2.__cname ~= "CollabrateBossRushSeriesData" or SYSTEM_BOSS_RUSH_COLLABRATE) and (slot1_2:GetType() ~= BossRushSeriesData.TYPE.EXTRA or SYSTEM_BOSS_RUSH_EX) and SYSTEM_BOSS_RUSH].oil_cost > 0

					slot5 = function(slot0, slot1)
						local slot2
						slot2 = 0

						if slot4_3 then
							slot2 = slot0:GetCostSum().oil

							if slot1 > 0 then
								slot2 = math.min(slot1, slot2)
							end
						end

						return slot2
					end

					slot6 = #slot1_2:GetExpeditionIds()
					slot0 = slot5(slot4_2, slot3[2]) * slot6

					for slot10 = 1, slot6 do
						slot0 = slot0 + slot5(slot3_2[slot10] or slot3_2[1], slot3[1])
					end

					return slot0
				end)()
			}
		}))
	end)
	slot0_1:bind(slot0_0.BEGIN_STAGE, function (slot0)
		local slot1
		slot1 = getProxy(ActivityProxy):GetContinuousTime()

		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId,
			continuousBattleTimes = slot1,
			totalBattleTimes = slot1
		})
	end)
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle,
		system = slot0.contextData.system
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle,
		system = slot0.contextData.system
	})
end

slot0_0.changeFleet = function(slot0, slot1)
	slot0.viewComponent:SetCurrentFleet(slot1)
	slot0.viewComponent:UpdateFleetView(true)
	slot0.viewComponent:SetFleetStepper()
end

slot0_0.refreshEdit = function(slot0, slot1)
	getProxy(FleetProxy):updateActivityFleet(slot0.contextData.actId, slot1.id, slot1)
	slot0.viewComponent:UpdateFleetView(false)
	slot0:sendNotification(slot0_0.ON_FLEET_REFRESHED)
end

slot0_0.commitEdit = function(slot0_1)
	local slot1_1
	_.each(slot0_1.contextData.fleets, function (slot0)
		getProxy(FleetProxy):updateActivityFleet(slot0_1.contextData.actId, slot0.id, slot0)
	end)

	slot1_1 = {}

	_.each(slot0_1.contextData.fleets, function (slot0)
		slot1_1[slot0.id] = slot0
	end)
	slot0_1:sendNotification(GAME.EDIT_ACTIVITY_FLEET, {
		actID = slot0_1.contextData.actId,
		fleets = slot1_1
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BOSSRUSH_TRACE_DONE,
		GAME.BOSSRUSH_TRACE_ERROR,
		GAME.BEGIN_STAGE_DONE,
		GAME.BEGIN_STAGE_ERRO,
		slot0_0.CONTINUOUS_OPERATION
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.BEGIN_STAGE_ERRO then
		if slot3 == 3 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = true,
				content = i18n("battle_preCombatMediator_timeout"),
				onYes = function ()
					slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
				end
			})
		end
	elseif slot2 == slot0_0.CONTINUOUS_OPERATION then
		slot0_1.viewComponent:emit(BossRushPreCombatMediator.ON_START, slot3.battleTimes)
	elseif slot2 == GAME.BOSSRUSH_TRACE_DONE then
		slot0_1.viewComponent:emit(slot0_0.BEGIN_STAGE)
	elseif slot2 == GAME.BOSSRUSH_TRACE_ERROR then
		return
	end
end

return slot0_0
