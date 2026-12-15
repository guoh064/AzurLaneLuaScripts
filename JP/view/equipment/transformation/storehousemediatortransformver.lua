local slot0_0
slot0_0 = class("StoreHouseMediatorTransformVer", import("view.base.ContextMediator"))
slot0_0.ON_DESTROY = "EquipmentMediator:ON_DESTROY"
slot0_0.ON_UNEQUIP_EQUIPMENT = "EquipmentMediator:ON_UNEQUIP_EQUIPMENT"
slot0_0.OPEN_DESIGN = "EquipmentMediator:OPEN_DESIGN"
slot0_0.CLOSE_DESIGN_LAYER = "EquipmentMediator:CLOSE_DESIGN_LAYER"
slot0_0.BATCHDESTROY_MODE = "EquipmentMediator:BATCHDESTROY_MODE"
slot0_0.ON_EQUIPMENT_SKIN_INFO = "EquipmentMediator:ON_EQUIPMENT_SKIN_INFO"
slot0_0.ON_UNEQUIP_EQUIPMENT_SKIN = "EquipmentMediator:ON_UNEQUIP_EQUIPMENT_SKIN"
slot0_0.ON_USE_ITEM = "EquipmentMediator:ON_USE_ITEM"
slot0_0.NO_UPDATE = "EquipmentMediator:NO_UPDATE"
slot0_0.ITEM_GO_SCENE = "item go scene"
slot0_0.OPEN_EQUIPSKIN_INDEX_LAYER = "EquipmentMediator:OPEN_EQUIPSKIN_INDEX_LAYER"
slot0_0.OPEN_EQUIPMENT_INDEX = "OPEN_EQUIPMENT_INDEX"

slot0_0.register = function(slot0_1)
	if not slot0_1.contextData.warp then
		slot0_1.contextData.warp = getProxy(SettingsProxy):getEquipSceneIndex()
	end

	slot0_1:bind(slot0_0.ITEM_GO_SCENE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.GO_SCENE, slot1, slot2)
	end)
	slot0_1:bind(slot0_0.ON_USE_ITEM, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.USE_ITEM, {
			id = slot1,
			count = slot2,
			arg = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_DESTROY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.DESTROY_EQUIPMENTS, {
			equipments = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP_EQUIPMENT, function (slot0)
		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
	end)
	slot0_1:bind(slot0_0.OPEN_DESIGN, function (slot0)
		if getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(EquipmentDesignMediator) then
			return
		end

		slot0_1:addSubLayers(Context.New({
			viewComponent = EquipmentDesignLayer,
			mediator = EquipmentDesignMediator,
			data = {
				groupName = slot0_1.viewComponent:getGroupName()
			}
		}))
	end)
	slot0_1:bind(slot0_0.CLOSE_DESIGN_LAYER, function (slot0)
		local slot3
		slot3 = getProxy(ContextProxy):getContextByMediator(EquipmentMediator):getContextByMediator(EquipmentDesignMediator)

		if slot3 then
			slot0_1:sendNotification(GAME.REMOVE_LAYERS, {
				context = slot3
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_EQUIPMENT_SKIN_INFO, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = EquipmentSkinMediator,
			viewComponent = EquipmentSkinLayer,
			data = {
				skinId = slot1,
				shipId = slot0_1.contextData.shipId,
				mode = slot0_1.contextData.shipId and EquipmentSkinLayer.REPLACE or EquipmentSkinLayer.DISPLAY,
				oldShipInfo = slot3,
				pos = slot2
			}
		}))
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP_EQUIPMENT_SKIN, function (slot0)
		slot0_1:sendNotification(GAME.EQUIP_EQUIPMENTSKIN_TO_SHIP, {
			equipmentSkinId = 0,
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPSKIN_INDEX_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = IndexMediator,
			viewComponent = IndexLayer,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_EQUIPMENT_INDEX, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)

	slot0_1.canUpdate = true

	slot0_1.viewComponent:OnMediatorRegister()

	slot0_1.equipmentProxy = getProxy(EquipmentProxy)

	slot0_1.viewComponent:setSources(slot0_1.contextData.sourceVOs)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		slot0_0.NO_UPDATE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot3
	slot3 = slot1:getBody()

	if slot1:getName() == slot0_0.NO_UPDATE then
		slot0.canUpdate = false
	end
end

slot0_0.remove = function(slot0)
	getProxy(SettingsProxy):setEquipSceneIndex(slot0.contextData.warp)
end

return slot0_0
