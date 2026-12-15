slot0 = class("StartToLearnCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().students
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(22002, {
		students = slot3_1
	}, 22003, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = getProxy(NavalAcademyProxy)
			slot2 = slot1:getCourse()
			slot2.students = slot3_1
			slot2.timestamp = pg.TimeMgr.GetInstance():GetServerTime()

			slot1:setCourse(slot2)
			slot0_1:sendNotification(GAME.CLASS_START_COURSE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("lesson_startToLearn", slot0.result))
		end
	end)
end

return slot0
