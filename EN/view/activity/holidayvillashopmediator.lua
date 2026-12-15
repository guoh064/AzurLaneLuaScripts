local slot0_0
slot0_0 = class("HolidayVillaShopMediator", import("..base.ContextMediator"))
slot0_0.OPEN_GOODS_WINDOW = "HolidayVillaShopMediator.OPEN_GOODS_WINDOW"

slot0_0.register = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.viewComponent

	slot1:setShop(slot0_1.contextData.shop)

	slot1 = slot0_1.viewComponent
	slot3 = getProxy(PlayerProxy)

	slot1:setPlayer(slot3:getData())
	slot0_1:bind(slot0_0.OPEN_GOODS_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = HolidayVillaShopWindowMediator,
			viewComponent = HolidayVillaShopWindowLayer,
			data = {
				activityId = slot0_1.contextData.shop.activityId,
				shop = slot0_1.contextData.shop,
				goods = slot1
			}
		}))
	end)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.ISLAND_SHOPPING_DONE] = function (slot0_2, slot1)
			local slot3, slot2_2
			slot2_2 = slot1:getBody()
			slot3 = {}

			if #slot2_2.awards > 0 then
				table.insert(slot3, function (slot0)
					slot0_2.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2_2.awards, slot0)
				end)
			end

			seriesAsync(slot3, function ()
				slot0_2.viewComponent:refreshGoodsCard(slot2_2.goodsId)
			end)
			slot0_2.viewComponent:refreshAllGoodsCard()
			slot0_2.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
		end,
		[GAME.USE_ITEM_DONE] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody().drops

			if #slot2 > 0 then
				slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot2)
			end
		end,
		[PlayerProxy.UPDATED] = function (slot0, slot1)
			slot0.viewComponent:setPlayer(slot1:getBody())
		end
	}
end

return slot0_0
