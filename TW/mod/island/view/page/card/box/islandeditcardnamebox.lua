local slot0_0
slot0_0 = class("IslandEditCardNameBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandEditCardNameBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.input = slot0._tf:Find("frame/name/InputField")
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.content = slot0._tf:Find("frame/Text")

	setText(slot0._tf:Find("frame/title"), i18n("island_rename_title"))
	setText(slot0._tf:Find("frame/confirm/Text"), i18n("word_ok"))
	setText(slot0._tf:Find("frame/name/InputField/Placeholder"), i18n("island_rename_input_tip"))

	slot0.animator = slot0._tf:GetComponent(typeof(Animation))
	slot0.aniDft = slot0._tf:GetComponent(typeof(DftAniEvent))
	slot0.isPlayingAnimation = false
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandSelfCardMediator.SET_CARD_NAME, getInputText(slot0_1.input), 1)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.isPlayingAnimation = false
	slot0.callback = slot1

	slot0:UpdateContent()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0.animator:Play("anim_IslandEditNameUI_In")
end

slot0_0.Hide = function(slot0_1)
	if slot0_1.isPlayingAnimation then
		return
	end

	slot0_1.isPlayingAnimation = true

	slot0_1:PlayExitAniamtion(function ()
		slot0_1.isPlayingAnimation = false

		slot0_1.aniDft:SetEndEvent(nil)
		slot0_0.super.Hide(slot0_1)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
	end)
end

slot0_0.PlayExitAniamtion = function(slot0, slot1_1)
	slot0.aniDft:SetEndEvent(function ()
		if slot1_1 then
			slot1_1()
		end
	end)
	slot0.animator:Play("anim_IslandEditNameUI_Out")
end

slot0_0.UpdateContent = function(slot0)
	setInputText(slot0.input, "")
	setText(slot0.content, i18n("island_rename_consutme_tip"))
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0.aniDft:SetEndEvent(nil)
end

return slot0_0
