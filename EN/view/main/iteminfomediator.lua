local slot0_0
slot0_0 = class("ItemInfoMediator", import("..base.ContextMediator"))
slot0_0.USE_ITEM = "ItemInfoMediator:USE_ITEM"
slot0_0.COMPOSE_ITEM = "ItemInfoMediator:COMPOSE_ITEM"
slot0_0.SELL_BLUEPRINT = "sell blueprint"
slot0_0.EXCHANGE_LOVE_LETTER_ITEM = "ItemInfoMediator.EXCHANGE_LOVE_LETTER_ITEM"
slot0_0.REPAIR_LOVE_LETTER_ITEM = "ItemInfoMediator.REPAIR_LOVE_LETTER_ITEM"
slot0_0.CHECK_LOVE_LETTER_MAIL = "ItemInfoMediator.CHECK_LOVE_LETTER_MAIL"
slot0_0.REPAIR_LOVE_LETTER_MAIL = "ItemInfoMediator.REPAIR_LOVE_LETTER_MAIL"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SELL_BLUEPRINT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.FRAG_SELL, {
			slot1
		})
	end)
	slot0_1:bind(slot0_0.USE_ITEM, function (slot0, slot1_2, slot2_2)
		local slot3_2
		slot3_2 = getProxy(BagProxy):getItemById(slot1_2)

		if not UseItemCommand.Check(slot3_2, slot2_2) then
			slot0_1.viewComponent:closeView()

			return
		end

		slot0_1.viewComponent:PlayOpenBox(slot3_2:getConfig("display_effect"), function ()
			slot0_1:sendNotification(GAME.USE_ITEM, {
				id = slot1_2,
				count = slot2_2,
				isEquipBox = slot3_2:getConfig("type") == Item.EQUIPMENT_BOX_TYPE_5
			})
		end)
	end)
	slot0_1:bind(slot0_0.COMPOSE_ITEM, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.COMPOSE_ITEM, {
			id = slot1,
			count = slot2
		})
	end)
	slot0_1:bind(slot0_0.EXCHANGE_LOVE_LETTER_ITEM, function (slot0, slot1)
		slot0_1:sendNotification(GAME.EXCHANGE_LOVE_LETTER_ITEM, {
			activity_id = slot1
		})
	end)
	slot0_1:bind(slot0_0.REPAIR_LOVE_LETTER_ITEM, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = LoveLetterSelectCharMediator,
			viewComponent = LoveLetterSelectCharLayer,
			data = {
				isRepair = true,
				itemVO = slot1
			}
		}))
	end)
	slot0_1:bind(slot0_0.CHECK_LOVE_LETTER_MAIL, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.LOVE_ITEM_MAIL_CHECK, {
			item_id = slot1,
			group_id = slot2
		})
	end)
	slot0_1:bind(slot0_0.REPAIR_LOVE_LETTER_MAIL, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.LOVE_ITEM_MAIL_REPAIR, {
			item_id = slot1,
			year = slot2,
			group_id = slot3
		})
	end)
	slot0_1.viewComponent:setDrop(slot0_1.contextData.drop)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		BagProxy.ITEM_UPDATED,
		GAME.USE_ITEM_DONE,
		GAME.FRAG_SELL_DONE,
		GAME.LOVE_ITEM_MAIL_CHECK_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == BagProxy.ITEM_UPDATED then
		slot4 = slot0.viewComponent.itemVO

		if slot3.id == slot4.id then
			if slot3.count <= 0 or slot4.extra and not getProxy(BagProxy):hasExtraData(slot4.id, slot4.extra) then
				slot0.viewComponent:closeView()
			else
				slot0.viewComponent:setItem(Drop.New({
					type = DROP_TYPE_ITEM,
					id = slot3.id,
					count = slot3.count,
					extra = slot3.extra
				}))
			end
		end
	elseif slot2 == GAME.USE_ITEM_DONE then
		slot0.viewComponent:SetOperateCount(1)
	elseif slot2 == GAME.FRAG_SELL_DONE then
		slot0.viewComponent:SetOperateCount(1)
	elseif slot2 == GAME.LOVE_ITEM_MAIL_CHECK_DONE then
		slot0.viewComponent:setDrop(slot0.contextData.drop)
	end
end

return slot0_0
