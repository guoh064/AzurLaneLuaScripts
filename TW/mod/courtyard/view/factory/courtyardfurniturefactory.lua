slot0 = class("CourtYardFurnitureFactory")

slot0.Ctor = function(slot0_1, slot1)
	slot0_1.poolMgr = slot1
	slot0_1.caches = {}
	slot0_1.jobs = {}

	table.insert(slot0_1.jobs, CourtYardFurnitureJob.New(slot0_1.poolMgr, function ()
		slot0_1:OnJobFinish()
	end))
end

slot0.Make = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.poolMgr:GetFurniturePool():Dequeue()
	slot3 = nil
	slot3 = (not isa(slot1, CourtYardCanPutFurniture) or CourtYardCanPutFurnitureModule.New(slot1, slot2)) and CourtYardFurnitureModule.New(slot1, slot2)

	table.insert(slot0.caches, {
		slot1,
		slot3
	})

	if #slot0.caches == 1 then
		slot4 = slot0:GetIdleJob()

		if slot4 then
			slot4:Work(slot3, slot1)
		end
	end

	return slot3
end

slot0.GetIdleJob = function(slot0)
	for slot4, slot5 in ipairs(slot0.jobs) do
		if not slot5:IsWorking() then
			return slot5
		end
	end
end

slot0.OnJobFinish = function(slot0)
	table.remove(slot0.caches, 1)

	if #slot0.caches > 0 then
		slot1 = slot0:GetIdleJob()

		assert(slot1)

		slot2 = slot0.caches[1]

		slot1:Work(slot2[2], slot2[1])
	end
end

slot0.Dispose = function(slot0)
	slot0.caches = nil

	for slot4, slot5 in pairs(slot0.jobs) do
		slot5:Stop()
	end

	slot0.jobs = nil
end

return slot0
