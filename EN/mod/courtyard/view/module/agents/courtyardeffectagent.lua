local slot0_0
slot0_0 = class("CourtYardEffectAgent", import(".CourtYardAgent"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.effects = {}
	slot0.counts = {}
end

slot0_0.EnableEffect = function(slot0_1, slot1_1)
	local slot2, slot3
	if not slot1_1 then
		return
	end

	if slot0_1.effects[slot1_1] then
		slot0_1.counts[slot1_1] = (slot0_1.counts[slot1_1] or 0) + 1

		return
	end

	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOn()

	slot3 = slot0_1:GetLoader()
	slot0_1.effects[slot1_1] = slot3:GetPrefab("ui/" .. slot1_1, slot1_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0.name = slot1_1

		setParent(slot0, slot0_1.effectContainer)
		setActive(slot0, true)

		slot0_1.counts[slot1_1] = (slot0_1.counts[slot1_1] or 0) + 1
	end)
end

slot0_0.DisableEffect = function(slot0, slot1)
	if not slot0.effects[slot1] then
		return
	end

	slot0.counts[slot1] = (slot0.counts[slot1] or 0) - 1

	if slot0.counts[slot1] <= 0 then
		slot0:GetLoader():CancelRequest(slot0.effects[slot1])

		slot0.effects[slot1] = nil
	end
end

slot0_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.effects) do
		slot0:GetLoader():CancelRequest(slot5)
	end

	slot0.effects = nil
	slot0.counts = nil
end

return slot0_0
