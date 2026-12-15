slot0 = class("LoadPrefabRequestPackage", import(".RequestPackage"))

slot0.__call = function(slot0_1)
	if slot0_1.stopped then
		return
	end

	LoadAnyAsync(slot0_1.path, slot0_1.name, nil, function (slot0)
		if slot0_1.stopped then
			return
		end

		if slot0_1.onLoaded then
			slot0_1.onLoaded(Object.Instantiate(slot0))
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
