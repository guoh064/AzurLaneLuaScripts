slot0 = class("GuildShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot11, slot13, slot14, slot3_1, slot5_1, slot6_1, slot7_1, slot9_1, slot12_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.goodsId
	slot4 = slot2.selectedId
	slot5_1 = #slot4
	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()
	slot9_1 = getProxy(ShopsProxy)
	slot11 = slot9_1:getGuildShop():getGoodsById(slot3_1)
	slot12_1 = slot11:GetPrice()

	if slot7_1:getResource(8) < slot12_1 * slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if not slot11:CanPurchaseCnt(slot5_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_cnt_no_enough"))

		return
	end

	slot13 = {}

	for slot17, slot18 in ipairs(slot4) do
		if not slot13[slot18] then
			slot13[slot18] = {
				count = 1,
				id = slot18
			}
		else
			slot13[slot18].count = slot13[slot18].count + 1
		end
	end

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(60035, {
		goodsid = slot11.configId,
		index = slot11.index,
		selected = _.values(slot13)
	}, 60036, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2 = slot9_1:getGuildShop()

			slot2:UpdateGoodsCnt(slot3_1, slot5_1)
			slot9_1:updateGuildShop(slot2)
			slot7_1:consume({
				guildCoin = slot12_1 * slot5_1
			})
			slot6_1:updatePlayer(slot7_1)
			slot0_1:sendNotification(GAME.ON_GUILD_SHOP_PURCHASE_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
