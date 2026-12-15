local slot0_0
slot0_0 = class("IslandShowCardLabelBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandShowCardLabelBox"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/title"), i18n("island_card_label_list"))

	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("frame/close")
	slot1 = slot0_1._tf
	slot0_1.emptyTF = slot1:Find("empty")

	setText(slot0_1.emptyTF, i18n("island_card_no_label_tip"))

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

	slot0_1.cards = {}
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = IslandCardShowLabelCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.labelList[slot1 + 1]

	if slot4 then
		slot3:Update(slot4.id, slot4.num)
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.labelList = slot1

	slot0.scrollRect:SetTotalCount(#slot0.labelList, -1)
	setActive(slot0.emptyTF, #slot0.labelList == 0)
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
