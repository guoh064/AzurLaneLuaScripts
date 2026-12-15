slot0 = class("NewEducateSelTalentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.talentId
	slot5_1 = slot2.idx
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29023, {
		id = slot2.id,
		talent = slot4_1
	}, 29024, function (slot0)
		local slot3, slot4, slot5
		if slot0.result == 0 then
			slot3 = getProxy(NewEducateProxy):GetCurChar():GetFSM():GetState(NewEducateFSM.SYSTEM.TALENT)

			slot3:MarkFinish()

			slot4 = NewEducateDropHelper.HandleDrops(slot0.drop)

			slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_TALENT_DONE, {
				idx = slot5_1,
				drops = slot4
			})

			slot5 = getProxy(NewEducateProxy):GetCurChar()

			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataTalent(slot5.id, slot5:GetGameCnt(), slot5:GetRoundData().round, 2, slot4_1, table.concat(slot3:GetTalents(), ",")))
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_SelTalent: " .. slot0.result)
		end
	end)
end

return slot0
