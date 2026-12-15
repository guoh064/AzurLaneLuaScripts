slot0 = class("EducateExecutePlansCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback
	slot4_1 = getProxy(EducateProxy)

	pg.ConnectionMgr.GetInstance():Send(27002, {
		type = 1
	}, 27003, function (slot0_2)
		if slot0_2.result == 0 then
			local slot1_2
			slot1_2 = slot4_1:GetPlanProxy():GetGridData()

			slot4_1:ReduceResForPlans()
			slot4_1:GetPlanProxy():OnExecutePlanDone()
			slot4_1:GetPlanProxy():UpdateHistory()
			slot0_1:sendNotification(GAME.CHANGE_SCENE, SCENE.EDUCATE, {
				ingoreGuideCheck = true,
				onEnter = function ()
					slot0_1:sendNotification(GAME.EDUCATE_EXECUTE_PLANS_DONE, {
						gridData = slot1_2,
						plan_results = slot0_2.plan_results,
						events = slot0_2.events,
						isSkip = slot2_1.isSkip,
						isSkipEvent = slot2_1.isSkipEvent
					})
				end
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("educate execute plans error: ", slot0_2.result))
	end)
end

return slot0
