local slot0_0
slot0_0 = class("Returner", import(".PlayerAttire"))

slot0_0.Ctor = function(slot0, slot1)
	local slot2
	slot2 = slot1.user
	slot2 = slot2 or {}

	slot0_0.super.Ctor(slot0, slot2)

	slot0.pt = slot1.pt or 0
	slot0.id = slot2.id or 0
	slot0.name = slot2.name
end

slot0_0.getName = function(slot0)
	return slot0.name
end

slot0_0.getIcon = function(slot0)
	return slot0.icon
end

slot0_0.getPt = function(slot0)
	return slot0.pt
end

return slot0_0
