local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("CourtYardMoveableFurniture", import(".CourtYardFurniture"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.moveState = slot1_0
	slot0.playPreheatAction = false
end

slot0_0.IsCar = function(slot0)
	local slot1
	if slot0.config.spine then
		slot1 = slot0.config.spine[1]

		return slot1 and slot1[4] ~= nil
	end

	return false
end

slot0_0.GetAroundPositions = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.super.GetAroundPositions(slot0)

	if not slot0:IsCar() then
		return slot1
	end

	slot2 = slot0.config.spine[1][4]

	if type(slot2) == "table" then
		slot3 = {}

		for slot7, slot8 in ipairs(slot1) do
			if table.contains(slot2, slot7) then
				table.insert(slot3, slot8)
			end
		end

		return slot3
	else
		return slot1
	end
end

slot0_0._ChangeState = function(slot0, slot1)
	slot0_0.super._ChangeState(slot0, slot1)

	if CourtYardFurniture.STATE_TOUCH == slot0.state then
		slot0:ChangeMoveState(slot2_0)
	end
end

slot0_0.ChangeState = function(slot0, slot1)
	slot0_0.super.ChangeState(slot0, slot1)

	if CourtYardFurniture.STATE_TOUCH == slot0.state then
		-- Nothing
	elseif slot0:IsMoving() then
		slot0:Idle()
	end
end

slot0_0.IsMoveableSlot = function(slot0, slot1)
	return slot1.id == 1
end

slot0_0.IsReadyMove = function(slot0)
	return slot0.moveState == slot2_0
end

slot0_0.IsMoving = function(slot0)
	return slot0.moveState == slot3_0
end

slot0_0.IsStop = function(slot0)
	return slot0.moveState == slot4_0
end

slot0_0.SetPosition = function(slot0, slot1)
	if slot0.moveState == slot3_0 then
		slot0_0.super.super.SetPosition(slot0, slot1)
	else
		slot0_0.super.SetPosition(slot0, slot1)
	end
end

slot0_0.GetSpeed = function(slot0)
	slot1 = 1

	if slot0.config.spine and slot0.config.spine[7] then
		slot1 = slot0.config.spine[7]
	end

	return slot1
end

slot0_0.GetMoveTime = function(slot0)
	return 1 / slot0:GetSpeed()
end

slot0_0.Move = function(slot0_1, slot1)
	slot0_1:RemoveTimer()
	slot0_1:ChangeMoveState(slot3_0)

	slot0_1.moveTimer = Timer.New(function ()
		slot0_1:ChangeMoveState(slot2_0)
	end, slot0_1:GetMoveTime(), 1)

	slot0_1.moveTimer:Start()
	slot0_1:DispatchEvent(CourtYardEvent.FURNITURE_MOVE, slot1)
end

slot0_0.Rest = function(slot0_1)
	local slot1
	slot0_1:RemoveTimer()
	slot0_1:ChangeMoveState(slot1_0)

	slot1 = math.random(1)
	slot0_1.moveTimer = Timer.New(function ()
		slot0_1:ChangeMoveState(slot2_0)
	end, math.random(10, 20), 1)

	slot0_1.moveTimer:Start()
end

slot0_0.Idle = function(slot0)
	slot0:RemoveTimer()
	slot0:ChangeMoveState(slot1_0)
	slot0:SetPosition(slot0:GetPosition())
	slot0:DispatchEvent(CourtYardEvent.FURNITURE_STOP_MOVE)
end

slot0_0.Stop = function(slot0)
	slot0:RemoveTimer()
	slot0:ChangeMoveState(slot4_0)
	slot0:SetPosition(slot0:GetPosition())
	slot0:DispatchEvent(CourtYardEvent.FURNITURE_STOP_MOVE)
end

slot0_0.ReStart = function(slot0)
	slot0:ChangeMoveState(slot2_0)
end

slot0_0.ChangeMoveState = function(slot0, slot1)
	slot0.moveState = slot1
end

slot0_0.IsSpineSlotAndExistPreheatAction = function(slot0, slot1)
	if not isa(slot1, CourtYardFurnitureSpineSlot) then
		return false
	end

	return slot1.preheatAction ~= nil
end

slot0_0.StartInteraction = function(slot0, slot1)
	if slot0:IsSpineSlotAndExistPreheatAction(slot1) then
		slot0.playPreheatAction = true

		slot0:_ChangeState(CourtYardFurniture.STATE_INTERACT)
		slot0:DispatchEvent(CourtYardEvent.FURNITURE_START_INTERACTION, slot1)
		slot0:Idle()
	else
		slot0_0.super.StartInteraction(slot0, slot1)

		if slot0:IsMoveableSlot(slot1) then
			slot0:ChangeMoveState(slot2_0)
		end
	end
end

slot0_0.OnPreheatActionEnd = function(slot0, slot1)
	if slot0:IsSpineSlotAndExistPreheatAction(slot1) then
		slot0.playPreheatAction = false

		slot0:ChangeMoveState(slot2_0)
	end
end

slot0_0.CanInterAction = function(slot0)
	if slot0.playPreheatAction then
		return false
	end

	return slot0_0.super.CanInterAction(slot0)
end

slot0_0.ClearInteraction = function(slot0, slot1_1)
	if slot0:IsSpineSlotAndExistPreheatAction(slot1_1) then
		if #_.select(slot0.slots, function (slot0)
			return slot0.id ~= slot1_1.id and slot0:IsUsing()
		end) == 0 then
			slot0:_ChangeState(CourtYardFurniture.STATE_IDLE)
			slot0:Idle()
		end

		slot0:DispatchEvent(CourtYardEvent.FURNITURE_STOP_INTERACTION, slot1_1)
	else
		slot0_0.super.ClearInteraction(slot0, slot1_1)

		if slot0:IsMoveableSlot(slot1_1) then
			slot0:Idle()
		end
	end
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.moveTimer then
		slot0.moveTimer:Stop()

		slot0.moveTimer = nil
	end
end

slot0_0.IsDifferentDirectionForCard = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetPosition()
	slot3 = slot0.config.dir == 1 and {
		1,
		2
	}
	slot3 = slot3 or {
		2,
		1
	}
	slot4 = nil

	if slot2.x < slot1.x then
		slot4 = slot3[1]
	elseif slot2.y < slot1.y then
		slot4 = slot3[2]
	else
		slot5 = slot1.x < slot2.x and slot1.y == slot2.y or slot2.y < slot1.y and slot1.x == slot2.x
		slot4 = slot5 and slot3[1] or slot3[2]
	end

	return slot0.dir ~= slot4
end

slot0_0.IsDifferentDirection = function(slot0, slot1)
	if slot0:IsCar() then
		return slot0:IsDifferentDirectionForCard(slot1)
	else
		return slot0_0.super.IsDifferentDirection(slot0, slot1)
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:RemoveTimer()

	slot0.playPreheatAction = false
end

return slot0_0
