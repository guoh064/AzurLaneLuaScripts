slot0 = class("ActivityTownOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot9, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.callback
	slot4_1 = getProxy(ActivityProxy)
	slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

	if not slot5_1 or slot5_1:isEnd() then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()
	slot9 = {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd or 0,
		arg1 = slot2_1.arg1 or 0,
		arg2 = slot2_1.arg2 or 0,
		arg_list = slot2_1.arg_list or {},
		kvargs1 = slot2_1.kvargs1
	}

	slot6:Send(11202, slot9, 11203, function (slot0_2)
		local slot1
		if slot0_2.result == 0 then
			slot1 = {}
			slot1 = PlayerConst.addTranDrop(slot0_2.award_list)
			slot5_1 = slot4_1:getActivityById(slot2_1.activity_id)

			if slot5_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TOWN2 then
				switch(slot2_1.cmd, {
					[TownActivity2.OPERATION.UPGRADE_TOWN] = function ()
					end,
					[TownActivity2.OPERATION.UPGRADE_PLACE] = function ()
						slot5_1:OnUpgradePlace(slot2_1.arg1, slot0_2.number[1])
					end,
					[TownActivity2.OPERATION.CHANGE_SHIPS] = function ()
						slot5_1:OnChangeShips(slot2_1.kvargs1)
					end,
					[TownActivity2.OPERATION.CLICK_BUBBLE] = function ()
						slot5_1:OnGetBubbleAward(slot2_1.arg_list, slot0_2.number)
					end,
					[TownActivity2.OPERATION.SETTLE_GOLD] = function ()
						slot5_1:OnGatherPlaceGold(slot2_1.arg1, slot0_2.number[2])
					end,
					[TownActivity2.OPERATION.ALL_GOLD] = function ()
						slot5_1:OnAllGatherPlaceGold(slot0_2.number)
					end
				})
			else
				switch(slot2_1.cmd, {
					[TownActivity.OPERATION.UPGRADE_TOWN] = function ()
						slot5_1:OnUpgradeTown(slot0_2.number[1])
					end,
					[TownActivity.OPERATION.UPGRADE_PLACE] = function ()
						slot5_1:OnUpgradePlace(slot2_1.arg1, slot0_2.number[1])
					end,
					[TownActivity.OPERATION.CHANGE_SHIPS] = function ()
						slot5_1:OnChangeShips(slot2_1.kvargs1)
					end,
					[TownActivity.OPERATION.CLICK_BUBBLE] = function ()
						slot5_1:OnGetBubbleAward(slot2_1.arg_list, slot0_2.number)
					end,
					[TownActivity.OPERATION.SETTLE_GOLD] = function ()
						slot5_1:OnSettleGold(slot0_2.number[2])
					end
				})
			end

			slot4_1:updateActivity(slot5_1)

			if slot3_1 then
				slot3_1()
			end

			slot0_1:sendNotification(GAME.ACTIVITY_TOWN_OP_DONE, {
				awards = slot1,
				cmd = slot2_1.cmd
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0_2.result] .. slot0_2.result)
		end
	end)
end

return slot0
