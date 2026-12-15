slot0 = class("NewEducateMapNormalCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.normalId

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29062, {
		id = slot3,
		work_id = slot4_1
	}, 29063, function (slot0)
		local slot1, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy)

			slot1:Cost(NewEducateHelper.Config2Drop(pg.child2_site_normal[slot4_1].cost))

			slot3 = slot1:GetCurChar()

			slot3:AddNormalRecord(slot4_1)

			slot4 = slot3:GetFSM()

			slot4:SetCurNode(slot0.first_node)
			slot4:SetSystemNo(NewEducateFSM.SYSTEM.MAP)

			slot5 = slot4:GetState(NewEducateFSM.SYSTEM.MAP)

			slot5:SetSiteState({
				key = NewEducateConst.SITE_STATE_TYPE.NORMAL,
				value = slot4_1
			})
			slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_NORMAL_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				node = slot0.first_node
			})
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataSite(slot3.id, slot3:GetGameCnt(), slot3:GetRoundData().round, 1, slot4_1))
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_MapNormal: " .. slot0.result)
		end
	end)
end

return slot0
