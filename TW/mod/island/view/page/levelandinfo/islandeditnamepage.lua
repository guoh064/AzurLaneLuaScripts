local slot0_0
slot0_0 = class("IslandEditNamePage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandEditNameui"
end

slot0_0.OnLoaded = function(slot0)
	slot0.input = slot0._tf:Find("frame/name/InputField")
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm")
	slot0.content = slot0._tf:Find("frame/Text")

	setText(slot0._tf:Find("frame/title"), i18n("island_rename_title"))
	setText(slot0._tf:Find("frame/confirm/Text"), i18n("word_ok"))
	setText(slot0._tf:Find("frame/name/InputField/Placeholder"), i18n("island_rename_input_tip"))
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SET_NAME_DONE, slot0.OnModifyName)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SET_NAME_DONE, slot0.OnModifyName)
end

slot0_0.OnModifyName = function(slot0)
	slot0:Hide()

	if slot0.callback then
		slot0.callback()
	end
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandMediator.SET_NAME, getInputText(slot0_1.input), 1)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.callback = slot1

	slot0:UpdateContent()
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0_0.Hide = function(slot0_1)
	slot0_1:PlayExitAniamtion(function ()
		slot0_0.super.Hide(slot0_1)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
	end)
end

slot0_0.PlayExitAniamtion = function(slot0, slot1)
	slot0.isPlayingAnimation = true

	if slot1 then
		slot1()
	end
end

slot0_0.UpdateContent = function(slot0)
	setInputText(slot0.input, "")
	setText(slot0.content, i18n("island_rename_consutme_tip"))
end

slot0_0.OnDestroy = function(slot0)
	slot0.callback = nil
end

return slot0_0
