slot0 = class("ActivityOperationCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy)
	slot3_1 = slot3_1:getActivityById(slot2_1.activity_id)

	assert(slot3_1)

	slot4_1 = slot3_1:getConfig("type")

	if switch(slot4_1, {
		[ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1] = function ()
			local slot0, slot1, slot2
			slot0, slot1, slot2 = BuildShip.canBuildShipByBuildId(slot2_1.buildId, slot2_1.arg1, slot2_1.arg2 == 1)

			if not slot0 then
				if slot2 then
					GoShoppingMsgBox(i18n("switch_to_shop_tip_1"), ChargeScene.TYPE_ITEM, slot2)
				else
					pg.TipsMgr.GetInstance():ShowTips(slot1)
				end

				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDSHIP_PRAY] = ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		[ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD] = ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		[ActivityConst.ACTIVITY_TYPE_SHOP] = function ()
			local slot0, slot2, slot3, slot4
			slot0 = getProxy(PlayerProxy):getData()
			slot2 = getProxy(ShopsProxy):getActivityShopById(slot3_1.id):bindConfigTable()[slot2_1.arg1]
			slot3 = slot2_1.arg2
			slot3 = slot3 or 1
			slot4 = Drop.New({
				type = slot2.resource_category,
				id = slot2.resource_type,
				count = slot2.resource_num * slot3
			})

			if slot4:getOwnedCount() < slot4.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return true
			end

			if slot2.commodity_type == 1 then
				if slot2.commodity_id == 1 and slot0:GoldMax(slot2.num * slot3) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

					return true
				end

				if slot2.commodity_id == 2 and slot0:OilMax(slot2.num * slot3) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

					return true
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = function ()
			if slot2_1.cmd == 2 and not slot3_1:CanRequest() then
				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE] = function ()
			local slot0
			slot0 = slot2_1.costDrop

			if slot0:getOwnedCount() < slot0.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE] = function ()
			local slot0
			slot0 = slot2_1.costDrop

			if slot0:getOwnedCount() < slot0.count then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

				return true
			end
		end
	}) then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(11202, {
		activity_id = slot2_1.activity_id,
		cmd = slot2_1.cmd,
		arg1 = slot2_1.arg1,
		arg2 = slot2_1.arg2,
		arg_list = slot2_1.arg_list or {},
		kvargs1 = slot2_1.kvargs1
	}, 11203, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.GetTranAwards(slot2_1, slot0)
			slot2 = slot0_1:updateActivityData(slot2_1, slot0, slot3_1, slot1)

			getProxy(ActivityTaskProxy):checkAutoSubmit()
			slot0_1:performance(slot2_1, slot0, slot2, slot1)
		else
			originalPrint("activity op ret code: " .. slot0.result)

			if slot4_1 == ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN or slot4_1 == ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN or slot4_1 == ActivityConst.ACTIVITY_TYPE_MONTHSIGN or slot4_1 == ActivityConst.ACTIVITY_TYPE_REFLUX then
				slot3_1.autoActionForbidden = true

				getProxy(ActivityProxy):updateActivity(slot3_1)
			elseif slot4_1 == ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1 or slot4_1 == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD then
				if slot0.result == 1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("activity_build_end_tip"))
				end
			elseif slot4_1 == 17 then
				pg.TipsMgr.GetInstance():ShowTips("错误!:" .. slot0.result)
			elseif slot4_1 == ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP then
				pg.TipsMgr.GetInstance():ShowTips(errorTip("activity_op_error", slot0.result))
			elseif slot4_1 == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF then
				if slot3_1:getConfig("config_client").resource_ID == BossRushDALUpgradeView.RES_ID then
					pg.TipsMgr.GetInstance():ShowTips(i18n("DAL_upgrade_not_enough"))
				end
			elseif slot0.result == 3 or slot0.result == 4 then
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

