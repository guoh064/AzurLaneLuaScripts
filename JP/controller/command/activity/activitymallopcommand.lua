local slot0_0
slot0_0 = class("ActivityMallOPCommand", pm.SimpleCommand)
slot0_0.CMD = {
	START_ORDER = 1,
	GET_STAFF_DATA = 8,
	TRIGGER_POINT = 6,
	SET_FLOOR_STAFF = 7,
	INPUT_GOLD = 4,
	SETTLE_ROUND = 3,
	COMPLETE_ORDER = 2
}

slot0_0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot10, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot2_1.activity_id
	slot6 = slot4_1:getActivityById(slot5_1)

	if not slot6 or slot6:isEnd() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()
	slot10 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = slot2_1.arg_list or {}
	}

	slot7:Send(11202, slot10, 11203, function (slot0_2)
		local slot2, slot4
		if slot0_2.result == 0 then
			local slot1_2, slot3_2
			slot1_2 = slot4_1:getActivityById(slot5_1)
			slot2 = slot1_2:GetLevelData().level
			slot3_2 = slot2

			switch(slot2_1.cmd, {
				[slot0_0.CMD.START_ORDER] = function ()
					slot1_2:OnStartOrderDone(slot2_1.arg1, slot0_2.number[1], slot2_1.arg_list)

					for slot3, slot4 in ipairs(MallOrder.GetCost(slot2_1.arg1)) do
						reducePlayerOwn(slot4)
					end
				end,
				[slot0_0.CMD.COMPLETE_ORDER] = function ()
					slot3_2 = slot0_2.number[1]

					slot1_2:OnCompleteOrderDone(slot2_1.arg1)
				end,
				[slot0_0.CMD.SETTLE_ROUND] = function ()
					slot3_2 = slot0_2.number[1]

					slot1_2:NextRound(slot0_2.number)
				end,
				[slot0_0.CMD.INPUT_GOLD] = function ()
					slot1_2:ReduceGold(slot2_1.arg1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("mall_gold_input_success_tip"))
				end,
				[slot0_0.CMD.TRIGGER_POINT] = function ()
					slot1_2:OnTriggerPointDone(slot2_1.arg1)
				end,
				[slot0_0.CMD.SET_FLOOR_STAFF] = function ()
					slot1_2:OnUpdateFloorStaffDone(slot2_1.arg_list)
				end,
				[slot0_0.CMD.GET_STAFF_DATA] = function ()
					assert(#slot0_2.number % 2 == 0, "staff attr data must be even")
					slot1_2:SetStaffExtraData(slot2_1.arg1, slot0_2.number)
				end
			})

			if slot3_2 ~= slot2 then
				slot1_2:OnUpgradeDone(slot3_2)
			end

			slot4_1:updateActivity(slot1_2)

			slot4 = {}
			slot4 = PlayerConst.addTranDrop(slot0_2.award_list)

			slot0_1:sendNotification(GAME.ACTIVITY_MALL_OP_DONE, {
				cmd = slot2_1.cmd,
				awards = slot4,
				levels = {
					slot2,
					slot3_2
				},
				completeOrderId = slot2_1.cmd == slot0_0.CMD.COMPLETE_ORDER and slot2_1.arg1 or 0
			})
			existCall(slot3_1)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0_2.result] .. slot0_2.result)
	end)
end

return slot0_0
