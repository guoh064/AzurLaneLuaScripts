slot0 = class("TransformEquipmentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.candicate

	seriesAsync({
		function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			if slot3_1.type == DROP_TYPE_ITEM then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("equipment_upgrade_feedback_compose_tip"),
					onYes = slot0
				})

				return
			elseif slot3_1.type == DROP_TYPE_EQUIP and slot3_1.template.shipId ~= nil then
				slot2 = getProxy(BayProxy):getShipById(slot3_1.template.shipId)
				slot3, slot4 = ShipStatus.ShipStatusCheck("onModify", slot2)

				if not slot3 then
					pg.TipsMgr.GetInstance():ShowTips(slot4)

					return
				end

				slot5 = pg.MsgboxMgr.GetInstance()

				slot5:ShowMsgBox({
					content = i18n("equipment_upgrade_feedback_equipment_consume", slot2:getName(), slot3_1.template:getConfig("name")),
					onYes = slot0
				})

				return
			end

			slot0()
		end,
		function (slot0_2)
			local slot9, slot10, slot1_2, slot2_2, slot3_2, slot4_2, slot5_2, slot6_2, slot7_2
			if slot3_1.type == DROP_TYPE_EQUIP then
				return slot0_2({
					shipId = slot3_1.template.shipId,
					pos = slot3_1.template.shipPos,
					equipmentId = slot3_1.template.id,
					formulaIds = slot2_1.formulaIds
				})
			end

			slot1_2 = slot3_1.composeCfg.id
			slot2_2 = 1
			slot3_2 = getProxy(BagProxy)
			slot4_2 = getProxy(PlayerProxy)
			slot5_2 = slot4_2:getData()
			slot6_2 = pg.compose_data_template[slot1_2]
			slot7_2 = getProxy(EquipmentProxy)

			if slot5_2:getMaxEquipmentBag() < slot7_2:getCapacity() + slot2_2 then
				NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)

				return
			end

			if slot5_2.gold < slot6_2.gold_num * slot2_2 then
				slot10 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

				GoShoppingMsgBox(slot10, ChargeScene.TYPE_ITEM, {
					{
						59001,
						slot6_2.gold_num * slot2_2 - slot5_2.gold,
						slot6_2.gold_num * slot2_2
					}
				})

				return
			end

			slot9 = slot3_2:getItemById(slot6_2.material_id)

			if not slot9 or slot9.count < slot6_2.material_num * slot2_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))

				return
			end

			slot10 = pg.ConnectionMgr.GetInstance()

			slot10:Send(14006, {
				id = slot1_2,
				num = slot2_2
			}, 14007, function (slot0)
				if slot0.result == 0 then
					slot7_2:addEquipmentById(slot6_2.equip_id, slot2_2)
					slot5_2:consume({
						gold = slot6_2.gold_num * slot2_2
					})
					slot4_2:updatePlayer(slot5_2)
					slot3_2:removeItemById(slot6_2.material_id, slot6_2.material_num * slot2_2)
					slot0_1:sendNotification(GAME.COMPOSITE_EQUIPMENT_DONE, {
						equipment = Equipment.New({
							id = slot6_2.equip_id
						}),
						count = slot2_2,
						composeId = slot1_2
					})
					slot0_2({
						equipmentId = slot6_2.equip_id,
						formulaIds = slot2_1.formulaIds
					})
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_compositeEquipment", slot0.result))
				end
			end)
		end,
		function (slot0, slot1)
			slot0_1:ExecuteEquipTransform(slot1)
		end
	})
end

