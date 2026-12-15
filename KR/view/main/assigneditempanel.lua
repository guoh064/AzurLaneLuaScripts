slot0 = class("AssignedItemPanel")

slot0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.isInited = false
	slot0.selectedVO = nil
	slot0.count = 1
	slot0.view = slot2
end

slot0.show = function(slot0)
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.hide = function(slot0)
	setActive(slot0._tf, false)

	slot0.selectedVO = nil
	slot0.itemVO = nil
	slot0.count = 1

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.view._tf)

	if slot0.selectedItem then
		triggerToggle(slot0.selectedItem, false)
	end

	slot0.selectedItem = nil
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1.isInited = true
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.ulist = UIItemList.New(slot2:Find("got/bottom/scroll/list"), slot3:Find("got/bottom/scroll/list/tpl"))
	slot1 = slot0_1._tf
	slot0_1.confirmBtn = slot1:Find("calc/confirm")
	slot1 = slot0_1._tf
	slot0_1.rightArr = slot1:Find("calc/value_bg/add")
	slot1 = slot0_1._tf
	slot0_1.leftArr = slot1:Find("calc/value_bg/mius")
	slot1 = slot0_1._tf
	slot0_1.maxBtn = slot1:Find("calc/max")
	slot1 = slot0_1._tf
	slot0_1.valueText = slot1:Find("calc/value_bg/Text")
	slot1 = slot0_1._tf
	slot0_1.itemTF = slot1:Find("item/bottom/item")
	slot1 = slot0_1._tf
	slot0_1.nameTF = slot1:Find("item/bottom/name_bg/name")
	slot1 = slot0_1._tf
	slot0_1.descTF = slot1:Find("item/bottom/desc")

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rightArr, function ()
		if not slot0_1.itemVO then
			return
		end

		slot0_1.count = math.min(slot0_1.count + 1, slot0_1.itemVO.count)

		slot0_1:updateValue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.leftArr, function ()
		if not slot0_1.itemVO then
			return
		end

		slot0_1.count = math.max(slot0_1.count - 1, 1)

		slot0_1:updateValue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		if not slot0_1.itemVO then
			return
		end

		slot0_1.count = slot0_1.itemVO.count

		slot0_1:updateValue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot0_1.selectedVO or not slot0_1.itemVO or slot0_1.count <= 0 then
			return
		end

		slot0_1.view:emit(EquipmentMediator.ON_USE_ITEM, slot0_1.itemVO.id, slot0_1.count, slot0_1.selectedVO)
		slot0_1:hide()
	end, SFX_PANEL)
end

slot0.updateValue = function(slot0_1)
	local slot1
	setText(slot0_1.valueText, slot0_1.count)

	slot1 = slot0_1.ulist

	slot1:each(function (slot0, slot1)
		setText(slot1:Find("item/bg/icon_bg/count"), slot0_1.count)
	end)
end

slot0.update = function(slot0_1, slot1_1)
	local slot4, slot2_1
	slot0_1.itemVO = slot1_1

	if not slot0_1.isInited then
		slot0_1:init()
	end

	slot2_1 = slot1_1:getConfig("display_icon")
	slot0_1.selectedItem = nil

	slot0_1.ulist:make(function (slot0, slot1_2, slot2_2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2
			slot3_2 = slot2_1[slot1_2 + 1]
			slot4 = {
				type = slot3_2[1],
				id = slot3_2[2],
				count = slot3_2[3]
			}

			updateDrop(slot2_2:Find("item/bg"), slot4)

			slot5_2 = slot2_2:Find("item/bg/icon_bg/count")

			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.selectedVO = slot1_1:getConfig("usage_arg")[slot1_2 + 1]

					setText(slot5_2, slot0_1.count * slot3_2[3])

					slot0_1.selectedItem = slot2_2
				end
			end, SFX_PANEL)
			setScrollText(slot2_2:Find("name_bg/Text"), slot4:getConfig("name"))
		end
	end)
	slot0_1.ulist:align(#slot2_1)
	slot0_1:updateValue()

	slot4 = slot0_1.itemTF:Find("bg")

	updateDrop(slot4, {
		type = DROP_TYPE_ITEM,
		id = slot1_1.id,
		count = slot1_1.count
	})
	setText(slot0_1.nameTF, slot1_1:getConfig("name"))
	setText(slot0_1.descTF, slot1_1:getConfig("display"))
end

slot0.dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
