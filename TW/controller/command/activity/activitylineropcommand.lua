slot0 = class("ActivityLinerOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot10, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

	if not slot5_1 or slot5_1:isEnd() then
		return
	end

	slot6 = slot2_1.drop

	if slot6 then
		slot7 = getProxy(PlayerProxy):getData()

		if slot6.type == DROP_TYPE_RESOURCE and slot6.id == 1 and slot7:GoldMax(slot6.count) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))

			return
		end

		if slot6.type == DROP_TYPE_RESOURCE and slot6.id == 2 and slot7:OilMax(slot6.count) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))

			return
		end

		if slot6.type == DROP_TYPE_ITEM then
			slot8 = Item.getConfigData(slot6.id)

			if slot8.type == Item.EXP_BOOK_TYPE and slot8.max_num < getProxy(BagProxy):getItemCountById(slot6.id) + slot6.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("expbook_max_tip_title"))

				return
			end
		end
	end

	slot7 = pg.ConnectionMgr.GetInstance()
	slot10 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = {}
	}

	slot7:Send(11202, slot10, 11203, function (slot0)
		local slot1, slot4
		if slot0.result == 0 then
			slot1 = {}
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			if slot2_1.cmd == 1 then
				slot4 = slot5_1:GetCurTime():GetType()

				switch(slot4, {
					[LinerTime.TYPE.TARGET] = function ()
					end,
					[LinerTime.TYPE.EXPLORE] = function ()
						slot5_1:AddExploredRoom(slot2_1.arg1)
					end,
					[LinerTime.TYPE.EVENT] = function ()
						slot5_1:AddEvent(slot2_1.arg1, slot2_1.arg2)
					end,
					[LinerTime.TYPE.STORY] = function ()
					end
				})

				if slot5_1:CheckTimeFinish() then
					slot5_1:UpdateTimeIdx()
					slot5_1:UpdateRoomIdx(true)
				end

				if slot5_1:CheckRoomFinish() then
					slot5_1:UpdateRoomIdx(false)
				end
			elseif slot2_1.cmd == 2 then
				slot5_1:AddTimeAwardFlag(slot2_1.arg1)
			elseif slot2_1.cmd == 3 then
				slot5_1:AddRoomAwardFlag(slot2_1.arg1)
			elseif slot2_1.cmd == 4 then
				slot5_1:AddEventAwardFlag(slot2_1.arg1, slot2_1.arg2)
			end

			slot4_1:updateActivity(slot5_1)

			if slot3_1 then
				slot3_1()
			end

			slot0_1:sendNotification(GAME.ACTIVITY_LINER_OP_DONE, {
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
