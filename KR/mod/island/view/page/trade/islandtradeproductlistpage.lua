local slot0_0
slot0_0 = class("IslandTradeProductListPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandTradeProductListUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uiitemList = UIItemList.New(slot0._tf:Find("shopView/Viewport/Content"), slot0._tf:Find("shopView/Viewport/Content/tpl"))
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.island = slot1

	slot0:UpdateProductList()
end

slot0_0.GetDisplays = function(slot0)
	return {
		IslandItem.New({
			num = 1,
			id = IslandItem.PEARL_ID
		})
	}
end

slot0_0.UpdateProductList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:GetDisplays()

	slot0_1.uiitemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.uiitemList:align(#slot1_1)
end

slot0_0.GetPrice = function(slot0)
	return slot0.island:GetTradeAgency():GetTodayPrice()
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot4
	setText(slot1:Find("name"), slot2:getConfig("name"))

	slot4 = slot1:Find("item")

	updateCustomDrop(slot4, Drop.New({
		count = 0,
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot2.id
	}))
	setText(slot1:Find("name"), slot2:getConfig("name"))
	setText(slot1:Find("cost/num"), slot0_1:GetPrice())
	onButton(slot0_1, slot1, function ()
		slot0_1:OnClick()
	end, SFX_PANEL)
end

slot0_0.OnClick = function(slot0)
	slot0:emit(IslandTradePage.OPEN_CONFIRM_PAGE, IslandConst.TRADE_PURCHASE)
end

return slot0_0
