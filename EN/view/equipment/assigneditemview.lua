local slot0, slot1_0
slot0 = class("AssignedItemView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "StoreHouseItemAssignedView"
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf
	slot1 = slot1:Find("operate")
	slot0_1.ulist = UIItemList.New(slot1:Find("got/bottom/list"), slot1:Find("got/bottom/list/tpl"))
	slot0_1.confirmBtn = slot1:Find("actions/confirm")
	slot3 = slot0_1.confirmBtn

	setText(slot3:Find("Image"), i18n("text_confirm"))

	slot0_1.cancelBtn = slot1:Find("actions/cancel")
	slot3 = slot0_1.cancelBtn

	setText(slot3:Find("Image"), i18n("text_cancel"))

	slot0_1.rightArr = slot1:Find("calc/value_bg/add")
	slot0_1.leftArr = slot1:Find("calc/value_bg/mius")
	slot0_1.maxBtn = slot1:Find("calc/max")
	slot0_1.valueText = slot1:Find("calc/value_bg/Text")
	slot0_1.itemTF = slot1:Find("item")
	slot2 = slot0_1.itemTF
	slot0_1.nameTF = slot2:Find("display_panel/name_container/name/Text")
	slot2 = slot0_1.itemTF
	slot0_1.descTF = slot2:Find("display_panel/desc/Text")
	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	pressPersistTrigger(slot0_1.rightArr, 0.5, function (slot0)
		if not slot0_1.itemVO then
			slot0()

			return
		end

		slot0_1.count = math.min(slot0_1.count + 1, slot0_1.itemVO.count)

		slot0_1:updateValue()
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.leftArr, 0.5, function (slot0)
		if not slot0_1.itemVO then
			slot0()

			return
		end

		slot0_1.count = math.max(slot0_1.count - 1, 1)

		slot0_1:updateValue()
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		if not slot0_1.itemVO then
			return
		end

		slot0_1.count = slot0_1.itemVO.count

		slot0_1:updateValue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1
		if not slot0_1.selectedIndex or not slot0_1.itemVO or slot0_1.count <= 0 then
			return
		end

		slot0 = {}

		if slot0_1.itemVO:IsDoaSelectCharItem() then
			table.insert(slot0, function (slot0)
				local slot4
				slot4 = pg.MsgboxMgr.GetInstance()

				slot4:ShowMsgBox({
					content = i18n("doa_character_select_confirm", HXSet.hxLan(pg.ship_data_statistics[slot0_1.displayDrops[slot0_1.selectedIndex].id].name)),
					onYes = slot0
				})
			end)
		end

		slot1 = slot0_1.displayDrops[slot0_1.selectedIndex].type == DROP_TYPE_ITEM and slot0_1.displayDrops[slot0_1.selectedIndex]:getSubClass()

		if slot1 and Item.StaticIsExchangeSkinType(slot1:getConfig("type"), slot1:getConfig("virtual_type")) and slot1:IsAllSkinOwner() then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("blackfriday_pack_select_skinall"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(EquipmentMediator.ON_USE_ITEM, slot0_1.itemVO.id, slot0_1.count, slot0_1.itemVO:getConfig("usage_arg")[slot0_1.selectedIndex])
			slot0_1:Hide()
		end)
	end, SFX_PANEL)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.updateValue = function(slot0_1)
	local slot1
	setText(slot0_1.valueText, slot0_1.count)

	slot1 = slot0_1.ulist

	slot1:each(function (slot0, slot1)
		local slot2
		if not isActive(slot1) then
			return
		end

		setText(slot1:Find("item/icon_bg/count"), slot0_1.count * slot0_1.displayDrops[slot0 + 1].count)

		slot2 = slot0_1:isOverLimit(slot0 + 1, slot0_1.count)

		setActive(slot1:Find("block_mask"), slot2)

		if slot2 and slot0_1.selectedIndex == slot0 + 1 then
			triggerToggle(slot1, false)
		end
	end)
end

slot0.isOverLimit = function(slot0, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0.displayDrops[slot1]
	slot4 = underscore.detect(slot0.itemVO:getConfig("limit"), function (slot0)
		local slot1, slot2, slot3
		slot1, slot2, slot3 = unpack(slot0)

		return slot1 == slot3_1.type and slot2 == slot3_1.id
	end)
	slot4 = slot4 and slot4[3] or nil

	if not slot4 then
		return false
	else
		return slot4 < slot3_1:getOwnedCount() + slot3_1.count * slot0.count
	end
end

slot1_0 = function(slot0)
	return getProxy(CollectionProxy):getShipGroup(pg.ship_data_template[slot0].group_type) ~= nil
end

slot0.update = function(slot0_1, slot1)
	local slot3, slot5, slot2_1
	slot0_1.count = 1
	slot0_1.selectedIndex = nil
	slot0_1.selectedItem = nil
	slot0_1.itemVO = slot1
	slot0_1.displayDrops = underscore.map(slot1:getConfig("display_icon"), function (slot0)
		return Drop.Create(slot0)
	end)
	slot2_1 = slot1:getConfig("time_limit") == 1

	slot0_1.ulist:make(function (slot0, slot1_2, slot2_2)
		local slot3, slot4
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.displayDrops[slot1_2]

			updateDrop(slot2_2:Find("item"), slot3)
			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.selectedIndex = slot1_2
					slot0_1.selectedItem = slot2_2
				elseif slot0_1.selectedIndex == slot1_2 then
					slot0_1.selectedIndex = nil
					slot0_1.selectedItem = nil
				end
			end, SFX_PANEL)
			triggerToggle(slot2_2, false)
			setScrollText(slot2_2:Find("name_bg/Text"), slot3:getConfig("name"))

			slot4 = slot2_1
			slot4 = slot4 and slot3.type == DROP_TYPE_SHIP and slot1_0(slot3.id)

			if slot4 then
				setText(slot2_2:Find("item/tip/Text"), i18n("tech_character_get"))
			end

			setActive(slot2_2:Find("item/tip"), slot4)
			onButton(slot0_1, slot2_2:Find("block_mask"), function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("item_assigned_type_limit_error"))
			end, SFX_CANCEL)

			if not slot0_1.selectedItem and not slot0_1:isOverLimit(slot1_2, slot0_1.count) then
				slot0_1.selectedItem = slot2_2
			end
		end
	end)
	slot0_1.ulist:align(#slot0_1.displayDrops)

	if slot0_1.selectedItem then
		triggerToggle(slot0_1.selectedItem, true)
	end

	slot0_1:updateValue()

	slot3 = Drop.New({
		type = DROP_TYPE_ITEM,
		id = slot1.id,
		count = slot1.count
	})
	slot5 = slot0_1.itemTF
	slot5 = slot5:Find("left/IconTpl")

	updateDrop(slot5, setmetatable({
		count = 0
	}, {
		__index = slot3
	}))

	slot5 = slot0_1.itemTF

	UpdateOwnDisplay(slot5:Find("left/own"), slot3)

	if underscore.any(slot0_1.displayDrops, function (slot0)
		return slot0.type == DROP_TYPE_ITEM and Item.StaticIsExchangeSkinType(slot0:getConfig("type"), slot0:getConfig("virtual_type"))
	end) or slot3.type == DROP_TYPE_ITEM and slot3:getConfig("type") == Item.ASSIGNED_TYPE then
		RegisterDetailButton(slot0_1, slot0_1.itemTF:Find("left/detail"), slot3)
	else
		removeOnButton(slot0_1.itemTF:Find("left/detail"))
	end

	setText(slot0_1.nameTF, slot1:getConfig("name"))
	setText(slot0_1.descTF, slot1:getConfig("display"))
end

slot0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0
