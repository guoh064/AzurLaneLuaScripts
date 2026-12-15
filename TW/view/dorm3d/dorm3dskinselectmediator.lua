local slot0_0
slot0_0 = class("Dorm3dSkinSelectMediator", import("view.base.ContextMediator"))
slot0_0.CHANGE_SKIN = "Dorm3dSkinSelectMediator:CHANGE_SKIN"
slot0_0.SWITCH_SKIN = "Dorm3dSkinSelectMediator:SWITCH_SKIN"
slot0_0.OPEN_SHOP_WINDOW = "Dorm3dSkinSelectMediator:OPEN_SHOP_WINDOW"
slot0_0.PLAY_ANIM = "Dorm3dSkinSelectMediator:PLAY_ANIM"
slot0_0.OPEN_ROOM_UNLOCK_WINDOW = "Dorm3dSkinSelectMediator:OPEN_ROOM_UNLOCK_WINDOW"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CHANGE_SKIN, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.APARTMENT_CHANGE_SKIN, {
			groupId = slot1,
			skinId = slot2
		})
		slot0_1:sendNotification(GAME.APARTMENT_SKIN_PART_HIDDEN, {
			groupId = slot1,
			skinId = slot2,
			partList = slot3
		})
	end)
	slot0_1:bind(slot0_0.OPEN_ROOM_UNLOCK_WINDOW, function (slot0, slot1, slot2)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dRoomUnlockWindow,
			mediator = Dorm3dRoomUnlockWindowMediator,
			data = {
				roomId = slot1,
				groupId = slot2
			},
			onRemoved = function ()
				slot0_1.viewComponent:FlushSkinList()
			end
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_SHOP_WINDOW, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = Dorm3dShoppingConfirmWindow,
			mediator = Dorm3dShoppingConfirmWindowMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(GAME.SHOPPING, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SHOPPING, slot1)
	end)
	slot0_1.viewComponent:SetApartment(getProxy(ApartmentProxy):getApartment(slot0_1.contextData.groupId))
end

slot0_0.initNotificationHandleDic = function(slot0_1)
	local slot1_1
	slot1_1 = function(slot0)
		local slot2, slot4
		slot0_1.viewComponent:FlushSkinList()

		slot2 = ShipGroup.getDefaultShipNameByGroupID(slot0_1.contextData.groupId)
		slot4 = pg.NewStyleMsgboxMgr.GetInstance()

		slot4:Show(pg.NewStyleMsgboxMgr.TYPE_MSGBOX, {
			title = i18n("title_info"),
			contentText = i18n("dorm3d_skin_equip", slot2, pg.dorm3d_resource[ShopConst.GetShopConfig(slot0).effect_args[1]].name),
			onConfirm = function ()
				slot0_1.viewComponent:ConfirmCurrentSkin()
			end,
			onClose = function ()
				slot0_1.viewComponent:CancelCurrentSkin()
			end
		})
	end

	slot0_1.handleDic = {
		[GAME.SHOPPING_DONE] = function (slot0, slot1)
			slot1_1(slot1:getBody().id)
		end,
		[GAME.APARTMENT_ROOM_INVITE_UNLOCK_DONE] = function (slot0, slot1)
			local slot2
			slot2 = slot1:getBody()

			slot1_1(Apartment.getGroupConfig(slot2.groupId, getProxy(ApartmentProxy):getRoom(slot2.roomId):getConfig("invite_cost")))
		end,
		[ApartmentProxy.UPDATE_APARTMENT] = function (slot0, slot1)
			slot0.viewComponent:SetApartment(getProxy(ApartmentProxy):getApartment(slot0.contextData.groupId))
			slot0.viewComponent:FlushSkinList()
		end
	}
end

slot0_0.remove = function(slot0)
end

return slot0_0