slot0.updateActivityData = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot5_1, slot6_1
	slot5_1 = slot3_1:getConfig("type")
	slot6_1 = getProxy(PlayerProxy)
	slot7 = getProxy(TaskProxy)

	switch(slot5_1, {
		[ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN] = function ()
			slot3_1.data1 = slot3_1.data1 + 1
			slot3_1.data2 = pg.TimeMgr.GetInstance():GetServerTime()
		end,
		[ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data1 = slot3_1.data1 + 1
				slot3_1.data2 = pg.TimeMgr.GetInstance():GetServerTime()
			elseif slot1_1.cmd == 2 then
				slot3_1.achieved = true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_LEVELAWARD] = function ()
			table.insert(slot3_1.data1_list, slot1_1.arg1)
		end,
		[ActivityConst.ACTIVITY_TYPE_STORY_AWARD] = function ()
			table.insert(slot3_1.data1_list, slot1_1.arg1)
		end,
		[ActivityConst.ACTIVITY_TYPE_LEVELPLAN] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data1 = true
			elseif slot1_1.cmd == 2 then
				table.insert(slot3_1.data1_list, slot1_1.arg1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MONTHSIGN] = function ()
			local slot1, slot2, slot3
			slot1 = pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "*t")

			if slot3_1:getSpecialData("reMonthSignDay") ~= nil then
				day = slot3_1:getSpecialData("reMonthSignDay")
				slot2 = slot3_1
				slot3 = slot3_1.data3 and slot3_1.data3 + 1
				slot2.data3 = slot3 or 1
			else
				day = slot1.day
			end

			slot3_1:setSpecialData(MonthSignPage.MILESTONE_SPECIAL_DATA, nil)
			table.insert(slot3_1.data1_list, day)

			slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOGIN_RECORD)

			if slot2 and not slot2:isEnd() then
				slot2.data1 = slot2.data1 + 1
				slot2.data2 = slot2.data2 + 1
				slot2.data3 = math.max(slot2.data3, slot2.data2)

				for slot6, slot7 in ipairs(MonthSignPage.MONTH_SIGN_SP_DAYS) do
					if slot7 == slot2.data1 then
						slot3_1:setSpecialData(MonthSignPage.MILESTONE_SPECIAL_DATA, slot7)
					end
				end

				getProxy(ActivityProxy):updateActivity(slot2)
			end

			getProxy(ActivityProxy):updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_CHARGEAWARD] = function ()
			slot3_1.data2 = 1
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1] = function ()
			local slot0, slot1, slot2
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_SHIP, slot1_1.arg1)

			slot0 = pg.ship_data_create_material[slot1_1.buildId]

			if slot1_1.arg2 == 1 then
				slot1 = getProxy(ActivityProxy)
				slot2 = slot1:getBuildFreeActivityByBuildId(slot1_1.buildId)
				slot2.data1 = slot2.data1 - slot1_1.arg1

				slot1:updateActivity(slot2)
			else
				getProxy(BagProxy):removeItemById(slot0.use_item, slot0.number_1 * slot1_1.arg1)

				slot1 = slot6_1:getData()

				slot1:consume({
					gold = slot0.use_gold * slot1_1.arg1
				})
				slot6_1:updatePlayer(slot1)
			end

			slot1 = getProxy(BuildShipProxy)

			if slot0.exchange_count > 0 then
				slot1:changeRegularExchangeCount(slot1_1.arg1 * slot0.exchange_count)
			end

			for slot5, slot6 in ipairs(slot2_1.build) do
				slot1:addBuildShip(BuildShip.New(slot6))
			end

			slot3_1.data1 = slot3_1.data1 + slot1_1.arg1

			slot0_1:sendNotification(GAME.BUILD_SHIP_DONE)
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDSHIP_PRAY] = ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		[ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD] = ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		[ActivityConst.ACTIVITY_TYPE_SHOP] = function ()
			local slot0, slot2
			slot0 = getProxy(ShopsProxy)
			slot2 = slot0:getActivityShopById(slot3_1.id):bindConfigTable()[slot1_1.arg1]

			reducePlayerOwn(Drop.New({
				type = slot2.resource_category,
				id = slot2.resource_type,
				count = slot2.resource_num * slot1_1.arg2
			}))
			slot0:UpdateActivityGoods(slot3_1.id, slot1_1.arg1, slot1_1.arg2)

			if table.contains(slot3_1.data1_list, slot1_1.arg1) then
				for slot7, slot8 in ipairs(slot3_1.data1_list) do
					if slot8 == slot1_1.arg1 then
						slot3_1.data2_list[slot7] = slot3_1.data2_list[slot7] + slot1_1.arg2

						break
					end
				end
			else
				table.insert(slot3_1.data1_list, slot1_1.arg1)
				table.insert(slot3_1.data2_list, slot1_1.arg2)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_LIST] = function ()
			local slot0, slot1
			if slot1_1.cmd == 1 then
				slot0, slot1 = getActivityTask(slot3_1)

				if slot1 and not slot1:isReceive() then
					for slot6, slot7 in ipairs(slot3_1:getConfig("config_data")) do
						if table.contains(_.flatten({
							slot7
						}), slot0) then
							slot3_1.data3 = slot6

							break
						end
					end
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_RES] = function ()
			local slot0, slot1
			if slot1_1.cmd == 1 then
				slot0, slot1 = getActivityTask(slot3_1)

				if slot1 and not slot1:isReceive() then
					for slot6, slot7 in ipairs(slot3_1:getConfig("config_data")) do
						if table.contains(_.flatten({
							slot7
						}), slot0) then
							slot3_1.data3 = slot6

							break
						end
					end
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_PUZZLA] = function ()
			if slot1_1.cmd == PuzzleActivity.CMD_COMPLETE then
				slot3_1.data1 = 1
			elseif slot1_1.cmd == PuzzleActivity.CMD_EARN_EXTRA then
				slot3_1.data1 = 2
			elseif slot1_1.cmd == PuzzleActivity.CMD_ACTIVATE then
				table.insert(slot3_1.data2_list, slot1_1.arg1)
			end

			getProxy(ActivityProxy):updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_BB] = function ()
			slot3_1.data1 = slot3_1.data1 + 1
			slot3_1.data2 = slot3_1.data2 - 1
			slot3_1.data1_list = slot2_1.number
		end,
		[ActivityConst.ACTIVITY_TYPE_LOTTERY] = function ()
			local slot0, slot1, slot2, slot3
			if slot1_1.cmd == 1 then
				slot0 = ActivityItemPool.New({
					id = slot1_1.arg2
				})
				slot1 = slot0:getComsume()
				slot2 = slot1_1.arg1 * slot1.count

				if slot1.type == DROP_TYPE_RESOURCE then
					slot3 = slot6_1:getData()

					slot3:consume({
						[id2res(slot1.id)] = slot2
					})
					slot6_1:updatePlayer(slot3)
				elseif slot1.type == DROP_TYPE_ITEM then
					getProxy(BagProxy):removeItemById(slot1.id, slot2)
				end

				slot3_1:updateData(slot0.id, slot2_1.number)
			elseif slot1_1.cmd == 2 then
				slot3_1.data1 = slot1_1.arg1
			elseif slot1_1.cmd == 3 then
				slot3_1.data2_list = _.map(slot1_1.arg_list, function (slot0)
					return slot0
				end)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PAIRS] = function ()
			local slot0
			if slot1_1.cmd == 1 then
				slot0 = slot3_1:getConfig("config_data")[4]

				if #slot4_1 > 0 then
					slot3_1.data2 = slot3_1.data2 + 1

					if slot0 <= slot3_1.data2 then
						slot3_1.data1 = 1
					end
				end

				if slot3_1.data4 == 0 then
					slot3_1.data4 = slot1_1.arg2
				elseif slot1_1.arg2 < slot3_1.data4 then
					slot3_1.data4 = slot1_1.arg2
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_LINK_LINK] = ActivityConst.ACTIVITY_TYPE_CARD_PAIRS,
		[ActivityConst.ACTIVITY_TYPE_REFLUX] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data1_list[1] = pg.TimeMgr.GetInstance():GetServerTime()
				slot3_1.data1_list[2] = slot3_1.data1_list[2] + 1
			elseif slot1_1.cmd == 2 then
				slot3_1.data4 = slot1_1.arg1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_LOTTERY_AWARD] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data1 = slot3_1.data1 + 1
				slot3_1.data2 = slot2_1.number[1]
			elseif slot1_1.cmd == 2 then
				table.insert(slot3_1.data1_list, slot3_1.data1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_DODGEM] = function ()
			if slot1_1.cmd == 1 then
				slot0_1:sendNotification(GAME.FINISH_STAGE_DONE, {
					statistics = slot1_1.statistics,
					score = slot1_1.statistics._battleScore,
					system = SYSTEM_DODGEM
				})

				slot3_1.data1_list[1] = math.max(slot3_1.data1_list[1], slot1_1.arg2)
				slot3_1.data2_list[1] = slot2_1.number[1]
				slot3_1.data2_list[2] = slot2_1.number[2]
			elseif slot1_1.cmd == 2 then
				slot3_1.data2 = slot2_1.number[1]
				slot3_1.data3 = slot2_1.number[2]
				slot3_1.data2_list[1] = 0
				slot3_1.data2_list[2] = 0
			elseif slot1_1.cmd == 3 then
				slot3_1.data4 = defaultValue(slot3_1.data4, 0) + 1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_SUBMARINE_RUN] = function ()
			if slot1_1.cmd == 1 then
				slot0_1:sendNotification(GAME.FINISH_STAGE_DONE, {
					statistics = slot1_1.statistics,
					score = slot1_1.statistics._battleScore,
					system = SYSTEM_SUBMARINE_RUN
				})

				slot3_1.data1_list[1] = math.max(slot3_1.data1_list[1], slot1_1.arg2)
				slot3_1.data2_list[1] = slot2_1.number[1]
				slot3_1.data2_list[2] = slot2_1.number[2]
			elseif slot1_1.cmd == 2 then
				slot3_1.data2 = slot2_1.number[1]
				slot3_1.data3 = slot2_1.number[2]
				slot3_1.data2_list[1] = 0
				slot3_1.data2_list[2] = 0
			elseif slot1_1.cmd == 3 then
				slot3_1.data4 = defaultValue(slot3_1.data4, 0) + 1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_TURNTABLE] = function ()
			if slot1_1.cmd == 2 then
				slot3_1.data4 = 0
			elseif slot1_1.cmd == 1 then
				if slot3_1.data3 == pg.activity_event_turning[slot3_1:getConfig("config_id")].total_num then
					slot3_1.data2 = 1
					slot3_1.data3 = slot3_1.data3 + 1
				else
					slot3_1.data3 = slot3_1.data3 + 1
					slot3_1.data4 = slot2_1.number[1]
					slot3_1.data1_list[slot1_1.arg1] = slot3_1.data4
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_SHRINE] = function ()
			slot3_1.data1 = 1
		end,
		[ActivityConst.ACTIVITY_TYPE_RED_PACKETS] = function ()
			local slot0, slot1
			slot3_1.data1 = slot3_1.data1 - 1

			if slot3_1.data2 > 0 then
				slot3_1.data2 = slot3_1.data2 - 1
			end

			slot3_1.data1_list[2] = slot3_1.data1_list[2] + 1
			slot0 = getProxy(ActivityProxy)
			slot1 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

			if slot1 and not slot1:isEnd() and slot1.data2_list[2] < slot1.data2_list[1] then
				slot1.data2_list[2] = slot1.data2_list[2] + 1

				slot0:updateActivity(slot1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER] = function ()
			slot3_1.data1 = slot3_1.data1 + 1

			if not table.contains(slot3_1.data2_list, slot1_1.arg1) then
				table.insert(slot3_1.data2_list, slot1_1.arg1)
			end

			if not table.contains(slot3_1.data1_list, slot2_1.number[1]) then
				table.insert(slot3_1.data1_list, slot2_1.number[1])
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = function ()
			local slot0, slot1
			if slot1_1.cmd == 1 then
				slot0 = pg.activity_event_building[slot1_1.arg1]
				slot1 = slot3_1:GetBuildingLevel(slot1_1.arg1)

				slot3_1:SetBuildingLevel(slot1_1.arg1, slot1 + 1)

				if slot1 < #slot0.buff then
					_.each(slot0.material[slot1], function (slot0)
						local slot1, slot2, slot3, slot4
						slot1 = slot0[1]
						slot2 = slot0[2]
						slot3 = slot0[3]
						slot4 = nil

						if slot1 == DROP_TYPE_VITEM then
							assert(AcessWithinNull(Item.getConfigData(slot2), "link_id") == slot3_1.id)

							slot4 = slot3_1
						elseif DROP_TYPE_USE_ACTIVITY_DROP < slot1 then
							slot4 = getProxy(ActivityProxy):getActivityById(AcessWithinNull(pg.activity_drop_type[slot1], "activity_id"))
						end

						slot4.data1KeyValueList[1][slot2] = math.max(0, (slot4.data1KeyValueList[1][slot2] or 0) - slot3)

						if DROP_TYPE_USE_ACTIVITY_DROP < slot1 then
							getProxy(ActivityProxy):updateActivity(slot4)
						end
					end)
				end
			elseif slot1_1.cmd == 2 and slot5_1 == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2 then
				slot3_1:RecordLastRequestTime()
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function ()
			if slot1_1.cmd == 2 then
				table.insert(slot3_1.data2_list, slot1_1.arg1)
				slot0_1:sendNotification(GAME.FINISH_STAGE_DONE, {
					statistics = slot1_1.statistics,
					score = slot1_1.statistics._battleScore,
					system = SYSTEM_REWARD_PERFORM
				})

				return slot3_1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_EXPEDITION] = function ()
			local slot0
			if slot1_1.cmd == 0 then
				return slot3_1
			end

			if slot1_1.cmd == 3 then
				slot0_1:sendNotification(GAME.FINISH_STAGE_DONE, {
					statistics = slot1_1.statistics,
					score = slot1_1.statistics._battleScore,
					system = SYSTEM_REWARD_PERFORM
				})

				return slot3_1
			end

			if slot1_1.cmd == 4 then
				slot3_1.data2_list[1] = slot3_1.data2_list[1] + 1

				return slot3_1
			end

			if slot1_1.cmd == 1 then
				slot3_1.data3 = slot3_1.data3 - 1
			end

			slot0 = slot1_1.arg1

			if slot1_1.cmd ~= 2 then
				slot3_1.data2 = slot0
			end

			slot3_1.data1_list[slot0] = slot2_1.number[1]

			print("格子:" .. slot0 .. " 值:" .. slot2_1.number[1])

			if slot2_1.number[2] and slot3_1.data1 ~= slot2_1.number[2] then
				print("关卡变更" .. slot2_1.number[2])

				slot3_1.data1 = slot3_1.data1 + 1
				slot3_1.data2 = 0

				for slot5 = 1, #slot3_1.data1_list do
					slot3_1.data1_list[slot5] = 0
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE] = function ()
			if slot1_1.cmd == 1 then
				slot0_1:sendNotification(GAME.FINISH_STAGE_DONE, {
					statistics = slot1_1.statistics,
					score = slot1_1.statistics._battleScore,
					system = SYSTEM_AIRFIGHT
				})

				slot3_1.data1KeyValueList[1] = slot3_1.data1KeyValueList[1] or {}
				slot3_1.data1KeyValueList[1][slot1_1.arg1] = (slot3_1.data1KeyValueList[1][slot1_1.arg1] or 0) + 1
			elseif slot1_1.cmd == 2 then
				slot3_1.data1KeyValueList[2] = slot3_1.data1KeyValueList[2] or {}
				slot3_1.data1KeyValueList[2][slot1_1.arg1] = 1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_SHAKE_BEADS] = function ()
			local slot0
			if slot1_1.cmd == 1 then
				slot3_1.data1 = slot3_1.data1 - 1
				slot0 = slot2_1.number[1]
				slot3_1.data1KeyValueList[1][slot0] = slot3_1.data1KeyValueList[1][slot0] + 1
			elseif slot1_1.cmd == 2 then
				slot3_1.data2 = 1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_OTHER] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data2 = 1
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING] = function ()
			if slot1_1.cmd == SpringActivity.OPERATION_UNLOCK then
				slot3_1:AddSlotCount()
			elseif slot1_1.cmd == SpringActivity.OPERATION_SETSHIP then
				slot3_1:SetShipIds(slot1_1.kvargs1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING_2] = function ()
			if slot1_1.cmd == Spring2Activity.OPERATION_SETSHIP then
				slot3_1:SetShipIds(slot1_1.kvargs1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_FIREWORK] = function ()
			local slot0, slot1, slot2
			if slot1_1.cmd == 1 then
				slot3_1.data1 = slot3_1.data1 - 1

				if not table.contains(slot3_1.data1_list, slot1_1.arg1) then
					table.insert(slot3_1.data1_list, slot1_1.arg1)
				end

				slot0 = Item.getConfigData(slot1_1.arg1).link_id

				if slot0 > 0 then
					slot1 = getProxy(ActivityProxy)
					slot2 = slot1:getActivityById(slot0)

					if slot2 and not slot2:isEnd() then
						slot2.data1 = slot2.data1 + 1

						slot1:updateActivity(slot2)
					end
				end

				slot1 = getProxy(PlayerProxy)
				slot2 = slot1:getRawData()

				slot2:consume({
					[id2res(slot3_1:getConfig("config_data")[2][1])] = slot3_1:getConfig("config_data")[2][2]
				})
				slot1:updatePlayer(slot2)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PUZZLE] = function ()
			if not table.contains(slot3_1.data1_list, slot1_1.arg1) then
				table.insert(slot3_1.data1_list, slot1_1.arg1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_ZUMA] = function ()
			if slot1_1.cmd == 1 then
				if slot1_1.arg1 == LaunchBallGameConst.round_type_juqing then
					slot3_1.data1 = slot3_1.data1 + 1
				elseif slot1_1.arg1 == 2 then
					if not slot3_1.data1_list then
						slot3_1.data1_list = {}
					end

					table.insert(slot3_1.data1_list, slot1_1.arg2)
				elseif slot1_1.arg1 == 3 then
					slot3_1.data2 = slot1_1.arg2
				end
			elseif slot1_1.cmd == 2 then
				slot3_1.data3 = 1
			end

			getProxy(ActivityProxy):updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_PUZZLE_CONNECT] = function ()
			local slot0, slot1, slot2, slot3, slot7
			slot0 = getProxy(ActivityProxy)
			slot1 = slot3_1.data1_list
			slot2 = slot3_1.data2_list
			slot3 = slot3_1.data3_list

			if slot1_1.cmd == 1 then
				slot7 = slot6_1:getData()

				slot7:consume({
					[pg.player_resource[pg.activity_tolove_jigsaw[slot1_1.arg1].need[2]].name] = pg.activity_tolove_jigsaw[slot1_1.arg1].need[3]
				})
				slot6_1:updatePlayer(slot7)
				table.insert(slot1, slot1_1.arg1)
			elseif slot1_1.cmd == 2 then
				table.insert(slot2, slot1_1.arg1)
			elseif slot1_1.cmd == 3 then
				table.insert(slot3, slot1_1.arg1)
			end

			slot0:updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING] = function ()
			local slot0
			slot0 = getProxy(ActivityProxy)
			slot3_1.data2 = slot3_1.data2 + slot3_1.data1
			slot3_1.data1 = 0

			slot0:updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP] = function ()
			if slot1_1.cmd == 1 then
				if not table.contains(slot3_1.data1_list, slot3_1.data1) then
					table.insert(slot3_1.data1_list, slot3_1.data1)
				end

				slot3_1.data1 = slot1_1.arg1
			elseif slot1_1.cmd == 2 then
				-- Nothing
			elseif slot1_1.cmd == 3 then
				if not table.contains(slot3_1.data1_list, slot3_1.data1) then
					table.insert(slot3_1.data1_list, slot3_1.data1)
				end

				slot3_1.data1 = 1
				slot3_1.data2 = 1

				getProxy(TaskProxy):removeFinishTaskById(slot3_1:getConfig("config_data")[3][1][2])
			else
				assert(false)
			end

			getProxy(ActivityProxy):updateActivity(slot3_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_HOLIDAY_VILLA] = function ()
			if slot1_1.cmd == 1 then
				slot3_1.data1 = 1

				slot3_1:setVitemNumber(66001, 0)
				slot3_1:setVitemNumber(66002, 0)
				slot3_1:setVitemNumber(66003, 0)
				slot3_1:setVitemNumber(66004, 0)
				slot3_1:addVitemNumber(66005, slot2_1.number[1])
				getProxy(ActivityProxy):updateActivity(slot3_1)
				slot0_1:sendNotification(ActivityProxy.ACTIVITY_EXCHANGE_RESOURCES, slot1_1.activity_id)
			elseif slot1_1.cmd == 2 then
				slot3_1:updateDataList(slot1_1.arg1)
				getProxy(ActivityProxy):updateActivity(slot3_1)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_STRONGHOLD] = function ()
			local slot0, slot6, slot7, slot8
			if slot1_1.cmd == 1 then
				slot3_1:updateDataList(slot1_1.arg1)

				slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

				for slot4, slot5 in ipairs(slot1_1.consumes) do
					slot6 = slot5[2]
					slot7 = slot5[3]

					if slot6 == 6 then
						slot8 = slot6_1:getData()

						slot8:consume({
							[id2res(slot6)] = slot7
						})
						slot6_1:updatePlayer(slot8)
					else
						slot0:subItemCount(slot6, slot7)
					end
				end
			elseif slot1_1.cmd == 2 then
				slot3_1:updateKVPList(1, slot1_1.arg1, slot1_1.canGetIndex)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE] = function ()
			assert(slot3_1.data1 == 0)

			slot3_1.data1 = 1

			reducePlayerOwn(slot1_1.costDrop)
		end,
		[ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE] = function ()
			slot3_1.data1 = slot3_1.data1 + 1

			reducePlayerOwn(slot1_1.costDrop)
		end,
		[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_UP] = function ()
			slot3_1:SetTargetGroupId(slot1_1.arg1)
			slot3_1:AddChangeCount()
		end
	})

	return slot3_1
