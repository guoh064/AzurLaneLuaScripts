local slot0_0
slot0_0 = class("Dorm3dFurnitureSelectMediator", import("view.base.ContextMediator"))
slot0_0.SHOW_CONFIRM_WINDOW = "SHOW_CONFIRM_WINDOW"
slot0_0.SHOW_FURNITURE_ACESSES = "SHOW_FURNITURE_ACESSES"
slot0_0.OPEN_DROP_LAYER = "OPEN_DROP_LAYER"
slot0_0.SHOW_SHOPPING_CONFIRM_WINDOW = "SHOW_SHOPPING_CONFIRM_WINDOW"

slot0_0.register = function(slot0_1)
	local slot2
	slot0_1:bind(GAME.APARTMENT_REPLACE_FURNITURE, function (slot0, slot1)
		slot0_1:sendNotification(GAME.APARTMENT_REPLACE_FURNITURE, slot1)
	end)
	slot0_1:bind(slot0_0.SHOW_CONFIRM_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dFurnitureConfirmWindowMediator,
			viewComponent = Dorm3dFurnitureConfirmWindow,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.SHOW_FURNITURE_ACESSES, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dFurnitureAcessesWindowMediator,
			viewComponent = Dorm3dFurnitureAcessesWindow,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.SHOW_SHOPPING_CONFIRM_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = Dorm3dShoppingConfirmWindowMediator,
			viewComponent = Dorm3dShoppingConfirmWindow,
			data = slot1
		}))
	end)
	slot0_1:bind(GAME.SHOPPING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, {
			id = slot1.shopId,
			count = slot1.count,
			silentTip = slot1.silentTip
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DROP_LAYER, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dAwardInfoLayer,
			mediator = Dorm3dAwardInfoMediator,
			data = {
				items = slot1
			},
			onRemoved = slot2
		}))
	end)

	slot2 = pg.m02:retrieveMediator(Dorm3dRoomMediator.__cname):getViewComponent()

	slot0_1.viewComponent:SetSceneRoot(slot2)
	slot0_1.viewComponent:SetRoom(slot2.room)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		Dorm3dRoomMediator.ON_CLICK_FURNITURE_SLOT,
		GAME.APARTMENT_REPLACE_FURNITURE_DONE,
		GAME.APARTMENT_REPLACE_FURNITURE_ERROR,
		GAME.SHOPPING_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1_1:getName()
	slot3 = slot1_1:getBody()

	if slot2 == ApartmentProxy.UPDATE_ROOM then
		-- Nothing
	elseif slot2 == Dorm3dRoomMediator.ON_CLICK_FURNITURE_SLOT then
		-- Nothing
	elseif slot2 == GAME.APARTMENT_REPLACE_FURNITURE_DONE then
		slot0_1.viewComponent:OnReplaceFurnitureDone()
	elseif slot2 == GAME.APARTMENT_REPLACE_FURNITURE_ERROR then
		slot0_1.viewComponent:OnReplaceFurnitureError()
	elseif slot2 == GAME.SHOPPING_DONE then
		slot4 = slot3.awards

		if slot4 and #slot4 > 0 then
			slot5 = slot0_1.viewComponent

			slot5:emit(slot0_0.OPEN_DROP_LAYER, slot4, function ()
				slot0_1.viewComponent.room:AddFurnitureByID(ShopConst.GetShopConfig(slot1_1:getBody().id).effect_args[1])
				slot0_1.viewComponent:UpdateDataDisplayFurnitures()
				slot0_1.viewComponent:UpdateView()
			end)
		end
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
