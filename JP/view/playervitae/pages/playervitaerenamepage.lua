local slot0_0
slot0_0 = class("PlayerVitaeRenamePage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "PlayerVitaeRenamePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.content = slot0._tf:Find("frame/border/tip"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("frame/queren")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel")
	slot0.inputField = slot0._tf:Find("frame/name_field")

	setText(slot0._tf:Find("frame/top/title_list/infomation/title"), i18n("change_player_name_title"))
	setText(slot0._tf:Find("frame/border/prompt"), i18n("change_player_name_subtitle"))
	setText(slot0._tf:Find("frame/name_field/Placeholder"), i18n("change_player_name_input_tip"))
	setText(slot0.confirmBtn:Find("Image"), i18n("word_ok"))
	setText(slot0.cancelBtn:Find("Image"), i18n("word_cancel"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(PlayerVitaeMediator.ON_CHANGE_PLAYER_NAME, getInputText(slot0_1.inputField))
		setInputText(slot0_1.inputField, "")
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0_0.super.Show(slot0)

	slot2 = Drop.Create(slot1:getModifyNameComsume())
	slot0.content.text = i18n("player_name_change_windows_tip", slot2:getName(), slot2:getOwnedCount() .. "/" .. slot2.count)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
