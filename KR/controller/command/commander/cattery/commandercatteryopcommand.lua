slot0 = class("CommanderCatteryOPCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().op
	slot4_1 = getProxy(CommanderProxy)
	slot4_1 = slot4_1:GetCommanderHome()
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(25028, {
		type = slot3_1
	}, 25029, function (slot0)
		local slot1, slot2, slot3, slot4, slot6, slot7, slot12
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.awards)
			slot2 = 0
			slot3 = 0
			slot4 = {}

			if slot3_1 == 1 then
				slot4_1:IncCleanValue()
			elseif slot3_1 == 2 then
				slot4 = slot0_1:AddCommanderExpByFeed()
			elseif slot3_1 == 3 then
				-- Nothing
			end

			slot6 = {}

			for slot10, slot11 in pairs(slot4_1:GetCatteries()) do
				if slot11:ExistOP(slot3_1) and slot11:CommanderCanOP(slot3_1) then
					slot12 = slot11:GetCommander()

					slot11:ClearOP(slot3_1)
					slot12:UpdateHomeOpTime(slot3_1, slot0.op_time)
					getProxy(CommanderProxy):updateCommander(slot12)
					table.insert(slot6, slot11.id)
				end
			end

			slot7 = Clone(slot4_1)

			slot4_1:UpdateExpAndLevel(slot0.level, slot0.exp)
			slot0_1:sendNotification(GAME.COMMANDER_CATTERY_OP_DONE, {
				awards = slot1,
				cmd = slot3_1,
				opCatteries = slot6,
				commanderExps = slot4,
				homeExp = slot7.level < slot4_1.level and slot7:GetNextLevelExp() - slot7.exp + slot4_1.exp or slot4_1.exp - slot7.exp
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.AddCommanderExpByFeed = function(slot0)
	local slot2, slot3, slot5, slot1_1
	slot1_1 = {}

	slot2 = function(slot0, slot1)
		local slot3, slot4, slot5
		slot3 = getProxy(CommanderProxy)
		slot4 = slot3:getCommanderById(slot0:GetCommanderId())
		slot5 = slot4:isMaxLevel()

		if slot5 then
			slot1 = 0
		end

		slot4:addExp(slot1)

		if not slot5 and slot4:isMaxLevel() then
			slot1 = slot1 - slot4.exp
		end

		table.insert(slot1_1, {
			id = slot0.id,
			value = slot1
		})
		slot3:updateCommander(slot4)
	end

	slot3 = getProxy(CommanderProxy):GetCommanderHome()
	slot5 = slot3:getConfig("feed_level")[2]

	for slot9, slot10 in pairs(slot3:GetCatteries()) do
		if slot10:ExistCommander() and slot10:ExiseFeedOP() then
			slot2(slot10, slot5)
		end
	end

	return slot1_1
end

return slot0
