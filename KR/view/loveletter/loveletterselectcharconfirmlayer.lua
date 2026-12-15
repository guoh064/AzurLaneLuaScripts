slot0 = class("LoveLetterSelectCharConfirmLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "LoveLetterGroupSelectUI"
end

slot0.optionsPath = {}

slot0.init = function(slot0_1)
	setText(slot0_1.btnCancel:Find("cancel"), i18n("text_cancel"))
	setText(slot0_1.btnConfirm:Find("confirm"), i18n("text_confirm"))
	onButton(slot0_1, slot0_1.btnCancel, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:emit(LoveLetterSelectCharConfirmMediator.SELECT_CHAR, slot0_1.ll.groupId)
	end, SFX_CONFIRM)
	slot0_1:BlurPanel(slot0_1._tf)
end

slot0.SetLoveLetter = function(slot0, slot1)
	slot0.ll = getProxy(LoveLetterProxy):GetGroupData(slot1)
end

slot0.SetActivity = function(slot0, slot1)
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot1)

	if slot0.contextData.isRepair then
		setText(slot0.textHelp, i18n("loveletter2018_ui_3"))
	else
		slot2, slot3 = slot0.activity:GetChangeCount()

		setText(slot0.textHelp, i18n("loveactivity_ui_12", slot3 - slot2, slot3))
	end
end

slot0.didEnter = function(slot0)
	slot0:UpdateDisplay()
end

slot0.UpdateDisplay = function(slot0)
	slot0:UpdatePainting()

	if slot0.contextData.isRepair then
		setText(slot0.textInfo, i18n("loveletter2018_ui_2", slot0.ll:GetName()))
	else
		setText(slot0.textInfo, i18n("loveactivity_ui_11", setColorStr(slot0.ll:GetName(), "#f3709e")))
	end
end

slot0.UpdatePainting = function(slot0)
	local slot1
	slot1 = slot0.ll:GetPainting()

	if slot0.paint == slot1 then
		return
	end

	if slot0.paint then
		retPaintingPrefab(slot0.rtPainting, slot0.paint)

		slot0.paint = nil
	end

	slot0.paint = slot1

	setPaintingPrefabAsync(slot0.rtPainting, slot0.paint, "biandui")
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.paint then
		retPaintingPrefab(slot0.rtPainting, slot0.paint)

		slot0.paint = nil
	end
end

return slot0
