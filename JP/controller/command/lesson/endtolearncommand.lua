slot0 = class("EndToLearnCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(22004, {
		type = 0
	}, 22005, function (slot0)
		local slot1, slot3, slot4, slot5, slot6, slot9, slot10
		if slot0.result == 0 then
			local slot2_2, slot7_2, slot8_2
			slot1 = getProxy(NavalAcademyProxy)
			slot2_2 = getProxy(BayProxy)
			slot3 = slot1:getCourse()
			slot4 = slot3:getConfig("name_show")
			slot5 = slot3.proficiency
			slot6 = math.max(slot5 - slot0.proficiency, 0)
			slot3.proficiency = slot6
			slot7_2 = {}
			slot8_2 = {}

			_.each(slot0.awards, function (slot0)
				slot7_2[slot0.ship_id] = slot0.exp
				slot8_2[slot0.ship_id] = slot0.energy
			end)

			slot9 = _.map(slot3.students, function (slot0)
				return slot2_2:getShipById(slot0)
			end)
			slot10 = Clone(slot9)

			_.each(slot10, function (slot0)
				slot0:addExp(slot7_2[slot0.id] or 0)
				slot0:cosumeEnergy(slot8_2[slot0.id] or 0)
				slot2_2:updateShip(slot0)
			end)

			slot3.students = {}
			slot3.timestamp = 0

			slot1:setCourse(slot3)
			slot0_1:sendNotification(GAME.CLASS_STOP_COURSE_DONE, {
				title = slot4,
				oldProficiency = slot5,
				newProficiency = slot6,
				oldStudents = slot9,
				newStudents = slot10
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("lesson_endToLearn", slot0.result))
	end)
end

return slot0
