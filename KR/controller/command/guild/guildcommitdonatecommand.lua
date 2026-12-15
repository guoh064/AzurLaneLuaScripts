slot0 = class("GuildCommitDonateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot5, slot7, slot4_1, slot6_1
	slot3 = slot1:getBody().taskId
	slot4_1 = getProxy(GuildProxy)
	slot5 = slot4_1:getData()

	if not slot5 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	slot6_1 = slot5:getDonateTaskById(slot3)

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_not_exist_donate_task"))

		return
	end

	if not slot6_1:canCommit() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	if not slot5:canDonate() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_donate_times_not enough"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(62002, {
		id = slot3
	}, 62003, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot8, slot10, slot11
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.donate_tasks) do
				table.insert(slot1, GuildDonateTask.New({
					id = slot6
				}))
			end

			slot2 = getProxy(PlayerProxy)
			slot3 = slot2:getData()
			slot4 = slot4_1:getData()

			slot4:getMemberById(slot3.id):AddLiveness(slot6_1:GetLivenessAddition())
			slot4:updateDonateTasks(slot1)
			slot4:updateDonateCount()
			slot4_1:updateGuild(slot4)

			slot6 = slot6_1:getConfig("award_contribution")

			slot3:addResources({
				guildCoin = slot6
			})
			slot2:updatePlayer(slot3)
			slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.Create(slot6_1:getCommitItem()))

			slot8 = {}

			table.insert(slot8, Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResGuildCoin,
				count = slot6
			}))

			slot10 = slot6_1:getConfig("award_capital")
			slot11 = slot6_1:getConfig("award_tech_exp")

			slot0_1:sendNotification(GAME.GUILD_COMMIT_DONATE_DONE, {
				awards = slot8,
				capital = slot10,
				techPoint = slot11
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("guild_dissolve_erro", slot0.result))
		end
	end)
end

return slot0
