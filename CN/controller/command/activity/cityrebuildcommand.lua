slot0 = class("CityRebuildCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(CityRebuildProxy)

	if slot2_1.operation == CityRebuildProxy.GET_DATA then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26060, {
			act_id = slot2_1.activityId
		}, 26061, function (slot0)
			if slot0.result == 0 then
				slot3_1:SetData(slot2_1.activityId, slot0.info)
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.REBUILD_OR_START_RECRUIT then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26064, {
			act_id = slot2_1.activityId,
			building_id = slot2_1.buildingId
		}, 26065, function (slot0)
			if slot0.result == 0 then
				slot3_1:RebuildOrStartRecruit(slot2_1.activityId, slot2_1.buildingId)
				slot3_1:Adjust(slot2_1.activityId, slot0.adjust)
				slot3_1:ComsumePt(slot2_1.activityId, slot2_1.ptCost[3])
				getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CITY_REBUILD):subVitemNumber(slot2_1.cost[2], slot2_1.cost[3])
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.END_RECRUIT then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26062, {
			act_id = slot2_1.activityId,
			roles = slot2_1.roles
		}, 26063, function (slot0)
			if slot0.result == 0 then
				slot3_1:RecruitDone(slot2_1.activityId, slot2_1.roles)
				slot3_1:Adjust(slot2_1.activityId, slot0.adjust)
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.UPGRADE_BUFF then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26066, {
			act_id = slot2_1.activityId,
			group = slot2_1.group,
			count = slot2_1.count
		}, 26067, function (slot0)
			if slot0.result == 0 then
				slot3_1:UpgradeBuff(slot2_1.activityId, slot2_1.group, slot2_1.count)
				slot3_1:Adjust(slot2_1.activityId, slot0.adjust)
				slot3_1:ComsumePt(slot2_1.activityId, slot2_1.ptCost)
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.RESULT then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26068, {
			act_id = slot2_1.activityId
		}, 26069, function (slot0)
			local slot1
			if slot0.result == 0 then
				slot3_1:Result(slot2_1.activityId, slot0.summary)

				slot1 = PlayerConst.addTranDrop(slot0.summary.award_list)

				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation,
					awards = slot1,
					pt = slot0.summary.summary_pt
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.CHOOSE_LEVEL then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26070, {
			act_id = slot2_1.activityId,
			level = slot2_1.level
		}, 26071, function (slot0)
			if slot0.result == 0 then
				slot3_1:UpdateChooseLevel(slot2_1.activityId, slot2_1.level)
				slot3_1:Adjust(slot2_1.activityId, slot0.adjust)
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot2_1.operation == CityRebuildProxy.INIT_TIME then
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(26072, {
			act_id = slot2_1.activityId
		}, 26073, function (slot0)
			if slot0.result == 0 then
				slot3_1:Adjust(slot2_1.activityId, slot0.adjust)
				slot0_1:sendNotification(GAME.CITY_REBUILD_DONE, {
					operation = slot2_1.operation
				})

				if slot2_1.callback then
					slot2_1.callback()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
