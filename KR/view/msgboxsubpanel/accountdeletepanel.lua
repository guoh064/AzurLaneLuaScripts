slot0 = class("AccountDeletePanel", import(".MsgboxSubPanel"))
slot0.ConfigData = {}

slot0.getUIName = function(slot0)
	return "AccountDeleteBox"
end

slot0.UpdateView = function(slot0_1, slot1)
	local slot4, slot2_1
	slot2_1 = slot1.onYes

	print("onYesFunc", tostring(slot2_1))

	if slot2_1 then
		slot1.onYes = function()
			slot2_1(getInputText(slot0_1.inputField))
		end
	end

	slot0_1:PreRefresh(slot1)

	rtf(slot0_1.viewParent._window).sizeDelta = Vector2.New(1000, 638)
	slot0_1.inputField = slot0_1._tf:Find("InputField")
	slot4 = slot0_1._tf:Find("InputField/Placeholder")

	setText(slot0_1._tf:Find("Title"), i18n("box_account_del_input", i18n("box_account_del_target")))
	setText(slot4, i18n("box_account_del_click"))
	slot0_1:PostRefresh(slot1)
end

return slot0
