local slot0_0
slot0_0 = class("EquipmentSkinInfoUIForShopWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "EquipmentSkinInfoUIForShop"
end

slot0_0.OnLoaded = function(slot0)
	slot0.displayPanel = slot0._tf:Find("display")
	slot0.displayActions = slot0.displayPanel:Find("actions")
	slot0.displayNameTxt = slot0.displayPanel:Find("info/display_panel/name_container/name"):GetComponent(typeof(Text))
	slot0.displayDescTxt = slot0.displayPanel:Find("info/display_panel/desc"):GetComponent(typeof(Text))
	slot0.playBtn = slot0.displayPanel:Find("info/play_btn")
	slot0.confirmBtn = slot0._tf:Find("display/actions/confirm")

	setText(slot0._tf:Find("display/top/bg/infomation/title"), i18n("words_information"))
	setText(slot0._tf:Find("display/actions/cancel/upgrade"), i18n("msgbox_text_cancel"))
	setText(slot0._tf:Find("display/actions/confirm/change"), i18n("shop_word_exchange"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SOUND_BACK)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("display/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("display/actions/cancel"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:UpdateSkinView(slot1)

	slot0.showing = true
end

slot0_0.Open = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot1_1:getConfig("commodity_id")
	slot3_1 = slot3_1 or slot1_1:getConfig("effect_args")[1]

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		slot0 = pg.equip_skin_template[slot3_1].name

		if slot2_1 then
			slot2_1(slot1_1, 1, slot0)
		end

		slot0_1:Hide()
	end, SFX_CANCEL)
	slot0_1:Show(slot3_1)
end

slot0_0.UpdateSkinView = function(slot0_1, slot1_1)
	local slot2, slot3, slot6
	slot2 = slot0_1.displayPanel
	slot3 = pg.equip_skin_template[slot1_1]

	assert(slot3, "miss config equip_skin_template >> " .. slot1_1)

	slot0_1.displayNameTxt.text = slot3.name
	slot0_1.displayDescTxt.text = slot3.desc

	setScrollText(slot2:Find("info/display_panel/equip_type/mask/Text"), table.concat(_.map(slot3.equip_type, function (slot0)
		return EquipType.Type2Name2(slot0)
	end), ","))
	onButton(slot0_1, slot0_1.playBtn, function ()
		slot0_1:emit(NewShopMainMediator.ON_ESKIN_PREVIEW, slot1_1)
	end, SFX_PANEL)

	slot6 = slot2:Find("info/equip")

	updateDrop(slot6, {
		type = DROP_TYPE_EQUIPMENT_SKIN,
		id = slot1_1
	})
end

slot0_0.Hide = function(slot0)
	if slot0.showing then
		slot0_0.super.Hide(slot0)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

		slot0.showing = false
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
