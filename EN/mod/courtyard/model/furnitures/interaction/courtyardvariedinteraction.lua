local slot0_0
slot0_0 = class("CourtYardVariedInteraction", import(".CourtYardInteraction"))

slot0_0.InitData = function(slot0)
	slot0_0.super.InitData(slot0)

	slot0.total = 1
end

slot0_0.GetInterActionUserCnt = function(slot0)
	local slot1
	slot1 = slot0.host:GetOwner()

	if isa(slot1, CourtYardFurniture) then
		return #slot1:GetUsingSlots()
	else
		return 1
	end
end

slot0_0.GetUserAction = function(slot0)
	return slot0.userActions[slot0:GetInterActionUserCnt()]
end

slot0_0.GetOwnerAction = function(slot0)
	return slot0.ownerActions[slot0:GetInterActionUserCnt()]
end

slot0_0.Reset = function(slot0)
	slot0.index = 0

	slot0:Update(slot0.loop)
end

slot0_0.OnStepEnd = function(slot0)
	if slot0:IsCompleteOwnerStep() then
		slot0:DoStep()
	end
end

return slot0_0
