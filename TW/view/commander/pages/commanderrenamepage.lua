slot0 = class("CommanderRenamePage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "CommandeRenameUI"
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("frame/close_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("frame/cancel_btn"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.input = findTF(slot0_1._tf, "frame/bg/content/input")
	slot0_1.confirmBtn = slot0_1._tf:Find("frame/confirm_btn")

	setText(slot0_1._tf:Find("frame/bg/content/label"), i18n("commander_rename_tip"))
end

slot0.Show = function(slot0_1, slot1_1)
	slot0_1.isShowMsgBox = true

	setActive(slot0_1._tf, true)
	slot0_1._tf:SetAsLastSibling()
	setInputText(slot0_1.input, "")
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.input)

		if not slot0 or slot0 == "" then
			return
		end

		slot0_1:emit(CommanderCatMediator.RENAME, slot1_1.id, slot0)
		slot0_1:Hide()
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.Hide = function(slot0)
	slot0.isShowMsgBox = nil

	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.OnDestroy = function(slot0)
	if slot0.isShowMsgBox then
		slot0:Hide()
	end
end

return slot0
