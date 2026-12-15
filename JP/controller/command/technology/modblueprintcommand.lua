slot0 = class("ModBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot13, slot14, slot15, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot12_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.count
	slot4_1 = slot2.id
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getBluePrintById(slot4_1)

	if not slot6_1 then
		return
	end

	if not slot6_1:isUnlock() then
		return
	end

	slot7_1 = slot6_1:getConfig("strengthen_item")

	if getProxy(BagProxy):getItemCountById(slot7_1) < slot3_1 then
		return
	end

	if slot3_1 == 0 then
		return
	end

	if slot6_1:isMaxLevel() and slot6_1:isMaxFateLevel() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_max_level_tip"))

		return
	end

	slot11 = Clone(slot6_1)

	slot11:addExp(slot3_1 * slot6_1:getItemExp())

	slot12_1 = getProxy(BayProxy)
	slot13 = slot12_1:getShipById(slot6_1.shipId)
	slot14 = slot11.fateLevel > 0 and slot11:getFateStrengthenConfig(slot11.fateLevel)
	slot14 = slot14 or slot11:getStrengthenConfig(math.max(slot11.level, 1))

	if slot13.level < slot14.need_lv then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buleprint_need_level_tip", slot14.need_lv))

		return
	end

	slot15 = pg.ConnectionMgr.GetInstance()

	slot15:Send(63204, {
		ship_id = slot6_1.shipId,
		count = slot3_1
	}, 63205, function (slot0)
		local slot1, slot3, slot7, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot21
		if slot0.result == 0 then
			slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.New({
				type = DROP_TYPE_ITEM,
				count = slot3_1,
				id = slot7_1
			}))

			slot1 = Clone(slot6_1)

			slot6_1:addExp(slot6_1:getItemExp() * slot3_1)

			if slot1.level < slot6_1.level then
				for slot6 = slot1.level + 1, slot6_1.level do
					slot7 = slot6_1:getStrengthenConfig(slot6)

					if slot7.special == 1 and type(slot7.special_effect) == "table" then
						for slot12, slot13 in ipairs(slot7.special_effect) do
							slot14 = slot13[1]

							if slot14 == ShipBluePrint.STRENGTHEN_TYPE_SKILL then
								slot16 = getProxy(BayProxy)
								slot17 = slot16:getShipById(slot6_1.shipId)

								for slot21, slot22 in ipairs(slot13[2]) do
									slot17.skills[slot4_1] = {
										exp = 0,
										level = 1,
										id = slot22
									}

									pg.TipsMgr.GetInstance():ShowTips(slot13[3])
								end

								slot16:updateShip(slot17)
							elseif slot14 == ShipBluePrint.STRENGTHEN_TYPE_SKIN then
								slot15 = getProxy(ShipSkinProxy)

								slot15:addSkin(ShipSkin.New({
									id = slot13[2]
								}))

								slot16 = pg.ship_skin_template[slot13[2]].name

								pg.TipsMgr.GetInstance():ShowTips(slot13[3])
							elseif slot14 == ShipBluePrint.STRENGTHEN_TYPE_BREAKOUT then
								slot0_1:upgradeStar(getProxy(BayProxy):getShipById(slot6_1.shipId))
							end
						end
					end
				end
			elseif slot1.fateLevel < slot6_1.fateLevel then
				for slot6 = slot1.fateLevel + 1, slot6_1.fateLevel do
					slot7 = slot6_1:getFateStrengthenConfig(slot6)

					if slot7.special == 1 and type(slot7.special_effect) == "table" then
						for slot12, slot13 in ipairs(slot7.special_effect) do
							if slot13[1] == ShipBluePrint.STRENGTHEN_TYPE_CHANGE_SKILL then
								slot15 = getProxy(BayProxy)
								slot16 = slot15:getShipById(slot6_1.shipId)
								slot17 = slot13[2][1]
								slot18 = slot13[2][2]
								slot19 = Clone(slot16.skills[slot17])

								assert(slot19, "shipVO without this skill" .. slot17)

								slot19.id = slot18
								slot16.skills[slot17] = nil
								slot16.skills[slot18] = slot19

								pg.TipsMgr.GetInstance():ShowTips(slot13[3])
								slot15:updateShip(slot16)

								slot20 = getProxy(NavalAcademyProxy)
								slot21 = slot20:getStudentByShipId(slot16.id)

								if slot21 and slot21.skillId == slot17 then
									slot21.skillId = slot18

									slot20:updateStudent(slot21)
								end
							end
						end
					end
				end
			end

			slot3 = slot12_1:getShipById(slot6_1.shipId)
			slot3.strengthList = {}

			table.insert(slot3.strengthList, {
				level = slot6_1.level + math.max(slot6_1.fateLevel, 0),
				exp = slot6_1.exp
			})
			slot12_1:updateShip(slot3)
			slot0_1:sendNotification(GAME.MOD_BLUEPRINT_ANIM_LOCK)
			slot5_1:updateBluePrint(slot6_1)
			slot0_1:sendNotification(GAME.MOD_BLUEPRINT_DONE, {
				oldBluePrint = slot1,
				newBluePrint = slot6_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_mod_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_mod_erro") .. slot0.result)
		end
	end)
end

slot0.upgradeStar = function(slot0, slot1)
	local slot2, slot5, slot6
	slot2 = Clone(slot1)
	slot4 = getProxy(CollectionProxy):getShipGroup(slot2.groupId)
	slot5 = pg.ship_data_breakout[slot1.configId]

	if slot5.breakout_id ~= 0 then
		slot1.configId = slot5.breakout_id
		slot6 = pg.ship_data_template[slot1.configId]

		for slot10, slot11 in ipairs(slot6.buff_list) do
			if not slot1.skills[slot11] then
				slot1.skills[slot11] = {
					exp = 0,
					level = 1,
					id = slot11
				}
			end
		end

		slot1:updateMaxLevel(slot6.max_level)

		for slot11, slot12 in ipairs(pg.ship_data_template[slot2.configId].buff_list) do
			if not table.contains(slot6.buff_list, slot12) then
				slot1.skills[slot12] = nil
			end
		end

		getProxy(BayProxy):updateShip(slot1)
	end
end

return slot0
