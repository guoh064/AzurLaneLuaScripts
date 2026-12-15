slot0 = class("TSTask")

slot0.SetJob = function(slot0, slot1)
	slot0.job = slot1
end

slot0.Execute = function(slot0)
	local slot1
	slot1 = os.clock()

	slot0.job()

	return os.clock() - slot1
end

slot0.Clear = function(slot0)
	slot0.job = nil
end

return slot0
