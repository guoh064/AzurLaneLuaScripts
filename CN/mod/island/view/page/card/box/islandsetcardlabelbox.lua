local slot0_0
slot0_0 = class("IslandSetCardLabelBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandSetCardLabelBox"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/title"), i18n("island_card_choose_label", 1, 1))

	slot2 = slot0_1._tf

	setActive(slot2:Find("empty"), false)

	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("frame/close")
	slot1 = slot0_1._tf
	slot0_1.cancelBtn = slot1:Find("cancel")
	slot2 = slot0_1.cancelBtn

	setText(slot2:Find("Text"), i18n("word_cancel"))

	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("confirm")
	slot2 = slot0_1.confirmBtn

	setText(slot2:Find("Text"), i18n("word_ok"))

	slot1 = slot0_1._tf
	slot1 = slot1:Find("scrollrect")
	slot0_1.scrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandOtherCardMediator.GIVE_CARD_LABEL, slot0_1.userId, slot0_1.selectedId)
	end, SFX_PANEL)

	slot0_1.cards = {}
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = IslandCardSetLabelCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.cards[slot2]

	if not slot3_1 then
		slot0_1:OnInitItem(slot2)

		slot3_1 = slot0_1.cards[slot2]
	end

	slot4_1 = slot0_1.ids[slot1 + 1]

	if slot4_1 then
		slot3_1:Update(slot4_1, slot0_1.labelData[slot4_1] and slot0_1.labelData[slot4_1].num or 0, slot0_1.selectedId)
	end

	onButton(slot0_1, slot3_1._go, function ()
		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(nil)
		end

		slot0_1.selectedId = slot4_1

		slot3_1:UpdateSelected(slot0_1.selectedId)
	end, SFX_PANEL)

	if slot0_1.triggerFirstCard and slot1 == 0 then
		slot0_1.triggerFirstCard = nil

		triggerButton(slot3_1._go)
	end
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.userId = slot1
	slot0.ids = pg.island_card_label.all
	slot0.labelData = slot2
	slot0.triggerFirstCard = true

	slot0.scrollRect:SetTotalCount(#slot0.ids, -1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
