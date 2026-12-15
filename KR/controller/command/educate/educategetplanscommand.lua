slot0 = class("EducateGetPlansCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback

	pg.ConnectionMgr.GetInstance():Send(27012, {
		plans = slot2_1.plans
	}, 27013, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):GetPlanProxy():SetGridData(slot0.plans)
			slot0_1:sendNotification(GAME.EDUCATE_EXECUTE_PLANS, {
				isSkip = slot2_1.isSkip,
				isSkipEvent = slot2_1.isSkipEvent
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate get plans error: ", slot0.result))
		end
	end)
end

return slot0
