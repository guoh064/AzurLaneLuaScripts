slot0 = class("ReserveCommanderBoxCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot9, slot3_1, slot4_1, slot6_1, slot7_1, slot8_1
	slot3_1 = slot1:getBody().count
	slot4_1 = getProxy(CommanderProxy)
	slot5 = slot4_1:getBoxUseCnt()

	if slot5 == CommanderConst.MAX_GETBOX_CNT then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reserve_count_is_max"))

		return
	end

	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()
	slot8_1 = 0

	for slot12 = slot5, slot5 + slot3_1 - 1 do
		slot8_1 = slot8_1 + CommanderConst.getBoxComsume(slot12)
	end

	if slot7_1.gold < slot8_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(25018, {
		type = slot3_1
	}, 25019, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot7_1:consume({
				gold = slot8_1
			})
			slot6_1:updatePlayer(slot7_1)

			slot1 = PlayerConst.addTranDrop(slot0.awards)

			slot4_1:updateBoxUseCnt(slot3_1)
			slot0_1:sendNotification(GAME.COMMANDER_RESERVE_BOX_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_lock_erro", slot0.result))
		end
	end)
end

return slot0
