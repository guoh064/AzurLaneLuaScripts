local slot0_0
slot0_0 = class("EducateBuyCollectCommand", pm.SimpleCommand)
slot0_0.TYPE = {
	POLAROID = 3,
	ENDING = 1,
	MEMORY = 2
}

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.id
	slot5_1 = slot2.cost
	slot6_1 = getProxy(PlayerProxy)
	slot7_1 = slot6_1:getData()

	if slot7_1.gold < slot5_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot8_1 = getProxy(EducateProxy)

	if slot3_1 == slot0_0.TYPE.ENDING and table.contains(slot8_1:GetAllEndings(), slot4_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_already owned"))

		return
	end

	if slot3_1 == slot0_0.TYPE.MEMORY and table.contains(slot8_1:GetMemories(), slot4_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_already owned"))

		return
	end

	if slot3_1 == slot0_0.TYPE.POLAROID and table.contains(slot8_1:GetPolaroidList(), slot4_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_already owned"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(27049, {
		type = slot3_1,
		ids = slot4_1
	}, 27050, function (slot0)
		if slot0.result == 0 then
			slot7_1:consume({
				gold = slot5_1
			})
			slot6_1:updatePlayer(slot7_1)
			switch(slot3_1, {
				[slot0_0.TYPE.ENDING] = function ()
					slot8_1:AddEndingFromBuy(slot4_1)
					slot8_1:AddEndingBuyCnt()
				end,
				[slot0_0.TYPE.MEMORY] = function ()
					slot8_1:AddMemory(slot4_1)
					slot8_1:AddMemoryBuyCnt()
				end,
				[slot0_0.TYPE.POLAROID] = function ()
					for slot5, slot6 in ipairs(pg.child_polaroid.get_id_list_by_group[pg.child_polaroid[slot4_1].group]) do
						slot8_1:AddPolaroid(slot6)
					end

					slot8_1:AddPolaroidBuyCnt()
				end
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("child_buy_collect_success"))
			slot0_1:sendNotification(GAME.EDUCATE_BUY_COLLECT_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate buy collect error: ", slot0.result))
		end
	end)
end

return slot0_0
