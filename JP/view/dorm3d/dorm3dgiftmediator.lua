local slot0_0
slot0_0 = class("Dorm3dGiftMediator", import("view.base.ContextMediator"))
slot0_0.GIVE_GIFT = "Dorm3dGiftMediator.GIVE_GIFT"
slot0_0.DO_TALK = "Dorm3dGiftMediator.DO_TALK"
slot0_0.CHECK_LEVEL_UP = "Dorm3dGiftMediator.CHECK_LEVEL_UP"
slot0_0.OPEN_DROP_LAYER = "Dorm3dGiftMediator.OPEN_DROP_LAYER"
slot0_0.SHOW_SHOPPING_CONFIRM_WINDOW = "Dorm3dGiftMediator.SHOW_SHOPPING_CONFIRM_WINDOW"
slot0_0.FAVOR_LEVEL_UP = "Dorm3dGiftMediator.FAVOR_LEVEL_UP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.FAVOR_LEVEL_UP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.APARTMENT_LEVEL_UP, {
			groupId = slot1
		})
	end)
	slot0_1:bind(slot0_0.GIVE_GIFT, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.APARTMENT_GIVE_GIFT, {
			groupId = slot0_1.viewComponent.apartment.configId,
			giftId = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.DO_TALK, function (slot0, slot1, slot2)
		slot0_1:sendNotification(Dorm3dRoomMediator.OTHER_DO_TALK, {
			talkId = slot1,
			callback = slot2
		})
	end)
	slot0_1:bind(slot0_0.CHECK_LEVEL_UP, function (slot0)
		slot0_1:sendNotification(Dorm3dRoomMediator.GUIDE_CHECK_LEVEL_UP)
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
	slot0_1.viewComponent:SetApartment(getProxy(ApartmentProxy):getApartment(slot0_1.contextData.groupId))
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[ApartmentProxy.UPDATE_APARTMENT] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			if slot2.configId == slot0.contextData.groupId then
				slot0.viewComponent:SetApartment(slot2)
			end
		end,
		[ApartmentProxy.UPDATE_GIFT_COUNT] = function (slot0, slot1)
			slot0.viewComponent:SingleUpdateGift(slot1:getBody())
		end,
		[GAME.APARTMENT_GIVE_GIFT_DONE] = function (slot0, slot1)
			slot0.viewComponent:AfterGiveGift(slot1:getBody())
		end,
		[GAME.SHOPPING_DONE] = function (slot0_2, slot1_2)
			local slot2, slot3
			slot2 = slot1_2:getBody().awards

			if slot2 and #slot2 > 0 then
				slot3 = slot0_2.viewComponent

				slot3:emit(slot0_0.OPEN_DROP_LAYER, slot2, function ()
					slot0_2.viewComponent:SingleUpdateGift(ShopConst.GetShopConfig(slot1_2:getBody().id).effect_args[1])
				end)
			end
		end,
		[Dorm3dRoomMediator.ON_LEVEL_UP_FINISH] = function (slot0, slot1)
			slot0.viewComponent:CheckLevelUp()
		end
	}
end

return slot0_0
