local slot0_0
slot0_0 = class("EquipmentInfoMediator", import("..base.ContextMediator"))
slot0_0.TYPE_DEFAULT = 1
slot0_0.TYPE_SHIP = 2
slot0_0.TYPE_REPLACE = 3
slot0_0.TYPE_DISPLAY = 4
slot0_0.SHOW_UNIQUE = {
	1,
	2,
	3,
	4
}
slot0_0.ON_DESTROY = "EquipmentInfoMediator:ON_DESTROY"
slot0_0.ON_EQUIP = "EquipmentInfoMediator:ON_EQUIP"
slot0_0.ON_INTENSIFY = "EquipmentInfoMediator.ON_INTENSIFY"
slot0_0.ON_CHANGE = "EquipmentInfoMediator.ON_CHANGE"
slot0_0.ON_UNEQUIP = "EquipmentInfoMediator:ON_UNEQUIP"
slot0_0.ON_REVERT = "EquipmentInfoMediator:ON_REVERT"
slot0_0.ON_MOVE = "EquipmentInfoMediator:ON_MOVE"
slot0_0.OPEN_LAYER = "OPEN LAYER"

slot0_0.register = function(slot0_1)
	local slot3, slot4, slot5
	if getProxy(ContextProxy):getCurrentContext().scene == SCENE.EQUIPSCENE then
		slot0_1.viewComponent.fromEquipmentView = true
	end

	slot0_1:bind(slot0_0.ON_DESTROY, function (slot0, slot1)
		slot0_1:sendNotification(GAME.DESTROY_EQUIPMENTS, {
			equipments = {
				{
					slot0_1.contextData.equipmentId,
					slot1
				}
			}
		})
	end)
	slot0_1:bind(slot0_0.ON_EQUIP, function (slot0)
		local slot3, slot4
		if slot0_1.contextData.oldShipId then
			slot3, slot4 = ShipStatus.ShipStatusCheck("onModify", getProxy(BayProxy):getShipById(slot0_1.contextData.oldShipId))

			if not slot3 then
				pg.TipsMgr.GetInstance():ShowTips(slot4)
			else
				if slot0_1.viewComponent.fromEquipmentView then
					slot0_1:sendNotification(EquipmentMediator.NO_UPDATE)
				end

				slot0_1:sendNotification(GAME.EQUIP_FROM_SHIP, {
					equipmentId = slot0_1.contextData.equipmentId,
					shipId = slot0_1.contextData.shipId,
					pos = slot0_1.contextData.pos,
					oldShipId = slot0_1.contextData.oldShipId,
					oldPos = slot0_1.contextData.oldPos
				})
			end
		else
			if slot0_1.viewComponent.fromEquipmentView then
				slot0_1:sendNotification(EquipmentMediator.NO_UPDATE)
			end

			slot0_1:sendNotification(GAME.EQUIP_TO_SHIP, {
				equipmentId = slot0_1.contextData.equipmentId,
				shipId = slot0_1.contextData.shipId,
				pos = slot0_1.contextData.pos
			})
		end
	end)
	slot0_1:bind(slot0_0.ON_UNEQUIP, function (slot0)
		slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos
		})
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
	end)
	slot0_1:bind(slot0_0.ON_INTENSIFY, function (slot0)
		local slot1
		slot1 = slot0_1

		slot1:addSubLayers(Context.New({
			mediator = EquipUpgradeMediator,
			viewComponent = EquipUpgradeLayer,
			data = {
				equipmentId = slot0_1.contextData.equipmentId,
				shipId = slot0_1.contextData.shipId,
				pos = slot0_1.contextData.pos
			}
		}), true, function ()
			slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		end)
	end)
	slot0_1:bind(slot0_0.ON_CHANGE, function (slot0)
		local slot1, slot3, slot5, slot2_2
		slot1 = getProxy(BayProxy)
		slot2_2 = slot1:getShipById(slot0_1.contextData.shipId)
		slot3 = getProxy(EquipmentProxy)
		slot5 = slot1:getEquipsInShips(function (slot0, slot1)
			return slot2_2.id ~= slot1 and not slot2_2:isForbiddenAtPos(slot0, slot0_1.contextData.pos)
		end)

		for slot9, slot10 in ipairs(slot3:getEquipments(true)) do
			if not slot2_2:isForbiddenAtPos(slot10, slot0_1.contextData.pos) then
				table.insert(slot5, slot10)
			end
		end

		_.each(slot5, function (slot0)
			if not slot2_2:canEquipAtPos(slot0, slot0_1.contextData.pos) then
				slot0.mask = true
			end
		end)
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
			lock = true,
			equipmentVOs = slot5,
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos,
			warp = StoreHouseConst.WARP_TO_WEAPON,
			mode = StoreHouseConst.EQUIPMENT
		})
	end)
	slot0_1:bind(slot0_0.ON_REVERT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.REVERT_EQUIPMENT, {
			id = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_MOVE, function (slot0, slot1)
		slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			page = 2,
			shipId = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_LAYER, function (slot0, ...)
		slot0_1:addSubLayers(...)
	end)

	if slot0_1.contextData.equipment then
		slot0_1.viewComponent:setEquipment(slot0_1.contextData.equipment)
	else
		slot4 = slot0_1.contextData.equipmentId
		slot5 = getProxy(EquipmentProxy):getEquipmentById(slot4) or slot4 and slot4 > 0 and Equipment.New({
			id = slot4
		}) or nil

		slot0_1.viewComponent:setEquipment(slot5)
	end

	slot3 = getProxy(BayProxy)

	slot0_1.viewComponent:setShip(slot0_1.contextData.shipVO or slot3:getShipById(slot0_1.contextData.shipId), slot0_1.contextData.oldShipId and slot3:getShipById(slot0_1.contextData.oldShipId) or nil)
	slot0_1.viewComponent:setPlayer(getProxy(PlayerProxy):getData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.DESTROY_EQUIPMENTS_DONE,
		GAME.EQUIP_TO_SHIP_DONE,
		GAME.REVERT_EQUIPMENT_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.DESTROY_EQUIPMENTS_DONE or slot2 == GAME.EQUIP_TO_SHIP_DONE or slot2 == GAME.REVERT_EQUIPMENT_DONE then
		slot0.viewComponent:emit(BaseUI.ON_CLOSE)
	end
end

return slot0_0
