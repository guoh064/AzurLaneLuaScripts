slot0 = class("GuildUpdateNodeAnimFlagCommand", import(".GuildEventBaseCommand"))

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.position

	if not slot0_1:ExistMission(slot3_1) then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(61025, {
		perf = {
			{
				event_id = slot3_1,
				index = slot4_1
			}
		}
	}, 61026, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(GuildProxy)
			slot2 = slot1:getData()

			slot2:GetActiveEvent():GetMissionById(slot3_1):UpdateNodeAnimFlagIndex(slot4_1)
			slot1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_UPDATE_NODE_ANIM_FLAG_DONE, {
				id = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
