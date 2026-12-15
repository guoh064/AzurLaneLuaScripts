local slot0_0
slot0_0 = class("ConfirmEquipmentDeletePanel", import(".MsgboxSubPanel"))

slot0_0.getUIName = function(slot0)
	return "EquipDeleteConfirmBox"
end

slot0_0.UpdateView = function(slot0, slot1)
	slot1.hideYes = true

	slot0_0.super.UpdateView(slot0, slot1)
end

slot0_0.OnRefresh = function(slot0_1, slot1_1)
	local slot3, slot9, slot2_1, slot4_1
	slot2_1 = slot1_1.data

	slot0_1:SetWindowSize(Vector2(937, 540))

	slot3 = slot0_1._tf:Find("intro")
	slot4_1 = slot0_1._tf:Find("InputField")

	setText(slot4_1:Find("Placeholder"), i18n("box_equipment_del_click"))
	setText(slot3, SwitchSpecialChar(i18n("destory_important_equipment_tip", slot2_1.name)))

	slot9 = {
		noQuit = true,
		text = slot1_1.yesText or slot0_1.viewParent.TEXT_CONFIRM,
		btnType = slot1_1.yesBtnType or slot0_1.viewParent.BUTTON_BLUE,
		onCallback = function ()
			local slot0
			slot0 = getInputText(slot4_1)

			if not slot0 or slot0 == "" then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_should_input"))

				return
			end

			if slot0 ~= slot2_1.name then
				pg.TipsMgr.GetInstance():ShowTips(i18n("destory_important_equipment_input_erro"))

				return
			end

			existCall(slot1_1.onYes)
			slot0_1:closeView()
		end,
		sound = slot1_1.yesSound or SFX_CONFIRM,
		alignment = slot1_1.yesSize and TextAnchor.MiddleCenter
	}
	slot0_1.yesBtn = slot0_1.viewParent:createBtn(slot9)

	if slot1_1.yesSize then
		slot0_1.yesBtn.sizeDelta = slot1_1.yesSize
	end

	setGray(slot0_1.yesBtn, slot1_1.yesGray, true)
end

return slot0_0
