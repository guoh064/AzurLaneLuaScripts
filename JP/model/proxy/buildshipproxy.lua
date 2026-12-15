local slot0_0
slot0_0 = class("BuildShipProxy", import(".NetProxy"))
slot0_0.ADDED = "BuildShipProxy ADDED"
slot0_0.TIMEUP = "BuildShipProxy TIMEUP"
slot0_0.UPDATED = "BuildShipProxy UPDATED"
slot0_0.REMOVED = "BuildShipProxy REMOVED"
slot0_0.DRAW_COUNT_UPDATE = "BuildShipProxy DRAW_COUNT_UPDATE"
slot0_0.REGULAR_BUILD_POOL_COUNT_UPDATE = "BuildShipProxy.REGULAR_BUILD_POOL_COUNT_UPDATE"

slot0_0.register = function(slot0_1)
	slot0_1:on(12024, function (slot0)
		local slot6
		slot0_1.data = {}
		slot0_1.workCount = slot0.worklist_count
		slot0_1.drawCount1 = slot0.draw_count_1
		slot0_1.drawCount10 = slot0.draw_count_10

		for slot4, slot5 in ipairs(slot0.worklist_list) do
			slot6 = BuildShip.New(slot5)

			slot6:setId(slot4)
			table.insert(slot0_1.data, slot6)
		end

		slot0_1:setBuildShipState()

		slot0_1.regularExchangeCount = slot0.exchange_count
	end)
end

slot0_0.GetPools = function(slot0)
	local slot2, slot6, slot8, slot1_1, slot7_1
	slot1_1 = {}
	slot2 = getProxy(ActivityProxy)
	slot6 = {
		ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1
	}
	slot7_1 = ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
	slot6[2] = slot7_1

	for slot6, slot7_1 in ipairs(slot2:getActivitiesByTypes(slot6)) do
		slot8 = {}

		table.insert(slot8, function (slot0)
			if slot7_1 and not slot7_1:isEnd() then
				slot0()
			end
		end)
		table.insert(slot8, function (slot0)
			local slot1
			slot1 = pg.ship_data_create_exchange[slot7_1.id]

			if slot7_1:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD or slot1.exchange_available_times > slot7_1.data2 then
				slot0()
			end
		end)
		seriesAsync(slot8, function ()
			table.insert(slot1_1, BuildShipActivityPool.New({
				activityId = slot7_1.id,
				id = slot7_1:getConfig("config_id"),
				mark = BuildShipPool.BUILD_POOL_MARK_NEW
			}))
		end)
	end

	table.insert(slot1_1, BuildShipPool.New({
		id = 2,
		mark = BuildShipPool.BUILD_POOL_MARK_LIGHT
	}))
	table.insert(slot1_1, BuildShipPool.New({
		id = 3,
		mark = BuildShipPool.BUILD_POOL_MARK_HEAVY
	}))
	table.insert(slot1_1, BuildShipPool.New({
		id = 1,
		mark = BuildShipPool.BUILD_POOL_MARK_SPECIAL
	}))

	return slot1_1
end

slot0_0.GetPoolsWithoutNewServer = function(slot0)
	return _.select(slot0:GetPools(), function (slot0)
		return not (slot0:IsActivity() and slot0:IsNewServerBuild())
	end)
end

slot0_0.setBuildShipState = function(slot0)
	local slot1
	slot0:removeBuildTimer()

	slot0.buildIndex = 0
	slot0.buildTimers = {}
	slot1 = 0
	slot2 = ipairs
	slot3 = slot0.data or {}

	for slot5, slot6 in slot2(slot3) do
		if slot1 == slot0:getMaxWorkCount() then
			break
		end

		if not slot6:isFinish() then
			slot0.buildIndex = slot5
			slot1 = slot1 + 1

			slot0:addBuildTimer()
		end

		slot6.state = slot6:isFinish() and BuildShip.FINISH or BuildShip.ACTIVE
	end
end

slot0_0.getNextBuildShip = function(slot0)
	local slot2
	slot1 = nil
	slot2 = slot0.data[slot0.buildIndex + 1]

	if slot2 and slot2.state == BuildShip.INACTIVE then
		slot0.buildIndex = slot0.buildIndex + 1
		slot1 = slot2
	end

	return slot1
end

slot0_0.activeNextBuild = function(slot0)
	local slot1
	slot1 = slot0:getNextBuildShip()

	if slot1 then
		slot1:active()
		slot0:updateBuildShip(slot0.buildIndex, slot1)
		slot0:addBuildTimer()
	end
end

slot0_0.addBuildTimer = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.buildIndex

	if slot0_1.buildTimers[slot1_1] then
		slot0_1.buildTimers[slot1_1]:Stop()

		slot0_1.buildTimers[slot1_1] = nil
	end

	slot2_1 = function()
		slot0_1:activeNextBuild()
		slot0_1.data[slot1_1]:finish()
		slot0_1.data[slot1_1]:display("- build finish -")
		slot0_1:updateBuildShip(slot1_1, slot0_1.data[slot1_1])
	end

	slot3 = slot0_1.data[slot1_1].finishTime - pg.TimeMgr.GetInstance():GetServerTime()

	if slot3 > 0 then
		slot0_1.buildTimers[slot1_1] = Timer.New(function ()
			slot0_1.buildTimers[slot1_1]:Stop()

			slot0_1.buildTimers[slot1_1] = nil

			slot2_1()
		end, slot3, 1)

		slot0_1.buildTimers[slot1_1]:Start()
	else
		slot2_1()
	end
