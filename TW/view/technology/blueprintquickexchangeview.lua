slot0 = class("BlueprintQuickExchangeView", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "BlueprintQuickExchangeUI"
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf
	slot0_1.rtBg = slot1:Find("bg")

	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.rtPreview = slot1:Find("window/preview/got")
	slot1 = slot0_1.rtPreview
	slot0_1.rtEmpty = slot1:Find("empty")
	slot2 = slot0_1.rtEmpty

	setText(slot2:Find("Text"), i18n("blueprint_exchange_empty_tip"))

	slot1 = slot0_1.rtPreview
	slot1 = slot1:Find("list")
	slot0_1.itemList = UIItemList.New(slot1, slot1:Find("item"))
	slot2 = slot0_1.itemList

	slot2:make(function (slot0, slot1_2, slot2_2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.displayList[slot1_2]
			slot4_2 = slot0_1.awardList[slot1_2].count

			updateDrop(slot2_2:Find("icon"), slot3_2)
			onButton(slot0_1, slot2_2:Find("icon"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
			setText(slot2_2:Find("calc/value"), slot0_1.countList[slot1_2])
			setScrollText(slot2_2:Find("name/Text"), slot3_2:getConfig("name"))
			setText(slot2_2:Find("kc"), i18n("tec_tip_material_stock") .. ":" .. slot3_2.count)
			pressPersistTrigger(slot2_2:Find("calc/plus"), 0.5, function ()
				if slot0_1.countList[slot1_2] < slot3_2.count and slot0_1.count + slot4_2 <= slot0_1.need then
					slot0_1.countList[slot1_2] = slot0_1.countList[slot1_2] + 1

					setText(slot2_2:Find("calc/value"), slot0_1.countList[slot1_2])

					slot0_1.count = slot0_1.count + slot4_2

					setText(slot0_1.rtExchange:Find("bg/count"), setColorStr(slot0_1.count, "#FFEC6E") .. "/" .. slot0_1.need)
				end
			end, nil, true, true, 0.1, SFX_PANEL)
			pressPersistTrigger(slot2_2:Find("calc/minus"), 0.5, function ()
				if slot0_1.countList[slot1_2] > 0 then
					slot0_1.countList[slot1_2] = slot0_1.countList[slot1_2] - 1

					setText(slot2_2:Find("calc/value"), slot0_1.countList[slot1_2])

					slot0_1.count = slot0_1.count - slot4_2

					setText(slot0_1.rtExchange:Find("bg/count"), setColorStr(slot0_1.count, "#FFEC6E") .. "/" .. slot0_1.need)
				end
			end, nil, true, true, 0.1, SFX_PANEL)
			onButton(slot0_1, slot2_2:Find("calc/max"), function ()
				local slot0
				if slot0_1.countList[slot1_2] < slot3_2.count and slot0_1.count + slot4_2 <= slot0_1.need then
					slot0 = math.min(math.floor((slot0_1.need - slot0_1.count + slot4_2 - 1) / slot4_2), slot3_2.count - slot0_1.countList[slot1_2])
					slot0_1.countList[slot1_2] = slot0_1.countList[slot1_2] + slot0

					setText(slot2_2:Find("calc/value"), slot0_1.countList[slot1_2])

					slot0_1.count = slot0_1.count + slot4_2 * slot0

					setText(slot0_1.rtExchange:Find("bg/count"), setColorStr(slot0_1.count, "#FFEC6E") .. "/" .. slot0_1.need)
				end
			end)
		end
	end)

	slot3 = slot0_1._tf

	setText(slot3:Find("window/cancel_button/label"), i18n("word_cancel"))

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("window/cancel_button"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("window/confirm_button"), function ()
		local slot0
		if slot0_1.count <= 0 then
			return
		end

		slot0 = {}

		if slot0_1.isSwitch and not slot0_1.blueprintVO:IsFate() then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("blueprint_lab_exchange_fate_unlock"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0
			slot0 = {}

			for slot4, slot5 in ipairs(slot0_1.displayList) do
				if slot0_1.countList[slot4] > 0 then
					table.insert(slot0, {
						id = slot5.id,
						count = slot0_1.countList[slot4],
						arg = Item.getConfigData(slot5.id).usage_arg[slot0_1.awardList[slot4].index]
					})
				end
			end

			slot0_1:emit(ShipBluePrintMediator.QUICK_EXCHAGE_BLUEPRINT, slot0)
			slot0_1:Hide()
		end)
	end, SFX_CANCEL)

	slot2 = slot0_1._tf
	slot0_1.rtResult = slot2:Find("window/result")
	slot2 = slot0_1.rtResult
	slot0_1.rtTarget = slot2:Find("target")
	slot2 = slot0_1.rtResult
	slot0_1.rtExchange = slot2:Find("exchange")
	slot2 = slot0_1.rtResult
	slot0_1.fate = slot2:Find("fate")
	slot2 = slot0_1.fate
	slot0_1.fateText = slot2:Find("Text")
	slot3 = slot0_1.rtExchange

	setText(slot3:Find("bg/title"), i18n("blueprint_exchange_select_display"))

	slot2 = slot0_1.rtResult
	slot0_1.toggleSwitch = slot2:Find("switch")
	slot3 = slot0_1.toggleSwitch

	setText(slot3:Find("front/Text_off"), i18n("show_fate_demand_count"))

	slot3 = slot0_1.toggleSwitch

	setText(slot3:Find("front/Text_on"), i18n("show_design_demand_count"))
	onToggle(slot0_1, slot0_1.toggleSwitch, function (slot0)
		slot0_1.isSwitch = slot0

		slot0_1:UpdateResult()
		setActive(slot0_1.fate, slot0_1.isSwitch)
	end)
end

slot0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.UpdateBlueprint = function(slot0, slot1)
	local slot2, slot9, slot10
	slot0.blueprintVO = slot1
	slot2 = Drop.New({
		type = DROP_TYPE_ITEM,
		id = slot1:getItemId()
	})

	changeToScrollText(slot0.rtResult:Find("title/Text"), slot2:getName())

	slot0.displayList = {}
	slot0.awardList = {}
	slot3 = getProxy(BagProxy)

	for slot7, slot8 in ipairs(pg.gameset.general_blueprint_list.description) do
		slot9 = slot3:getItemCountById(slot8)

		if slot9 > 0 then
			slot10 = nil
			slot14 = "display_icon"

			for slot14, slot15 in ipairs(Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot8
			}):getConfig(slot14)) do
				if slot15[1] == DROP_TYPE_ITEM and slot15[2] == slot2.id then
					slot10 = {
						index = slot14,
						count = slot15[3]
					}
				end
			end

			if slot10 then
				table.insert(slot0.displayList, {
					type = DROP_TYPE_ITEM,
					id = slot8,
					count = slot9
				})
				table.insert(slot0.awardList, slot10)
			end
		end
	end

	setActive(slot0.rtEmpty, #slot0.displayList == 0)
	setActive(slot0.itemList.container, #slot0.displayList > 0)
	updateDrop(slot0.rtResult:Find("target/IconTpl"), slot2)
	GetImageSpriteFromAtlasAsync("ui/fragresolveui_atlas", "bg_" .. ItemRarity.Rarity2Print(slot2:getConfig("rarity")), slot0.rtResult:Find("target/bg"))

	slot0.countList = underscore.map(slot0.displayList, function (slot0)
		return 0
	end)
	slot0.count = 0

	slot0.itemList:align(#slot0.displayList)
	triggerToggle(slot0.toggleSwitch, slot1:canFateSimulation())
	setText(slot0.fateText, slot1:IsFate() and i18n("blueprint_lab_fate_unlock") or i18n("blueprint_lab_fate_lock"))
end

slot0.UpdateResult = function(slot0)
	local slot1, slot2, slot3
	slot0.bagProxy = slot0.bagProxy or getProxy(BagProxy)
	slot0.need = math.max(slot0.blueprintVO:getUseageMaxItem() + (slot0.isSwitch and slot0.blueprintVO:getFateMaxLeftOver() or 0) - slot0.bagProxy:getItemCountById(slot0.blueprintVO:getItemId()), 0)
	slot1 = #slot0.displayList

	while slot1 > 0 and slot0.need < slot0.count do
		if slot0.countList[slot1] > 0 then
			slot2 = slot0.awardList[slot1].count
			slot3 = math.floor((slot0.count - slot0.need + slot2 - 1) / slot2)

			if slot0.countList[slot1] < slot3 then
				slot0.count = slot0.count - slot2 * slot0.countList[slot1]
				slot0.countList[slot1] = 0
			else
				slot0.count = slot0.count - slot2 * slot3
				slot0.countList[slot1] = slot0.countList[slot1] - slot3
			end

			setText(slot0.itemList.container:GetChild(slot1 - 1):Find("calc/value"), slot0.countList[slot1])
		end

		slot1 = slot1 - 1
	end

	setText(slot0.rtExchange:Find("bg/count"), setColorStr(slot0.count, "#FFEC6E") .. "/" .. slot0.need)
end

return slot0
