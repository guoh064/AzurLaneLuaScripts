slot0 = class("MetaCharacterTacticsUnlockCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot3_1, slot4_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipID
	slot4_1 = slot2.skillID
	slot5 = slot2.materialIndex
	slot6_1 = slot2.materialInfo

	print("63311 unlock skill", tostring(slot3_1), tostring(slot4_1), tostring(slot5))

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63311, {
		ship_id = slot3_1,
		skill_id = slot4_1,
		index = slot5
	}, 63312, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			print("63312 unlock success")

			slot1 = getProxy(BayProxy)
			slot2 = slot1:getShipById(slot3_1)
			slot3 = slot2:isAllMetaSkillLock()

			slot2:upSkillLevelForMeta(slot4_1)
			slot1:updateShip(slot2)
			slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot6_1.id,
				count = slot6_1.count
			}))
			getProxy(MetaCharacterProxy):unlockMetaTacticsSkill(slot3_1, slot4_1, slot3)
			slot0_1:sendNotification(GAME.TACTICS_META_UNLOCK_SKILL_DONE, {
				metaShipID = slot3_1,
				unlockSkillID = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
