slot0 = class("IslandAccessOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot7, slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot1:getBody()
	slot3_1 = nil
	slot4_1 = {}
	slot5_1 = getProxy(IslandProxy):GetIsland():GetAccessAgency()

	if slot2_1.op == IslandConst.ACCESS_OP_ADD_WHITELIST then
		slot3_1 = IslandConst.ACCESS_OP_SET_WHITELIST
		slot7 = slot0_1
		slot4_1 = slot0_1.AddWhiteList(slot7, slot5_1, slot2_1.list)
	elseif slot2_1.op == IslandConst.ACCESS_OP_DEL_WHITELIST then
		slot3_1 = IslandConst.ACCESS_OP_SET_WHITELIST
		slot7 = slot0_1
		slot4_1 = slot0_1.RemoveWhiteList(slot7, slot5_1, slot2_1.list)
	elseif slot2_1.op == IslandConst.ACCESS_OP_ADD_BLACKLIST then
		slot3_1 = IslandConst.ACCESS_OP_KICKANDBLACKLIST
		slot7 = slot0_1
		slot4_1 = slot0_1.AddBlackList(slot7, slot5_1, slot2_1.list)
	elseif slot2_1.op == IslandConst.ACCESS_OP_DEL_BLACKLIST then
		slot3_1 = IslandConst.ACCESS_OP_SET_BLACKLIST
		slot7 = slot0_1
		slot4_1 = slot0_1.RemoveBlackList(slot7, slot5_1, slot2_1.list)
	else
		slot3_1 = slot2_1.op
		slot4_1 = slot2_1.list
	end

	assert(slot3_1 and slot4_1, "op or list is nil")

	slot6 = pg.island_set.whit_list_max_cnt.key_value_int

	if slot3_1 == IslandConst.ACCESS_OP_SET_WHITELIST then
		if slot6 < #slot4_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_white_list_full"))

			return
		end
	elseif slot3_1 == IslandConst.ACCESS_OP_SET_BLACKLIST then
		if slot6 < #slot4_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_black_list_full"))

			return
		end
	elseif slot3_1 == IslandConst.ACCESS_OP_KICKANDBLACKLIST and slot6 < #slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_black_list_full"))

		slot3_1 = IslandConst.ACCESS_OP_KICK
	end

	seriesAsync({
		function (slot0)
			slot0_1:Send(slot5_1, slot3_1, slot4_1, slot0)
		end,
		function (slot0)
			local slot1, slot2, slot3
			slot1, slot2, slot3 = slot0_1:CheckReSend(slot5_1, slot3_1, slot4_1)

			if not slot1 then
				slot0()

				return
			end

			slot0_1:Send(slot5_1, slot2, slot3, slot0)
		end
	}, function ()
		slot0_1:sendNotification(GAME.ISLAND_ACCESS_OP_DONE, {
			op = slot3_1,
			clientOp = slot2_1.op
		})
	end)
end

slot0.CheckReSend = function(slot0, slot1, slot2, slot3)
	local slot6
	slot4 = false
	slot5 = nil
	slot6 = {}

	if slot2 == IslandConst.ACCESS_OP_SET_WHITELIST then
		for slot11, slot12 in ipairs(slot1:GetBlackList()) do
			if table.contains(slot3, slot12) then
				slot4 = true
				slot5 = IslandConst.ACCESS_OP_SET_BLACKLIST
			else
				table.insert(slot6, slot12)
			end
		end
	elseif slot2 == IslandConst.ACCESS_OP_SET_BLACKLIST or slot2 == IslandConst.ACCESS_OP_KICKANDBLACKLIST then
		for slot11, slot12 in ipairs(slot1:GetWhiteList()) do
			if table.contains(slot3, slot12) then
				slot4 = true
				slot5 = IslandConst.ACCESS_OP_SET_WHITELIST
			else
				table.insert(slot6, slot12)
			end
		end
	end

	return slot4, slot5, slot6
end

slot0.Send = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21302, {
		cmd = slot2_1,
		user_id_list = slot3_1
	}, 21303, function (slot0)
		if slot0.result == 0 then
			if slot2_1 == IslandConst.ACCESS_OP_SET_WHITELIST then
				slot1_1:SetWhiteList(slot3_1)
			elseif slot2_1 == IslandConst.ACCESS_OP_SET_BLACKLIST then
				slot1_1:SetBlackList(slot3_1)
			elseif slot2_1 == IslandConst.ACCESS_OP_KICK then
				-- Nothing
			elseif slot2_1 == IslandConst.ACCESS_OP_KICKANDBLACKLIST then
				slot1_1:AddBlackList(slot3_1)
			end

			slot4_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip6"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.ret)
		end
	end)
end

slot0.AddWhiteList = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot1:GetWhiteList()) do
		table.insert(slot3, slot8)
	end

	for slot7, slot8 in ipairs(slot2) do
		if not table.contains(slot3, slot8) then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0.RemoveWhiteList = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot1:GetWhiteList()) do
		table.insert(slot3, slot8)
	end

	for slot7 = #slot3, 1, -1 do
		if table.contains(slot2, slot3[slot7]) then
			table.remove(slot3, slot7)
		end
	end

	return slot3
end

slot0.AddBlackList = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot1:GetBlackList()) do
		table.insert(slot3, slot8)
	end

	for slot7, slot8 in ipairs(slot2) do
		if not table.contains(slot3, slot8) then
			table.insert(slot3, slot8)
		end
	end

	return slot3
end

slot0.RemoveBlackList = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs(slot1:GetBlackList()) do
		table.insert(slot3, slot8)
	end

	for slot7 = #slot3, 1, -1 do
		if table.contains(slot2, slot3[slot7]) then
			table.remove(slot3, slot7)
		end
	end

	return slot3
end

return slot0
