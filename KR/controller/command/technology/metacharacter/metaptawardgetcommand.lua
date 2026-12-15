slot0 = class("MetaPTAwardGetCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1
	slot2_1 = getProxy(MetaCharacterProxy)
	slot3_1 = slot1:getBody()

	print("34003 meta pt award send:", slot3_1.groupID, slot3_1.targetCount)

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(34003, {
		group_id = slot3_1.groupID,
		target_pt = slot3_1.targetCount
	}, 34004, function (slot0)
		local slot1, slot2
		print("34004 meta pt award done:", slot0.result)

		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			slot2 = slot2_1:getMetaProgressVOByID(slot3_1.groupID)

			slot2:updatePTLevel(table.indexof(slot2.metaPtData.targets, slot3_1.targetCount))
			slot0_1:sendNotification(GAME.GET_META_PT_AWARD_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(34004 + " : " + slot0.result)
		end
	end)
end

return slot0
