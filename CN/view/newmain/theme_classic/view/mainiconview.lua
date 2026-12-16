local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("MainIconView", import("...base.MainBaseView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1, nil)

	slot0._tf = slot1
	slot0._go = slot1.gameObject
	slot0.iconList = {
		[slot1_0] = MainSpineIcon.New(slot1),
		[slot2_0] = MainEducateCharIcon.New(slot1),
		[slot3_0] = MainCGCharIcon.New(slot1)
	}
end

slot0_0.GetIconType = function(slot0, slot1)
	if isa(slot1, VirtualEducateCharShip) then
		return slot2_0
	elseif isa(slot1, VirtualCgCharShip) then
		return slot3_0
	else
		return slot1_0
	end
end

slot0_0.Init = function(slot0, slot1)
	slot0.ship = slot1

	if slot0.iconInstance then
		slot0.iconInstance:Unload()

		slot0.iconInstance = nil
	end

	slot0.iconInstance = slot0.iconList[slot0:GetIconType(slot1)]

	slot0.iconInstance:Load(slot1:getPrefab())
end

slot0_0.Refresh = function(slot0, slot1)
	slot2 = slot1:getPrefab()

	if slot0.iconList[slot0:GetIconType(slot1)] ~= slot0.iconInstance or slot0.ship:getPrefab() ~= slot2 then
		slot0:Init(slot1)
	elseif slot0.iconInstance then
		slot0.iconInstance:Resume()
	end

	slot0.ship = slot1
end

slot0_0.Disable = function(slot0)
	if slot0.iconInstance then
		slot0.iconInstance:Pause()
	end
end

slot0_0.IsLoading = function(slot0)
	if slot0.iconInstance then
		return slot0.iconInstance:IsLoading()
	end

	return false
end

slot0_0.GetDirection = function(slot0)
	return Vector2(0, 1)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	for slot4, slot5 in ipairs(slot0.iconList) do
		slot5:Dispose()
	end

	slot0.iconList = nil
	slot0.iconInstance = nil
end

return slot0_0
