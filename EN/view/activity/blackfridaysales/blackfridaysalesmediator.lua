local slot0_0
slot0_0 = class("BlackFridaySalesMediator", import("...base.ContextMediator"))
slot0_0.TASK_GO = "BlackFridaySalesMediator.TASK_GO"
slot0_0.TASK_SUBMIT = "BlackFridaySalesMediator.TASK_SUBMIT"
slot0_0.TASK_SUBMIT_ONESTEP = "BlackFridaySalesMediator.TASK_SUBMIT_ONESTEP"
slot0_0.GIFT_BUY_ITEM = "BlackFridaySalesMediator.GIFT_BUY_ITEM"
slot0_0.GIFT_OPEN_ITEM_PANEL = "BlackFridaySalesMediator.GIFT_OPEN_ITEM_PANEL"
slot0_0.UPDATE_SHOP_RED_DOT = "BlackFridaySalesMediator.UPDATE_SHOP_RED_DOT"
slot0_0.CHARGE = "BlackFridaySalesMediator:CHARGE"
slot0_0.OPEN_CHARGE_BIRTHDAY = "BlackFridaySalesMediator:OPEN_CHARGE_BIRTHDAY"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.TASK_GO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.TASK_GO, {
			taskVO = slot1
		})
	end)
	slot0_1:bind(slot0_0.TASK_SUBMIT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SUBMIT_TASK, slot1.id)
	end)
	slot0_1:bind(slot0_0.TASK_SUBMIT_ONESTEP, function (slot0, slot1)
		pg.m02:sendNotification(GAME.SUBMIT_TASK_ONESTEP, {
			resultList = slot1
		})
	end)
	slot0_1:bind(slot0_0.GIFT_BUY_ITEM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.GIFT_OPEN_ITEM_PANEL, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeItemPanelMediator,
			viewComponent = ChargeItemPanelLayer,
			data = {
				panelConfig = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.UPDATE_SHOP_RED_DOT, function (slot0)
		slot0_1.viewComponent:updateShopDedDot()
	end)
	slot0_1:bind(slot0_0.CHARGE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHARGE_BIRTHDAY, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChargeBirthdayMediator,
			viewComponent = ChargeBirthdayLayer,
			data = {}
		}))
	end)
	slot0_1.viewComponent:setData()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.SUBMIT_ACTIVITY_TASK_DONE,
		PlayerProxy.UPDATED,
		GAME.SHOPPING_DONE,
		GAME.CHARGE_SUCCESS,
		GAME.NEW_SERVER_SHOP_SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.SUBMIT_ACTIVITY_TASK_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_AWARD, {
			items = slot3.awards
		})

		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3, function ()
			slot0_1.viewComponent:onUpdateTask()
		end)
	elseif slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:onUpdatePlayer(slot3)
	elseif slot2 == GAME.SHOPPING_DONE then
		if #slot3.awards > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		slot0_1.viewComponent:onUpdateGift()
	elseif slot2 == GAME.NEW_SERVER_SHOP_SHOPPING_DONE then
		if #slot3.awards > 0 then
			slot0_1.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		end

		if slot0_1.viewComponent.blackFridaySalesShopPage and slot0_1.viewComponent.blackFridaySalesShopPage:GetLoaded() then
			slot0_1.viewComponent.blackFridaySalesShopPage:Refresh()
		end
	elseif slot2 == GAME.CHARGE_SUCCESS then
		slot4 = Goods.Create({
			shop_id = slot3.shopId
		}, Goods.TYPE_CHARGE)

		slot0_1.viewComponent:onUpdateGift()
		slot0_1.viewComponent:OnChargeSuccess(slot4)
	end
end

return slot0_0
