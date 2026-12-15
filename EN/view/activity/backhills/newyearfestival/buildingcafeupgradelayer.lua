local slot0, slot1_0
slot0 = class("BuildingCafeUpgradeLayer", import(".BuildingUpgradeLayer"))
slot1_0 = {
	17,
	18
}

slot0.Set = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6, slot7, slot13, slot16, slot17, slot18, slot9_1, slot10_1, slot12_1, slot14_1, slot15_1
	slot2_1 = slot2_1 or slot0_1.contextData.buildingID
	slot3 = pg.activity_event_building[slot2_1]

	assert(slot3, "Can't Find activity_event_building Config ID: " .. slot2_1)

	slot0_1.contextData.buildingID = slot2_1
	slot5 = slot1.data1KeyValueList[2][slot2_1]
	slot5 = slot5 or 1
	slot6 = slot3.material[slot5]

	assert(#slot6 == 1)

	slot7 = slot6[1][2]
	slot9_1 = #slot3.buff <= slot5
	slot10_1 = slot9_1 or slot6[1][3] <= (slot1.data1KeyValueList[1][slot7] or 0)
	slot12_1 = slot1_0[3 - table.indexof(slot1_0, slot2_1)]
	slot13 = slot1.data1KeyValueList[2][slot12_1]
	slot13 = slot13 or 1
	slot14_1 = slot5 <= slot13
	slot15_1 = slot5 + slot13

	setText(slot0_1._tf:Find("window/top/name"), slot3.name)
	setText(slot0_1._tf:Find("window/top/name/lv"), "Lv." .. slot5)
	setScrollText(slot0_1._tf:Find("window/frame/describe/text"), slot3.desc)
	setText(slot0_1._tf:Find("window/frame/content/title/lv/current"), "Lv." .. slot5)
	setActive(slot0_1._tf:Find("window/frame/content/title/lv/next"), not slot9_1)

	if not slot9_1 then
		setText(slot0_1._tf:Find("window/frame/content/title/lv/next"), "Lv." .. slot5 + 1)
	end

	slot16 = slot3.buff[slot5]
	slot17 = pg.benefit_buff_template[slot16]

	assert(slot17, "Can't Find benefit_buff_template Config ID: " .. slot16)
	setText(slot0_1._tf:Find("window/frame/content/preview/current"), slot17.desc)
	setActive(slot0_1._tf:Find("window/frame/content/preview/arrow"), not slot9_1)
	setActive(slot0_1._tf:Find("window/frame/content/preview/next"), not slot9_1)

	if not slot9_1 then
		slot18 = slot3.buff[slot5 + 1]
		slot17 = pg.benefit_buff_template[slot18]

		assert(slot17, "Can't Find benefit_buff_template Config ID: " .. slot18)
		setText(slot0_1._tf:Find("window/frame/content/preview/next"), slot17.desc)
	end

	slot0_1._loader:GetImageSprite(Item.getConfigData(slot7).icon, "", slot0_1._tf:Find("window/frame/costback/icon"))
	setText(slot0_1._tf:Find("window/frame/costback/cost"), slot3.material[slot5] or 0)
	onButton(slot0_1, slot0_1.btnUpgrade, function ()
		local slot0
		if not slot14_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backhill_cantupbuilding", pg.activity_event_building[slot12_1].name))

			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("building_upgrade_tip"),
			onYes = function ()
				if slot9_1 then
					return
				elseif slot10_1 then
					slot0_1:emit(BuildingUpgradeMediator.ACTIVITY_OPERATION, {
						cmd = 1,
						activity_id = slot0_1.activity.id,
						arg1 = slot2_1
					})
				elseif slot15_1 < 8 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("backhill_notenoughbuilding"))
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("building_tip"))
				end
			end
		})
	end)
	setGray(slot0_1.btnUpgrade, slot9_1 or not slot14_1)
	setButtonEnabled(slot0_1.btnUpgrade, not slot9_1)
end

return slot0
