slot0 = class("NewEducateMapEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.eventId

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29064, {
		id = slot3,
		event = slot4_1
	}, 29065, function (slot0)
		local slot1, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy)

			slot1:Cost(NewEducateHelper.Config2Drop(pg.child2_site_event_group[slot4_1].event_cost))

			slot3 = slot1:GetCurChar()

			slot3:AddEventRecord(slot4_1)

			slot4 = slot3:GetFSM()

			slot4:SetCurNode(slot0.first_node)
			slot4:SetSystemNo(NewEducateFSM.SYSTEM.MAP)

			slot5 = slot4:GetState(NewEducateFSM.SYSTEM.MAP)

			slot5:SetSiteState({
				key = NewEducateConst.SITE_STATE_TYPE.EVENT,
				value = slot4_1
			})
			slot5:FinishEvent(slot4_1)
			slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_EVENT_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				node = slot0.first_node
			})
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataSite(slot3.id, slot3:GetGameCnt(), slot3:GetRoundData().round, 2, slot4_1))
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_MapEvent: " .. slot0.result)
		end
	end)
end

return slot0
