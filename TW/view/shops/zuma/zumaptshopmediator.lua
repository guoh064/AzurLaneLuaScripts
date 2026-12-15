local slot0_0
slot0_0 = class("ZumaPTShopMediator", import("...base.ContextMediator"))
slot0_0.OPEN_ZUMA_PT_SHOP_BUY_WINDOW = "ZumaPTShopMediator.OPEN_ZUMA_PT_SHOP_BUY_WINDOW"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_ZUMA_PT_SHOP_BUY_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ZumaPTShopWindowMediator,
			viewComponent = ZumaPTShopWindowLayer,
			data = {
				actShopVO = slot0_1.viewComponent.actShopVO,
				goodVO = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ISLAND_SHOPPING_DONE,
		GAME.USE_ITEM_DONE,
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ISLAND_SHOPPING_DONE then
		local slot4_1
		slot4_1 = slot1:getBody()
		slot5 = {}

		if #slot4_1.awards > 0 then
			table.insert(slot5, function (slot0)
				slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot4_1.awards, slot0)
			end)
		end

		seriesAsync(slot5, function ()
			slot0_1.viewComponent:updateTplByGoodID(slot4_1.goodsId)
		end)

		return
	end

	if slot2 == GAME.USE_ITEM_DONE then
		slot4 = slot1:getBody().drops

		if #slot4 > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot4)
		end
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:updatePTPanel()
	end
end

return slot0_0
