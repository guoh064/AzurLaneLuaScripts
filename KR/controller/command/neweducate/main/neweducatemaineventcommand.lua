slot0 = class("NewEducateMainEventCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(29011, {
		id = slot1:getBody().id
	}, 29012, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

			slot1:SetCurNode(slot0.first_node)
			slot1:SetSystemNo(NewEducateFSM.SYSTEM.EVENT)

			if slot0.first_node ~= 0 then
				slot0_1:sendNotification(GAME.NEW_EDUCATE_NODE_START, {
					node = slot0.first_node
				})
			else
				slot0_1:sendNotification(GAME.NEW_EDUCATE_CHECK_FSM)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_MainEvent: " .. slot0.result)
		end
	end)
end

return slot0
