local slot0_0
slot0_0 = class("IslandBaseHudPanel", import(".IslandBaseUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.parentTF = slot3
	slot0.data = slot2
	slot0.unitId = slot2.id
	slot0.unitType = slot2.type
	slot0.unitTransform = slot2.unitTransform
	slot0.positionX = slot2.positionX
	slot0.positionY = slot2.positionY
	slot0.param1 = slot2.param1
end

slot0_0.Init = function(slot0_1, ...)
	local slot1
	slot1 = slot0_1:GetLoader()
	slot0_1.requestUI = slot1:GetPrefab("ui/" .. slot0_1:GetUIName(), "", true, function (slot0)
		slot0_1._go = slot0
		slot0_1._tf = slot0.transform

		setParent(slot0, slot0_1.parentTF)
		slot0_0.super.Init(slot0_1, slot0)
		slot0_1:Show()
		slot0_1:Refresh(slot0_1.data)
	end)
end

slot0_0.GetUIName = function(slot0)
	assert(false, "overwrite me")
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnShow = function(slot0)
end

slot0_0.Refresh = function(slot0, slot1)
end

slot0_0.RefreshHud = function(slot0)
end

slot0_0.Show = function(slot0)
	slot0.active = true

	if not slot0._tf then
		return
	end

	setActive(slot0._tf, true)
	slot0:OnShow()
end

slot0_0.Hide = function(slot0)
	if not slot0._tf then
		return
	end

	slot0.active = false

	setActive(slot0._tf, false)
end

slot0_0.OnDispose = function(slot0)
	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end
end

return slot0_0
