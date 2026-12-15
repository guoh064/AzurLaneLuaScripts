slot0 = class("GuideUILoader")

slot0.Ctor = function(slot0, slot1)
	slot0.root = slot1
	slot0.caches = {}
end

slot0.Load = function(slot0, slot1, slot2)
	slot0:LoadRes(slot1, slot2)
end

slot0.LoadHighLightArea = function(slot0, slot1_1)
	slot0:Load(slot1_1.name, function (slot0)
		local slot1
		if not slot1_1 then
			return
		end

		slot1 = slot0.pivot
		slot0.localPosition = slot1_1.position + Vector3(slot1.x * slot1_1.size.x, slot1.y * slot1_1.size.y, 0)
		slot0.anchorMin = Vector2(0.5, 0.5)
		slot0.anchorMax = Vector2(0.5, 0.5)
		slot0.sizeDelta = slot1_1.size + Vector2.one * slot1_1.length * 2
	end)
end

slot0.LoadRes = function(slot0_1, slot1, slot2_1)
	LoadAnyAsync("guideitem/" .. slot1, "", nil, function (slot0)
		local slot1
		if IsNil(slot0) then
			return
		end

		slot1 = Object.Instantiate(slot0, slot0_1.root).transform

		table.insert(slot0_1.caches, slot1)

		if slot2_1 then
			slot2_1(slot1)
		end
	end)
end

slot0.Clear = function(slot0)
	if slot0.caches and #slot0.caches > 0 then
		for slot4, slot5 in ipairs(slot0.caches) do
			Object.Destroy(slot5.gameObject)
		end

		slot0.caches = {}
	end
end

return slot0
