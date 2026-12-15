slot0 = class("BuildingUpgradeLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "BuildingUpgradePanel"
end

slot0.init = function(slot0)
	slot0.btnUpgrade = slot0._tf:Find("window/frame/upgrade_btn")

	setText(slot0._tf:Find("window/frame/costback/label"), i18n("word_consume"))
	setText(slot0._tf:Find("window/frame/upgrade_btn/Image"), i18n("msgbox_text_upgrade"))

	slot0.loader = AutoLoader.New()
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0.didEnter = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1._tf:Find("window/top/btnBack"), function ()
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1._tf:Find("mengban"), function ()
		slot0_1:closeView()
	end)
	slot0_1:Set(slot0_1.activity)
end

slot0.Set = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6, slot8, slot10, slot11, slot12, slot7_1, slot9_1
	slot2_1 = slot2_1 or slot0_1.contextData.buildingID
	slot3 = pg.activity_event_building[slot2_1]

	assert(slot3, "Can't Find activity_event_building Config ID: " .. slot2_1)

	slot0_1.contextData.buildingID = slot2_1
	slot5 = slot1.data1KeyValueList[2][slot2_1]
	slot5 = slot5 or 1
	slot6 = slot3.material[slot5]
	slot7_1 = #slot3.buff <= slot5
	slot8 = 0
	slot9_1 = false

	if not slot7_1 then
		slot9_1 = slot7_1 or slot6[1][3] <= (slot1.data1KeyValueList[1][slot6[1][2]] or 0)
	end

	setText(slot0_1._tf:Find("window/top/name"), slot3.name)
	setText(slot0_1._tf:Find("window/top/name/lv"), "Lv." .. slot5)
	setScrollText(slot0_1._tf:Find("window/frame/describe/text"), slot3.desc)
	setText(slot0_1._tf:Find("window/frame/content/title/lv/current"), "Lv." .. slot5)
	setActive(slot0_1._tf:Find("window/frame/content/title/lv/next"), not slot7_1)

	if not slot7_1 then
		setText(slot0_1._tf:Find("window/frame/content/title/lv/next"), "Lv." .. slot5 + 1)
	end

	slot10 = slot3.buff[slot5]
	slot11 = pg.benefit_buff_template[slot10]

	assert(slot11, "Can't Find benefit_buff_template Config ID: " .. slot10)
	setText(slot0_1._tf:Find("window/frame/content/preview/current"), slot11.desc)
	setActive(slot0_1._tf:Find("window/frame/content/preview/arrow"), not slot7_1)
	setActive(slot0_1._tf:Find("window/frame/content/preview/next"), not slot7_1)

	if not slot7_1 then
		slot12 = slot3.buff[slot5 + 1]
		slot11 = pg.benefit_buff_template[slot12]

		assert(slot11, "Can't Find benefit_buff_template Config ID: " .. slot12)
		setText(slot0_1._tf:Find("window/frame/content/preview/next"), slot11.desc)
		slot0_1.loader:GetSprite(Item.getConfigData(slot8).icon, "", slot0_1._tf:Find("window/frame/costback/icon"))
	end

	setText(slot0_1._tf:Find("window/frame/costback/cost"), not slot7_1 and slot3.material[slot5][1][3] or 0)
	onButton(slot0_1, slot0_1.btnUpgrade, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("building_upgrade_tip"),
			onYes = function ()
				if slot7_1 then
					return
				elseif slot9_1 then
					slot0_1:emit(BuildingUpgradeMediator.ACTIVITY_OPERATION, {
						cmd = 1,
						activity_id = slot0_1.activity.id,
						arg1 = slot2_1
					})
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("building_tip"))
				end
			end
		})
	end)
	setGray(slot0_1.btnUpgrade, slot7_1)
	setButtonEnabled(slot0_1.btnUpgrade, not slot7_1)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
