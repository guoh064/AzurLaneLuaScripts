local slot0, slot1_0
slot0 = class("CardPuzzleCardDetailLayer", BaseUI)

slot0.getUIName = function(slot0)
	return "CardTowerCardDetailUI"
end

slot0.init = function(slot0)
	slot0.cardView = CardPuzzleCardView.New(slot0._tf:Find("CardTowerCard"))
	slot0.keywordList = slot0._tf:Find("KeywordList")
end

slot1_0 = {
	168,
	220
}

slot0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1.cardView:SetData(slot0_1.contextData.cardData)
	slot0_1.cardView:UpdateView()
	setAnchoredPosition(slot0_1.keywordList, {
		x = slot1_0[showPreview and 2 or 1]
	})

	slot1_1 = _.filter(slot0_1.contextData.cardData:GetKeywords(), function (slot0)
		return slot0.affix_type == CardPuzzleCardView.AFFIX_TYPE.SCHOOL or slot0.affix_type == CardPuzzleCardView.AFFIX_TYPE.AFFIX and slot0.show == 0
	end)

	UIItemList.StaticAlign(slot0_1.keywordList, slot0_1.keywordList:GetChild(0), #slot1_1, function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1_1[slot1 + 1]
		slot4 = slot2

		setText(slot4:Find("Title"), slot3.name)
		setText(slot4:Find("Text"), slot3.discript)
		setText(slot4:Find("Title/EN"), slot3.name_EN)
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
