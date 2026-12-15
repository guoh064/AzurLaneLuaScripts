slot0 = class("MetaQuickTacticsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot8, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipID
	slot4_1 = slot2.skillID
	slot5_1 = slot2.useCountDict
	slot6 = ""
	slot7 = {
		ship_id = slot3_1,
		skill_id = slot4_1,
		books = {}
	}

	for slot11, slot12 in pairs(slot5_1) do
		table.insert(slot7.books, {
			id = slot11,
			num = slot12
		})

		slot6 = slot6 .. slot11 .. "-" .. slot12 .. ","
	end

	print("63319 send qucik tactics data", slot3_1, slot4_1, slot6)

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(63319, slot7, 63320, function (slot0)
		local slot1, slot2, slot3, slot4, slot6
		print("63320 qucik tactics done:", slot0.ret)

		if slot0.ret == 0 then
			print("after quick", slot0.level, slot0.exp)

			slot1 = getProxy(BayProxy)
			slot2 = getProxy(BagProxy)
			slot3 = getProxy(MetaCharacterProxy)
			slot4 = slot1:getShipById(slot3_1)
			slot6 = slot4:getMetaSkillLevelBySkillID(slot4_1) < slot0.level

			slot4:updateSkill({
				skill_id = slot4_1,
				skill_lv = slot0.level,
				skill_exp = slot0.exp
			})
			slot1:updateShip(slot4)
			slot3:getMetaTacticsInfoByShipID(slot3_1):setNewExp(slot4_1, slot0.exp)

			for slot10, slot11 in pairs(slot5_1) do
				if slot11 > 0 then
					slot2:removeItemById(slot10, slot11)
				end
			end

			slot0_1:sendNotification(GAME.META_QUICK_TACTICS_DONE, {
				skillID = slot4_1,
				skillLevel = slot0.level,
				skillExp = slot0.exp,
				isLevelUp = slot6
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.ret))
		end
	end)
end

return slot0
