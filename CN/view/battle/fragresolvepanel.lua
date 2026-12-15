local slot0_0, slot1_0
slot0_0 = class("FragResolvePanel", BaseSubPanel)

slot0_0.getUIName = function(slot0)
	return "FragResolveUI"
end

slot1_0 = {
	"control",
	"resolve"
}

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot0_1.bagProxy = getProxy(BagProxy)
	slot0_1.technologyProxy = getProxy(TechnologyProxy)
	slot0_1.toggles = {}

	for slot4, slot5_1 in ipairs(slot1_0) do
		slot7 = slot0_1._tf
		slot0_1[slot5_1 .. "Panel"] = slot7:Find(slot5_1)
		slot6 = slot0_1._tf
		slot6 = slot6:Find("toggle_controll/" .. slot5_1)
		slot0_1.toggles[slot5_1] = slot6

		onToggle(slot0_1, slot6, function (slot0)
			slot0_1["Reset" .. slot5_1](slot0_1)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Back()
	end, SFX_PANEL)

	slot1 = slot0_1.controlPanel:Find("got/empty/Text")

	setText(slot0_1.controlPanel:Find("allMax/txt"), i18n("onebutton_max_tip"))

	slot2 = slot0_1._tf:Find("control/condition/text")
	slot3 = slot0_1.resolvePanel:Find("cancel_button/label")

	if PLATFORM_CODE == PLATFORM_US then
		setTextEN(slot2, i18n("fenjie_lantu_tip"))
		setTextEN(slot1, i18n("fragresolve_empty_tip"))
	else
		setText(slot2, i18n("fenjie_lantu_tip"))
		setText(slot1, i18n("fragresolve_empty_tip"))
	end

	setText(slot3, i18n("msgbox_text_cancel"))

	slot4 = getProxy(PlayerProxy):getData()
	slot0_0.keepFateTog = slot0_1._tf:Find("control/condition/keep_tog")

	setText(slot0_1.keepFateTog:Find("label"), i18n("keep_fate_tip"))

	slot5 = GetComponent(slot0_1.keepFateTog, typeof(Toggle))
	slot0_0.keepFateState = not slot4:GetCommonFlag(SHOW_DONT_KEEP_FATE_ITEM)
	slot5.isOn = slot0_0.keepFateState

	onToggle(slot0_1, slot0_1.keepFateTog, function (slot0)
		slot0_0.keepFateState = slot0

		slot0_1:emit(NewShopMainMediator.SET_PLAYER_FLAG, SHOW_DONT_KEEP_FATE_ITEM, not slot0)
		slot0_1:Trigger("control")
	end)
	slot0_1:Trigger("control")
end

slot0_0.OnShow = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.Reset = function(slot0)
	if slot0.resolveItems then
		table.clear(slot0.resolveItems)
	end
end