end

slot0_0.getMaxWorkCount = function(slot0)
	return slot0.workCount
end

slot0_0.getBuildShipCount = function(slot0)
	return table.getCount(slot0.data)
end

slot0_0.removeBuildTimer = function(slot0)
	slot1 = pairs
	slot2 = slot0.buildTimers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Stop()
	end

	slot0.buildTimers = nil
end

slot0_0.remove = function(slot0)
	slot0:removeBuildTimer()

	if slot0.exchangeItemTimer then
		slot0.exchangeItemTimer:Stop()

		slot0.exchangeItemTimer = nil
	end
end

slot0_0.getBuildShip = function(slot0, slot1)
	return Clone(slot0.data[slot1])
end

slot0_0.getFinishCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data) do
		if slot6.state == BuildShip.FINISH then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.getNeedFinishCount = function(slot0)
	return table.getCount(slot0.data) - slot0:getFinishCount()
end

slot0_0.getActiveCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data) do
		if slot6.state == BuildShip.ACTIVE then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.getFinishedIndex = function(slot0)
	for slot4, slot5 in ipairs(slot0.data) do
		if slot5.state == BuildShip.FINISH then
			return slot4
		end
	end
end

slot0_0.canBuildShip = function(slot0, slot1)
	local slot3, slot5
	slot2 = slot0:getActiveCount()
	slot3 = pg.ship_data_create_material[slot1]
	slot5 = getProxy(BagProxy):getItemById(slot3.use_item)

	if slot5 and slot3.number_1 <= slot5.count then
		return slot3.use_gold <= getProxy(PlayerProxy):getData().gold and slot2 == 0
	end
end

slot0_0.getActiveOrFinishedCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0.data) do
		if slot6.state == BuildShip.ACTIVE or slot6.state == BuildShip.FINISH then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.getDrawCount = function(slot0)
	return {
		drawCount1 = slot0.drawCount1,
		drawCount10 = slot0.drawCount10
	}
end

slot0_0.increaseDrawCount = function(slot0, slot1)
	if slot1 == 1 then
		slot0.drawCount1 = slot0.drawCount1 + 1
	elseif slot1 == 10 then
		slot0.drawCount10 = slot0.drawCount10 + 1
	end

	slot0:sendNotification(slot0_0.DRAW_COUNT_UPDATE, slot0:getDrawCount())
end

slot0_0.addBuildShip = function(slot0, slot1)
	local slot2, slot3
	assert(isa(slot1, BuildShip), "should be an instance of BuildShip")
	table.insert(slot0.data, slot1)

	slot2 = slot0:getActiveCount()
	slot3 = slot0:getMaxWorkCount()

	if slot2 < slot3 then
		slot1:setState(BuildShip.ACTIVE)

		slot0.buildIndex = #slot0.data

		slot0:addBuildTimer()
	elseif slot2 == slot3 then
		slot1:setState(BuildShip.INACTIVE)
	else
		assert(false, "激活的建船数量大于最大数量")
	end

	slot0:sendNotification(slot0_0.ADDED, slot1:clone())
end

slot0_0.finishBuildShip = function(slot0, slot1)
	if slot0.buildTimers[slot1] then
		slot0.buildTimers[slot1].func()
	end
end

slot0_0.updateBuildShip = function(slot0, slot1, slot2)
	assert(isa(slot2, BuildShip), "should be an instance of BuildShip")

	slot0.data[slot1] = slot2:clone()

	slot0:sendNotification(slot0_0.UPDATED, {
		index = slot1,
		buildShip = slot2:clone()
	})
end

slot0_0.removeBuildShipByIndex = function(slot0, slot1)
	local slot2
	slot2 = slot0.data[slot1]:clone()

	assert(slot2 ~= nil, "buildShip should exist")

	slot0.lastPoolType = slot0.data[slot1].type

	table.remove(slot0.data, slot1)
	slot0:sendNotification(slot0_0.REMOVED, {
		index = slot1,
		buildShip = slot2
	})
end

slot0_0.getSkipBatchBuildFlag = function(slot0)
	return slot0.skipBatchFlag or false
end

slot0_0.setSkipBatchBuildFlag = function(slot0, slot1)
	slot0.skipBatchFlag = slot1
end

slot0_0.getLastBuildShipPoolType = function(slot0)
	return slot0.lastPoolType or 0
end

slot0_0.getSupportShipCost = function(slot0)
	return pg.gameset.supports_config.description[1]
end

slot0_0.changeRegularExchangeCount = function(slot0, slot1)
	slot0.regularExchangeCount = math.clamp(slot0.regularExchangeCount + slot1, 0, pg.ship_data_create_exchange[REGULAR_BUILD_POOL_EXCHANGE_ID].exchange_request)

	slot0:sendNotification(slot0_0.REGULAR_BUILD_POOL_COUNT_UPDATE)
end

slot0_0.getRegularExchangeCount = function(slot0)
	return slot0.regularExchangeCount
end

return slot0_0
