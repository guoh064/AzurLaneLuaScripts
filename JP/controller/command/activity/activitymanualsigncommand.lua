slot0 = class("ActivityManualSignCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot5, slot6, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.activity_id
	slot4 = getProxy(ActivityProxy):getActivityById(slot3_1)

	if not slot4 or slot4:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if slot2_1.cmd == ManualSignActivity.OP_GET_AWARD and not slot4:AnyAwardCanGet() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_error") .. "1")

		return
	end

	slot5 = {}

	if slot2_1.cmd == ManualSignActivity.OP_GET_AWARD then
		slot5 = slot4:GetCanGetAwardIndexList()
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11202, {
		activity_id = slot3_1,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = slot5,
		kvargs1 = slot2_1.kvargs1
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.GetTranAwards(slot2_1, slot0)

			if slot2_1.cmd == ManualSignActivity.OP_SIGN then
				slot0_1:HandleSign(slot3_1)
			elseif slot2_1.cmd == ManualSignActivity.OP_GET_AWARD then
				slot0_1:HandleGetAward(slot3_1)
			end

			slot0_1:sendNotification(GAME.ACT_MANUAL_SIGN_DONE, {
				awards = slot1,
				id = slot3_1,
				cmd = slot2_1.cmd
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleSign = function(slot0, slot1)
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2:getActivityById(slot1)

	slot3:Signed()
	slot2:updateActivity(slot3)
end

slot0.HandleGetAward = function(slot0, slot1)
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2:getActivityById(slot1)

	slot3:GetAllAwards()
	slot2:updateActivity(slot3)
end

return slot0
