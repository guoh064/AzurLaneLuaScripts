slot0 = class("NewEducateSelEndingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.endingId
	slot5_1 = slot2.isMain
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29005, {
		id = slot3_1,
		ending_id = slot4_1
	}, 29006, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy)

			slot1:AddFinishedEnding(slot4_1)
			slot1:GetCurChar():GetFSM():GetState(NewEducateFSM.SYSTEM.ENDING):SelEnding(slot4_1)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_SEL_ENDING_DONE, {
				id = slot4_1,
				isMain = slot5_1
			})
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataEnding(slot3_1, slot1:GetCurChar():GetGameCnt(), slot4_1))
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_SelTalent: " .. slot0.result)
		end
	end)
end

return slot0
