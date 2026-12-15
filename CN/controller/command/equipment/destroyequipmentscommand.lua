slot0 = class("DestroyEquipmentsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot11, slot12, slot13, slot14, slot3_1, slot4_1, slot5_1
	slot3_1 = {}
	slot4_1 = getProxy(EquipmentProxy)
	slot5_1 = nil

	for slot9, slot10 in ipairs(slot1:getBody().equipments) do
		slot11 = slot10[1]
		slot12 = slot10[2]
		slot13 = slot4_1:getEquipmentById(slot11)

		if not slot13 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_destroyEquipments_error_noEquip"))

			return
		end

		if slot13.count < slot12 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_destroyEquipments_error_notEnoughEquip"))

			return
		end

		table.insert(slot3_1, {
			id = slot11,
			count = slot12
		})

		if not slot5_1 then
			slot14 = false

			if slot13:isImportance() then
				slot14 = true
			end

			if EquipmentRarity.Gold <= slot13:getConfig("rarity") then
				slot14 = true
			end

			if slot13:getConfig("id") % 20 >= 10 then
				slot14 = true
			end

			slot5_1 = slot14 and slot11
		end
	end

	slot6 = {}

	if slot5_1 then
		table.insert(slot6, function (slot0)
			local slot1
			slot1 = pg.SecondaryPWDMgr

			slot1:LimitedOperation(slot1.RESOLVE_EQUIPMENT, slot5_1, slot0)
		end)
	end

	seriesAsync(slot6, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(14008, {
			equip_list = slot3_1
		}, 14009, function (slot0)
			local slot2, slot5, slot9, slot10
			if slot0.result == 0 then
				local slot3_3, slot4_3
				slot2 = getProxy(PlayerProxy):getData()
				slot3_3 = {}
				slot4_3 = 0

				slot5 = function(slot0, slot1)
					local slot2, slot3, slot10
					print("remove: " .. slot0 .. " " .. slot1)

					slot2 = slot4_1:getEquipmentById(slot0)

					slot4_1:removeEquipmentById(slot0, slot1)

					slot3 = slot2:getConfig("destory_item") or {}
					slot4_3 = slot4_3 + (slot2:getConfig("destory_gold") or 0) * slot1

					for slot8, slot9 in ipairs(slot3) do
						slot10 = false

						for slot14, slot15 in ipairs(slot3_3) do
							if slot9[1] == slot3_3[slot14].id then
								slot3_3[slot14].count = slot3_3[slot14].count + slot9[2] * slot1
								slot10 = true

								break
							end
						end

						if not slot10 then
							table.insert(slot3_3, Drop.New({
								type = DROP_TYPE_ITEM,
								id = slot9[1],
								count = slot9[2] * slot1
							}))
						end
					end
				end

				slot0_1:sendNotification(EquipmentMediator.NO_UPDATE)

				for slot9, slot10 in ipairs(slot3_1) do
					slot5(slot10.id, slot10.count)
				end

				slot9 = {
					id = 1
				}
				slot10 = DROP_TYPE_RESOURCE
				slot9.type = slot10
				slot9.count = slot4_3

				table.insert(slot3_3, Drop.New(slot9))

				for slot9, slot10 in ipairs(slot3_3) do
					slot0_1:sendNotification(GAME.ADD_ITEM, slot10)
				end

				if not LOCK_QUOTA_SHOP then
					getProxy(ShopsProxy):updateQuotaShop(QuotaShop.New())
				end

				slot0_1:sendNotification(GAME.DESTROY_EQUIPMENTS_DONE, slot3_3)

				return
			end

			pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_destroyEquipments", slot0.result))
		end)
	end)
end

return slot0
