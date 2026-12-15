slot0 = class("NewEducateTriggerNodeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot5_1 = slot2.costs
	slot5_1 = slot5_1 or {}

	pg.ConnectionMgr.GetInstance():Send(29030, {
		id = slot3_1,
		branch = slot2.branch or 0
	}, 29031, function (slot0_2)
		local slot1
		if slot0_2.result == 0 then
			local slot2_2
			getProxy(NewEducateProxy):Costs(slot5_1)

			slot1 = NewEducateDropHelper.HandleDrops(slot0_2.drop)
			slot2_2 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

			slot2_2:SetCurNode(slot0_2.next_node)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_NEXT_NODE, {
				node = slot0_2.next_node,
				drop = slot1,
				noNextCb = function ()
					local slot0
					if slot0_2.next_node == 0 then
						if slot2_2:GetSystemNo() == NewEducateFSM.SYSTEM.PLAN then
							slot0 = slot2_2:GetState(NewEducateFSM.SYSTEM.PLAN)

							if slot0:IsFinish() then
								slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_EXTRA_DROP, {
									id = slot3_1,
									scheduleDrops = slot0:GetDrops()
								})
							else
								slot0_1:sendNotification(GAME.NEW_EDUCATE_NEXT_PLAN, {
									id = slot3_1
								})
							end
						else
							slot0_1:sendNotification(GAME.NEW_EDUCATE_CHECK_FSM)
						end
					end
				end
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips("NewEducate_TriggerNode: " .. slot0_2.result)
	end)
end

return slot0
