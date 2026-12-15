local slot0_0
slot0_0 = class("ActivityShopWithProgressRewardCommand", pm.SimpleCommand)
slot0_0.SHOW_SHOP_REWARD = "ActivityShopWithProgressRewardCommand Show shop reward"

slot0_0.execute = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(ActivityProxy):getActivityById(slot2_1.activity_id)
	slot4 = slot3:getConfig("type")

	assert(slot4 == ActivityConst.ACTIVITY_TYPE_SHOP_PROGRESS_REWARD, "Operation Cant Fit ActivityType " .. slot4)

	if slot4 == ActivityConst.ACTIVITY_TYPE_SHOP_PROGRESS_REWARD then
		if slot2_1.cmd == 1 then
			slot5 = getProxy(PlayerProxy):getData()
			slot6 = pg.activity_shop_template[slot2_1.arg1]
			slot7 = slot2_1.arg2
			slot7 = slot7 or 1
			slot8 = Drop.New({
				type = slot6.resource_category,
				id = slot6.resource_type,
				count = slot6.resource_num * slot7
			})

			if slot8:getOwnedCount() < slot8.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return true
			end

			if slot6.commodity_type == 1 then
				if slot6.commodity_id == 1 and slot5:GoldMax(slot6.num * slot7) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

					return
				end

				if slot6.commodity_id == 2 and slot5:OilMax(slot6.num * slot7) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

					return
				end
			end
		elseif slot2_1.cmd == 2 and table.contains(slot3.data3_list, slot2_1.arg1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_count_noenough"))

			return
		end
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = {}
	}, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot0_1:getAwards(slot2_1, slot0)

			slot0_1:performance(slot2_1, slot0, slot0_1:updateActivityData(slot2_1, slot0, getProxy(ActivityProxy):getActivityById(slot2_1.activity_id), slot1), slot1)
		else
			print("activity op ret code: " .. slot0.result)

			if slot0.result == 3 or slot0.result == 4 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("activity_op_error", slot0.result))
			end

			slot0_1:sendNotification(ActivityProxy.ACTIVITY_OPERATION_ERRO, {
				actId = slot2_1.activity_id,
				code = slot0.result
			})
		end
	end)
end

slot0_0.getAwards = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot10
	slot3 = {}

	for slot7, slot8 in ipairs(slot2.award_list) do
		table.insert(slot3, {
			type = slot8.type,
			id = slot8.id,
			number = slot8.number
		})
	end

	slot4 = PlayerConst.addTranDrop(slot3)

	for slot8, slot9 in ipairs(slot3) do
		if slot9.type == DROP_TYPE_SHIP then
			local slot11_1
			slot10 = pg.ship_data_template[slot9.id]
			slot11_1 = getProxy(CollectionProxy):getShipGroup(slot10.group_type)

			if not slot11_1 and Ship.inUnlockTip(slot9.id) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("collection_award_ship", slot10.name))
			end
		end
	end

	if slot1.isAwardMerge then
		local slot5_1
		slot5_1 = {}
		slot6 = nil

		for slot10, slot11_1 in ipairs(slot4) do
			if (function ()
				for slot3, slot4 in ipairs(slot5_1) do
					if slot11_1.id == slot4.id then
						slot5_1[slot3].count = slot5_1[slot3].count + slot11_1.count

						return false
					end
				end

				return true
			end)() then
				table.insert(slot5_1, slot11_1)
			end
		end

		slot4 = slot5_1
	end

	return slot4
end

slot0_0.updateActivityData = function(slot0, slot1, slot2, slot3, slot4)
	local slot9
	slot6 = getProxy(PlayerProxy)
	slot7 = getProxy(TaskProxy)

	if slot3:getConfig("type") == ActivityConst.ACTIVITY_TYPE_SHOP_PROGRESS_REWARD then
		if slot1.cmd == 1 then
			if table.contains(slot3.data1_list, slot1.arg1) then
				for slot11, slot12 in ipairs(slot3.data1_list) do
					if slot12 == slot1.arg1 then
						slot3.data2_list[slot11] = slot3.data2_list[slot11] + slot1.arg2

						break
					end
				end
			else
				table.insert(slot3.data1_list, slot1.arg1)
				table.insert(slot3.data2_list, slot1.arg2)
			end

			slot8 = pg.activity_shop_template[slot1.arg1]
			slot9 = Drop.New({
				type = slot8.resource_category,
				id = slot8.resource_type,
				count = slot8.resource_num * slot1.arg2
			})

			if slot9:getOwnedCount() < slot9.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return true
			end

			reducePlayerOwn(slot9)
		elseif slot1.cmd == 2 then
			table.insert(slot3.data3_list, slot1.arg1)
		end
	end

	return slot3
end

slot0_0.performance = function(slot0, slot1, slot2, slot3_1, slot4)
	slot0:sendNotification(slot0_0.SHOW_SHOP_REWARD, {
		activityId = slot1.activity_id,
		shopType = slot1.cmd,
		awards = slot4,
		callback = function ()
			getProxy(ActivityProxy):updateActivity(slot3_1)
		end
	})
end

return slot0_0
