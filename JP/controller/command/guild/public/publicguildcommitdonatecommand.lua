slot0 = class("PublicGuildCommitDonateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot7, slot5_1, slot6_1
	slot3 = slot1:getBody().id
	slot5_1 = getProxy(GuildProxy):GetPublicGuild()
	slot6_1 = slot5_1:GetDonateTaskById(slot3)

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_not_exist_donate_task"))

		return
	end

	if not slot6_1:canCommit() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if not slot5_1:HasDonateCnt() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_times_not enough"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(62002, {
		id = slot3
	}, 62003, function (slot0)
		local slot1, slot2, slot3, slot4, slot6
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.donate_tasks) do
				table.insert(slot1, GuildDonateTask.New({
					id = slot6
				}))
			end

			slot5_1:UpdateDonateTasks(slot1)
			slot5_1:IncDonateCount()

			slot2 = getProxy(PlayerProxy)
			slot3 = slot2:getData()
			slot4 = slot6_1:getConfig("award_contribution")

			slot3:addResources({
				guildCoin = slot4
			})
			slot2:updatePlayer(slot3)
			slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.Create(slot6_1:getCommitItem()))

			slot6 = {}

			table.insert(slot6, Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResGuildCoin,
				count = slot4
			}))
			slot0_1:sendNotification(GAME.PUBLIC_GUILD_COMMIT_DONATE_DONE, {
				awards = slot6
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_dissolve_erro", slot0.result))
		end
	end)
end

return slot0
