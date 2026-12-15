slot0 = class("StartLearnTacticsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot6, slot9, slot4_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2.shipId
	slot4_1 = slot2.lessonId
	slot5 = slot2.skillPos
	slot6 = slot2.roomId
	slot7_1 = getProxy(BagProxy)
	slot8_1 = slot7_1:getItemById(slot4_1)

	if not slot8_1 or slot8_1.count == 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot8_1:getConfig("name")))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(22201, {
		room_id = slot6,
		ship_id = slot3,
		skill_pos = slot5,
		item_id = slot4_1
	}, 22202, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			slot1 = getProxy(NavalAcademyProxy)
			slot3 = Student.New(slot0.class_info)

			slot3:setTime(Item.getConfigData(slot4_1).usage_arg[1])
			slot3:setLesson(slot4_1)
			slot1:addStudent(slot3)
			slot7_1:removeItemById(slot8_1.id, 1)
			slot0_1:sendNotification(GAME.START_TO_LEARN_TACTICS_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("lesson_endToLearn", slot0.result))
		end
	end)
end

return slot0