end

slot0.performance = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1, slot6_1, slot7_1
	slot5_1 = slot3_1:getConfig("type")
	slot6_1 = nil

	slot7_1 = function()
		local slot0, slot1
		if slot6_1 and coroutine.status(slot6_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot6_1)

			assert(slot0, slot1)
		end
	end

	slot6_1 = coroutine.create(function ()
		local slot2
		switch(slot5_1, {
			[ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN] = function ()
				local slot0
				slot0 = slot3_1:getConfig("config_client").story

				if slot0 and slot0[slot3_1.data1] and slot0[slot3_1.data1][1] then
					pg.NewStoryMgr.GetInstance():Play(slot0[slot3_1.data1][1], slot7_1)
					coroutine.yield()
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_BB] = function ()
				local slot0
				slot0 = pg.gameset.bobing_memory.description[slot3_1.data1]

				if slot0 and #slot0 > 0 then
					pg.NewStoryMgr.GetInstance():Play(slot0, slot7_1)
					coroutine.yield()
				end

				slot0_1:sendNotification(ActivityProxy.ACTIVITY_SHOW_BB_RESULT, {
					numbers = slot2_1.number,
					callback = slot7_1,
					awards = slot4_1
				})
				coroutine.yield()
			end,
			[ActivityConst.ACTIVITY_TYPE_LOTTERY_AWARD] = function ()
				local slot0
				if slot1_1.cmd == 1 then
					slot0 = slot3_1:getConfig("config_client").story

					if slot0 and slot0[slot3_1.data1] and slot0[slot3_1.data1][1] then
						pg.NewStoryMgr.GetInstance():Play(slot0[slot3_1.data1][1], slot7_1)
						coroutine.yield()
					end

					slot0_1:sendNotification(ActivityProxy.ACTIVITY_SHOW_LOTTERY_AWARD_RESULT, {
						activityID = slot3_1.id,
						awards = slot4_1,
						number = slot2_1.number[1],
						callback = slot7_1
					})

					slot4_1 = {}

					coroutine.yield()
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_CARD_PAIRS] = function ()
				local slot0
				if slot3_1:getConfig("config_client")[1] then
					slot0 = slot3_1:getConfig("config_client")[1][slot3_1.data2 + 1]

					if slot0 then
						pg.NewStoryMgr.GetInstance():Play(slot0, slot7_1)
						coroutine.yield()
					end
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_LINK_LINK] = function ()
				local slot0
				if slot3_1:getConfig("config_client")[1] then
					slot0 = slot3_1:getConfig("config_client")[1][slot3_1.data2 + 1]

					if slot0 then
						pg.NewStoryMgr.GetInstance():Play(slot0, slot7_1)
						coroutine.yield()
					end
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_DODGEM] = function ()
				local slot0
				if slot1_1.cmd == 2 and slot2_1.number[3] > 0 then
					slot0 = slot3_1:getConfig("config_client")[1]

					table.insert(slot4_1, {
						type = slot0[1],
						id = slot0[2],
						count = slot0[3]
					})
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_SUBMARINE_RUN] = function ()
				local slot0
				if slot1_1.cmd == 2 and slot2_1.number[3] > 0 then
					slot0 = slot3_1:getConfig("config_client")[1]

					table.insert(slot4_1, {
						type = slot0[1],
						id = slot0[2],
						count = slot0[3]
					})
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = function ()
				if slot1_1.cmd == 1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("building_complete_tip"))
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = function ()
				if slot1_1.cmd == 1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("building_complete_tip"))
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_MONTHSIGN] = function ()
				local slot0
				if slot1_1.cmd == 3 then
					slot0 = slot3_1:getSpecialData("month_sign_awards")
					slot0 = slot0 or {}

					for slot4 = 1, #slot4_1 do
						table.insert(slot0, slot4_1[slot4])
					end

					slot3_1:setSpecialData("month_sign_awards", slot0)

					slot4_1 = {}
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_SHAKE_BEADS] = function ()
				if slot1_1.cmd == 1 then
					slot0_1:sendNotification(ActivityProxy.ACTIVITY_SHOW_SHAKE_BEADS_RESULT, {
						number = slot2_1.number[1],
						callback = slot7_1,
						awards = slot4_1
					})
					coroutine.yield()
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_APRIL_REWARD] = function ()
				if slot1_1.cmd == 1 then
					slot3_1.data1 = slot1_1.arg1
				elseif slot1_1.cmd == 2 then
					slot3_1.data2 = 1
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_FIREWORK] = function ()
				local slot0, slot1, slot2, slot3, slot4
				pg.TipsMgr.GetInstance():ShowTips(i18n("activity_yanhua_tip8"))

				slot0 = #slot3_1:getData1List()
				slot1 = slot3_1:getConfig("config_client").story

				if slot1 and type(slot1) == "table" then
					for slot5, slot6 in ipairs(slot1) do
						if slot0 == slot6[1] then
							pg.NewStoryMgr.GetInstance():Play(slot6[2], slot7_1)
							coroutine.yield()
						end
					end
				end

				slot2 = getProxy(ActivityProxy)

				slot2:updateActivity(slot3_1)

				slot3 = slot3_1:getConfig("config_client").ActID

				if slot3 then
					slot4 = slot2:getActivityById(slot3)

					if slot4 then
						slot2:updateActivity(slot4)
					end
				end
			end,
			[ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE] = function ()
				getProxy(ActivityProxy):updateActivity(slot3_1)
				slot0_1:sendNotification(NewShopMainMediator.NOTI_UPDATE_CURRENT)
			end,
			[ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE] = function ()
				getProxy(ActivityProxy):updateActivity(slot3_1)
				slot0_1:sendNotification(NewShopMainMediator.NOTI_UPDATE_CURRENT)
			end
		})

		if #slot4_1 > 0 then
			slot2 = slot3_1:getNotificationMsg()

			slot0_1:sendNotification(slot2, {
				activityId = slot1_1.activity_id,
				awards = slot4_1,
				callback = slot7_1
			})
			coroutine.yield()
		end

		if slot5_1 == 17 and slot1_1.cmd and slot1_1.cmd == 2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("mingshi_get_tip"))
		end

		getProxy(ActivityProxy):updateActivity(slot3_1)
		slot0_1:sendNotification(ActivityProxy.ACTIVITY_OPERATION_DONE, slot1_1.activity_id)
		existCall(slot1_1.callback)
	end)

	slot7_1()
end

return slot0
