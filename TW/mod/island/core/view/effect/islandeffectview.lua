local slot1_0, slot2_0
slot1_0 = class("IslandEffectView", import("..IslandBaseHudView"))
slot2_0 = {
	import(".IslandRecEnergyEffect")
}

slot1_0.GetUIName = function(slot0)
	return "IslandEffectUI"
end

slot1_0.OnInit = function(slot0, slot1)
	local slot7
	slot1_0.super.OnInit(slot0, slot1)

	slot0.effects = {}

	for slot5, slot6 in ipairs(slot2_0) do
		slot7 = slot6.New(slot0._tf)
		slot0.effects[slot7:GetType()] = slot7
	end
end

slot1_0.Play = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0.effects[slot3]

	if slot4 then
		slot4:Play(slot1, slot2)
	end
end

slot1_0.OnLateUpdate = function(slot0)
	slot1_0.super.OnLateUpdate(slot0)

	for slot4, slot5 in pairs(slot0.effects) do
		slot5:Update()
	end
end

slot1_0.OnDispose = function(slot0)
	local slot1, slot2
	slot1 = pairs
	slot2 = slot0.effects or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.effects = nil

	slot1_0.super.OnDispose(slot0)
end

return slot1_0
