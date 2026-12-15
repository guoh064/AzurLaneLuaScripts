local slot0_0
slot0_0 = class("IslandEditCardWordBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandEditCardWordBox"
end

slot0_0.OnLoaded = function(slot0)
	setText(slot0._tf:Find("frame/title"), i18n("island_card_word_title"))

	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.cancelBtn = slot0._tf:Find("cancel")

	setText(slot0.cancelBtn:Find("Text"), i18n("word_cancel"))

	slot0.confirmBtn = slot0._tf:Find("confirm")

	setText(slot0.confirmBtn:Find("Text"), i18n("word_ok"))

	slot0.input = slot0._tf:Find("InputField")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandSelfCardMediator.SET_CARD_WORD, getInputText(slot0_1.input))
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	setInputText(slot0.input, "")
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
