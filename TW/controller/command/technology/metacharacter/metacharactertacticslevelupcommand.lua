slot0 = class("MetaCharacterTacticsLevelUpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipID
	slot4_1 = slot2.skillID

	print("63309 skill levelup", tostring(slot3_1), tostring(slot4_1))

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(63309, {
		ship_id = slot3_1,
		skill_id = slot4_1
	}, 63310, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			print("63310 skill levelup success")

			slot1 = getProxy(BayProxy)
			slot2 = slot1:getShipById(slot3_1)

			slot2:upSkillLevelForMeta(slot4_1)
			slot1:updateShip(slot2)
			slot0_1:sendNotification(GAME.TACTICS_META_LEVELUP_SKILL_DONE, {
				skillID = slot4_1,
				leftSwitchCount = slot0.switch_cnt
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
