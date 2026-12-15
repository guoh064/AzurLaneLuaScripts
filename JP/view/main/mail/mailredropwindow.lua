local slot0_0
slot0_0 = class("MailReDropWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MailReDropMsgboxUI"
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.closeBtn = slot0_1._tf:Find("adapt/window_redrop/top/btnBack")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1._window_redrop = slot0_1._tf:Find("adapt/window_redrop")
	slot0_1.titleTips = slot0_1._window_redrop:Find("top/bg/infomation/title")
	slot0_1._itemConfireText = slot0_1._window_redrop:Find("content"):GetComponent("RichText")
	slot0_1._confireLabel = slot0_1._window_redrop:Find("desc/label1")
	slot0_1._confireInput = slot0_1._window_redrop:Find("desc/InputField")
	slot0_1._redroptitleTips = slot0_1._window_redrop:Find("top/bg/infomation/title")
	slot0_1.PlaceholderText = slot0_1._confireInput:Find("Placeholder")
	slot0_1._redropcancelButton = slot0_1._window_redrop:Find("button_container/btn_not")
	slot0_1._redropconfirmButton = slot0_1._window_redrop:Find("button_container/btn_ok")
	slot0_1.item = slot0_1._window_redrop:Find("item")
	slot0_1.items = slot0_1._window_redrop:Find("items")
	slot0_1.itemList = UIItemList.New(slot0_1.items, slot0_1.item)
	slot0_1.imgCache = {}
	slot0_1.dropIdCache = {}

	setText(slot0_1._redropcancelButton:Find("Text"), i18n("mail_box_cancel"))
	setText(slot0_1._redropconfirmButton:Find("Text"), i18n("mail_box_confirm"))
	setText(slot0_1.titleTips, i18n("mail_boxtitle_information"))
	setText(slot0_1.PlaceholderText, i18n("mail_search"))
end

slot0_0.Updatelayout = function(slot0)
	if not slot0.key then
		slot0.key = math.random(100000, 999999)

		setText(slot0._confireLabel, i18n("mail_storeroom_max_2", slot0.key))
	else
		setText(slot0._confireLabel, "")
	end
end

slot0_0.showConformMsgBox = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1.dropList

	slot0_1:refrshContent(slot2_1, slot1_1.content)

	slot0_1.key = nil

	slot0_1:Updatelayout()
	onButton(slot0_1, slot0_1._redropcancelButton, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._redropconfirmButton, function ()
		if slot0_1.key and slot0_1.key ~= tonumber(getInputText(slot0_1._confireInput)) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mail_input_erro"))

			return
		end

		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)
	setActive(slot0_1.item, false)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot6
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:Find("IconTpl")
			slot4 = slot2_1[slot1 + 1]
			slot6 = slot2:Find("name_bg/name")

			updateDrop(slot3, {
				type = slot4.type,
				id = slot4.id,
				count = slot4.count
			})
			setScrollText(slot6, slot4:getName())
		end
	end)
	slot0_1.itemList:align(#slot2_1)
end

slot0_0.refrshContent = function(slot0, slot1, slot2)
	local slot3, slot10, slot13, slot15
	slot3 = 0
	slot4 = ""

	for slot8, slot9 in ipairs(slot1) do
		slot10 = slot9.id
		slot11 = slot9.count

		if not slot0.dropIdCache[slot10] then
			slot0.dropIdCache[slot10] = slot0:GetRestoreNumByTargetId(slot10)
		end

		slot12 = slot0.dropIdCache[slot10][1] or 0
		slot13 = slot0.dropIdCache[slot10][2]

		if slot13 and not slot0.imgCache[slot13] then
			slot14 = Item.getConfigData(slot13).icon
			slot15 = GetSpriteFromAtlas(slot14, "")
			slot0.imgCache[slot13] = slot14

			slot0._itemConfireText:AddSprite(slot14, slot15)
		end

		slot4 = slot0.imgCache[slot13]
		slot3 = slot12 * slot11 + slot3
	end

	slot0._itemConfireText.text = i18n(slot2, string.format("<icon name=%s w=0.7 h=0.7/>%d", slot4, slot3))
end

slot0_0.GetRestoreNumByTargetId = function(slot0, slot1)
	slot3 = pg.drop_data_restore[pg.equip_data_limit[slot1].restore_id]

	return {
		slot3.resource_num,
		slot3.resource_type
	}
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:showConformMsgBox(slot1)
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
	setInputText(slot0._confireInput, "")
end

slot0_0.OnDestroy = function(slot0)
	slot0.imgCache = nil

	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
