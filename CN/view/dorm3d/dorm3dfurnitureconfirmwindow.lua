slot0 = class("Dorm3dFurnitureConfirmWindow", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dFurnitureConfirmWindow"
end

slot0.init = function(slot0)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("Window/Confirm"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onYes)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Window/Cancel"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onNo)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Mask"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onClose)
	end)
	onButton(slot0_1, slot0_1._tf:Find("Window/Close"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onClose)
	end, SFX_CANCEL)
	setText(slot0_1._tf:Find("Window/Title"), slot0_1.contextData.title)
	setText(slot0_1._tf:Find("Window/Content"), slot0_1.contextData.content)
	setText(slot0_1._tf:Find("Window/Confirm/Text"), i18n("msgbox_text_confirm"))
	setText(slot0_1._tf:Find("Window/Cancel/Text"), i18n("msgbox_text_cancel"))
end

slot0.willExit = function(slot0)
end

return slot0
