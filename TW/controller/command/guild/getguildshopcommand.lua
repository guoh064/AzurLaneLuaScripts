slot0 = class("GetGuildShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot3_1 = slot3_1 or 1
	slot4_1 = slot2.callback
	slot5_1 = getProxy(PlayerProxy)
	slot6_1 = getProxy(ShopsProxy)

	if slot3_1 == GuildConst.MANUAL_REFRESH and slot5_1:getData():getResource(PlayerConst.ResGuildCoin) < slot6_1:getGuildShop():GetResetConsume() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(60033, {
		type = slot3_1
	}, 60034, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			slot1 = GuildShop.New(slot0.info)

			if slot6_1.guildShop then
				slot6_1:updateGuildShop(slot1, true)
			else
				slot6_1:setGuildShop(slot1)
			end

			if slot3_1 == GuildConst.MANUAL_REFRESH then
				slot3 = slot5_1:getData()

				slot3:consume({
					guildCoin = slot1:GetResetConsume()
				})
				slot5_1:updatePlayer(slot3)
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_refresh_done"))
			end

			if slot4_1 then
				slot4_1(slot1)
			end

			slot0_1:sendNotification(GAME.GET_GUILD_SHOP_DONE)
		else
			if slot4_1 then
				slot4_1()
			end

			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
