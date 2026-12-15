slot0 = class("CompositeSpWeaponCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.consumeItems
	slot5_1 = slot2.consumeSpweapons
	slot6_1 = getProxy(BagProxy)
	slot7_1 = getProxy(PlayerProxy)
	slot8_1 = getProxy(EquipmentProxy)
	slot9_1 = getProxy(BayProxy)
	slot10_1 = slot3_1
	slot11_1 = 0
	slot12_1 = 0
	slot13_1 = 0
	slot14_1 = 0
	slot15_1 = {}

	seriesAsync({
		function (slot0)
			local slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot1_2
			slot1_2 = slot6_1:getRawData()
			slot2 = slot7_1:getData()
			slot11_1 = SpWeapon.CalculateHistoryPt(slot4_1, slot5_1)
			slot3 = 0

			slot4 = function(slot0)
				local slot7
				for slot4, slot5 in ipairs(slot0) do
					local slot6_3
					slot6_3 = slot5[1]
					slot7 = underscore.detect(slot15_1, function (slot0)
						return slot0.id == slot6_3
					end)

					if not slot7 then
						slot7 = Item.New({
							id = slot6_3
						})
						slot7.count = 0

						table.insert(slot15_1, slot7)
					end

					slot7.count = slot7.count + slot5[2]
				end
			end

			slot6 = SpWeapon.New({
				id = slot10_1
			}):GetUpgradeConfig()
			slot13_1 = slot13_1 + slot6.create_use_pt

			slot4(slot6.create_use_item)

			slot14_1 = slot14_1 + slot6.create_use_gold

			if slot13_1 <= slot11_1 then
				while true do
					slot7 = SpWeapon.New({
						id = slot10_1
					})
					slot8 = slot7:GetNextUpgradeID()

					if slot8 == 0 then
						break
					end

					slot9 = slot7:GetUpgradeConfig()
					slot12_1 = slot13_1
					slot13_1 = slot13_1 + slot9.upgrade_use_pt
					slot10 = SpWeapon.New({
						id = slot8
					})

					if slot3 > 0 and slot7:GetRarity() < slot10:GetRarity() then
						break
					end

					if slot11_1 < slot13_1 then
						break
					end

					slot4(slot9.upgrade_use_item)

					slot14_1 = slot14_1 + slot9.upgrade_use_gold
					slot3 = slot3 + 1
					slot10_1 = slot8

					if slot7:GetRarity() < slot10:GetRarity() then
						slot12_1 = slot13_1

						break
					end
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_creatept_no_enough"))

				return
			end

			slot7 = slot11_1 - slot13_1
			slot11_1 = math.min(slot11_1, slot13_1)

			if getProxy(EquipmentProxy):GetSpWeaponCapacity() <= getProxy(EquipmentProxy):GetSpWeaponCount() then
				NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), OpenSpWeaponPage, gotoChargeScene)

				return
			end

			if slot2.gold < slot14_1 then
				slot11 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

				GoShoppingMsgBox(slot11, ChargeScene.TYPE_ITEM, {
					{
						59001,
						slot14_1 - slot2.gold,
						slot14_1
					}
				})

				return
			end

			if not _.all(slot15_1, function (slot0)
				return slot0.count <= (slot1_2[slot0.id] and slot1_2[slot0.id].count or 0)
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if not _.all(slot4_1, function (slot0)
				return slot0.count <= (slot1_2[slot0.id] and slot1_2[slot0.id].count or 0)
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if not _.all(slot5_1, function (slot0)
				local slot1, slot2, slot3, slot4
				slot1 = slot0:GetShipId()

				if slot1 then
					slot2 = slot9_1:getShipById(slot1)
					slot4 = slot2
					slot3 = slot2.GetSpWeapon(slot4)

					return slot3 and slot3:GetUID() == slot0:GetUID()
				else
					return slot8_1:GetSpWeaponByUid(slot0:GetUID())
				end
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if slot7 > 0 then
				slot10 = pg.MsgboxMgr.GetInstance()

				slot10:ShowMsgBox({
					content = i18n("spweapon_tip_breakout_overflow", slot7),
					onYes = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1, slot2, slot3
			slot1 = _.reduce(slot4_1, {}, function (slot0, slot1)
				for slot5 = 1, slot1.count do
					table.insert(slot0, slot1.id)
				end

				return slot0
			end)
			slot2 = _.map(slot5_1, function (slot0)
				return slot0:GetUID()
			end)
			slot3 = pg.ConnectionMgr.GetInstance()

			slot3:Send(14209, {
				template_id = slot3_1,
				item_id_list = slot1,
				spweapon_id_list = slot2
			}, 14210, function (slot0)
				local slot1, slot2
				if slot0.result == 0 then
					slot1 = SpWeapon.CreateByNet(slot0.spweapon)
					slot2 = slot7_1:getData()

					slot2:consume({
						gold = slot14_1
					})
					slot7_1:updatePlayer(slot2)
					_.each(slot15_1, function (slot0)
						slot6_1:removeItemById(slot0.id, slot0.count)
					end)
					_.each(slot4_1, function (slot0)
						slot6_1:removeItemById(slot0.id, slot0.count)
					end)
					_.each(slot5_1, function (slot0)
						local slot1, slot2
						slot1 = slot0:GetShipId()

						if slot1 then
							slot2 = slot9_1:getShipById(slot1)

							slot2:UpdateSpWeapon(nil)
							slot9_1:updateShip(slot2)
						else
							slot8_1:RemoveSpWeapon(slot0)
						end
					end)
					slot8_1:AddSpWeapon(slot1)
					slot0_1:sendNotification(GAME.COMPOSITE_SPWEAPON_DONE, slot1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_create_sussess", slot1:GetName()))
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_compositeEquipment", slot0.result))
				end
			end)
		end
	})
end

return slot0
