local slot0_0
slot0_0 = class("ChapterAutoPanelTypeRush", import(".ChapterAutoPanel"))

slot0_0.getUIName = function(slot0)
	return "ChapterAutoPanelTypeRush"
end

slot0_0.Enter = function(slot0, slot1)
	local slot3, slot5
	slot0.activity = getProxy(ActivityProxy):getActivityById(pg.activity_series_enemy_auto[slot1].link_id)

	assert(slot0.activity, "activity not found for seriesId: " .. slot1)

	slot0.seriesId = slot1
	slot0.config = pg.activity_series_enemy_auto[slot0.seriesId]
	slot0.oilCostOnce = slot0.config.oil_limit
	slot0.proficiencyOnce = slot0.config.base_class_exp
	slot3 = getProxy(ChapterAutoProxy)
	slot0.timeCostOnce = slot3:GetRecord(ChapterAutoProxy.TYPE.RUSH, slot0.seriesId)
	slot0.remainTime = slot3:GetRemainTime()
	slot0.remasterTicketCost = BossRushChapterRemasterHelper.GetPermanentActivityTicketCost(slot0.activity.actId, slot0.seriesId)
	slot0.storeOil = slot3:GetOil()

	setActive(slot0.uiStoreOilTF, slot0.storeOil > 0)
	setText(slot0.uiStoreOilTF:Find("Text"), i18n("auto_battle_oil_store_tip", slot0.storeOil))

	slot5 = i18n(slot0.activity:IsPassWithMulti(slot1) and "auto_battle_series_finish_tip" or "auto_battle_series_tip")

	setText(slot0.uiTipText, (pg.activity_series_enemy[slot1].whether_singlefight ~= 1 and "" or slot5 .. "\n") .. i18n("auto_battle_info_tips"))

	slot0.count = slot0.timeCostOnce <= slot0.remainTime and 1 or 0
	slot0.ticketCnt = 0

	slot0:RefreshTickets()
	slot0.leftPageUtil:setDefaultNum(slot0.count)
	slot0:RefreshLeftPageUtil()
	slot0:UpdateLeftContent()
	slot0.rightPageUtil:setDefaultNum(0)
	slot0:RefreshRightPageUtil()
	slot0:UpdateRightContent()

	slot0.awards = slot0_0.GetAwards(slot0.seriesId)

	slot0.awardUIList:align(#slot0.awards)
	slot0:Show()
end

slot0_0.RefreshView = function(slot0)
	slot0:Enter(slot0.seriesId)
end

slot0_0.UpdateRightContent = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot5_1, slot7_1
	slot1 = slot0_1.ticketCnt <= 0
	slot2 = slot0_1.oilCostOnce * slot0_1.ticketCnt
	slot3 = i18n("auto_battle_cost_oil", slot2)
	slot5_1 = getProxy(PlayerProxy):getRawData().oil < slot2 - slot0_1.storeOil

	if slot5_1 then
		slot3 = string.gsub(slot3, "#92fc63", COLOR_RED)
	end

	setText(slot0_1.uiRightCostOilText, slot1 and "" or slot3)

	slot6 = i18n("auto_battle_cost_book", slot0_1.ticketCnt)
	slot7_1 = slot0_1.ownTicketCnt < slot0_1.ticketCnt

	if slot7_1 then
		slot6 = string.gsub(slot6, "#92fc63", COLOR_RED)
	end

	setText(slot0_1.uiRightCostTicketText, slot1 and "" or slot6)
	setActive(slot0_1.awardEmptyTF, slot1)
	setActive(slot0_1.oilCostTF:Find("empty"), slot1)
	setActive(slot0_1.ticketCostTF:Find("empty"), slot1)

	GetOrAddComponent(slot0_1.oilCostTF, typeof(CanvasGroup)).alpha = slot1 and 0.5 or 1
	GetOrAddComponent(slot0_1.ticketCostTF, typeof(CanvasGroup)).alpha = slot1 and 0.5 or 1

	onButton(slot0_1, slot0_1.uiStartBtn, function ()
		if slot0_1.count <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_times_zero"))

			return
		end

		if slot5_1 or slot7_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_not_enough_resource"))

			return
		end

		if getProxy(ChapterProxy).remasterTickets < slot0_1.ticketCnt * slot0_1.remasterTicketCost then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))

			return
		end

		slot0_1:OnStart()
	end, SFX_PANEL)
end

slot0_0.OnStart = function(slot0_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if slot0_1.remasterTicketCost > 0 and slot0_1.ticketCnt > 0 and PlayerPrefs.GetString("remaster_tip") ~= pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d") then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					showStopRemind = true,
					content = i18n("levelScene_activate_remaster_auto", slot0_1.ticketCnt * slot0_1.remasterTicketCost),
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
		end
	}, function ()
		pg.m02:sendNotification(GAME.START_CHAPTER_AUTO, {
			type = ChapterAutoProxy.TYPE.RUSH,
			id = slot0_1.seriesId,
			num = slot0_1.count,
			ticketNum = slot0_1.ticketCnt
		})
	end)
end

slot0_0.UpdateAwardTpl = function(slot0_1, slot1, slot2)
	local slot4_1
	slot4_1 = Drop.Create(slot0_1.awards[slot1 + 1])

	updateDrop(slot2, slot4_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.GetAwards = function(slot0)
	local slot1, slot2, slot3, slot5, slot6
	slot1 = pg.activity_series_enemy[slot0]
	slot2 = Clone(slot1.pass_awards_display)
	slot3 = pg.activity_series_enemy_auto[slot0].drop_display_extra

	if type(slot3) == "table" then
		for slot7, slot8 in ipairs(slot3) do
			table.insert(slot2, {
				slot8[1],
				slot8[2]
			})
		end
	end

	slot5 = getProxy(ActivityProxy):getActivityById(pg.activity_series_enemy_auto[slot0].link_id)

	if slot5 and slot5:IsPassWithMulti(slot0) then
		slot6 = slot1.additional_awards_display

		if type(slot6) == "table" then
			for slot10, slot11 in ipairs(slot6) do
				table.insert(slot2, {
					slot11[1],
					slot11[2],
					slot11[3]
				})
			end
		end
	end

	return slot2
end

return slot0_0
