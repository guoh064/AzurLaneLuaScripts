local slot0_0
slot0_0 = class("IslandBookAwardListBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandBookAwardListBox"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot1 = slot1:Find("title")
	slot0_1.titleTxt = slot1:GetComponent(typeof(Text))
	slot0_1.titleTxt.text = i18n("island_book_award_title")
	slot1 = slot0_1._tf
	slot0_1.closeBtn = slot1:Find("close")
	slot2 = slot0_1._tf

	setActive(slot2:Find("tpl"), false)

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
end

slot0_0.OnInitItem = function(slot0, slot1)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot6_1
	slot3 = slot0_1.ids[slot1 + 1]
	slot4 = slot2.transform
	slot5 = pg.island_collection_reward[slot3]
	slot6_1 = Drop.Create(slot5.award_display)

	updateCustomDrop(slot4:Find("drop"), slot6_1, {
		style = "island"
	})
	onButton(slot0_1, slot4, function ()
		slot0_1.contextData:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot6_1
		})
	end)
	setText(slot4:Find("level"), string.format("%02d", slot5.level))
	setText(slot4:Find("desc"), slot5.describe)

	slot7 = table.contains(slot0_1.gotIds, slot3)

	setActive(slot4:Find("drop/got"), slot7)
	setGray(slot4, not slot7, true)
end

slot0_0.Show = function(slot0)
	local slot1
	slot0_0.super.Show(slot0)

	slot1 = getProxy(IslandProxy):GetIsland():GetBookAgency()
	slot0.ids = slot1:GetPointAwardIds(slot0.contextData.type)
	slot0.gotIds = slot1:GetPointAwardGotIds(slot0.contextData.type)

	slot0.scrollRect:SetTotalCount(#slot0.ids, -1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
	ClearLScrollrect(slot0.scrollRect)
end

return slot0_0
