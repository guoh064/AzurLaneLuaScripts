slot0 = class("FetchCommanderTalentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(CommanderProxy)
	slot5_1 = slot4_1:getCommanderById(slot3_1)

	if not slot5_1 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(25010, {
		commanderid = slot3_1
	}, 25011, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.abilityid) do
				table.insert(slot1, CommanderTalent.New({
					origin = false,
					id = slot6
				}))
			end

			slot5_1:updateNotLearnedList(slot1)
			slot4_1:updateCommander(slot5_1)
			slot0_1:sendNotification(GAME.COMMANDER_FETCH_NOT_LEARNED_TALENT_DONE, {
				commander = slot5_1,
				list = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_get_skills_done") .. slot0.result .. "-" .. slot3_1)
		end
	end)
end

return slot0
