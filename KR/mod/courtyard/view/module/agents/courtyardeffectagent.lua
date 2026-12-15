local slot0_0
slot0_0 = class("CourtYardEffectAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.effects = {}
	slot0.counts = {}
end

slot0_0.EnableEffect = function(slot0_1, slot1_1)
	local slot2
	if not slot1_1 then
		return
	end

	if slot0_1.effects[slot1_1] then
		slot0_1.counts[slot1_1] = (slot0_1.counts[slot1_1] or 0) + 1

		return
	end

	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOn()

	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab("ui/" .. slot1_1, slot1_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		if not slot0_1.effects or slot0_1.effects[slot1_1] then
			PoolMgr.GetInstance():ReturnPrefab("ui/" .. slot1_1, slot1_1, slot0)

			return
		end

		slot0.name = slot1_1

		setParent(slot0, slot0_1.effectContainer)
		setActive(slot0, true)

		slot0_1.effects[slot1_1] = slot0
		slot0_1.counts[slot1_1] = (slot0_1.counts[slot1_1] or 0) + 1
	end)
end

slot0_0.DisableEffect = function(slot0, slot1)
	local slot2
	if not slot0.effects[slot1] then
		return
	end

	slot0.counts[slot1] = (slot0.counts[slot1] or 0) - 1

	if slot0.counts[slot1] <= 0 then
		slot2 = findTF(slot0.effectContainer, slot1)

		if slot2 then
			PoolMgr.GetInstance():ReturnPrefab("ui/" .. slot1, slot1, slot2.gameObject)

			slot0.effects[slot1] = nil
		end
	end
end

slot0_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.effects) do
		PoolMgr.GetInstance():ReturnPrefab("ui/" .. slot4, slot4, slot5)
	end

	slot0.effects = nil
	slot0.counts = nil
end

return slot0_0