slot0.ExecuteEquipTransform = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot9, slot2_1, slot3_1, slot4_1, slot5_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
	slot2_1 = slot1.shipId
	slot3_1 = slot2_1
	slot4_1 = slot1.pos
	slot5_1 = slot1.equipmentId
	slot6 = slot1.formulaIds
	slot7 = nil

	if slot2_1 then
		slot7 = getProxy(BayProxy):getShipById(slot2_1):getEquip(slot4_1)

		assert(slot7, "can not find equipment at ship.")

		slot5_1 = slot7.id
	elseif slot5_1 ~= 0 then
		slot7 = getProxy(EquipmentProxy):getEquipmentById(slot5_1)

		assert(slot7, "can not find equipment: " .. slot5_1)

		slot5_1 = slot7.id
	end

	slot8, slot9 = EquipmentTransformUtil.CheckEquipmentFormulasSucceed(slot6, slot5_1)

	if not slot8 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_x", slot9))

		return
	end

	slot10_1 = {}
	slot11_1 = {}

	slot12_1 = function()
		local slot0, slot1, slot7, slot8
		slot0 = getProxy(BagProxy)
		slot1 = getProxy(PlayerProxy)

		for slot5, slot6 in pairs(slot10_1) do
			if slot5 == "gold" then
				slot7 = slot1:getData()
				slot8 = {
					gold = math.abs(slot6)
				}

				if slot6 > 0 then
					slot7:consume(slot8)
					slot1:updatePlayer(slot7)
				elseif slot6 < 0 then
					slot7:addResources(slot8)
					slot1:updatePlayer(slot7)
				end
			elseif slot6 > 0 then
				slot0:removeItemById(slot5, slot6)
			elseif slot6 < 0 then
				slot0:addItemById(slot5, -slot6)
			end
		end

		table.clear(slot10_1)
	end

	slot13_1 = slot5_1

	slot14_1 = function()
		local slot0, slot1, slot2, slot3, slot4
		slot12_1()

		slot0 = getProxy(BayProxy)
		slot1 = getProxy(EquipmentProxy)
		slot2, slot3 = nil

		if slot2_1 then
			slot2 = slot0:getShipById(slot2_1)
			slot3 = slot2:getEquip(slot4_1)
		else
			slot3 = slot1:getEquipmentById(slot5_1)
		end

		assert(slot3, "Cant Get Equip " .. (slot2_1 and "Ship " .. slot2_1 .. " Pos " .. slot4_1 or "ID " .. slot5_1))

		slot4 = slot3:MigrateTo(slot13_1)

		if slot2 then
			if not slot2:isForbiddenAtPos(slot4, slot4_1) then
				slot2:updateEquip(slot4_1, slot4)
				slot0:updateShip(slot2)
			else
				slot2:updateEquip(slot4_1, nil)
				slot0:updateShip(slot2)

				slot2_1 = nil

				slot1:addEquipment(slot4)
			end
		else
			slot1:removeEquipmentById(slot3.id, 1)
			slot1:addEquipmentById(slot4.id, 1)
		end

		return slot2, slot3, slot4
	end

	slot15_1 = slot7
	slot16_1, slot17_1, slot18_1 = nil

	table.SerialIpairsAsync(slot6, function (slot0, slot1_2, slot2_2)
		seriesAsync({
			function (slot0)
				local slot1, slot2, slot3
				slot1 = slot2_1 and 14013 or 14015
				slot2 = slot2_1 and 14014 or 14016
				slot3 = slot2_1 and {
					ship_id = slot2_1,
					pos = slot4_1,
					upgrade_id = slot1_2
				}

				pg.ConnectionMgr.GetInstance():Send(slot1, slot3 or {
					equip_id = slot13_1,
					upgrade_id = slot1_2
				}, slot2, slot0)
			end,
			function (slot0, slot1)
				local slot2, slot5, slot9
				if slot1.result == 0 then
					slot2 = pg.equip_upgrade_data[slot1_2]

					for slot7, slot8 in ipairs(slot2.material_consume) do
						slot9 = slot8[1]
						slot10_1[slot9] = (slot10_1[slot9] or 0) + slot8[2]
					end

					slot10_1.gold = (slot10_1.gold or 0) + slot2.coin_consume

					for slot8, slot9 in pairs(Equipment.GetRevertRewardsStatic(slot13_1)) do
						if slot8 ~= "gold" then
							slot10_1[slot8] = (slot10_1[slot8] or 0) - slot9
							slot11_1[slot8] = (slot11_1[slot8] or 0) + slot9
						end
					end

					assert(Equipment.CanInBag(slot13_1), "Missing equip_data_template ID: " .. (slot13_1 or "NIL"))

					if Equipment.CanInBag(slot13_1) then
						slot5 = Equipment.getConfigData(slot13_1).destory_gold
						slot5 = slot5 or 0
						slot10_1.gold = (slot10_1.gold or 0) - slot5
						slot11_1.gold = (slot11_1.gold or 0) + slot5
					end

					slot5_1 = slot13_1
					slot13_1 = slot2.target_id
					slot16_1, slot17_1, slot18_1 = slot14_1()

					slot2_2()
				else
					pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot1.result] .. slot1.result)
					slot0_1:sendNotification(GAME.TRANSFORM_EQUIPMENT_FAIL)
				end
			end
		})
	end, function ()
		local slot1, slot0_2
		if not slot2_1 and slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_upgrade_equipped_unavailable", getProxy(BayProxy):getShipById(slot3_1):getName(), slot18_1:getConfig("name")))
		end

		slot0_2 = {
			ship = slot16_1,
			equip = slot17_1,
			newEquip = slot18_1
		}
		slot1 = slot0_1

		slot1:sendNotification(GAME.TRANSFORM_EQUIPMENT_DONE, slot0_2)
		LoadContextCommand.LoadLayerOnTopContext(Context.New({
			mediator = EquipmentTransformInfoMediator,
			viewComponent = EquipmentTransformInfoLayer,
			data = {
				equipVO = slot15_1
			},
			onRemoved = function ()
				local slot1, slot2, slot3, slot4_3
				slot1 = getProxy(ContextProxy):getCurrentContext()
				slot2 = slot1:getContextByMediator(EquipmentInfoMediator)

				if slot2 then
					pg.m02:retrieveMediator(slot2.mediator.__cname):getViewComponent():closeView()
				end

				slot3 = pg.m02
				slot3 = slot3:retrieveMediator(slot1.mediator.__cname)
				slot4_3 = slot3:getViewComponent()

				seriesAsync({
					function (slot0)
						slot4_3:emit(BaseUI.ON_ACHIEVE, {
							{
								count = 1,
								id = slot18_1 and slot18_1.id or 0,
								type = DROP_TYPE_EQUIP
							}
						}, slot0)
					end,
					function (slot0)
						onNextTick(slot0)
					end,
					function (slot0)
						local slot1
						if not next(slot11_1) then
							slot0()

							return
						end

						slot1 = {}

						for slot5, slot6 in pairs(slot11_1) do
							if slot5 == "gold" then
								table.insert(slot1, {
									type = DROP_TYPE_RESOURCE,
									id = res2id(slot5),
									count = slot6
								})
							else
								table.insert(slot1, {
									type = DROP_TYPE_ITEM,
									id = slot5,
									count = slot6
								})
							end
						end

						slot4_3:emit(BaseUI.ON_AWARD, {
							items = slot1,
							title = AwardInfoLayer.TITLE.REVERT,
							removeFunc = slot0
						})
					end,
					function (slot0)
						slot0_1:sendNotification(GAME.TRANSFORM_EQUIPMENT_AWARD_FINISHED, slot0_2)
					end
				})
			end
		}))
	end)
end

return slot0
