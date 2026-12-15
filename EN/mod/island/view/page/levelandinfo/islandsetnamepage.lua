local slot0_0
slot0_0 = class("IslandSetNamePage", import(".IslandEditNamePage"))

slot0_0.getUIName = function(slot0)
	return "IslandNewNameUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)
	setText(slot0._tf:Find("frame/title"), i18n("island_rename_subtitle"))
	setActive(slot0.closeBtn, false)
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandMediator.SET_NAME, getInputText(slot0_1.input), 2)
	end, SFX_PANEL)
end

slot0_0.UpdateContent = function(slot0)
	setText(slot0.content, "")
end

return slot0_0
