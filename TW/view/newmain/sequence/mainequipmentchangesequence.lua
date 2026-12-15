slot0 = class("MainEquipmentChangeSequence")

slot0.Execute = function(slot0, slot1_1)
	local slot2, slot5, slot6, slot3_1
	slot2 = {
		tip_new = "equipment_info_change_text_after",
		isOpen = false,
		title = "equipment_info_change_tip",
		icon_new = "equips/50860",
		icon_old = "equips/50860",
		name_new = "equipment_info_change_name_b",
		tip_old = "equipment_info_change_text_before",
		equipID = 908601,
		name_old = "equipment_info_change_name_a"
	}

	if not slot2.isOpen then
		slot1_1()

		return
	end

	slot3_1 = slot2.equipID

	if PlayerPrefs.GetInt("ItemIconChange_" .. slot3_1, 0) == 0 then
		slot5 = function()
			slot1_1()
			PlayerPrefs.SetInt("ItemIconChange_" .. slot3_1, 1)
		end

		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			modal = true,
			hideClose = true,
			hideNo = true,
			type = MSGBOX_TYPE_JUST_FOR_SHOW,
			title = pg.MsgboxMgr.TITLE_INFORMATION,
			configData = slot2,
			onClose = slot5,
			onYes = slot5
		})
	else
		slot1_1()
	end
end

return slot0
