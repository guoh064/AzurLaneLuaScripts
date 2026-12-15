slot0 = class("WorldAssignedItemView", import("..base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "StoreHouseItemAssignedView"
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3, slot4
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
	slot0_1.nameTF = slot1:Find("item/display_panel/name_container/name/Text")
	slot0_1.descTF = slot1:Find("item/display_panel/desc/Text")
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
		if not slot0_1.selectedIndex or not slot0_1.itemVO or slot0_1.count <= 0 then
			return
		end

		slot0_1:emit(WorldInventoryMediator.OnUseItem, slot0_1.itemVO.id, slot0_1.count, slot0_1.itemVO:getConfig("usage_arg")[slot0_1.selectedIndex])
		slot0_1:Hide()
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
		if not isActive(slot1) then
			return
		end

		setText(slot1:Find("item/icon_bg/count"), slot0_1.count)
	end)
end

slot0.update = function(slot0_1, slot1)
	local slot2, slot4
	slot0_1.count = 1
	slot0_1.selectedIndex = nil
	slot0_1.selectedItem = nil
	slot0_1.itemVO = slot1
	slot0_1.displayDrops = underscore.map(slot1:getConfig("usage_arg"), function (slot0)
		return {
			type = slot0[1],
			id = slot0[2],
			count = slot0[3]
		}
	end)

	slot0_1.ulist:make(function (slot0, slot1_2, slot2_2)
		local slot3
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2_2:Find("item"), slot0_1.displayDrops[slot1_2])

			slot3 = slot2_2:Find("item/icon_bg/count")

			onToggle(slot0_1, slot2_2, function (slot0)
				if slot0 then
					slot0_1.selectedIndex = slot1_2
					slot0_1.selectedItem = slot2_2
				elseif slot0_1.selectedIndex == slot1_2 then
					slot0_1.selectedIndex = nil
					slot0_1.selectedItem = nil
				end
			end, SFX_PANEL)
			setScrollText(slot2_2:Find("name_bg/Text"), slot0_1.displayDrops[slot1_2]:getConfig("name"))

			slot0_1.selectedItem = slot0_1.selectedItem or slot2_2
		end
	end)
	slot0_1.ulist:align(#slot0_1.displayDrops)
	triggerToggle(slot0_1.selectedItem, true)
	slot0_1:updateValue()

	slot2 = Drop.New({
		type = slot1.type,
		id = slot1.id,
		count = slot1.count
	})
	slot4 = slot0_1.itemTF:Find("left/IconTpl")

	updateDrop(slot4, setmetatable({
		count = 0
	}, {
		__index = slot2
	}))
	UpdateOwnDisplay(slot0_1.itemTF:Find("left/own"), slot2)
	setText(slot0_1.nameTF, slot1:getConfig("name"))
	setText(slot0_1.descTF, slot1:getConfig("display"))
end

return slot0
