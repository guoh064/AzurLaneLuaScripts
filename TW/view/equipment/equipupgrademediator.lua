local slot0_0
slot0_0 = class("EquipUpgradeMediator", import("..base.ContextMediator"))
slot0_0.EQUIPMENT_UPGRDE = "EquipUpgradeMediator:EQUIPMENT_UPGRDE"
slot0_0.REPLACE_EQUIP = "EquipUpgradeMediator:REPLACE_EQUIP"

slot0_0.register = function(slot0_1)
	local slot1, slot2, slot3
	slot0_1:bind(slot0_0.EQUIPMENT_UPGRDE, function (slot0, slot1, slot2, slot3)
		pg.UIMgr.GetInstance():LoadingOn()
		slot0_1:sendNotification(GAME.UPGRADE_EQUIPMENTS, {
			shipId = slot0_1.contextData.shipId,
			pos = slot0_1.contextData.pos,
			equipmentId = slot0_1.contextData.equipmentId,
			target = slot1,
			materials = slot2,
			consume = slot3
		})
	end)

	slot1 = slot0_1.contextData.shipId

	if slot1 ~= nil then
		slot3 = getProxy(BayProxy):getShipById(slot1)
		slot0_1.contextData.shipVO = slot3
		slot0_1.contextData.equipmentVO = slot3:getEquip(slot0_1.contextData.pos)
	else
		slot2 = slot0_1.contextData.equipmentId

		if slot2 ~= nil then
			slot0_1.contextData.equipmentVO = getProxy(EquipmentProxy):getEquipmentById(slot2)
		end
	end
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.UPGRADE_EQUIPMENTS_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == GAME.UPGRADE_EQUIPMENTS_DONE then
		slot6 = slot3.newEquip
		slot0.contextData.shipVO = slot3.ship
		slot0.contextData.equipmentVO = slot6

		slot0.viewComponent:updateAll()
		slot0.viewComponent:upgradeFinish(slot3.equip, slot6)
		pg.UIMgr.GetInstance():LoadingOff()
	end
end

return slot0_0
