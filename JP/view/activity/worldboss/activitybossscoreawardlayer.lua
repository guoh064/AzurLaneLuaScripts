slot0 = class("ActivityBossScoreAwardLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ActivitybonusWindow_nonPt"
end

slot0.init = function(slot0_1)
	slot0_1.closeBtn = slot0_1._tf:Find("window/top/btnBack")
	slot0_1.uiItemList = UIItemList.New(slot0_1._tf:Find("window/panel/list"), slot0_1._tf:Find("window/panel/list/item"))

	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)

	slot0_1.currentTxt = slot0_1._tf:Find("window/pt/Text"):GetComponent(typeof(Text))

	setText(slot0_1._tf:Find("window/top/bg/infomation"), i18n("world_expedition_reward_display"))
	setText(slot0_1._tf:Find("window/pt/title"), i18n("activityboss_sp_window_best_score"))
	setText(slot0_1._tf:Find("window/panel/list/item/target/title"), i18n("activityboss_sp_score_target"))
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	slot0_1:Flush()
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.Flush = function(slot0, slot1)
	slot0.awards = slot0.contextData.awards
	slot0.targets = slot0.contextData.targets
	slot0.score = slot0.contextData.score

	slot0.uiItemList:align(#slot0.awards)

	slot0.currentTxt.text = slot0.score
end

slot0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6_1
	slot3 = slot0_1.awards[slot1 + 1]
	slot4 = slot0_1.targets[slot1 + 1]
	slot5 = slot2:Find("award")
	slot6_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot5, slot6_1)
	onButton(slot0_1, slot5, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot6_1)
	end, SFX_PANEL)
	setActive(slot2:Find("award/mask"), slot4 <= slot0_1.score)
	setText(slot2:Find("target/Text"), slot4)
	setText(slot2:Find("title/Text"), "PHASE  " .. slot1 + 1)
end

slot0.Hide = function(slot0)
	slot0:closeView()
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
