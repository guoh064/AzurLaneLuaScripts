local slot0_0
slot0_0 = class("BackYardSettlementLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BackYardStatisticsUI"
end

slot0_0.setShipVOs = function(slot0, slot1, slot2)
	slot0.oldShipVOs = slot1
	slot0.newShipVOs = slot2
end

slot0_0.setDormVO = function(slot0, slot1)
	slot0.dormVO = slot1
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.painting = slot0._tf:Find("painting")
	slot0.confirmBtn = slot0._tf:Find("painting/confirm_btn")
	slot0.timeTF = slot0._tf:Find("ship_word/text_contain1")
	slot0.expTF = slot0._tf:Find("ship_word/text_contain2")
	slot0.emptyTF = slot0._tf:Find("ship_word/Text")
	slot0.uilist = UIItemList.New(slot0.frame:Find("container"), slot0.frame:Find("container/ship_tpl"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)

	slot0_1.cards = {}

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1.cards[slot1] = BackYardSettlementCard.New(slot2)
		end
	end)

	slot1, slot2 = slot0_1:UpdateShips()

	slot0_1:InitPainting(slot1, slot2)
end

slot0_0.InitPainting = function(slot0, slot1, slot2)
	local slot5, slot6, slot7, slot8, slot9
	slot0._loader:GetPaintingPrefab({
		slot0.painting,
		slot1:getPainting(),
		"jiesuan"
	}, true, nil)
	setActive(slot0.timeTF, slot0.dormVO.food ~= 0)
	setActive(slot0.expTF, slot0.dormVO.food ~= 0)
	setActive(slot0.emptyTF, slot0.dormVO.food == 0)

	if slot0.dormVO.food == 0 then
		setText(slot0.emptyTF, i18n("backyard_backyardGranaryLayer_noFood"))
	else
		slot5 = string.split(i18n("backyard_addExp_Info", pg.TimeMgr.GetInstance():DescCDTime(pg.TimeMgr.GetInstance():GetServerTime() - (slot0.contextData.time or 0)), slot0.contextData.food or 0, slot2), "||")

		assert(#slot5 > 0, "gametip ==> backyard_addExp_Info 必须用||分开")

		slot6 = slot0._tf:Find("ship_word/text_contain1")
		slot7 = 0

		while slot7 < slot6.childCount do
			setText(slot6:GetChild(slot7), slot5[slot7 + 1])

			slot7 = slot7 + 1
		end

		slot8 = slot0._tf:Find("ship_word/text_contain2")
		slot9 = 0

		while slot9 < slot8.childCount do
			setText(slot8:GetChild(slot9), slot5[slot7 + 1])

			slot7 = slot7 + 1
			slot9 = slot9 + 1
		end
	end
end

slot0_0.UpdateShips = function(slot0_1)
	local slot2, slot4, slot1_1, slot3_1
	slot1_1 = {}
	slot2 = 0

	for slot6, slot7 in pairs(slot0_1.newShipVOs) do
		local slot8_1, slot9_1
		table.insert(slot1_1, slot6)

		slot8_1 = slot0_1.oldShipVOs[slot6]
		slot9_1 = slot8_1.level

		if slot9_1 ~= slot8_1:getMaxLevel() then
			slot2 = slot2 + 1
		end
	end

	slot0_1.uilist:align(#slot1_1)

	slot3_1 = slot0_1.contextData.exp
	slot3_1 = slot3_1 or 0
	slot4 = {}

	for slot8_1, slot9_1 in pairs(slot0_1.cards) do
		table.insert(slot4, function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot1 = slot1_1[slot8_1 + 1]

			slot9_1:Update(slot3_1, slot0_1.oldShipVOs[slot1], slot0_1.newShipVOs[slot1])
			onNextTick(slot0)
		end)
	end

	seriesAsync(slot4)

	return slot0_1.newShipVOs[slot1_1[1]], slot2 * slot3_1
end

slot0_0.willExit = function(slot0)
	slot4 = pg.UIMgr.GetInstance().UIMain

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot4)

	for slot4, slot5 in ipairs(slot0.cards) do
		slot5:Dispose()
	end
end

return slot0_0
