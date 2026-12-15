slot0 = class("NewEducateGetMapCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().id
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(29060, {
		id = slot3_1
	}, 29061, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy):GetCurChar()

			slot1:GetFSM():SetState(NewEducateFSM.SYSTEM.MAP, NewEducateMapState.New(slot3_1, slot0.fsm_site))
			slot1:SetShipIds(slot0.characters or {})
			slot0_1:sendNotification(GAME.NEW_EDUCATE_GET_MAP_DONE, {
				drops = NewEducateDropHelper.HandleDrops(slot0.drop)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_GetMap: " .. slot0.result)
		end
	end)
end

return slot0
