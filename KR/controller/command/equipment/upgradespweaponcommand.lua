slot0 = class("UpgradeSpWeaponCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.uid
	slot3_1 = slot3_1 or 0
	slot4_1 = slot2.shipId
	slot4_1 = slot4_1 or 0
	slot5_1 = slot2.items
	slot6_1 = slot2.consumes
	slot7_1 = getProxy(BagProxy)
	slot8_1 = getProxy(PlayerProxy)
	slot9_1 = getProxy(BayProxy)
	slot10_1 = getProxy(EquipmentProxy)
	slot11_1 = nil
	slot12_1 = 0
	slot13_1 = 0
	slot14_1 = 0
	slot15_1 = 0
	slot16_1 = {}

	seriesAsync({
		function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot7_2
			slot1, slot2 = EquipmentProxy.StaticGetSpWeapon(slot4_1, slot3_1)
			slot12_1 = slot1:GetPt()
			slot3 = SpWeapon.CalculateHistoryPt(slot5_1, slot6_1)
			slot12_1 = slot12_1 + slot3
			slot4 = 0

			slot5 = function(slot0)
				local slot7
				for slot4, slot5 in ipairs(slot0) do
					local slot6_3
					slot6_3 = slot5[1]
					slot7 = underscore.detect(slot16_1, function (slot0)
						return slot0.id == slot6_3
					end)

					if not slot7 then
						slot7 = Item.New({
							id = slot6_3
						})
						slot7.count = 0

						table.insert(slot16_1, slot7)
					end

					slot7.count = slot7.count + slot5[2]
				end
			end

			slot11_1 = slot1:GetConfigID()

			while true do
				slot6 = SpWeapon.New({
					id = slot11_1
				})
				slot7_2 = slot6:GetNextUpgradeID()

				if slot7_2 == 0 then
					break
				end

				slot8 = slot6:GetUpgradeConfig()
				slot13_1 = slot14_1
				slot14_1 = slot14_1 + slot8.upgrade_use_pt
				slot9 = SpWeapon.New({
					id = slot7_2
				})

				if slot4 > 0 and slot6:GetRarity() < slot9:GetRarity() then
					break
				end

				if slot12_1 < slot14_1 then
					break
				end

				slot5(slot8.upgrade_use_item)

				slot15_1 = slot15_1 + slot8.upgrade_use_gold
				slot4 = slot4 + 1
				slot11_1 = slot7_2

				if slot6:GetRarity() < slot9:GetRarity() then
					slot13_1 = slot14_1

					break
				end
			end

			slot6 = slot12_1 - slot14_1
			slot12_1 = math.min(slot12_1, slot14_1)

			if slot3 == 0 and slot4 == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_pt_no_enough"))

				return
			end

			slot7_2 = slot7_1:getRawData()
			slot8 = slot8_1:getRawData()

			if slot8.gold < slot15_1 then
				slot10 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

				GoShoppingMsgBox(slot10, ChargeScene.TYPE_ITEM, {
					{
						59001,
						slot15_1 - slot8.gold,
						slot15_1
					}
				})

				return
			end

			if not _.all(slot16_1, function (slot0)
				return slot0.count <= (slot7_2[slot0.id] and slot7_2[slot0.id].count or 0)
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if not _.all(slot5_1, function (slot0)
				return slot0.count <= (slot7_2[slot0.id] and slot7_2[slot0.id].count or 0)
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if not _.all(slot6_1, function (slot0)
				local slot1, slot2, slot3, slot4
				slot1 = slot0:GetShipId()

				if slot1 then
					slot2 = slot9_1:getShipById(slot1)
					slot4 = slot2
					slot3 = slot2.GetSpWeapon(slot4)

					return slot3 and slot3:GetUID() == slot0:GetUID()
				else
					return slot10_1:GetSpWeaponByUid(slot0:GetUID())
				end
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("spweapon_tip_materal_no_enough"))

				return
			end

			if slot6 > 0 and slot3 > 0 then
				slot9 = pg.MsgboxMgr.GetInstance()

				slot9:ShowMsgBox({
					content = i18n("spweapon_tip_breakout_overflow", slot6),
					onYes = slot0
				})
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1, slot2
			slot1 = _.reduce(slot5_1, {}, function (slot0, slot1)
				for slot5 = 1, slot1.count do
					table.insert(slot0, slot1.id)
				end

				return slot0
			end)
			slot2 = _.map(slot6_1, function (slot0)
				return slot0:GetUID()
			end)

			pg.ConnectionMgr.GetInstance():Send(14203, {
				ship_id = slot4_1,
				spweapon_id = slot3_1,
				item_id_list = slot1,
				spweapon_id_list = slot2
			}, 14204, function (slot0)
				local slot1, slot2, slot3, slot4
				if slot0.result == 0 then
					slot1, slot2 = EquipmentProxy.StaticGetSpWeapon(slot4_1, slot3_1)
					slot3 = slot1:MigrateTo(slot11_1)

					slot3:SetPt(math.floor(slot12_1 - slot13_1))
					_.each(slot16_1, function (slot0)
						slot7_1:removeItemById(slot0.id, slot0.count)
					end)

					slot4 = slot8_1:getData()

					slot4:consume({
						gold = slot15_1
					})
					slot8_1:updatePlayer(slot4)
					_.each(slot5_1, function (slot0)
						slot7_1:removeItemById(slot0.id, slot0.count)
					end)
					_.each(slot6_1, function (slot0)
						local slot1, slot2
						slot1 = slot0:GetShipId()

						if slot1 then
							slot2 = slot9_1:getShipById(slot1)

							slot2:UpdateSpWeapon(nil)
							slot9_1:updateShip(slot2)
						else
							slot10_1:RemoveSpWeapon(slot0)
						end
					end)

					if slot2 then
						slot2:UpdateSpWeapon(slot3)
						getProxy(BayProxy):updateShip(slot2)
					else
						getProxy(EquipmentProxy):AddSpWeapon(slot3)
					end

					slot0_1:sendNotification(GAME.UPGRADE_SPWEAPON_DONE, slot3)
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("equipment_upgrade_erro", slot0.result))
				end
			end)
		end
	})
end

return slot0
