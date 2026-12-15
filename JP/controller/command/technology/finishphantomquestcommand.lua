slot0 = class("FinishPhantomQuestCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.questId
	slot5_1 = getProxy(TechnologyProxy):getBluePrintById(slot2.bluePrintId)
	slot6_1 = slot5_1:getPhantomQuestInfo(slot4_1)

	if slot6_1.unlocked or slot6_1.progress < slot6_1.config.target_num then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(12210, {
		ship_id = slot5_1.shipId,
		skin_shadow_id = slot4_1
	}, 12211, function (slot0)
		local slot1
		slot1 = ShipBluePrint.getPhantomQuestCostDrop(slot6_1)

		if slot1 then
			reducePlayerOwn(slot1)
		end

		getProxy(BayProxy):updateShipSkin(slot5_1.shipId, slot4_1, 0)
		slot0_1:sendNotification(GAME.FINISH_PHANTOM_QUEST_DONE)
	end)
end

return slot0
