slot0 = class("BuildCommaderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot8, slot9, slot12, slot4_1, slot5_1, slot6_1, slot11_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.callback
	slot5_1 = slot2.tip
	slot6_1 = getProxy(CommanderProxy)
	slot8 = getProxy(PlayerProxy):getData()
	slot9 = getProxy(BagProxy)
	slot11_1 = {}

	for slot15, slot16 in ipairs(slot6_1:getPoolById(slot3):getConsume()) do
		if slot16[1] == DROP_TYPE_RESOURCE then
			if slot8:getResById(slot16[2]) < slot16[3] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return
			end
		elseif slot16[1] == DROP_TYPE_ITEM and slot9:getItemCountById(slot16[2]) < slot16[3] then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

			return
		end

		table.insert(slot11_1, Drop.Create(slot16))
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(25002, {
		boxid = slot3
	}, 25003, function (slot0)
		if slot0.result == 0 then
			slot6_1:updateBox(CommanderBox.New(slot0.box))

			for slot5, slot6 in ipairs(slot11_1) do
				slot0_1:sendNotification(GAME.CONSUME_ITEM, slot6)
			end

			slot0_1:sendNotification(GAME.COMMANDER_ON_BUILD_DONE)

			if slot5_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_build_done"))
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_build_erro", slot0.result))
		end

		if slot4_1 then
			slot4_1()
		end
	end)
end

return slot0
