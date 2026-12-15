local slot0_0
slot0_0 = class("TrackingCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot7, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.chapterId
	slot4_1 = slot2_1.fleetIds
	slot5_1 = slot2_1.operationItem
	slot5_1 = slot5_1 or 0
	slot6_1 = slot2_1.loopFlag
	slot6_1 = slot6_1 or 0

	if not slot2_1.duties or slot6_1 == 0 then
		slot7 = {}
	end

	slot8_1 = {}

	for slot12_1, slot13_1 in ipairs(slot7) do
		table.insert(slot8_1, {
			key = slot12_1,
			value = slot13_1
		})
	end

	slot9_1 = getProxy(ChapterProxy)
	slot10_1 = slot9_1:getChapterById(slot3_1)
	slot10_1.loopFlag = slot6_1
	slot11_1 = slot9_1:getMapById(slot10_1:getConfig("map"))
	slot12_1 = slot9_1:GetContinuousData(SYSTEM_SCENARIO)
	slot13_1 = slot9_1:getRemasterTicketCost()
	slot14_1 = nil

	seriesAsync({
		function (slot0)
			local slot1
			if slot11_1:isRemaster() and slot9_1.remasterTickets < slot13_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			if slot11_1:isActivity() and not slot11_1:isRemaster() and not slot10_1:inActTime() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("battle_levelScene_close"))
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			if slot10_1:isTriesLimit() and not slot10_1:enoughTimes2Start() then
				if slot10_1:IsSpChapter() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("sp_no_quota"))
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_elite_no_quota"))
				end

				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			slot1 = getProxy(DailyLevelProxy)

			if slot11_1:getMapType() == Map.ELITE and not slot1:IsEliteEnabled() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_elite_no_quota"))
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			if slot10_1.active then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_strategying"))
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			if slot11_1:isEscort() and slot9_1:getMaxEscortChallengeTimes() <= slot9_1.escortChallengeTimes then
				pg.TipsMgr.GetInstance():ShowTips(i18n("escort_less_count_to_combat"))
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end

			slot0()
		end,
		function (slot0)
			local slot1, slot2
			if slot10_1:getConfig("type") ~= Chapter.CustomFleet then
				slot0()

				return
			end

			slot1, slot2 = slot10_1:IsEliteFleetLegal()

			if slot1 then
				slot0()
			else
				pg.TipsMgr.GetInstance():ShowTips(slot2)
				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})

				return
			end
		end,
		function (slot0)
			local slot1
			slot1 = slot10_1:getConfig("oil")

			if slot10_1:IsSupportSubmarineStage() and #slot10_1:getSupportFleet() > 0 then
				slot1 = slot1 + getGameset("submarine_support_oil_consume")[1]
			end

			slot1 = slot1 * slot0_0.CalculateSpItemMoreCostRate(slot5_1)

			if not getProxy(PlayerProxy):getRawData():isEnough({
				oil = slot1
			}) then
				if not ItemTipPanel.ShowOilBuyTip(slot1) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))
				end

				slot0_1:sendNotification(GAME.TRACKING_ERROR, {
					chapter = slot10_1
				})
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_STRIKE_FAILD)

				return
			end

			slot0()
		end,
		function (slot0)
			local slot1, slot2, slot8, slot9, slot10
			if slot10_1:getConfig("type") == Chapter.SelectFleet then
				slot14_1 = {
					[FleetType.Normal] = {},
					[FleetType.Submarine] = {},
					[FleetType.Support] = Clone(slot10_1.eliteFleetList[FleetType.Support])
				}
				slot1 = false
				slot2 = ""

				for slot6, slot7 in ipairs(slot4_1) do
					slot8 = getProxy(FleetProxy):getFleetById(slot7)
					slot9, slot10 = slot8:ChangeToElite()

					table.insert(slot14_1[slot10], slot9)

					if not slot1 then
						slot1, slot2 = slot8:GetEnergyStatus()
					end
				end
			else
				slot14_1 = slot10_1.eliteFleetList
			end

			slot14_1 = Chapter.PackEliteFleetInfo(slot14_1)
			slot1 = {}

			if hasTiredState then
				table.insert(slot1, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = tooltip,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot1, slot0)
		end,
		function (slot0_2)
			local slot1
			if slot11_1:isRemaster() and PlayerPrefs.GetString("remaster_tip") ~= pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d") and (not slot12_1 or slot12_1:IsFirstBattle()) then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					showStopRemind = true,
					content = i18n("levelScene_activate_remaster_1", getProxy(ChapterProxy):getRemasterTicketCost()),
					onYes = function ()
						if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
							PlayerPrefs.SetString("remaster_tip", pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d"))
						end

						slot0_2()
					end
				})

				return
			end

			slot0_2()
		end,
		function (slot0)
			local slot2
			if slot10_1:IsSupportSubmarineStage() and #slot10_1:getSupportFleet() > 0 then
				if slot12_1 then
					slot0()
				else
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						content = i18n("submarine_support_oil_consume_tip", getGameset("submarine_support_oil_consume")[1]),
						onYes = slot0
					})
				end
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1, slot2, slot4, slot5, slot6, slot7, slot8
			slot1 = slot10_1:getConfig("enter_story")
			slot2 = slot10_1:getConfig("enter_story_limit")

			if slot1 and slot1 ~= "" and slot0_1:isCrossStoryLimit(slot2) and not slot11_1:isRemaster() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
				slot4 = tonumber(slot1)

				if slot4 and slot4 > 0 then
					slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

					if slot5 then
						slot5.data.pendingEnterChapterId = slot3_1
					end

					slot0_1:sendNotification(GAME.BEGIN_STAGE, {
						system = SYSTEM_PERFORM,
						stageId = slot4,
						exitCallback = slot0
					})

					return
				else
					slot5 = ChapterOpCommand.PlayChapterStory
					slot6 = slot1
					slot7 = slot0
					slot8 = slot10_1:isLoop() and PlayerPrefs.GetInt("chapter_autofight_flag_" .. slot10_1.id, 1) == 1

					slot5(slot6, slot7, slot8)

					return
				end
			end

			slot0()
		end,
		function (slot0)
			local slot1, slot2
			if slot12_1 then
				slot1 = slot12_1:GetRestBattleTime()
				slot2 = {
					1,
					1,
					2
				}

				if slot11_1:isRemaster() then
					table.insert(slot2, 1)
				end

				if _.reduce(slot2, -1, function (slot0, slot1)
					return slot0 + slot1
				end) < slot1 then
					slot0_1:sendNotification(15300, {
						type = 2,
						ver_str = string.format("tracking Chapter %d by CO times %d", slot10_1.id, slot1)
					})
				end
			end

			slot0()
		end,
		function (slot0)
			slot0_1.chapterId = slot3_1
			slot0_1.fleetDatas = slot14_1
			slot0_1.loopFlag = slot6_1
			slot0_1.operationItem = slot5_1
			slot0_1.dutiesKeyValue = slot8_1
			slot0_1.autoFightFlag = slot2_1.autoFightFlag

			slot0_1:sendProto()
		end
	})
