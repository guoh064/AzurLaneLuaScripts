slot0 = class("NewEducateNextPlanCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.rePlay
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29042, {
		id = slot2.id
	}, 29043, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

			slot1:SetCurNode(slot0.first_node)

			slot2 = slot1:GetState(NewEducateFSM.SYSTEM.PLAN)

			slot2:SetNextPlanIdx()
			slot0_1:sendNotification(GAME.NEW_EDUCATE_NEXT_PLAN_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				node = slot0.first_node,
				isFristNode = slot2:GetCurIdx() == slot2:GetIdxList()[1] or slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_NextPlan: " .. slot0.result)
		end
	end)
end

return slot0
