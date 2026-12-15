slot0 = class("UpGradeEquipmentCommands", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot10, slot11, slot12, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.pos
	slot5_1 = slot2.equipmentId
	slot6_1 = slot2.target
	slot7_1 = slot2.materials
	slot8_1 = slot2.consume
	slot9 = nil

	if slot3_1 then
		slot9 = getProxy(BayProxy):getShipById(slot3_1):getEquip(slot4_1)

		assert(slot9, "can not find equipment at ship.")
	else
		slot9 = getProxy(EquipmentProxy):getEquipmentById(slot5_1)

		assert(slot9, "can not find equipment: " .. slot5_1)
	end

	if not Equipment.canUpgrade(slot9.configId) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_max_level"))

		return
	end

	slot10 = slot3_1 and 14002 or 14004
	slot11 = slot3_1 and 14003 or 14005
	slot12 = slot3_1 and {
		ship_id = slot3_1,
		pos = slot4_1,
		lv = slot6_1:getConfig("level") - slot9:getConfig("level")
	}

	pg.ConnectionMgr.GetInstance():Send(slot10, slot12 or {
		equip_id = slot5_1,
		lv = slot6_1:getConfig("level") - slot9:getConfig("level")
	}, slot11, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6
		if slot0.result == 0 then
			slot1 = getProxy(BayProxy)
			slot2 = getProxy(BagProxy)
			slot3 = getProxy(EquipmentProxy)
			slot4 = getProxy(PlayerProxy)
			slot5, slot6 = nil

			if slot3_1 then
				slot5 = slot1:getShipById(slot3_1)
				slot6 = slot5:getEquip(slot4_1)
			else
				slot6 = slot3:getEquipmentById(slot5_1)
			end

			reducePlayerOwn(Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResGold,
				count = slot8_1
			}))

			for slot10, slot11 in ipairs(slot7_1) do
				reducePlayerOwn(slot11)
			end

			if slot5 then
				slot5:updateEquip(slot4_1, slot6_1)
				slot1:updateShip(slot5)
			elseif slot6 then
				slot3:removeEquipmentById(slot6.id, 1)
				slot3:addEquipmentById(slot6_1.id, 1, true)
			end

			slot0_1:sendNotification(GAME.UPGRADE_EQUIPMENTS_DONE, {
				ship = slot5,
				equip = slot6,
				newEquip = slot6_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_upgrade_erro", slot0.result))
		end
	end)
end

return slot0
