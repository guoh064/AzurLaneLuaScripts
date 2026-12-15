slot0 = class("MiniGameShopBuyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6, slot10, slot14, slot15, slot4_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2 and slot2.callback
	slot4_1 = slot2.id
	slot5 = slot2.list
	slot6 = pg.gameroom_shop_template[slot4_1]
	slot7_1 = 0
	slot8_1 = 0

	for slot12, slot13 in ipairs(slot5) do
		slot14 = slot13.id
		slot15 = slot13.num
		slot8_1 = slot8_1 + slot15
		slot7_1 = slot7_1 + slot6.price * slot15
	end

	if getProxy(GameRoomProxy):getTicket() < slot7_1 then
		slot10 = pg.MsgboxMgr.GetInstance()

		slot10:ShowMsgBox({
			content = i18n("game_ticket_notenough"),
			onYes = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.GAME_HALL)
			end,
			onNo = function ()
			end
		})

		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(26152, {
		goodsid = slot4_1,
		selected = slot5
	}, 26153, function (slot0)
		local slot1, slot3, slot6
		slot1 = nil

		if slot0.result == 0 then
			slot3 = getProxy(PlayerProxy):getRawData()
			slot6 = slot7_1

			slot3:consume({
				[id2res(GameRoomProxy.ticket_res_id)] = slot6 or 0
			})

			slot3 = getProxy(ShopsProxy):getMiniShop()

			slot3:consume(slot4_1, slot8_1)
			getProxy(ShopsProxy):setMiniShop(slot3)
			slot0_1:sendNotification(GAME.MINI_GAME_SHOP_BUY_DONE, {
				list = PlayerConst.addTranDrop(slot0.drop_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
