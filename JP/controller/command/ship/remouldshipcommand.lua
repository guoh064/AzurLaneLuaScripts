slot0 = class("RemouldShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot14, slot19, slot21, slot22, slot3_1, slot4_1, slot5_1, slot8_1, slot10_1, slot11_1, slot12_1, slot13_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.remouldId
	slot5_1 = slot2.materialIds
	slot5_1 = slot5_1 or {}

	if not slot3_1 or not slot4_1 then
		return
	end

	slot7 = getProxy(PlayerProxy):getData()
	slot8_1 = pg.transform_data_template[slot4_1]

	assert(slot8_1, "transform_data_template>>>." .. slot4_1)

	if slot7.gold < slot8_1.use_gold then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot10_1 = getProxy(BayProxy)
	slot11_1 = slot10_1:getShipById(slot3_1)
	slot12_1 = slot11_1.transforms[slot4_1]
	slot13_1 = 0

	if slot12_1 and slot11_1.transforms[slot4_1].level == #slot8_1.effect then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_remould_max_level"))

		return
	end

	slot13_1 = slot13_1 + 1
	slot14 = slot8_1.use_item[slot13_1] or {}
	slot15_1 = getProxy(BagProxy)

	for slot19, slot20 in ipairs(slot14) do
		if slot15_1:getItemCountById(slot20[1]) < slot20[2] then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

			return
		end
	end

	if slot8_1.use_ship ~= 0 then
		if table.getCount(slot5_1) ~= slot8_1.use_ship then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_remould_material_ship_no_enough"))

			return
		end

		for slot19, slot20 in ipairs(slot5_1) do
			if not slot10_1:getShipById(slot20) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_remould_material_ship_on_exist"))

				return
			end
		end
	end

	for slot19, slot20 in ipairs(slot8_1.ship_id) do
		if slot20[1] == slot11_1.configId and slot7:getMaxEquipmentBag() <= getProxy(EquipmentProxy):getCapacity() then
			slot22 = Clone(slot11_1)
			slot22.configId = slot20[2]

			for slot26, slot27 in ipairs(slot22.equipments) do
				if slot27 and slot22:isForbiddenAtPos(slot27, slot26) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_cant_unload"))

					return
				end
			end
		end
	end

	slot16_1, slot17_1, slot18_1 = nil

	for slot22, slot23 in ipairs(slot8_1.ship_id) do
		if slot11_1.configId == slot23[1] then
			slot16_1, slot17_1 = unpack(slot23)

			break
		end
	end

	if slot16_1 and slot17_1 then
		slot18_1 = ShipType.GetTeamFromShipType(pg.ship_data_statistics[slot16_1].type) ~= ShipType.GetTeamFromShipType(pg.ship_data_statistics[slot17_1].type)
	end

	slot19 = {}

	if slot18_1 then
		if slot11_1:getFlag("inFleet") and not getProxy(FleetProxy):GetRegularFleetByShip(slot11_1):canRemove(slot11_1) then
			slot21 = pg.MsgboxMgr.GetInstance()

			slot21:ShowMsgBox({
				yesText = "text_forward",
				content = i18n("shipmodechange_reject_1stfleet_only"),
				onYes = function ()
					slot0_1:sendNotification(GAME.GO_SCENE, SCENE.BIANDUI)
				end
			})

			return
		end

		table.insert(slot19, function (slot0_2)
			local slot1_2
			slot1_2 = nil

			slot1_2 = function()
				local slot0, slot1
				slot0, slot1 = ShipStatus.ShipStatusCheck("onTeamChange", slot11_1, slot1_2)

				if slot0 then
					slot0_2()
				elseif slot1 then
					pg.TipsMgr.GetInstance():ShowTips(slot1)
				end
			end

			slot1_2()
		end)

		if slot11_1:getFlag("inWorld") then
			table.insert(slot19, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("shipchange_alert_inworld"),
					onYes = slot0
				})
			end)
		end

		if slot11_1:getFlag("inElite") then
			table.insert(slot19, function (slot0_2)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("shipchange_alert_indiff"),
					onYes = function ()
						slot0_1:sendNotification(GAME.REMOVE_ELITE_TARGET_SHIP, {
							shipId = slot11_1.id,
							callback = slot0_2
						})
					end
				})
			end)
		end
	end

	table.insert(slot19, function (slot0)
		local slot1, slot2
		slot1 = {}
		slot2 = slot8_1.skin_id

		if slot2 and slot2 ~= 0 then
			PaintingGroupConst.AddPaintingNameBySkinID(slot1, slot2)
		end

		PaintingGroupConst.PaintingDownload({
			isShowBox = true,
			paintingNameList = slot1,
			finishFunc = slot0
		})
	end)
	seriesAsync(slot19, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(12011, {
			ship_id = slot3_1,
			remould_id = slot4_1,
			material_id = slot5_1
		}, 12012, function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot14, slot15
			if slot0.result == 0 then
				local slot6_3
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_REMOULD_SHIP, slot11_1.groupId)

				if slot18_1 and slot11_1:getFlag("inWorld") then
					slot1 = nowWorld()
					slot2 = slot1:GetFleet(slot1:GetShip(slot11_1.id).fleetId)

					slot2:UpdateShips(underscore.filter(slot2:GetShips(true), function (slot0)
						return slot0.id ~= slot11_1.id
					end))
					pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inWorld")
				end

				if slot12_1 then
					slot11_1.transforms[slot4_1].level = slot11_1.transforms[slot4_1].level + 1
				else
					slot11_1.transforms[slot4_1] = {
						level = 1,
						id = slot4_1
					}
				end

				for slot4, slot5 in ipairs(slot8_1.edit_trans) do
					if slot11_1.transforms[slot5] then
						slot11_1.transforms[slot5] = nil
					end
				end

				slot1 = getProxy(NavalAcademyProxy)
				slot2 = slot1:getStudentByShipId(slot3_1)
				slot3 = slot2 and slot2:getSkillId(slot11_1)

				if slot16_1 and slot17_1 then
					slot11_1.configId = slot17_1
					slot4 = pg.ship_data_template[slot16_1].buff_list
					slot5 = pg.ship_data_template[slot17_1].buff_list
					slot9 = #slot5

					for slot9 = 1, math.max(#slot4, slot9) do
						slot10 = slot4[slot9]
						slot11 = slot5[slot9]

						if slot10 ~= slot11 then
							slot12 = nil

							if slot10 then
								slot11_1.skills[slot10].id = slot11
								slot11_1.skills[slot10] = nil
							else
								slot12 = {
									exp = 0,
									level = 1,
									id = slot11
								}
							end

							slot11_1.skills[slot11] = slot12

							pg.TipsMgr.GetInstance():ShowTips(i18n("ship_remould_material_unlock_skill", pg.skill_data_template[slot11].name))

							if slot2 and slot3 == slot10 then
								slot2:updateSkillId(slot11)
								slot1:updateStudent(slot2)
							end
						end
					end
				end

				_.each(slot8_1.ship_id, function (slot0)
					if slot0[1] == slot11_1.configId then
						-- Nothing
					end
				end)

				slot4 = pairs
				slot5 = slot8_1.use_item[slot13_1] or {}

				for slot7, slot8 in slot4(slot5) do
					slot15_1:removeItemById(slot8[1], slot8[2])
				end

				slot4 = getProxy(PlayerProxy)
				slot5 = slot4:getData()

				slot5:consume({
					gold = slot8_1.use_gold
				})
				slot4:updatePlayer(slot5)

				slot6_3 = {}

				if slot8_1.skin_id ~= 0 then
					slot11_1:updateSkinId(slot8_1.skin_id, 0)
					table.insert(slot6_3, {
						count = 1,
						type = DROP_TYPE_SKIN,
						id = slot8_1.skin_id
					})

					slot7 = getProxy(CollectionProxy)
					slot8 = slot7:getShipGroup(slot11_1.groupId)

					if slot8 and not slot8.trans then
						slot8.trans = true

						slot7:updateShipGroup(slot8)
					end
				end

				if slot8_1.skill_id ~= 0 and not slot11_1.skills[slot8_1.skill_id] then
					slot11_1.skills[slot8_1.skill_id] = {
						exp = 0,
						level = 1,
						id = slot8_1.skill_id
					}

					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_remould_material_unlock_skill", pg.skill_data_template[slot8_1.skill_id].name))
				end

				slot11_1:updateName()

				slot7 = slot11_1:GetSpWeapon()

				if slot7 and not slot11_1:CanEquipSpWeapon(slot7) then
					local slot13_3
					slot11_1:UpdateSpWeapon(nil)
					getProxy(EquipmentProxy):AddSpWeapon(slot7)

					slot13_3 = slot7

					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_unequipFromShip_ok", slot7.GetName(slot13_3)), "red")
				end

				slot10_1:updateShip(slot11_1)

				slot8 = getProxy(EquipmentProxy)
				slot9 = ipairs
				slot10 = slot5_1
				slot10 = slot10 or {}

				for slot12, slot13_3 in slot9(slot10) do
					slot14 = slot10_1:getShipById(slot13_3)

					for slot18, slot19 in ipairs(slot14.equipments) do
						if slot19 then
							slot8:addEquipment(slot19)
						end

						if slot14:getEquipSkin(slot18) ~= 0 then
							slot8:addEquipmentSkin(slot14:getEquipSkin(slot18), 1)
							pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_skin_unload"))
						end
					end

					slot15 = slot14:GetSpWeapon()

					if slot15 then
						slot14:UpdateSpWeapon(nil)
						slot8:AddSpWeapon(slot15)
					end

					slot10_1:removeShipById(slot13_3)
				end

				slot9 = {}

				for slot13_3, slot14 in ipairs(slot11_1.equipments) do
					if slot14 and not slot11_1:canEquipAtPos(slot14, slot13_3) then
						table.insert(slot9, function (slot0)
							slot0_1:sendNotification(GAME.UNEQUIP_FROM_SHIP, {
								shipId = slot11_1.id,
								pos = slot13_3,
								callback = slot0
							})
						end)
					end
				end

				seriesAsync(slot9, function ()
					local slot0, slot1
					slot0 = slot0_1
					slot1 = slot0

					slot0.sendNotification(slot1, GAME.REMOULD_SHIP_DONE, {
						ship = slot10_1:getShipById(slot3_1),
						awards = slot6_3
					})

					slot0 = nowWorld()
					slot1 = slot0 and slot0:GetBossProxy()

					if slot1 and slot1.isSetup then
						slot1:CheckRemouldShip()
					end
				end)

				return
			end

			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_remouldShip", slot0.result))
		end)
	end)
end

return slot0
