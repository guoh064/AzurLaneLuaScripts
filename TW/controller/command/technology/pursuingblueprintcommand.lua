slot0 = class("PursuingBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot12, slot15, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot13_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.count
	slot4_1 = slot2.id

	if slot3_1 == 0 then
		return
	end

	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getBluePrintById(slot4_1)

	if not slot6_1 then
		return
	end

	if not slot6_1:isUnlock() then
		return
	end

	slot8_1 = slot5_1:calcPursuingCost(slot6_1, slot3_1)

	if getProxy(PlayerProxy):getRawData():getResource(PlayerConst.ResGold) < slot8_1 then
		return
	end

	if slot6_1:isMaxLevel() and slot6_1:isMaxFateLevel() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_max_level_tip"))

		return
	end

	slot11 = Clone(slot6_1)

	slot11:addExp(slot3_1 * slot6_1:getItemExp())

	slot12 = slot11:getStrengthenConfig(math.max(slot11.level, 1))
	slot13_1 = getProxy(BayProxy)

	if slot13_1:getShipById(slot6_1.shipId).level < slot12.need_lv then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buleprint_need_level_tip", slot12.need_lv))

		return
	end

	slot15 = pg.ConnectionMgr.GetInstance()

	slot15:Send(63212, {
		ship_id = slot6_1.shipId,
		count = slot3_1
	}, 63213, function (slot0)
		local slot1, slot2, slot3, slot5, slot9, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot23
		if slot0.result == 0 then
			slot1 = getProxy(PlayerProxy)
			slot2 = slot1:getData()

			slot2:consume({
				gold = slot8_1
			})
			slot1:updatePlayer(slot2)
			slot5_1:addPursuingTimes(slot3_1, slot6_1:isRarityUR())

			slot3 = Clone(slot6_1)

			slot6_1:addExp(slot6_1:getItemExp() * slot3_1)

			if slot3.level < slot6_1.level then
				for slot8 = slot3.level + 1, slot6_1.level do
					slot9 = slot6_1:getStrengthenConfig(slot8)

					if slot9.special == 1 and type(slot9.special_effect) == "table" then
						for slot14, slot15 in ipairs(slot9.special_effect) do
							slot16 = slot15[1]

							if slot16 == ShipBluePrint.STRENGTHEN_TYPE_SKILL then
								slot18 = getProxy(BayProxy)
								slot19 = slot18:getShipById(slot6_1.shipId)

								for slot23, slot24 in ipairs(slot15[2]) do
									slot19.skills[slot4_1] = {
										exp = 0,
										level = 1,
										id = slot24
									}

									pg.TipsMgr.GetInstance():ShowTips(slot15[3])
								end

								slot18:updateShip(slot19)
							elseif slot16 == ShipBluePrint.STRENGTHEN_TYPE_SKIN then
								slot17 = getProxy(ShipSkinProxy)

								slot17:addSkin(ShipSkin.New({
									id = slot15[2]
								}))

								slot18 = pg.ship_skin_template[slot15[2]].name

								pg.TipsMgr.GetInstance():ShowTips(slot15[3])
							elseif slot16 == ShipBluePrint.STRENGTHEN_TYPE_BREAKOUT then
								slot0_1:upgradeStar(getProxy(BayProxy):getShipById(slot6_1.shipId))
							end
						end
					end
				end
			elseif slot3.fateLevel < slot6_1.fateLevel then
				for slot8 = slot3.fateLevel + 1, slot6_1.fateLevel do
					slot9 = slot6_1:getFateStrengthenConfig(slot8)

					if slot9.special == 1 and type(slot9.special_effect) == "table" then
						for slot14, slot15 in ipairs(slot9.special_effect) do
							if slot15[1] == ShipBluePrint.STRENGTHEN_TYPE_CHANGE_SKILL then
								slot17 = getProxy(BayProxy)
								slot18 = slot17:getShipById(slot6_1.shipId)
								slot19 = slot15[2][1]
								slot20 = slot15[2][2]
								slot21 = Clone(slot18.skills[slot19])

								assert(slot21, "shipVO without this skill" .. slot19)

								slot21.id = slot20
								slot18.skills[slot19] = nil
								slot18.skills[slot20] = slot21

								pg.TipsMgr.GetInstance():ShowTips(slot15[3])
								slot17:updateShip(slot18)

								slot22 = getProxy(NavalAcademyProxy)
								slot23 = slot22:getStudentByShipId(slot18.id)

								if slot23 and slot23.skillId == slot19 then
									slot23.skillId = slot20

									slot22:updateStudent(slot23)
								end
							end
						end
					end
				end
			end

			slot5 = slot13_1:getShipById(slot6_1.shipId)
			slot5.strengthList = {}

			table.insert(slot5.strengthList, {
				level = slot6_1.level + math.max(slot6_1.fateLevel, 0),
				exp = slot6_1.exp
			})
			slot13_1:updateShip(slot5)
			slot0_1:sendNotification(GAME.MOD_BLUEPRINT_ANIM_LOCK)
			slot5_1:updateBluePrint(slot6_1)
			slot0_1:sendNotification(GAME.MOD_BLUEPRINT_DONE, {
				oldBluePrint = slot3,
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
