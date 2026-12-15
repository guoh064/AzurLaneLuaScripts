local slot0_0
slot0_0 = class("ActivitySelectableShopPage", import(".ActivityShopPage"))

slot0_0.CustomInit = function(slot0)
	slot0.purchaseWindow = ActivityShopPurchasePanel.New(slot0._tf, slot0.event)

	slot0:SetPurchaseConfirmCb()
end

slot0_0.UpdateShop = function(slot0, ...)
	slot0_0.super.UpdateShop(slot0, ...)

	if slot0.purchaseWindow:isShowing() then
		slot0.purchaseWindow:ExecuteAction("Hide")
	end
end

slot0_0.SetPurchaseConfirmCb = function(slot0, slot1)
	assert("false", "请参考MetaShopPage实现该方法")
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ActivityGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.tf, function ()
		local slot0
		if slot2_1.goodsVO:Selectable() then
			slot0_1.purchaseWindow:ExecuteAction("Show", {
				icon = "props/21000",
				id = slot2_1.goodsVO.id,
				count = slot2_1.goodsVO:getConfig("num_limit"),
				type = slot2_1.goodsVO:getConfig("commodity_type"),
				price = slot2_1.goodsVO:getConfig("resource_num"),
				displays = slot2_1.goodsVO:getConfig("commodity_id_list"),
				num = slot2_1.goodsVO:getConfig("num")
			})
		else
			slot0 = slot0_1

			slot0:OnClickCommodity(slot2_1.goodsVO, function (slot0, slot1)
				slot0_1:OnPurchase(slot0, slot1)
			end)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0.purchaseWindow:Destroy()
end

return slot0_0
