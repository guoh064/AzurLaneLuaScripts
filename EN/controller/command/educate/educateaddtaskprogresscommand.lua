slot0 = class("EducateAddTaskProgressCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2
	slot2 = slot1:getBody()
	slot3 = slot2 and slot2.callback

	pg.ConnectionMgr.GetInstance():Send(27037, {
		type_1 = slot2.system,
		progresses = slot2.progresses
	}, 27038, function (slot0)
		if slot0.result ~= 0 then
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate add task progress error: ", slot0.result))
		end
	end)
end

return slot0
