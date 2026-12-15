local slot0_0
slot0_0 = class("StageProxy", import(".NetProxy"))
slot0_0.STAGE_ADDED = "stage added"
slot0_0.STAGE_UPDATED = "stage updated"
slot0_0.RANDOM_STAGE_DELETE = "random stage deleted"
slot0_0.RANDOM_STAGE_ADDED = "stage added"

slot0_0.register = function(slot0_1)
	slot0_1:on(13001, function (slot0)
		local slot6
		slot0_1.data.satges = {}

		for slot4, slot5 in ipairs(slot0.expedition_list) do
			slot6 = Stage.New(slot5)

			slot6:display("loaded")

			slot0_1.data.satges[slot6.id] = slot6
		end
	end)
	slot0_1:on(13100, function (slot0)
		local slot6
		slot0_1.data.randomexpeditions = {}

		for slot4, slot5 in ipairs(slot0.random_expedition_list) do
			slot6 = Stage.New(slot5)

			slot6:display("loaded")

			if not slot0_1.data.randomexpeditions[slot6.id] then
				print("随机关卡添加" .. slot6.id)
				slot0_1:addRandomStage(slot6)
			else
				slot0_1.data.randomexpeditions[slot6.id] = slot6
			end
		end
	end)
	slot0_1:listenerRandomStage()
end

slot0_0.remove = function(slot0)
	pg.TimeMgr.GetInstance():RemoveTimer(slot0.timerId)

	slot0.timerId = nil
end

slot0_0.addStage = function(slot0, slot1)
	assert(isa(slot1, Stage), "should be an instance of Stage")
	assert(slot0.data.satges[slot1.id] == nil, "ship already exist, use updateStage() instead")

	slot0.data.satges[slot1.id] = slot1:clone()

	slot0.data.satges[slot1.id]:display("added")
	slot0.facade:sendNotification(slot0_0.STAGE_ADDED, slot1:clone())
end

slot0_0.getStageById = function(slot0, slot1)
	if slot0.data.satges[slot1] ~= nil then
		return slot0.data.satges[slot1]:clone()
	end
end

slot0_0.updateStage = function(slot0, slot1)
	assert(isa(slot1, Stage), "should be an instance of Stage")

	slot0.data.satges[slot1.id] = slot1:clone()

	slot0.data.satges[slot1.id]:display("updated")
	slot0.facade:sendNotification(slot0_0.STAGE_UPDATED, slot1:clone())
end

slot0_0.getRandomStages = function(slot0)
	return Clone(slot0.data.randomexpeditions) or {}
end

slot0_0.addRandomStage = function(slot0, slot1)
	assert(isa(slot1, Stage), "should be an instance of Stage")
	assert(slot0.data.randomexpeditions[slot1.id] == nil, "ship already exist, use updateStage() instead")

	slot0.data.randomexpeditions[slot1.id] = slot1

	slot0.facade:sendNotification(slot0_0.RANDOM_STAGE_ADDED, slot1:clone())
end

slot0_0.listenerRandomStage = function(slot0_1)
	local slot1
	slot1 = pg.TimeMgr.GetInstance()
	slot0_1.timerId = slot1:AddTimer("listenerRandomStage", 0, 1, function ()
		local slot0
		if slot0_1.data.randomexpeditions and table.getCount(slot0_1.data.randomexpeditions) > 0 then
			slot0 = pg.TimeMgr.GetInstance():GetServerTime()

			for slot4, slot5 in pairs(slot0_1.data.randomexpeditions) do
				if slot5.out_time == slot0 then
					slot0_1:removeRandomStageById(slot5.id)
				end
			end
		end
	end)
end

slot0_0.removeRandomStageById = function(slot0, slot1)
	assert(slot0.data.randomexpeditions[slot1], "不存在随机卡关" .. slot1)

	slot0.data.randomexpeditions[slot1] = nil

	slot0.facade:sendNotification(slot0_0.RANDOM_STAGE_DELETE, slot1)
end

return slot0_0