end

slot0_0.sendProto = function(slot0_1)
	local slot2, slot8, slot1_1, slot4_1, slot5_1, slot7_1
	slot1_1 = slot0_1.chapterId
	slot2 = slot0_1.fleetIds
	slot4_1 = slot0_1.operationItem
	slot5_1 = slot0_1.loopFlag
	slot7_1 = slot0_1.autoFightFlag
	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(13101, {
		id = slot1_1,
		fleet = slot0_1.fleetDatas,
		operation_item = slot4_1,
		loop_flag = slot5_1,
		fleet_duties = slot0_1.dutiesKeyValue
	}, 13102, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot7
		if slot0.result == 0 then
			slot1 = getProxy(ChapterProxy)
			slot2 = slot1:getChapterById(slot1_1)
			slot3 = slot1:getMapById(slot2:getConfig("map"))
			slot4 = getProxy(PlayerProxy)
			slot5 = slot4:getData()

			slot2:update(slot0.current_chapter)

			slot6 = slot2:getConfig("oil")

			if slot2:IsSupportSubmarineStage() and slot2:getChapterSupportFleet() then
				slot6 = slot6 + getGameset("submarine_support_oil_consume")[1]
			end

			slot5:consume({
				oil = slot6 * slot2:GetExtraCostRate()
			})
			slot4:updatePlayer(slot5)

			if slot4_1 ~= 0 then
				getProxy(BagProxy):removeItemById(slot4_1, 1)
			end

			for slot10, slot11 in pairs(slot2.cells) do
				if ChapterConst.NeedMarkAsLurk(slot11) then
					slot11.trait = ChapterConst.TraitLurk
				end
			end

			for slot10, slot11 in ipairs(slot2.champions) do
				slot11.trait = ChapterConst.TraitLurk
			end

			slot1:updateChapter(slot2)

			if slot3:isEscort() then
				slot1.escortChallengeTimes = slot1.escortChallengeTimes + 1
			end

			if slot3:isRemaster() then
				slot1:updateRemasterTicketsNum(slot1.remasterTickets - slot1:getRemasterTicketCost())
			end

			slot7 = slot1:GetContinuousData(SYSTEM_SCENARIO)

			if slot7 then
				slot7:TryActivate()
			end

			slot0_1:sendNotification(GAME.TRACKING_DONE, slot2)
			getProxy(ChapterProxy):updateExtraFlag(slot2, slot2:getExtraFlags(), {}, true)

			if slot5_1 ~= 0 and slot7_1 then
				getProxy(ChapterProxy):SetChapterAutoFlag(slot1_1, true)
			end

			return
		end

		if slot0.result == 1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_tracking_error_retry"))
			slot0_1:sendNotification(GAME.CHAPTER_OP, {
				type = ChapterConst.OpRetreat
			})
		elseif slot0.result == 3010 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_tracking_error_3001"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("levelScene_tracking_erro", slot0.result))
		end

		slot0_1:sendNotification(GAME.TRACKING_ERROR, {
			chapter = getProxy(ChapterProxy):getChapterById(slot1_1)
		})
	end)
end

slot0_0.isCrossStoryLimit = function(slot0, slot1)
	slot2 = true

	if slot1 ~= "" and #slot1 > 0 then
		slot2 = _.all(slot1, function (slot0)
			local slot2, slot3
			if slot0[1] == 1 then
				slot1 = getProxy(TaskProxy)
				slot3 = slot1
				slot2 = slot1.getTaskById(slot3, slot0[2])

				return slot2 and not slot2:isFinish()
			end

			return false
		end)
	end

	return slot2
end

slot0_0.CalculateSpItemMoreCostRate = function(slot0)
	local slot1, slot9
	slot1 = 1

	if not slot0 or slot0 == 0 then
		return slot1
	end

	slot7 = 2
	slot8 = -2

	for slot7, slot8 in ipairs(_.map(string.split(string.sub(Item.getConfigData(slot0).usage_arg, slot7, slot8), ","), function (slot0)
		return tonumber(slot0)
	end)) do
		slot9 = pg.benefit_buff_template[slot7]

		if slot9 and slot9.benefit_type == Chapter.OPERATION_BUFF_TYPE_COST then
			slot1 = slot1 + tonumber(slot9.benefit_effect) * 0.01
		end
	end

	return math.max(1, slot1)
end

return slot0_0
