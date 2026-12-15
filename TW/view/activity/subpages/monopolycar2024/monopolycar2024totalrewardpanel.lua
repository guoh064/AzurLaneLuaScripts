local slot0_0
slot0_0 = class("MonopolyCar2024TotalRewardPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "TotalRewardPanelForMonopoly"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("Window/Layout/Box/ScrollView/Content/ItemGrid2"), slot0._tf:Find("Window/Layout/Box/ScrollView/Content/ItemGrid2/GridItem"))
	slot0.confirmBtn = slot0._tf:Find("Window/Fixed/ButtonGO")
	slot0.closeBtn = slot0._tf:Find("BG")

	setText(slot0._tf:Find("Window/Fixed/top/bg/obtain/title"), i18n("MonopolyCar2024Game_total_award_title"))
	setText(slot0._tf:Find("Window/Fixed/ButtonGO/pic"), i18n("text_confirm"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1_1)
	slot0_0.super.Show(slot0_1)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parentTF)
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	updateDrop(slot1:Find("Icon"), slot2)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
