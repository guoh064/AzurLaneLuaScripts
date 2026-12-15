slot0 = class("MetaCharActiveEnergyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot9, slot10, slot15, slot4_1, slot5_1, slot6_1, slot8_1, slot11_1, slot12_1, slot13_1, slot14_1
	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot4_1:getShipById(slot1:getBody().shipId)

	if not slot5_1 then
		return
	end

	slot6_1 = slot5_1:getMetaCharacter()
	slot7 = slot6_1:getBreakOutInfo()
	slot8_1 = slot7:getNextInfo()

	if not slot8_1 then
		return
	end

	slot9, slot10 = slot7:getLimited()

	if slot5_1.level < slot9 or slot6_1:getCurRepairExp() < slot10 then
		pg.TipsMgr.GetInstance():ShowTips("level or repair progress is not enough")

		return
	end

	slot11_1, slot12_1 = slot7:getConsume()
	slot13_1 = getProxy(PlayerProxy):getData()

	if slot13_1.gold < slot11_1 then
		pg.TipsMgr.GetInstance():ShowTips("gold not enough")

		return
	end

	slot14_1 = getProxy(BagProxy)

	if _.any(slot12_1, function (slot0)
		return slot14_1:getItemCountById(slot0.itemId) < slot0.count
	end) then
		pg.TipsMgr.GetInstance():ShowTips("item not enough")

		return
	end

	print("63303 meta energy", slot5_1.id)

	slot15 = pg.ConnectionMgr.GetInstance()

	slot15:Send(63303, {
		ship_id = slot5_1.id
	}, 63304, function (slot0)
		local slot1, slot2, slot3, slot7
		if slot0.result == 0 then
			print("63304 meta energy success", slot5_1.id)

			slot1 = Clone(slot5_1)

			slot0_1:updateStar(slot5_1, slot1.configId, slot8_1.id)
			slot4_1:updateShip(slot5_1)

			slot2 = getProxy(CollectionProxy)
			slot3 = slot2:getShipGroup(slot1.groupId)

			if slot3 then
				slot3.star = slot5_1:getStar()

				slot2:updateShipGroup(slot3)
			end

			slot7 = slot11_1

			slot13_1:consume({
				gold = slot7
			})
			getProxy(PlayerProxy):updatePlayer(slot13_1)

			for slot7, slot8 in pairs(slot12_1) do
				slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.New({
					type = DROP_TYPE_ITEM,
					id = slot8.itemId,
					count = slot8.count
				}))
			end

			getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot6_1.id):updateShip(slot5_1)
			slot0_1:sendNotification(GAME.ENERGY_META_ACTIVATION_DONE, {
				newShip = slot5_1,
				oldShip = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

slot0.updateStar = function(slot0, slot1, slot2, slot3)
	local slot4
	slot1.configId = slot3
	slot4 = pg.ship_data_template[slot1.configId]

	for slot8, slot9 in ipairs(slot4.buff_list) do
		if not slot1.skills[slot9] then
			slot1.skills[slot9] = {
				exp = 0,
				level = 1,
				id = slot9
			}
		end
	end

	slot1:updateMaxLevel(slot4.max_level)

	for slot9, slot10 in ipairs(pg.ship_data_template[slot2].buff_list) do
		if not table.contains(slot4.buff_list, slot10) then
			slot1.skills[slot10] = nil
		end
	end
end

return slot0