slot0_0.Resetcontrol = function(slot0_1)
	local slot2, slot4, slot6, slot7, slot1_1, slot5_1
	slot0_1.blueprintItems = slot0_1.GetAllBluePrintStrengthenItems()
	slot1_1 = slot0_1.blueprintItems
	slot2 = slot0_1.controlPanel
	slot4 = slot2:Find("got/list")

	setActive(slot2:Find("got/empty"), #slot1_1 <= 0)
	setActive(slot4, #slot1_1 > 0)

	if #slot1_1 <= 0 then
		slot0_1:Updatecontrol()

		return
	end

	slot5_1 = {}
	slot6 = ipairs
	slot7 = slot0_1.resolveItems or {}

	for slot9, slot10 in slot6(slot7) do
		slot5_1[slot10.id] = slot10
	end

	UIItemList.StaticAlign(slot4, slot4:Find("item"), #slot1_1, function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			updateDrop(slot2:Find("icon"), slot3_2)

			slot3_2.curCount = math.clamp(slot5_1[slot3_2.id] and slot5_1[slot3_2.id].curCount or 0, 0, slot3_2.maxCount)

			onButton(slot0_1, slot2:Find("icon/icon_bg"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)

			slot4 = slot2:Find("count")

			onButton(slot0_1, slot4:Find("max"), function ()
				if slot3_2.curCount ~= slot3_2.maxCount then
					slot3_2.curCount = slot3_2.maxCount

					slot0_1:Updatecontrol()
				end
			end)
			pressPersistTrigger(slot4:Find("number_panel/left"), 0.5, function (slot0)
				if slot3_2.curCount <= 0 then
					slot0()

					return
				end

				slot3_2.curCount = slot3_2.curCount - 1

				slot0_1:Updatecontrol()
			end, nil, true, true, 0.1, SFX_PANEL)
			pressPersistTrigger(slot4:Find("number_panel/right"), 0.5, function (slot0)
				if slot3_2.maxCount <= slot3_2.curCount then
					slot0()

					return
				end

				slot3_2.curCount = slot3_2.curCount + 1

				slot0_1:Updatecontrol()
			end, nil, true, true, 0.1, SFX_PANEL)
		end
	end)
	onButton(slot0_1, slot2:Find("button_1"), function ()
		local slot0, slot6
		slot0 = {}

		for slot4, slot5 in ipairs(slot0_1.blueprintItems) do
			if slot5.curCount > 0 then
				slot6 = Clone(slot5)
				slot6.count = slot5.curCount

				table.insert(slot0, slot6)
			end
		end

		if #slot0 > 0 then
			slot0_1.resolveItems = slot0

			triggerToggle(slot0_1.toggles.resolve, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("allMax"), function ()
		local slot4
		for slot3 = 1, #slot1_1 do
			slot4 = slot1_1[slot3]

			if slot4.curCount ~= slot4.maxCount then
				slot4.curCount = slot4.maxCount
			end

			slot0_1:Updatecontrol()
		end
	end, SFX_PANEL)
	slot0_1:Updatecontrol()
end

slot0_0.Updatecontrol = function(slot0)
	local slot1, slot2, slot5, slot6, slot9, slot3_1, slot4_1
	slot1 = slot0.controlPanel
	slot2 = slot1:Find("got/list")
	slot3_1 = slot0.blueprintItems
	slot4_1 = 0

	UIItemList.StaticAlign(slot2, slot2:Find("item"), #slot3_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			setText(slot2:Find("count"):Find("number_panel/value"), slot3.curCount)

			slot4_1 = slot4_1 + slot3.curCount
		end
	end)

	slot5 = slot1:Find("button_1")

	setButtonEnabled(slot5, slot4_1 > 0)
	setGray(slot5, slot4_1 <= 0)

	slot6 = slot1:Find("allMax")
	slot9 = not slot3_1 or #slot3_1 == 0

	setGray(slot6, slot9)
	setButtonEnabled(slot6, slot3_1 and #slot3_1 > 0)
end

slot0_0.Resetresolve = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot12, slot13, slot4_1, slot6_1
	slot1 = slot0_1.resolvePanel
	slot2 = slot1:Find("preview/got/list")
	slot3 = slot1:Find("result/got/list")
	slot4_1 = slot0_1.resolveItems

	UIItemList.StaticAlign(slot2, slot2:Find("item"), #slot4_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1[slot1 + 1]

			updateDrop(slot2:Find("icon"), slot3_2)
			onButton(slot0_1, slot2:Find("icon/icon_bg"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
			setText(slot2:Find("name_panel/name"), slot3_2:getConfig("name"))
			setText(slot2:Find("name_panel/number"), "x " .. slot3_2.curCount)
		end
	end)

	slot5 = {}
	slot6_1 = {}

	for slot10, slot11 in pairs(slot4_1) do
		slot12 = slot11
		slot13 = Item.getConfigData(slot12.id)

		assert(slot13, "Can't find the price " .. slot12.id)

		slot5[slot13.price[1]] = (slot5[slot13.price[1]] or 0) + slot13.price[2] * slot12.count
	end

	for slot10, slot11 in pairs(slot5) do
		table.insert(slot6_1, {
			type = DROP_TYPE_RESOURCE,
			id = slot10,
			count = slot11
		})
	end

	UIItemList.StaticAlign(slot3, slot3:Find("item"), #slot6_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot6_1[slot1 + 1]

			updateDrop(slot2:Find("icon"), slot3_2)
			onButton(slot0_1, slot2:Find("icon/icon_bg"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
			setText(slot2:Find("name_panel/name"), slot3_2:getConfig("name"))
			setText(slot2:Find("name_panel/number"), "x " .. slot3_2.count)
		end
	end)
	onButton(slot0_1, slot1:Find("cancel_button"), function ()
		slot0_1:Back()
	end)
	onButton(slot0_1, slot1:Find("destroy_button"), function ()
		slot0_1:emit(NewShopMainMediator.SELL_BLUEPRINT, slot0_1.resolveItems)
	end)
end

slot0_0.GetAllBluePrintStrengthenItems = function()
	local slot0, slot1, slot2, slot3, slot9, slot11, slot12, slot13, slot14
	slot0 = {}
	slot1 = getProxy(TechnologyProxy)
	slot2 = getProxy(BagProxy)
	slot3 = pg.ship_data_blueprint

	for slot7, slot8 in ipairs(slot3.all) do
		slot9 = slot3[slot8]

		if slot1:getBluePrintById(slot8):isMaxLevel() then
			slot11 = slot9.strengthen_item
			slot12 = slot2:getItemById(slot11)

			if slot12 then
				slot13 = slot1:getBluePrintById(slot1:GetBlueprint4Item(slot11))
				slot14 = slot12.count

				if slot12 and slot12.count > 0 and slot0_0.keepFateState and slot12.count - slot13:getFateMaxLeftOver() < 0 then
					slot14 = 0
				end

				table.insert(slot0, Drop.New({
					id = slot12.id,
					type = DROP_TYPE_ITEM,
					count = slot12.count,
					maxCount = slot14
				}))
			end
		end
	end

	return slot0
end

slot0_0.Trigger = function(slot0, slot1)
	local slot2
	slot2 = slot0.toggles[slot1]

	if slot2 then
		slot0.buffer:Show()
		triggerToggle(slot2, true)
	end
end

slot0_0.Back = function(slot0)
	if getToggleState(slot0.toggles.resolve) then
		triggerToggle(slot0.toggles.control, true)
	elseif getToggleState(slot0.toggles.control) then
		slot0:Hide()
	end
end

return slot0_0
