local slot0_0
slot0_0 = class("NewEducateMapMediator", import("view.newEducate.base.NewEducateContextMediator"))
slot0_0.ON_SITE_NORMAL = "NewEducateMapMediator.ON_SITE_NORMAL"
slot0_0.ON_SITE_EVENT = "NewEducateMapMediator.ON_SITE_EVENT"
slot0_0.ON_SITE_SHIP = "NewEducateMapMediator.ON_SITE_SHIP"
slot0_0.ON_SHOPPING = "NewEducateMapMediator.ON_SHOPPING"
slot0_0.ON_REFRESH_SHOP = "NewEducateMapMediator.ON_REFRESH_SHOP"
slot0_0.ON_UPGRADE_NORMAL = "NewEducateMapMediator.ON_UPGRADE_NORMAL"
slot0_0.ON_SHIP_UPGRADE_LEVEL = "NewEducateMapMediator.ON_SHIP_UPGRADE_LEVEL"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_SITE_NORMAL, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_NORMAL, {
			id = slot0_1.contextData.char.id,
			normalId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SITE_EVENT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_EVENT, {
			id = slot0_1.contextData.char.id,
			eventId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SITE_SHIP, function (slot0, slot1)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_SHIP, {
			id = slot0_1.contextData.char.id,
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_SHOPPING, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_SHOPPING, {
			id = slot0_1.contextData.char.id,
			goodId = slot1,
			num = slot2 or 1
		})
	end)
	slot0_1:bind(slot0_0.ON_REFRESH_SHOP, function (slot0)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_SHOP, {
			id = slot0_1.contextData.char.id
		})
	end)
	slot0_1:bind(slot0_0.ON_UPGRADE_NORMAL, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.NEW_EDUCATE_UPGRADE_NORMAL_SITE, {
			id = slot0_1.contextData.char.id,
			normalId = slot1,
			callback = slot2
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NewEducateProxy.RESOURCE_UPDATED,
		NewEducateProxy.ATTR_UPDATED,
		NewEducateProxy.PERSONALITY_UPDATED,
		NewEducateProxy.TALENT_UPDATED,
		NewEducateProxy.STATUS_UPDATED,
		NewEducateProxy.TAROT_UPDATED,
		GAME.NEW_EDUCATE_NODE_START,
		GAME.NEW_EDUCATE_NEXT_NODE,
		GAME.NEW_EDUCATE_SHOPPING_DONE,
		GAME.NEW_EDUCATE_REFRESH_SHOP_DONE,
		GAME.NEW_EDUCATE_REFRESH_DONE,
		GAME.NEW_EDUCATE_MAP_NORMAL_DONE,
		GAME.NEW_EDUCATE_MAP_EVENT_DONE,
		GAME.NEW_EDUCATE_MAP_SHIP_DONE,
		GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM,
		slot0_0.ON_SHIP_UPGRADE_LEVEL
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == NewEducateProxy.RESOURCE_UPDATED then
		slot0_1.viewComponent:OnResUpdate()
	elseif slot2 == NewEducateProxy.ATTR_UPDATED then
		slot0_1.viewComponent:OnAttrUpdate()
	elseif slot2 == NewEducateProxy.PERSONALITY_UPDATED then
		slot0_1.viewComponent:OnPersonalityUpdate(slot3_1.number, slot3_1.oldTag)
	elseif slot2 == NewEducateProxy.TALENT_UPDATED then
		slot0_1.viewComponent:OnTalentUpdate()
	elseif slot2 == NewEducateProxy.STATUS_UPDATED then
		slot0_1.viewComponent:OnStatusUpdate()
	elseif slot2 == NewEducateProxy.TAROT_UPDATED then
		slot0_1.viewComponent:OnTarotUpdate()
	elseif slot2 == GAME.NEW_EDUCATE_NODE_START then
		slot0_1.viewComponent:OnNodeStart(slot3_1.node)
	elseif slot2 == GAME.NEW_EDUCATE_NEXT_NODE then
		slot0_1.viewComponent:OnNextNode(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_SHOPPING_DONE then
		seriesAsync({
			function (slot0)
				if not slot3_1.isUpgradeEntry then
					slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
						items = slot3_1.drops,
						removeFunc = slot0
					})
				else
					slot0()
				end
			end
		}, function ()
			slot0_1.viewComponent:OnShoppingDone()
		end)
	elseif slot2 == GAME.NEW_EDUCATE_REFRESH_SHOP_DONE then
		slot0_1.viewComponent:OnRefreshShopDone()
	elseif slot2 == GAME.NEW_EDUCATE_REFRESH_DONE then
		slot0_1.viewComponent:emit(NewEducateBaseUI.GO_SCENE, SCENE.NEW_EDUCATE, {
			id = slot3_1.id
		})
	elseif slot2 == GAME.NEW_EDUCATE_MAP_NORMAL_DONE then
		slot0_1:StartNodeWithCheckDrops(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_MAP_EVENT_DONE then
		slot0_1:StartNodeWithCheckDrops(slot3_1)
	elseif slot2 == GAME.NEW_EDUCATE_MAP_SHIP_DONE then
		slot0_1:StartNodeWithCheckDrops(slot3_1)
	elseif slot2 == slot0_0.ON_SHIP_UPGRADE_LEVEL then
		slot0_1.viewComponent:UpdateShipLv()
	elseif slot2 == GAME.NEW_EDUCATE_CHECK_PRIORITY_FSM then
		slot0_1:CheckPriorityState()
	end
end

slot0_0.StartNodeWithCheckDrops = function(slot0_1, slot1_1)
	if #slot1_1.drops == 0 then
		slot0_1.viewComponent:OnNodeStart(slot1_1.node)
	else
		slot0_1.viewComponent:emit(NewEducateBaseUI.ON_DROP, {
			items = slot1_1.drops,
			removeFunc = function ()
				slot0_1.viewComponent:OnNodeStart(slot1_1.node)
			end
		})
	end
end

return slot0_0
