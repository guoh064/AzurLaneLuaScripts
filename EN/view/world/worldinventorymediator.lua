local slot0_0
slot0_0 = class("WorldInventoryMediator", import("..base.ContextMediator"))
slot0_0.OnUseItem = "WorldInventoryMediator.OnUseItem"
slot0_0.OnMap = "WorldInventoryMediator.OnMap"
slot0_0.OnOpenAllocateLayer = "WorldInventoryMediator.OnOpenAllocateLayer"
slot0_0.OPEN_MODULEINFO_LAYER = "WorldInventoryMediator:OPEN_MODULEINFO_LAYER"
slot0_0.OPEN_EQUIPMENT_INDEX = "OPEN_EQUIPMENT_INDEX"

slot0_0.register = function(slot0_1)
	local slot1, slot4
	slot0_1:bind(slot0_0.OnUseItem, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.WORLD_ITEM_USE, {
			itemID = slot1,
			count = slot2 or 1,
			args = slot3
		})
	end)
	slot0_1:bind(slot0_0.OnMap, function (slot0, slot1)
		local slot2, slot3
		slot2 = nowWorld():FindTreasureEntrance(slot1)
		slot3 = nil

		for slot7, slot8 in ipairs(slot2.config.teasure_chapter) do
			if slot1 == slot8[1] then
				slot3 = slot8[2]

				break
			end
		end

		slot0_1:sendNotification(slot0_0.OnMap, {
			entrance = slot2,
			mapId = slot3
		})
	end)
	slot0_1:bind(slot0_0.OnOpenAllocateLayer, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = WorldAllocateMediator,
			viewComponent = WorldAllocateLayer,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_MODULEINFO_LAYER, function (slot0, slot1, slot2, slot3, slot4, slot5)
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENT_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)

	slot1 = nowWorld()

	slot0_1.viewComponent:setInventoryProxy(slot1:GetInventoryProxy())
	slot0_1.viewComponent:setWorldFleet(slot1:GetFleets())

	slot4 = getProxy(EquipmentProxy):getEquipments(true)

	for slot8, slot9 in ipairs(getProxy(BayProxy):getEquipsInShips()) do
		table.insert(slot4, slot9)
	end

	slot0_1.viewComponent:setEquipments(slot4)
	slot0_1.viewComponent:SetMaterials(getProxy(BagProxy):GetItemsByCondition({
		is_world = 1
	}))
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		EquipmentProxy.EQUIPMENT_UPDATED,
		GAME.USE_ITEM_DONE,
		GAME.DESTROY_EQUIPMENTS_DONE,
		BagProxy.ITEM_UPDATED,
		slot0_0.BATCHDESTROY_MODE,
		GAME.REVERT_EQUIPMENT_DONE,
		GAME.FRAG_SELL_DONE,
		GAME.TRANSFORM_EQUIPMENT_AWARD_FINISHED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == EquipmentProxy.EQUIPMENT_UPDATED then
		slot0.viewComponent:setEquipment(slot3)
	elseif slot2 == GAME.USE_ITEM_DONE then
		if #slot3.drops ~= 0 then
			slot0.viewComponent:emit(BaseUI.ON_AWARD, {
				animation = true,
				items = slot3.drops
			})
		end
	elseif slot2 == GAME.FRAG_SELL_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
	elseif slot2 == GAME.DESTROY_EQUIPMENTS_DONE then
		if table.getCount(slot3) ~= 0 then
			slot0.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3
			})
		end
	elseif slot2 == BagProxy.ITEM_UPDATED then
		if slot0.canUpdate then
			slot0.viewComponent:SetMaterials(getProxy(BagProxy):GetItemsByCondition({
				is_world = 1
			}))
		end
	elseif slot2 == GAME.REVERT_EQUIPMENT_DONE then
		if table.getCount(slot3.awards) > 0 then
			slot0.viewComponent:emit(BaseUI.ON_AWARD, {
				items = slot3.awards
			})
		end
	elseif slot2 == GAME.TRANSFORM_EQUIPMENT_AWARD_FINISHED then
		slot0:getViewComponent():Scroll2Equip(slot3.newEquip)
	end
end

return slot0_0
