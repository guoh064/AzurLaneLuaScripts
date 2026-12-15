local slot0_0
slot0_0 = class("IslandAwardDisplayWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandAwardDisplayUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.frameTr = slot1:Find("frame")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame/Board/Top/text/text")
	slot0_1.title = slot1:GetComponent("Text")
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.uiitemList = UIItemList.New(slot2:Find("frame/Board/Content/award/content"), slot3:Find("frame/Board/Content/award/content/tpl"))
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/tip"), i18n("island_click_close"))

	slot1 = slot0_1.frameTr
	slot0_1.animator = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1.frameTr
	slot0_1.aniDft = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame/Board/Content/award_scroll/content")
	slot0_1.scrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.title.text = setColorStr(slot1.title or "", slot1.titleColor or "#393a3c")

	slot0:UpdateAwards(slot1.awards)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	slot3 = slot2.transform
	slot4 = slot0.awards[slot1 + 1]

	updateCustomDrop(slot3, slot4, {
		style = "island"
	})
	setText(findTF(slot3, "icon_bg/count_bg/count"), "x" .. slot4.count)
end

slot0_0.UpdateAwards = function(slot0, slot1_1)
	local slot2
	slot2 = #slot1_1 > 10
	slot0.awards = slot1_1

	setActive(slot0._tf:Find("frame/Board/Content/award_scroll"), slot2)
	setActive(slot0._tf:Find("frame/Board/Content/award"), not slot2)

	if slot2 then
		slot0.scrollRect:SetTotalCount(#slot0.awards, -1)
	else
		slot0.uiitemList:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot1_1[slot1 + 1]

				updateCustomDrop(slot2, slot3, {
					style = "island"
				})
				setText(findTF(slot2, "icon_bg/count_bg/count"), "x" .. slot3.count)
			end
		end)
		slot0.uiitemList:align(#slot1_1)
	end
end

slot0_0.PlayExitAniamtion = function(slot0_1, slot1_1)
	slot0_1.aniDft:SetEndEvent(function ()
		slot0_1.aniDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.animator:Play("anim_Island_commonget_single_out")
end

slot0_0.OnDestroy = function(slot0)
	slot0.aniDft:SetEndEvent(nil)
	ClearLScrollrect(slot0.scrollRect)
end

return slot0_0
