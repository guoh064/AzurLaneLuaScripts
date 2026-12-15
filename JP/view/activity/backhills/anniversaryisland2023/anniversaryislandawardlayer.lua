local slot0_0
slot0_0 = class("AnniversaryIslandAwardLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "AnniversaryIslandAwardUI"
end

slot0_0.init = function(slot0)
	slot0.window = slot0._tf:Find("Window")

	setText(slot0.window:Find("Text"), i18n("expedition_award_tip"))

	slot0.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1.window:Find("Receive"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onBackPressed()
	end)

	slot0_1.awards = _.select(slot0_1.contextData.items or {}, function (slot0)
		return slot0.type ~= DROP_TYPE_ICON_FRAME and slot0.type ~= DROP_TYPE_CHAT_FRAME and slot0.type ~= DROP_TYPE_LIVINGAREA_COVER
	end)
	slot1_1 = UIItemList

	slot1_1.StaticAlign(slot0_1.window:Find("Materials"), slot0_1.window:Find("Materials"):GetChild(0), #slot0_1.awards, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= slot1_1.EventUpdate then
			return
		end

		slot3_2 = slot0_1.awards[slot1 + 1]

		AnniversaryIslandComposite2023Scene.UpdateActivityDrop(slot0_1, slot2:Find("Icon"), slot3_2)
		onButton(slot0_1, slot2:Find("Icon"), function ()
			slot0_1:emit(slot0_0.ON_DROP, slot3_2)
		end)
		setText(slot2:Find("Text"), slot3_2.count)
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
