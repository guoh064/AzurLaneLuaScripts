slot0 = class("GuildStartTechCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot11, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(PlayerProxy)
	slot5_1 = getProxy(GuildProxy)
	slot6 = slot5_1:getData()
	slot7_1 = slot4_1:getData()

	if not slot6 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	slot8_1 = slot6:getTechnologyById(slot3_1)

	if not slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_not_exist_tech"))

		return
	end

	if not slot8_1:CanUpgrade() then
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
		local slot1
		if slot0.result == 0 then
			slot1 = slot5_1:getData()

			slot7_1:consume({
				gold = slot10_1,
				guildCoin = slot9_1
			})
			slot4_1:updatePlayer(slot7_1)

			slot8_1 = slot1:getTechnologyById(slot3_1)

			slot8_1:levelUp()
			slot5_1:updateGuild(slot1)
			slot0_1:sendNotification(GAME.GUILD_START_TECH_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_upgrade_done"))
		elseif slot0.result == 4305 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_is_frozen_when_start_tech"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
