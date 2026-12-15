slot0 = class("CreateGuildCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot7, slot2_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1:getName()
	slot4_1 = pg.gameset.create_guild_cost.key_value
	slot5_1 = getProxy(PlayerProxy)
	slot6_1 = slot5_1:getData()

	if slot6_1:getTotalGem() < slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_error_nomoney"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(60001, {
		faction = slot2_1:getFaction(),
		policy = slot2_1:getPolicy(),
		name = slot3,
		manifesto = slot2_1:getManifesto()
	}, 60002, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = Guild.New({
				base = slot2_1
			})

			slot1:setId(slot0.id)

			slot2 = getProxy(GuildProxy)
			slot3 = GuildMember.New({
				liveness = 0,
				online = 1,
				id = slot6_1.id,
				name = slot6_1.name,
				lv = slot6_1.level,
				adv = slot6_1.manifesto,
				display = {
					icon = slot6_1.icon,
					character = slot6_1.character,
					icon_theme = slot6_1.iconTheme,
					transform_flag = slot6_1.transformFlag,
					skin = slot6_1.skinId,
					marry_flag = slot6_1.proposeTime
				},
				join_time = pg.TimeMgr.GetInstance():GetServerTime()
			})

			slot3:setDuty(GuildConst.DUTY_COMMANDER)
			slot1:addMember(slot3)
			slot1:StartTech(pg.guildset.guild_tech_default.key_value)
			slot2:addGuild(slot1)
			slot6_1:consume({
				gem = slot4_1
			})
			slot5_1:updatePlayer(slot6_1)
			slot0_1:sendNotification(GAME.HANDLE_GUILD_AND_PUBLIC_GUILD_TECH)
			slot0_1:sendNotification(GAME.CREATE_GUILD_DONE)
			slot0_1:sendNotification(GAME.GUILD_GET_USER_INFO)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_create_sucess"))
		elseif slot0.result == 2015 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_name_invaild"))
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_create_error", slot0.result))
		end
	end)
end

return slot0
