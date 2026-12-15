local slot0_0
slot0_0 = class("IslandInventoryIndexPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandInventoryIndexUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/list"), slot0._tf:Find("frame/list/tpl"))
	slot0.closeBtn = slot0._tf:Find("frame/top/close_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/button_list/cancel")
	slot0.confirmBtn = slot0._tf:Find("frame/button_list/confirm")

	setText(slot0._tf:Find("frame/top/title"), i18n("child_filter_title"))
	setText(slot0.cancelBtn:Find("Text"), i18n("island_word_reset"))
	setText(slot0.confirmBtn:Find("Text"), i18n("word_ok"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:ResetData()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(IslandScene.ON_INVENTORY_FILTER, slot0_1.values)
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.btns = {}
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	assert(slot1)

	slot0.values = slot1:GetData()

	slot0:Flush(slot1:GetLayoutData())
end

slot0_0.Flush = function(slot0_1, slot1_1)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			table.insert(slot0_1.btns, slot0_1:InitLayout(slot1_1[slot1 + 1], slot1 + 1, slot2))
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
end

slot0_0.InitLayout = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4, slot5_1
	setText(slot3:Find("title/title"), slot1_1.title)

	slot4 = UIItemList.New(slot3:Find("buttons"), slot3:Find("buttons/tpl"))
	slot5_1 = {}

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			setText(slot2:Find("Text"), slot1_1.names[slot1 + 1])
			setText(slot2:Find("mark/Text"), slot1_1.names[slot1 + 1])
			setActive(slot2:Find("line"), (slot1 <= 0 or slot1 % 4 ~= 0) and slot1 + 1 ~= #slot1_1.list)

			slot3_2 = slot1_1.list[slot1 + 1]
			slot4_2 = slot1 == 0

			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = slot0_1.values[slot2_1]
				slot0 = slot1_1.mode == IslandInventoryIndexData.MODE_SINGLE and slot3_2 or slot0_1:HandleMultiClick(slot3_2, slot0, IslandInventoryIndexData.CheckSelectedAll(slot1_1.list, slot0), slot4_2, slot1_1.list[1])

				slot0_1:FlushBtns(slot5_1, slot1_1.list, slot0, slot1_1.mode)

				slot0_1.values[slot2_1] = slot0
			end, SFX_PANEL)
			table.insert(slot5_1, {
				mark = slot2:Find("trigger"),
				isAll = slot4_2
			})
		end
	end)
	slot4:align(#slot1_1.list)
	slot0_1:FlushBtns(slot5_1, slot1_1.list, slot0_1.values[slot2_1], slot1_1.mode)

	return slot5_1
end

slot0_0.HandleMultiClick = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if slot3 and slot1 == slot2 then
		-- Nothing
	elseif slot3 and slot1 ~= slot2 then
		slot2 = slot1
	elseif slot4 then
		slot2 = slot5
	elseif bit.band(slot2, slot1) > 0 then
		slot2 = bit.bxor(slot2, slot1)
	else
		slot2 = bit.bor(slot2, slot1)
	end

	return slot2 ~= 0 and slot2 or slot5
end

slot0_0.FlushBtns = function(slot0, slot1, slot2, slot3, slot4)
	if slot4 == IslandInventoryIndexData.MODE_SINGLE then
		for slot8, slot9 in ipairs(slot1) do
			triggerToggle(slot9.mark, bit.band(slot2[slot8], slot3) > 0)
		end
	elseif slot4 == IslandInventoryIndexData.MODE_MULTI then
		if IslandInventoryIndexData.CheckSelectedAll(slot2, slot3) then
			for slot9, slot10 in ipairs(slot1) do
				triggerToggle(slot10.mark, slot10.isAll)
			end
		else
			for slot9, slot10 in ipairs(slot1) do
				triggerToggle(slot10.mark, not slot10.isAll and bit.band(slot2[slot9], slot3) > 0)
			end
		end
	end
end

slot0_0.ResetData = function(slot0)
	for slot4, slot5 in ipairs(slot0.btns) do
		for slot9, slot10 in ipairs(slot5) do
			if slot10.isAll then
				triggerButton(slot10.mark.parent)
			end
		end
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
