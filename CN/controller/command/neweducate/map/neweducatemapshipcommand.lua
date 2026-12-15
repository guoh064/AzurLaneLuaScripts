slot0 = class("NewEducateMapShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.shipId

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29068, {
		id = slot3,
		character = slot4_1
	}, 29069, function (slot0)
		local slot1, slot4, slot5, slot6, slot7
		if slot0.result == 0 then
			local slot2_2
			slot1 = getProxy(NewEducateProxy)
			slot2_2 = pg.child2_site_character[slot4_1]

			slot1:Cost(NewEducateHelper.Config2Drop(slot2_2.cost))

			slot4 = underscore.detect(pg.child2_site_character.get_id_list_by_group[slot2_2.group], function (slot0)
				return pg.child2_site_character[slot0].level == slot2_2.level + 1
			end)

			if slot4 then
				slot1:GetCurChar():UpdateShipId(slot4_1, slot4)
			end

			slot5 = slot1:GetCurChar()
			slot6 = slot5:GetFSM()

			slot6:SetCurNode(slot0.first_node)
			slot6:SetSystemNo(NewEducateFSM.SYSTEM.MAP)

			slot7 = slot6:GetState(NewEducateFSM.SYSTEM.MAP)

			slot7:SetSiteState({
				key = NewEducateConst.SITE_STATE_TYPE.SHIP,
				value = slot4_1
			})

			if slot4 then
				slot7:AddSelectedShip(slot4)
			end

			slot0_1:sendNotification(GAME.NEW_EDUCATE_MAP_SHIP_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop),
				node = slot0.first_node
			})
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataSite(slot5.id, slot5:GetGameCnt(), slot5:GetRoundData().round, 3, slot4_1))

			return
		end

		pg.TipsMgr.GetInstance():ShowTips("NewEducate_MapShip: " .. slot0.result)
	end)
end

return slot0
