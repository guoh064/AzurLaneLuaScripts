slot0 = class("PublicGuildUpgradeTechCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot11, slot3_1, slot4_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(PlayerProxy)
	slot7_1 = slot4_1:getData()
	slot8_1 = getProxy(GuildProxy):GetPublicGuild():GetTechnologyById(slot3_1)

	if not slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_not_exist_tech"))

		return
	end

	if slot8_1:isMaxLevel() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_is_max_level"))

		return
	end

	slot9_1, slot10_1 = slot8_1:GetConsume()

	if slot7_1.gold < slot10_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_gold_no_enough"))

		return
	end

	if slot7_1.guildCoin < slot9_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_guildgold_no_enough"))

		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(62015, {
		id = slot8_1.id
	}, 62016, function (slot0)
		if slot0.result == 0 then
			slot7_1:consume({
				gold = slot10_1,
				guildCoin = slot9_1
			})
			slot4_1:updatePlayer(slot7_1)
			slot8_1:levelUp()
			slot0_1:sendNotification(GAME.PULIC_GUILD_UPGRADE_TECH_DONE, {
				id = slot3_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_upgrade_done"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
