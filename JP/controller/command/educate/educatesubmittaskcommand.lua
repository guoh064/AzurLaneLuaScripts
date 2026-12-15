slot0 = class("EducateSubmitTaskCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback

	pg.ConnectionMgr.GetInstance():Send(27023, {
		id = slot2_1.id,
		system = slot2_1.system
	}, 27024, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(EducateProxy)

			if slot2_1.id == slot1:GetUnlockSecretaryTaskId() then
				slot1:SetSecretaryUnlock()
			end

			EducateHelper.UpdateDropsData(slot0.awards)
			slot1:GetTaskProxy():RemoveTaskById(slot2_1.id)
			slot0_1:sendNotification(GAME.EDUCATE_SUBMIT_TASK_DONE, {
				awards = slot0.awards
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate submit task error: ", slot0.result))
		end
	end)
end

return slot0
