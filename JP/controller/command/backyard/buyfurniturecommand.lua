slot0 = class("BuyFurnitureCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot10, slot11, slot14, slot15, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.furnitureIds
	slot4_1 = slot2.type
	slot5_1 = getProxy(DormProxy)
	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()

	if #slot3_1 == 0 or not slot4_1 then
		return
	end

	slot8_1 = 0

	for slot12, slot13 in ipairs(slot3_1) do
		slot14 = Furniture.New({
			id = slot13
		})

		if not slot14:inTime() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_furniture_overtime"))

			return
		elseif slot4_1 == 4 then
			slot15 = slot14:getPrice(4)

			assert(slot15 > 0, "furniture price should more than zero>>" .. slot14.id)

			slot8_1 = slot8_1 + slot15
		elseif slot4_1 == 6 then
			slot15 = slot14:getPrice(6)

			assert(slot15 > 0, "furniture price should more than zero>>" .. slot14.id)

			slot8_1 = slot8_1 + slot15
		end
	end

	if slot7_1:getResById(slot4_1) < slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot9_1 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(19006, {
			furniture_id = slot3_1,
			currency = slot4_1
		}, 19007, function (slot0)
			local slot2, slot3, slot7
			if slot0.result == 0 then
				slot7_1:consume({
					[id2res(slot4_1)] = slot8_1
				})
				slot6_1:updatePlayer(slot7_1)

				slot2 = pg.furniture_data_template[slot3_1[1]]

				if slot2 and slot2.themeId > 0 then
					slot5_1:ResetSystemTheme(slot2.themeId)
				end

				slot3 = slot5_1:getRawData()

				slot3:AddFurnitrues(slot3_1)

				slot7 = BackYardConst.DORM_UPDATE_TYPE_FURNITURE

				slot5_1:updateDrom(slot3, slot7)

				for slot7, slot8 in ipairs(slot3_1) do
					-- Nothing
				end

				PlayerConst.UpdateLinkActivity(underscore.map(slot3_1, function (slot0)
					return Drop.New({
						count = 1,
						type = DROP_TYPE_FURNITURE,
						id = slot0
					})
				end))
				slot0_1:sendNotification(GAME.BUY_FURNITURE_DONE, slot5_1:getData(), slot3_1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_buy_success"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("backyard_buyFurniture_error", slot0.result))
			end
		end)
	end

	if slot4_1 == 4 then
		slot10 = i18n("word_furniture")

		if #slot3_1 == 1 then
			slot10 = Furniture.New({
				id = slot3_1[1]
			}):getConfig("name")
		end

		if _BackyardMsgBoxMgr then
			_BackyardMsgBoxMgr:Show({
				content = i18n("charge_scene_buy_confirm_backyard", slot8_1, slot10),
				onYes = function ()
					slot9_1()
				end
			})
		else
			slot11 = pg.MsgboxMgr.GetInstance()

			slot11:ShowMsgBox({
				content = i18n("charge_scene_buy_confirm", slot8_1, slot10),
				onYes = function ()
					slot9_1()
				end
			})
		end
	else
		slot9_1()
	end
end

return slot0
