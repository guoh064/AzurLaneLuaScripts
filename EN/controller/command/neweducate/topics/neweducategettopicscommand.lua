slot0 = class("NewEducateGetTopicsCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(29015, {
		id = slot2.id
	}, 29016, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

			slot1:SetSystemNo(NewEducateFSM.SYSTEM.TOPIC)
			slot1:SetState(NewEducateFSM.SYSTEM.TOPIC, NewEducateTopicState.New({
				finished = #slot0.chats == 0 and 1 or 0,
				chats = slot0.chats
			}))
			existCall(slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_GetTopics: " .. slot0.result)
		end
	end)
end

return slot0
