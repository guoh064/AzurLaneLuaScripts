slot0 = class("CancelLearnTacticsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot12, slot3_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4 = slot2.type
	slot5_1 = getProxy(NavalAcademyProxy)

	if not slot5_1:ExistStudent(slot3_1) then
		return
	end

	slot6_1 = slot5_1:getStudentById(slot3_1)
	slot7_1 = slot2.callback
	slot8_1 = slot2.onConfirm

	if not slot6_1 then
		existCall(slot7_1)

		return
	end

	slot9_1 = getProxy(BayProxy)
	slot10_1 = slot9_1:getShipById(slot6_1.shipId)
	slot11_1 = slot6_1:getSkillId(slot10_1)

	if not slot10_1.skills[slot11_1] then
		pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_noskill_erro"))

		return
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(22203, {
		room_id = slot3_1,
		type = slot4
	}, 22204, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = Clone(slot10_1.skills[slot11_1])

			slot10_1:addSkillExp(slot1.id, slot0.exp)
			slot9_1:updateShip(slot10_1)
			slot5_1:deleteStudent(slot3_1)
			slot5_1:SaveRecentShip(slot6_1.shipId)
			slot0_1:sendNotification(GAME.CANCEL_LEARN_TACTICS_DONE, {
				id = slot3_1,
				shipId = slot6_1.shipId,
				totalExp = slot0.exp,
				oldSkill = slot1,
				newSkill = slot10_1.skills[slot11_1],
				onConfirm = slot8_1,
				newShipVO = slot10_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("lesson_endToLearn", slot0.result))
		end

		if slot7_1 ~= nil then
			slot7_1()
		end
	end)
end

return slot0
