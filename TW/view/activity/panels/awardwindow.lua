local slot0_0
slot0_0 = class("AwardWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ActivitybonusWindow_nonPt"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("window/top/btnBack")
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("window/panel/list"), slot0._tf:Find("window/panel/list/item"))
	slot0.currentTitle = slot0._tf:Find("window/pt/title"):GetComponent(typeof(Text))
	slot0.currentTxt = slot0._tf:Find("window/pt/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("window/top/bg/infomation"), i18n("world_expedition_reward_display"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.uiItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5_1
	slot3 = slot0_1.awards[slot1 + 1]
	slot4 = slot2:Find("award")
	slot5_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot4, slot5_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)
	setActive(slot2:Find("award/mask"), slot1 + 1 <= slot0_1.finishIndex)
	setText(slot2:Find("target/title"), slot0_1.targetTitle)
	setText(slot2:Find("target/Text"), slot1 + 1)
	setText(slot2:Find("title/Text"), "PHASE  " .. slot1 + 1)
	slot0_1:ShowIndex(slot1 + 1, slot2)
end

slot0_0.Flush = function(slot0, slot1, slot2, slot3, slot4)
	slot0.awards = slot1
	slot0.finishIndex = slot2
	slot0.targetTitle = slot3[2]
	slot0.currentTitle.text = slot3[1]
	slot0.currentTxt.text = slot2
	slot0.showIndex = slot4

	slot0.uiItemList:align(#slot0.awards)
	slot0:Show()
end

slot0_0.ShowIndex = function(slot0, slot1, slot2)
	if slot0.showIndex ~= nil then
		setText(slot2:Find("target/Text"), slot0.showIndex.targetList[slot1])

		slot0.currentTxt.text = slot0.showIndex.nowGet
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
