local slot0_0
slot0_0 = class("IslandInteractionConditionUntil")
slot0_0.SHOW_TYPE_CAN_ACCEPT_TASK = 1
slot0_0.SHOW_TYPE_EXIST_TASK = 2
slot0_0.SHOW_TYPE_CAN_SUBMIT_TASK = 3
slot0_0.SHOW_TYPE_FINISHED_TASK = 4
slot0_0.SHOW_TYPE_CAN_SIGNIN = 5
slot0_0.SHOW_TYPE_CAN_SELECT_GIFT = 6
slot0_0.SHOW_TYPE_CAN_INVITE_PLAYER = 7
slot0_0.SHOW_TYPE_CANT_SIGNIN = 8
slot0_0.SHOW_TYPE_CAN_WILD_GATHER = 9
slot0_0.SHOW_TYPE_CAN_WILD_SIGNIN = 10
slot0_0.SHOW_TYPE_ABILITY = 11
slot0_0.SHOW_TYPE_TASK_TARGET = 12
slot0_0.SHOW_TYPE_SELF_ABILITY = 13
slot0_0.SHOW_TYPE_ACTIVITY = 14
slot0_0.SHOW_TYPE_CAN_SHIP_INTERACT = 15

slot0_0.Check = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1, slot5_1
	slot3_1 = slot1[1]
	slot4_1 = slot1[2]
	slot5_1 = slot1[3]

	return switch(slot3_1, {
		[slot0_0.SHOW_TYPE_CAN_ACCEPT_TASK] = function ()
			local slot0, slot1
			slot0 = slot0_1:GetTaskAgency()
			slot1 = slot0
			slot0 = slot0.GetFutureTask(slot1, slot4_1)

			return slot0 and slot0:IsUnlock()
		end,
		[slot0_0.SHOW_TYPE_EXIST_TASK] = function ()
			local slot0, slot1
			slot0 = slot0_1:GetTaskAgency()
			slot1 = slot0
			slot0 = slot0.GetTask(slot1, slot4_1)

			return slot0 and not slot0:IsFinish()
		end,
		[slot0_0.SHOW_TYPE_CAN_SUBMIT_TASK] = function ()
			local slot0, slot1
			slot0 = slot0_1:GetTaskAgency()
			slot1 = slot0
			slot0 = slot0.GetTask(slot1, slot4_1)

			return slot0 and slot0:IsFinish()
		end,
		[slot0_0.SHOW_TYPE_FINISHED_TASK] = function ()
			return slot0_1:GetTaskAgency():IsFinishTask(slot4_1)
		end,
		[slot0_0.SHOW_TYPE_CAN_SIGNIN] = function ()
			return getProxy(IslandProxy):GetIsland().id == slot0_1.id and slot0_1:GetSignInAgency():CanSignIn()
		end,
		[slot0_0.SHOW_TYPE_CAN_SELECT_GIFT] = function ()
			local slot0
			slot0 = getProxy(IslandProxy):GetIsland().id == slot0_1.id

			return slot0 and slot0_1:GetSignInAgency():CanSelectGift() or not slot0
		end,
		[slot0_0.SHOW_TYPE_CAN_INVITE_PLAYER] = function ()
			return getProxy(IslandProxy):GetIsland().id == slot0_1.id and slot0_1:GetSignInAgency():CanInvite()
		end,
		[slot0_0.SHOW_TYPE_CANT_SIGNIN] = function ()
			return getProxy(IslandProxy):GetIsland().id == slot0_1.id and not slot0_1:GetSignInAgency():CanSignIn()
		end,
		[slot0_0.SHOW_TYPE_ABILITY] = function ()
			return slot0_1:GetAblityAgency():HasAbility(slot4_1)
		end,
		[slot0_0.SHOW_TYPE_SELF_ABILITY] = function ()
			return getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot4_1)
		end,
		[slot0_0.SHOW_TYPE_TASK_TARGET] = function ()
			local slot0, slot1
			slot0 = slot0_1:GetTaskAgency()
			slot1 = slot0
			slot0 = slot0.GetTask(slot1, slot4_1)

			return slot0 and slot0:GetTargetById(slot5_1) and not slot0:GetTargetById(slot5_1):IsFinish()
		end,
		[slot0_0.SHOW_TYPE_ACTIVITY] = function ()
			return getProxy(ActivityProxy):IsActivityNotEnd(slot4_1)
		end,
		[slot0_0.SHOW_TYPE_CAN_SHIP_INTERACT] = function ()
			local slot0, slot1, slot2
			slot0 = slot0_1:GetInteractSyncAgency()
			slot1 = slot2_1

			if slot1 then
				slot2 = slot0
				slot1 = slot0.GetPointId(slot2, slot2_1)
			end

			slot2 = slot1 and pg.island_interact_point[slot1]

			if not slot2 or slot2.allow_ship_interact ~= 1 then
				return false
			end

			if slot0:GetSlotCnt(slot2_1) <= 1 then
				return false
			end

			if slot0:IsLocalInteracting() then
				return false
			end

			if slot0:HasOwner(slot2_1, slot0:GetLocalPlayerId()) then
				return false
			end

			if slot0:IsSpecialOccupied(slot2_1) then
				return false
			end

			return #slot0_1:GetFollowerAgency():GetFollowers() > 0
		end
	}, function ()
		assert(false, "非法显示条件类型:" .. slot3_1)
	end)
end

return slot0_0
