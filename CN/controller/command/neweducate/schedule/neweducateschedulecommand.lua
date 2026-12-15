slot0 = class("NewEducateScheduleCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.planKVs
	slot5_1 = slot2.isSkip
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29040, {
		id = slot3_1,
		plans = slot4_1
	}, 29041, function (slot0)
		local slot1, slot2, slot3, slot5
		if slot0.result == 0 then
			local slot4_2
			slot1 = getProxy(NewEducateProxy):GetCurChar()
			slot2 = slot1:GetFSM()

			slot2:SetSystemNo(NewEducateFSM.SYSTEM.PLAN)

			slot3 = slot2:GetState(NewEducateFSM.SYSTEM.PLAN)
			slot4_2 = slot0.plans
			slot4_2 = slot4_2 or slot4_1

			slot0_1:TrackPlan(slot1, slot4_1, slot4_2)
			slot3:SetPlans(slot4_2)
			slot3:SetResources(slot1:GetResources())
			slot3:SetAttrs(slot1:GetAttrs())

			slot5 = getProxy(NewEducateProxy):GetCurChar():GetPlanDiscountInfos()

			for slot9, slot10 in ipairs(slot4_1) do
				getProxy(NewEducateProxy):Costs(NewEducatePlan.New(slot10.value):GetCostWithBenefit(slot5))
			end

			slot0_1:sendNotification(GAME.NEW_EDUCATE_SCHEDULE_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				callback = function ()
					if #slot4_2 > 0 then
						if not slot5_1 then
							slot0_1:sendNotification(GAME.NEW_EDUCATE_NEXT_PLAN, {
								id = slot3_1
							})
						else
							slot0_1:sendNotification(GAME.NEW_EDUCATE_SCHEDULE_SKIP, {
								id = slot3_1
							})
						end
					else
						slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_EXTRA_DROP, {
							id = slot3_1,
							scheduleDrops = {}
						})
					end
				end
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips("NewEducate_Schedule: " .. slot0.result)
	end)
end

slot0.TrackPlan = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = underscore.map(slot2, function (slot0)
		return slot0.value
	end)

	table.sort(slot3, CompareFuncs({
		function (slot0)
			return slot0.key
		end
	}))

	slot6 = pg.m02

	slot6:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataPlan(slot1.id, slot1:GetGameCnt(), slot1:GetRoundData().round, table.concat(slot4, ","), table.concat(underscore.map(slot3, function (slot0)
		return slot0.value
	end), ",")))
end

return slot0
