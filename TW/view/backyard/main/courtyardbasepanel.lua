local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("CourtYardBasePanel", import("...base.BasePanel"))
slot1_0 = 0.5
slot2_0 = 0
slot3_0 = 1

slot0_0.Ctor = function(slot0, slot1)
	local slot3
	slot0.state = slot2_0
	slot3 = slot1._tf:Find(slot0:GetUIName())
	slot0._go = slot3.gameObject
	slot0._tf = slot3
	slot0.contextData = slot1.contextData

	slot0:Attach(slot1)
end

slot0_0.Attach = function(slot0, slot1)
	slot0_0.super.attach(slot0, slot1)
	slot0:init()
	slot0:Active()

	slot0.state = slot3_0
end

slot0_0.Active = function(slot0)
	if slot0:IsVisit() then
		slot0:OnVisitRegister()
	else
		slot0:OnRegister()
	end
end

slot0_0.Detach = function(slot0)
	if slot0.state == slot3_0 then
		slot0.state = slot2_0

		slot0_0.super.detach(slot0)
	end

	slot0:OnDispose()
end

slot0_0.Fold = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1:GetMoveX()
	slot3 = slot0_1:GetMoveY()

	if _.any(slot3, function (slot0)
		return LeanTween.isTweening(go(slot0[1]))
	end) or _.any(slot2, function (slot0)
		return LeanTween.isTweening(go(slot0[1]))
	end) then
		return
	end

	_.each(slot2, function (slot0)
		local slot1
		slot1 = 0

		if slot1_1 then
			slot1 = slot0[1].anchoredPosition3D.x + slot0[1].rect.width * slot0[2]
		end

		slot0_1:Tween("moveX", slot1_1, slot0[1], slot1)
	end)
	_.each(slot3, function (slot0)
		local slot1
		slot1 = 0

		if slot1_1 then
			slot1 = slot0[1].anchoredPosition3D.y + slot0[1].rect.height * slot0[2]
		end

		slot0_1:Tween("moveY", slot1_1, slot0[1], slot1)
	end)
end

slot0_0.Flush = function(slot0, slot1, slot2)
	if slot0.state == slot3_0 then
		slot0.dorm = slot1

		if slot0:IsVisit() then
			slot0:OnVisitFlush()
		else
			slot0:OnFlush(slot2)
		end
	end
end

slot0_0.GetMoveX = function(slot0)
	return {}
end

slot0_0.GetMoveY = function(slot0)
	return {}
end

slot0_0.Tween = function(slot0, slot1, slot2_1, slot3_1, slot4)
	local slot5
	slot5 = LeanTween[slot1](slot3_1, slot4, slot1_0)
	slot5 = slot5:setOnComplete(System.Action(function ()
		if slot2_1 then
			setActive(slot3_1, false)
		end
	end))

	slot5:setOnStart(System.Action(function ()
		if not slot2_1 then
			setActive(slot3_1, true)
		end
	end))
end

slot0_0.IsInner = function(slot0)
	local slot1
	slot1 = slot0.contextData.floor

	return slot1 == 1 or slot1 == 2
end

slot0_0.OnEnterOrExitEdit = function(slot0, slot1)
	if slot1 then
		slot0:OnEnterEditMode()
	else
		slot0:OnExitEditMode()
	end
end

slot0_0.IsVisit = function(slot0)
	return slot0.contextData.mode == CourtYardConst.SYSTEM_VISIT
end

slot0_0.OnEnterEditMode = function(slot0)
	setActive(slot0._tf, false)
end

slot0_0.OnExitEditMode = function(slot0)
	setActive(slot0._tf, true)
end

slot0_0.GetUIName = function(slot0)
	assert(false)
end

slot0_0.OnRegister = function(slot0)
end

slot0_0.OnVisitRegister = function(slot0)
end

slot0_0.OnDispose = function(slot0)
end

slot0_0.OnVisitFlush = function(slot0)
end

slot0_0.OnFlush = function(slot0, slot1)
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
end

slot0_0.onBackPressed = function(slot0)
	return false
end

slot0_0.UpdateFloor = function(slot0)
end

slot0_0.SetActive = function(slot0, slot1, slot2)
	setActiveViaLayer(slot1, slot2)
end

return slot0_0
