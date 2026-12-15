slot0 = class("EndChapterAutoCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot15, slot18, slot23, slot3_1, slot4_1, slot6_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.isReset
	slot5 = getProxy(ChapterAutoProxy)
	slot6_1 = slot5:GetCommissionList()
	slot9_1, slot10_1 = slot5:GetFinishedCnt()
	slot11_1 = #slot6_1 - slot9_1
	slot12_1 = underscore.reduce(slot6_1, 0, function (slot0, slot1)
		return slot0 + (slot1:UsedTicket() and 1 or 0)
	end) - slot10_1
	slot13_1 = slot6_1[1].type
	slot14_1 = slot6_1[1].id
	slot15 = {}

	if slot11_1 > 0 then
		table.insert(slot15, function (slot0)
			local slot2
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				content = i18n(switch(slot13_1, {
					[ChapterAutoProxy.TYPE.SLG] = function ()
						return "auto_battle_ing_stop_tips"
					end,
					[ChapterAutoProxy.TYPE.WORLD] = function ()
						return slot4_1 and "world_auto_plan_error_tip6" or "world_auto_plan_cancel_tip"
					end
				}, function ()
					return "auto_battle_ing_stop_tips"
				end)),
				onYes = slot0
			})
		end)
	end

	if underscore.any(slot6_1, function (slot0)
		return not slot0:IsFinished() and slot0:UsedTicket() and slot0:GetTicketTime() < pg.TimeMgr.GetInstance():GetServerTime()
	end) then
		table.insert(slot15, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("auto_battle_drop_book_expired"),
				onYes = slot0
			})
		end)
	end

	if slot13_1 == ChapterAutoProxy.TYPE.SLG then
		local slot20_1, slot21_1, slot24_1, slot25_1
		slot18 = getProxy(NavalAcademyProxy)
		slot20_1 = slot18:GetClassVO():GetMaxProficiency()
		slot21_1 = slot18:getCourse():GetProficiency() + slot6_1[1]:GetClassExpAward() * slot9_1

		if slot20_1 < slot21_1 then
			table.insert(slot15, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("auto_battle_drop_classEXP_overflow", slot21_1 - slot20_1),
					onYes = slot0
				})
			end)
		end

		slot23 = getProxy(BagProxy)
		slot24_1 = slot23:getItemCountById(ChapterAutoCommission.EXP_BOOK_ID) + underscore.reduce(slot6_1, 0, function (slot0, slot1)
			return slot0 + (slot1:IsFinished() and slot1:UsedTicket() and slot1:GetExpBookAward() or 0)
		end)
		slot25_1 = Item.getConfigData(ChapterAutoCommission.EXP_BOOK_ID).max_num

		if slot25_1 < slot24_1 then
			table.insert(slot15, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("auto_battle_drop_bookEXP_overflow", slot24_1 - slot25_1),
					onYes = slot0
				})
			end)
		end
	end

	if slot13_1 == ChapterAutoProxy.TYPE.WORLD then
		table.insert(slot15, function (slot0)
			WorldConst.ReqWorldCheck(slot0)
		end)
	end

	seriesAsync(slot15, function ()
		slot0_1:Send(slot13_1, slot14_1, slot9_1, slot10_1, slot11_1, slot12_1, slot6_1, slot4_1, slot3_1)
	end)
end

slot0.Send = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1)
	local slot10
	slot10 = getProxy(ChapterAutoProxy)

	slot10:SetRecordEventFlag(true)

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(13014, {
		num = slot3_1
	}, 13015, function (slot0_2)
		local slot1, slot3, slot4, slot5, slot6, slot7, slot10, slot13, slot15
		if slot0_2.result == 0 then
			local slot2_2
			slot1 = getProxy(ChapterAutoProxy)

			slot1:SetRecordEventFlag(false)
			slot1:ClearCommissionList()
			slot1:ReduceCostTime(slot0_2.seconds)
			slot1:AddTickets(slot0_2.chapter_auto_ticket_list)
			slot1:IncreaseOil(slot0_2.oil)

			if slot1_1 == ChapterAutoProxy.TYPE.WORLD then
				slot2_2 = nowWorld().staminaMgr

				slot2_2:UpdateStamina()
				slot2_2:PlusStamina(slot0_2.world_ap)
			end

			slot2_2 = false

			switch(slot1_1, {
				[ChapterAutoProxy.TYPE.SLG] = function ()
					local slot0, slot1
					slot0 = getProxy(ChapterProxy)

					slot0:addRemasterPassCount(slot2_1, nil, slot4_1)

					slot1 = slot0:getChapterById(slot2_1, true)

					slot1:writeDrops(slot0_2.drop_list)

					if slot6_1 > 0 and slot0:getMapById(slot1:getConfig("map")):isRemaster() then
						slot2_2 = true

						slot0:updateRemasterTicketsNum(math.min(slot0.remasterTickets + slot6_1 * slot0:getRemasterTicketCost(), pg.gameset.reactivity_ticket_max.key_value))
					end
				end,
				[ChapterAutoProxy.TYPE.RUSH] = function ()
					local slot0, slot1, slot2
					slot0 = getProxy(ChapterProxy)
					slot1 = pg.activity_series_enemy_auto[slot2_1].link_id

					slot0:addRemasterPassCount(slot2_1, slot1, slot4_1)

					slot2 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot1) ~= nil

					if slot6_1 > 0 and slot2 then
						slot0:updateRemasterTicketsNum(math.min(slot0.remasterTickets + slot6_1 * BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot1, slot2_1), pg.gameset.reactivity_ticket_max.key_value))
					end
				end
			})
			getProxy(NavalAcademyProxy):AddProficiency(slot0_2.class_exp)

			slot3 = PlayerConst.addTranDrop(slot0_2.drop_list)
			slot4 = {}

			if slot1_1 == ChapterAutoProxy.TYPE.WORLD then
				slot5 = nowWorld()
				slot6 = slot5:GetAtlas()
				slot10 = slot3_1

				for slot10, slot11 in ipairs(underscore.first(slot7_1, slot10)) do
					table.insert(slot4, slot11.id)
					slot6:AddDelegatedMap(slot11.id)
				end

				slot7 = getProxy(WorldProxy)

				slot7:RecordDelegateAward({
					slot4,
					slot3
				})

				if slot8_1 then
					slot7 = {}

					for slot11, slot12 in ipairs(slot4) do
						slot13 = slot5.pressingAwardDic[slot12]

						if slot13.flag then
							slot5:FlagMapPressingAward(slot12)
							slot6:MarkMapTransport(slot12)

							slot15 = pg.world_event_complete[slot13.id].event_reward_slgbuff

							if #slot15 > 0 then
								slot7[slot15[1]] = defaultValue(slot7[slot15[1]], 0) + slot15[2]
							end
						end
					end

					for slot11, slot12 in pairs(slot7) do
						slot5:AddGlobalBuff(slot11, slot12)
					end
				end
			end

			slot0_1:sendNotification(GAME.END_CHAPTER_AUTO_DONE, {
				isRemaster = slot2_2,
				type = slot1_1,
				id = slot2_1,
				awards = slot3,
				proficiency = slot0_2.class_exp,
				finishCnt = slot3_1,
				allCnt = slot3_1 + slot5_1,
				mapList = slot4
			})
			existCall(slot9_1)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("chapter_auto_end_fail", slot0_2.result))
	end)
end

return slot0
