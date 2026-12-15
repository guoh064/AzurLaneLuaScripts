local slot0_0
slot0_0 = class("IslandMsgBoxSingleMaterialWindow", import(".IslandMsgBoxSingleItemWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxWithSingleMaterial"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.super.OnLoaded(slot0)

	slot0.itemTr = slot0._tf:Find("IslandItemTpl")
	slot0.nameTxt = slot0._tf:Find("name"):GetComponent(typeof(Text))
	slot0.ownTxt = slot0._tf:Find("own"):GetComponent(typeof(Text))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("list"), slot0._tf:Find("list/tpl"))

	setText(slot0._tf:Find("label/Text"), i18n("island_get_way"))

	slot0.valueInput = slot0._tf:Find("calc/value/InputField")
	slot0.addBtn = slot0._tf:Find("calc/add")
	slot0.reduceBtn = slot0._tf:Find("calc/reduce")
	slot0.sellBtn = slot0._tf:Find("calc/sell_btn")
	slot0.priceTxt = slot0._tf:Find("calc/sell_btn/price/Text"):GetComponent(typeof(Text))

	LoadImageSpriteAsync("island/" .. getIslandSeasonPtInfo().icon, "", slot0._tf:Find("calc/sell_btn/price/res"))
	setText(slot0._tf:Find("calc/sell_btn/Text"), i18n("island_word_convert"))
end

slot0_0.OnShow = function(slot0_1)
	slot0_0.super.OnShow(slot0_1)
	setActive(slot0_1._tf:Find("label"), false)
	onButton(slot0_1, slot0_1.addBtn, function ()
		slot0_1:UpdateValue(slot0_1.value + 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reduceBtn, function ()
		slot0_1:UpdateValue(slot0_1.value - 1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sellBtn, function ()
		local slot0
		slot0_1:Hide()

		if _IslandCore then
			slot0 = _IslandCore:GetView()

			slot0:NotifiyIsland(ISLAND_EX_EVT.SHOW_MSG, {
				content = i18n("island_season_window_transformtip"),
				onYes = function ()
					slot0_1:emit(IslandMediator.ON_CONVERT_SEASON_PT, {
						{
							id = slot0_1.item.id,
							num = slot0_1.value
						}
					})
				end
			})
		end
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1.valueInput, function (slot0)
		local slot1
		slot1 = 0

		if not slot0 or slot0 == "" or not tonumber(slot0) then
			slot1 = 1
		end

		slot0_1:UpdateValue(tonumber(slot0))
	end)
	slot0_1:bind(GAME.ISLAND_CONVERT_SEASON_PT_DONE, function ()
		slot0_1:FlushCalc(slot0_1.item.id)
	end)
	slot0_1:FlushCalc(slot0_1.settings.itemId)
end

slot0_0.FlushCalc = function(slot0, slot1)
	slot0.item = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetItemById(slot1) or IslandItem.New({
		id = slot1
	})
	slot0.value = 1

	slot0:UpdateValue(slot0.value)
end

slot0_0.UpdateValue = function(slot0, slot1)
	slot0.value = math.max(1, math.min(slot1, slot0.item:GetCount()))
	slot0.priceTxt.text = "x" .. slot0.item:GetConvertPt() * slot0.value

	setInputText(slot0.valueInput, slot0.value)
end

return slot0_0
