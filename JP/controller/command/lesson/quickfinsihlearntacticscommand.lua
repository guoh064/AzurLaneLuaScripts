slot0 = class("QuickFinsihLearnTacticsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot11, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = getProxy(NavalAcademyProxy)
	slot5_1 = slot2.callback
	slot6_1 = slot2.onConfirm
	slot7_1 = slot4_1:getStudentById(slot3_1)
	slot8_1 = getProxy(BayProxy)
	slot9_1 = slot8_1:getShipById(slot7_1.shipId)
	slot10_1 = slot7_1:getSkillId(slot9_1)
	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(22014, {
		roomid = slot3_1
	}, 22015, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot4_1:updateUsedDailyFinishCnt()
			slot0_1:sendNotification(GAME.QUICK_FINISH_LEARN_TACTICS_DONE)

			slot1 = Clone(slot9_1.skills[slot10_1])

			slot9_1:addSkillExp(slot1.id, slot7_1.exp)
			slot8_1:updateShip(slot9_1)
			slot4_1:SaveRecentShip(slot7_1.shipId)
			slot4_1:deleteStudent(slot3_1)
			slot0_1:sendNotification(GAME.CANCEL_LEARN_TACTICS_DONE, {
				id = slot3_1,
				shipId = slot7_1.shipId,
				totalExp = slot7_1.exp,
				oldSkill = slot1,
				newSkill = slot9_1.skills[slot10_1],
				onConfirm = slot6_1,
				newShipVO = slot9_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("lesson_quickfinsh", slot0.result))
		end

		if slot5_1 ~= nil then
			slot5_1()
		end
	end)
end

return slot0
