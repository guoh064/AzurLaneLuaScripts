local slot0_0
slot0_0 = class("EquipCodeShareMediator", import("..base.ContextMediator"))
slot0_0.OPEN_TAG_INDEX = "EquipCodeShareMediator.OPEN_TAG_INDEX"
slot0_0.LIKE_EQUIP_CODE = "EquipCodeShareMediator.LIKE_EQUIP_CODE"
slot0_0.IMPEACH_EQUIP_CODE = "EquipCodeShareMediator.IMPEACH_EQUIP_CODE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.IMPEACH_EQUIP_CODE, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.EQUIP_CODE_IMPEACH, {
			groupId = slot1,
			shareId = slot2,
			type = slot3
		})
	end)
	slot0_1:bind(slot0_0.LIKE_EQUIP_CODE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.EQUIP_CODE_LIKE, {
			groupId = slot1,
			shareId = slot2
		})
	end)
	slot0_1:bind(slot0_0.OPEN_TAG_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1.viewComponent:setShipGroup(getProxy(CollectionProxy):getShipGroup(slot0_1.contextData.shipGroupId))
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[GAME.EQUIP_CODE_LIKE_DONE] = function (slot0, slot1)
			slot2 = slot1:getBody()

			slot0.viewComponent:refreshLikeCommand(slot2.shareId, slot2.like)
		end
	}
end

return slot0_0
