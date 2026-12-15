slot0 = class("EducateSetTargetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3_1, slot2_1, slot4_1
	slot3_1 = slot1
	slot2_1 = slot1.getBody(slot3_1)
	slot3_1 = slot2_1 and slot2_1.callback
	slot4_1 = slot2_1.open

	pg.ConnectionMgr.GetInstance():Send(27019, {
		id = slot2_1.id
	}, 27020, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(EducateProxy)

			slot1:GetTaskProxy():UpdateTargetAwardStatus(false)
			slot1:GetTaskProxy():SetTarget(slot2_1.id)
			slot1:UpdateGameStatus()
			slot0_1:sendNotification(GAME.EDUCATE_SET_TARGET_DONE, {
				autoOpen = slot4_1
			})

			if slot3_1 then
				slot3_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate set target error: ", slot0.result))
		end
	end)
end

return slot0
