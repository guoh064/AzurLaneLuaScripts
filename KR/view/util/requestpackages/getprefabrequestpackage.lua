slot0 = class("GetPrefabRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	local slot3, slot1_1, slot2_1
	if slot0_1.stopped then
		return
	end

	slot1_1 = slot0_1.path
	slot2_1 = slot0_1.name
	slot3 = PoolMgr.GetInstance()

	slot3:GetPrefab(slot1_1, slot2_1, true, function (slot0)
		if slot0_1.stopped then
			PoolMgr.GetInstance():ReturnPrefab(slot1_1, slot2_1, slot0, true)

			return
		end

		if slot0_1.onLoaded then
			slot0_1.onLoaded(slot0)
		end
	end)

	return slot0_1
end

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.path = slot1
	slot0.name = slot2
	slot0.onLoaded = slot3
end

return slot0
