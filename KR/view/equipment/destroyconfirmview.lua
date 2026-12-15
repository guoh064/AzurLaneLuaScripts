slot0 = class("DestroyConfirmView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "StoreHouseDestroyConfirmView"
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.destroyBonusList = slot1:Find("frame/bg/scrollview/list")
	slot1 = slot0_1.destroyBonusList
	slot0_1.destroyBonusItem = slot1:Find("equipment_tpl")
	slot1 = slot0_1._tf
	slot0_1.destroyNoGotTip = slot1:Find("frame/bg/tip")
	slot2 = slot0_1._tf

	setText(slot2:Find("frame/title_text/Text"), i18n("equipment_select_device_destroy_bonus_tip"))
	setText(slot0_1.destroyNoGotTip, i18n("equipment_select_device_destroy_nobonus_tip"))

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/actions/cancel_btn"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/actions/confirm_btn"), function ()
		slot0_1:emit(EquipmentMediator.ON_DESTROY, slot0_1.selectedIds)
		slot0_1.confirmBtnCB()
		slot0_1:Hide()
	end, SFX_UI_EQUIPMENT_RESOLVE)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.SetConfirmBtnCB = function(slot0, slot1)
	slot0.confirmBtnCB = slot1
end

slot0.DisplayDestroyBonus = function(slot0_1, slot1)
	local slot3, slot9, slot10, slot17, slot2_1
	slot0_1.selectedIds = slot1
	slot2_1 = {}
	slot3 = 0

	for slot7, slot8 in ipairs(slot0_1.selectedIds) do
		if Equipment.CanInBag(slot8[1]) then
			slot9 = Equipment.getConfigData(slot8[1])
			slot10 = slot9.destory_item or {}
			slot3 = slot3 + (slot9.destory_gold or 0) * slot8[2]

			for slot15, slot16 in ipairs(slot10) do
				slot17 = false

				for slot21, slot22 in ipairs(slot2_1) do
					if slot16[1] == slot2_1[slot21].id then
						slot2_1[slot21].count = slot2_1[slot21].count + slot16[2] * slot8[2]
						slot17 = true

						break
					end
				end

				if not slot17 then
					table.insert(slot2_1, {
						type = DROP_TYPE_ITEM,
						id = slot16[1],
						count = slot16[2] * slot8[2]
					})
				end
			end
		end
	end

	if slot3 > 0 then
		table.insert(slot2_1, {
			id = 1,
			type = DROP_TYPE_RESOURCE,
			count = slot3
		})
	end

	setActive(slot0_1.destroyNoGotTip, #slot2_1 <= 0)

	if not slot0_1.destroyList then
		slot0_1.destroyList = UIItemList.New(slot0_1.destroyBonusList, slot0_1.destroyBonusItem)
	end

	slot0_1.destroyList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1 + 1]

			if slot3_2.type == DROP_TYPE_SHIP then
				slot0_1.hasShip = true
			end

			updateDrop(slot2, slot3_2)

			slot4, slot5 = contentWrap(slot3_2:getConfig("name"), 10, 2)

			if slot4 then
				slot5 = slot5 .. "..."
			end

			setText(slot2:Find("name"), slot5)
			onButton(slot0_1, slot2, function ()
				if slot3_2.type == DROP_TYPE_RESOURCE or slot3_2.type == DROP_TYPE_ITEM then
					slot0_1:emit(BaseUI.ON_ITEM, slot3_2:getConfig("id"))
				elseif slot3_2.type == DROP_TYPE_EQUIP then
					slot0_1:emit(BaseUI.ON_EQUIPMENT, {
						equipmentId = slot3_2:getConfig("id"),
						type = EquipmentInfoMediator.TYPE_DISPLAY
					})
				end
			end, SFX_PANEL)
		end
	end)
	slot0_1.destroyList:align(#slot2_1)
end

return slot0
