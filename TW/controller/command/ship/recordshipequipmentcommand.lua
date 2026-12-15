local slot0, slot1_0
slot0 = class("RecordShipEquipmentCommand", pm.SimpleCommand)
slot1_0 = {
	"#FFFFFF",
	"#60a9ff",
	"#966af6",
	"#fff157",
	"#EE799F"
}

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot14, slot15, slot21, slot22, slot3_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4 = slot2.index
	slot5 = slot2.type

	if not slot5 then
		return
	end

	if not slot3_1 then
		return
	end

	if not slot4 then
		return
	end

	slot6 = getProxy(PlayerProxy):getData()
	slot7 = getProxy(BayProxy)
	slot8 = slot7:getShipById(slot3_1)

	slot8:getEquipmentRecord(slot6.id)

	slot9_1 = Clone(slot8.equipments)
	slot10 = slot8:GetSpWeaponRecord(slot6.id)

	if slot5 == 1 then
		for slot14, slot15 in ipairs(slot9_1) do
			slot8.equipmentRecords[slot4][slot14] = slot15 and slot15.id or -1
		end

		slot8:setEquipmentRecord(slot6.id, slot8.equipmentRecords)

		if not LOCK_SP_WEAPON then
			slot10[slot4] = slot8:GetSpWeapon()

			slot8:SetSpWeaponRecord(slot6.id, slot10)
		end

		slot7:updateShip(slot8)
	elseif slot5 == 2 then
		local slot12_1, slot13_1, slot16_1, slot17_1, slot18_1, slot19_1, slot20_1
		slot11 = getProxy(EquipmentProxy)
		slot12_1 = Clone(slot8.equipmentRecords[slot4])
		slot13_1 = slot10[slot4]

		if #slot12_1 == 0 or _.all(slot12_1, function (slot0)
			return slot0 == -1
		end) and slot13_1 == nil then
			return
		end

		slot14 = function(slot0, slot1)
			if slot9_1[slot0] and slot9_1[slot0].id == slot1 then
				return true
			end

			return false
		end

		slot15 = {}

		for slot19_1, slot20_1 in ipairs(slot12_1) do
			if slot20_1 ~= -1 then
				slot21 = slot11:getEquipmentById(slot20_1)

				if (not slot21 or slot21.count <= 0) and not slot14(slot19_1, slot20_1) then
					slot22 = Equipment.New({
						id = slot20_1
					})
					slot12_1[slot19_1] = slot11:getSameTypeEquipmentId(slot22) or 0

					table.insert(slot15, string.format("<color=%s>%s+%s</color>", slot1_0[slot22.config.rarity - 1], slot22.config.name, slot22.config.level - 1))
				end
			end
		end

		slot16_1 = slot8:GetSpWeapon()

		if slot13_1 then
			slot17_1 = slot13_1:GetConfigID()

			if not slot17_1 then
				slot17_1 = 0
			end
		end

		if slot16_1 then
			slot18_1 = slot16_1:GetConfigID()

			if not slot18_1 then
				slot18_1 = 0
			end
		end

		slot19_1 = nil

		if slot13_1 and slot17_1 ~= slot18_1 then
			slot19_1 = slot11:GetSameTypeSpWeapon(slot13_1)

			if not slot19_1 or slot19_1:GetConfigID() ~= slot17_1 then
				table.insert(slot15, string.format("<color=%s>%s+%s</color>", slot1_0[slot13_1:GetRarity()], slot13_1:GetName(), slot13_1:GetLevel() - 1))
			end
		end

		slot20_1 = function(slot0)
			local slot1
			slot1 = {}

			for slot5_2, slot6_2 in ipairs(slot0) do
				if not slot9_1[slot5_2] or slot9_1[slot5_2].id ~= slot6_2 then
					if slot6_2 == 0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("ship_quick_change_noequip"))
					elseif slot6_2 == -1 and slot9_1[slot5_2] then
						table.insert(slot1, function (slot0)
							slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
								shipId = slot3_1,
								pos = slot5_2,
								callback = slot0
							})
						end)
					elseif slot6_2 ~= -1 then
						table.insert(slot1, function (slot0)
							slot0_1:sendNotification(GAME.EQUIP_TO_SHIP, {
								equipmentId = slot6_2,
								shipId = slot3_1,
								pos = slot5_2,
								callback = slot0
							})
						end)
					end
				end
			end

			if not LOCK_SP_WEAPON then
				table.insert(slot1, function (slot0)
					if slot13_1 then
						if slot17_1 ~= slot18_1 then
							if not slot19_1 then
								pg.TipsMgr.GetInstance():ShowTips(i18n("ship_quick_change_noequip"))

								return
							else
								slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
									spWeaponUid = slot19_1:GetUID(),
									shipId = slot3_1,
									callback = slot0
								})

								return
							end
						end
					elseif slot16_1 then
						slot0_1:sendNotification(GAME.EQUIP_SPWEAPON_TO_SHIP, {
							shipId = slot3_1,
							callback = slot0
						})

						return
					end

					slot0()
				end)
			end

			seriesAsync(slot1)
		end

		if #slot15 > 0 then
			slot21 = ""
			slot22 = pg.MsgboxMgr.GetInstance()

			slot22:ShowMsgBox({
				content = i18n("no_found_record_equipment", #slot15 > 2 and table.concat(_.slice(slot15, 1, 2), "、") .. i18n("word_wait") or table.concat(slot15, "、")),
				onYes = function ()
					slot20_1(slot12_1)
				end
			})
		else
			slot20_1(slot12_1)
		end
	end

	slot0_1:sendNotification(GAME.RECORD_SHIP_EQUIPMENT_DONE, {
		shipId = slot3_1,
		index = slot4,
		type = slot5
	})
end

return slot0
