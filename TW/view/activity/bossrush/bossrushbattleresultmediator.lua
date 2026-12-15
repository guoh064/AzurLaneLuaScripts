local slot0_0
slot0_0 = class("BossRushBattleResultMediator", import("view.base.ContextMediator"))
slot0_0.ON_SETTLE = "BossRushBattleResultMediator:ON_SETTLE"
slot0_0.BEGIN_STAGE = "BossRushBattleResultMediator:BEGIN_STAGE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SETTLE, function ()
		if not slot0_1.contextData.win or slot0_1.contextData.system == SYSTEM_BOSS_RUSH_EX then
			slot0_1:sendNotification(GAME.GO_BACK)

			return
		end

		seriesAsync({
			function (slot0)
				slot0_1:ShowTotalAward(slot0_1.contextData.awards)
			end
		})
	end)
	slot0_1:bind(slot0_0.BEGIN_STAGE, function (slot0)
		local slot1, slot2
		slot1, slot2 = getProxy(ActivityProxy):GetContinuousTime()

		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId,
			continuousBattleTimes = slot1,
			totalBattleTimes = slot2
		})
	end)
	slot0_1:sendNotification(NewBattleResultMediator.ON_ENTER_BATTLE_RESULT)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NewBattleResultMediator.SET_SKIP_FLAG,
		GAME.BOSSRUSH_TRACE_DONE,
		GAME.BOSSRUSH_TRACE_ERROR,
		GAME.BEGIN_STAGE_DONE,
		GAME.BEGIN_STAGE_ERRO,
		ContinuousOperationMediator.ON_REENTER
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == nil then
		-- Nothing
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.COMBATLOAD, slot3)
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
	elseif slot2 == GAME.BOSSRUSH_TRACE_DONE then
		slot0_1.viewComponent:emit(slot0_0.BEGIN_STAGE)
	elseif slot2 == GAME.BOSSRUSH_TRACE_ERROR then
		slot0_1:sendNotification(GAME.GO_BACK)
	elseif slot2 == NewBattleResultMediator.SET_SKIP_FLAG then
		if slot3 then
			slot4 = getProxy(ActivityProxy)

			slot4:UseContinuousTime()
			existCall(slot0_1.viewComponent.HideConfirmPanel, slot0_1.viewComponent)

			if not (function ()
				local slot0, slot4, slot5, slot6, slot11, slot2_2, slot3_2, slot7_2, slot8_2
				slot0 = getProxy(ActivityProxy):GetContinuousTime()

				if not slot0 or slot0 <= 0 then
					return
				end

				if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
					return
				end

				slot2_2 = slot0_1.contextData.seriesData
				slot3_2 = slot0_1.contextData.system
				slot4 = slot0_1.contextData.seriesData.mode
				slot5, slot6 = slot2_2:GetModeFleetIDs(slot4)
				slot7_2 = slot2_2:GetFleets(slot6)[1]
				slot8_2 = slot2_2:GetFleets(slot5)
				slot11 = getProxy(PlayerProxy)

				if slot11:getRawData().oil < (function ()
					local slot0, slot2, slot4, slot5, slot3_3
					slot0 = 0
					slot2 = slot2_2:GetOilLimit()
					slot3_3 = pg.battle_cost_template[slot3_2].oil_cost > 0

					slot4 = function(slot0, slot1)
						local slot2
						slot2 = 0

						if slot3_3 then
							slot2 = slot0:GetCostSum().oil

							if slot1 > 0 then
								slot2 = math.min(slot1, slot2)
							end
						end

						return slot2
					end

					slot5 = #slot2_2:GetExpeditionIds()
					slot0 = slot4(slot7_2, slot2[2]) * slot5

					for slot9 = 1, slot5 do
						slot0 = slot0 + slot4(slot8_2[slot9] or slot8_2[1], slot2[1])
					end

					return slot0
				end)() then
					return
				end

				if slot4 == BossRushSeriesData.MODE.SINGLE and underscore.any(table.mergeArray(slot8_2, {
					slot7_2
				}), function (slot0)
					return _.any(slot0:GetRawShipIds(), function (slot0)
						return getProxy(BayProxy):RawGetShipById(slot0):getEnergy() <= pg.gameset.series_enemy_mood_limit.key_value
					end)
				end) then
					return
				end

				return true
			end)() then
				getProxy(ActivityProxy):AddBossRushAwards(slot0_1.contextData.awards)
				slot0_1:ShowTotalAward(getProxy(ActivityProxy):PopBossRushAwards())

				return
			end

			slot0_1:sendNotification(NewBattleResultMediator.ON_COMPLETE_BATTLE_RESULT)
		end
	elseif slot2 == ContinuousOperationMediator.ON_REENTER then
		getProxy(ActivityProxy):AddBossRushAwards(slot0_1.contextData.awards)

		if not slot3.autoFlag or not slot0_1.contextData.win then
			slot0_1:ShowTotalAward(getProxy(ActivityProxy):PopBossRushAwards())

			return
		end

		slot4 = getProxy(ActivityProxy):GetContinuousTime()

		if slot4 and slot4 > 0 then
			slot0_1:sendNotification(GAME.BOSSRUSH_TRACE, {
				actId = slot0_1.contextData.actId,
				seriesId = slot0_1.contextData.seriesData.id,
				mode = slot0_1.contextData.seriesData.mode
			})

			return
		end

		slot0_1:ShowTotalAward(getProxy(ActivityProxy):PopBossRushAwards())
	end
end

slot0_0.ShowTotalAward = function(slot0, slot1)
	local slot3
	slot3 = getProxy(ActivityProxy):getActivityById(slot0.contextData.actId)
	slot5, slot6 = getProxy(ContextProxy):getContextByMediator(_G[slot3 and slot3:getConfig("config_client").mediator or "BossRushKurskMediator"])
	slot7, slot8 = getProxy(ActivityProxy):GetContinuousTime()

	slot6:addChild(Context.New({
		mediator = BossRushTotalRewardPanelMediator,
		viewComponent = BossRushTotalRewardPanel,
		data = {
			isLayer = true,
			rewards = slot1,
			isAutoFight = slot0.contextData.isAutoFight,
			totalBattleTimes = slot8,
			continuousBattleTimes = slot7
		}
	}))
	slot0:sendNotification(GAME.GO_BACK)
end

slot0_0.remove = function(slot0)
end

return slot0_0
