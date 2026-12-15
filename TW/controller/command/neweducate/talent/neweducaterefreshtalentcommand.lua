slot0 = class("NewEducateRefreshTalentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.talentId
	slot5_1 = slot2.idx
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29021, {
		id = slot2.id,
		talent = slot4_1
	}, 29022, function (slot0)
		if slot0.result == 0 then
			getProxy(NewEducateProxy):GetCurChar():GetFSM():GetState(NewEducateFSM.SYSTEM.TALENT):OnRefreshTalent(slot4_1, slot0.talent)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_TALENT_DONE, {
				idx = slot5_1,
				newId = slot0.talent
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_RefreshTalent: " .. slot0.result)
		end
	end)
end

return slot0
