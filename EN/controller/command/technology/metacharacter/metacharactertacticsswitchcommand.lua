slot0 = class("MetaCharacterTacticsSwitchCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipID
	slot4_1 = slot2.skillID

	print("63307 switch skill", tostring(slot3_1), tostring(slot4_1))

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(63307, {
		ship_id = slot3_1,
		skill_id = slot4_1
	}, 63308, function (slot0)
		if slot0.result == 0 then
			print("63308 switch success")
			getProxy(MetaCharacterProxy):switchMetaTacticsSkill(slot3_1, slot4_1)
			getProxy(MetaCharacterProxy):tryRemoveMetaSkillLevelMaxInfo(slot3_1, slot4_1)
			slot0_1:sendNotification(GAME.TACTICS_META_SWITCH_SKILL_DONE, {
				metaShipID = slot3_1,
				skillID = slot4_1,
				leftSwitchCount = slot0.switch_cnt
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
