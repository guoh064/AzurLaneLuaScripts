local slot0_0
slot0_0 = class("ChapterAutoAddTimePanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ChapterAutoAddTimePanel"
end

slot0_0.OnLoaded = function(slot0)
	setText(slot0.uiTitleText, i18n("auto_battle_time_add_headline"))
	setText(slot0.uiTitleEnText, i18n("auto_battle_time_add_headline_en"))
	setText(slot0.uiSureBtn:Find("Text"), i18n("auto_battle_time_add_confirm"))
	setText(slot0.uiCancelBtn:Find("Text"), i18n("auto_battle_time_add_cancel"))

	slot0.uiList = UIItemList.New(slot0.uiContent, slot0.uiContent:Find("tpl"))
	slot0.type2Second = {
		[ChapterAutoTicket.TYPE.TIME] = pg.gameset.auto_battle_tickect_to_second_type3.key_value,
		[ChapterAutoTicket.TYPE.MAIN] = pg.gameset.auto_battle_tickect_to_second_type1.key_value
	}
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSureBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.selectedCntByType[ChapterAutoTicket.TYPE.MAIN]
		slot0 = slot0 or 0
		slot1 = slot0_1.selectedCntByType[ChapterAutoTicket.TYPE.TIME]
		slot1 = slot1 or 0

		if slot0 == 0 and slot1 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_time_add_zero_item"))

			return
		end

		pg.m02:sendNotification(GAME.ADD_CHAPTER_AUTO_TIME, {
			type1Num = slot0,
			type3Num = slot1,
			callback = function ()
				slot0_1:UpdateData()
			end
		})
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitTpl(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTpl(slot1, slot2)
		end
	end)
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
	slot0:UpdateData()
end

slot0_0.UpdateData = function(slot0)
	slot1 = getProxy(ChapterAutoProxy)
	slot0.remainTime = slot1:GetRemainTime()
	slot0.allCntByType = {
		[ChapterAutoTicket.TYPE.TIME] = underscore.reduce(slot1:GetTicketListByType(ChapterAutoTicket.TYPE.TIME), 0, function (slot0, slot1)
			return slot0 + slot1:GetCount()
		end),
		[ChapterAutoTicket.TYPE.MAIN] = underscore.reduce(slot1:GetTicketListByType(ChapterAutoTicket.TYPE.MAIN), 0, function (slot0, slot1)
			return slot0 + slot1:GetCount()
		end)
	}
	slot0.showTypes = {
		ChapterAutoTicket.TYPE.MAIN
	}

	if pg.gameset.auto_battle_time_add_item_show_type3.key_value == 1 then
		table.insert(slot0.showTypes, ChapterAutoTicket.TYPE.TIME)
	end

	slot0.selectedCntByType = {}

	for slot7, slot8 in pairs(slot0.showTypes) do
		slot0.selectedCntByType[slot8] = 0
	end

	slot0.uiList:align(#slot0.showTypes)
	slot0:OnSelCntUpdate()
end

slot0_0.OnSelCntUpdate = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.showTypes) do
		slot1 = slot1 + slot0.type2Second[slot6] * slot0.selectedCntByType[slot6]
	end

	slot2 = pg.TimeMgr.GetInstance()
	slot3 = i18n("auto_battle_time_add_info", slot2:DescCDTime(slot0.remainTime), slot2:DescCDTime(slot1))

	if slot0.remainTime < 0 then
		slot3 = string.gsub(slot3, "#ffffff", COLOR_RED)
	end

	setText(slot0.uiTimeText, slot3)
	slot0.uiList:align(#slot0.showTypes)
end

slot0_0.InitTpl = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot3_1
	slot3_1 = slot0_1.showTypes[slot1 + 1]
	slot4 = Drop.New({
		type = DROP_TYPE_VITEM,
		id = ChapterAutoTicket.GET_SHOW_ID[slot3_1],
		count = slot0_1.allCntByType[slot3_1]
	})
	slot6 = slot2:Find("IconTpl")

	updateDrop(slot6, slot4, {
		count = slot0_1.allCntByType[slot3_1]
	})
	setScrollText(slot2:Find("name/Text"), slot4:getName())
	onButton(slot0_1, slot2, function ()
		local slot0
		slot0 = slot0_1.allCntByType[slot3_1]

		if slot0 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_time_add_item_lack"))

			return
		end

		if slot0_1.selectedCntByType[slot3_1] == slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_time_add_item_lack"))

			return
		end

		slot0_1.selectedCntByType[slot3_1] = slot0_1.selectedCntByType[slot3_1] + 1

		slot0_1:OnSelCntUpdate()
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("cnt/reduce"), function ()
		if slot0_1.selectedCntByType[slot3_1] == 0 then
			return
		end

		slot0_1.selectedCntByType[slot3_1] = slot0_1.selectedCntByType[slot3_1] - 1

		slot0_1:OnSelCntUpdate()
	end, SFX_PANEL)
end

slot0_0.UpdateTpl = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot0.showTypes[slot1 + 1]
	slot4 = slot0.selectedCntByType[slot3]

	setActive(slot2:Find("select"), slot4 > 0)
	setActive(slot2:Find("cnt"), slot4 > 0)
	setText(slot2:Find("cnt/Text"), slot4)
	setText(slot2:Find("IconTpl/icon_bg/count"), slot0.allCntByType[slot3])
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
