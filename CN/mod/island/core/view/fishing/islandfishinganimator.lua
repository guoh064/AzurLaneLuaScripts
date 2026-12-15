local slot1, slot2, slot0_0
slot0_0 = class("IslandFishingAnimator")
slot0_0.STATE_MOVEMENT = "movement"
slot0_0.STATE_THROW = "fish_sub_state.fishthrow"
slot0_0.STATE_IDLE = "fish_sub_state.fishidle"
slot0_0.STATE_HOOKED = "fish_sub_state.fishon"
slot0_0.STATE_HOOKED_2_LOOP = "fish_sub_state.fishon_2loop"
slot0_0.STATE_HOOKED_3 = "fish_sub_state.fishon_3"
slot0_0.STATE_HOOKED_4_LOOP = "fish_sub_state.fishon_4loop"
slot0_0.STATE_HOOKED_5 = "fish_sub_state.fishon_5"
slot0_0.STATE_SUCCESS = "fish_sub_state.fishsucced"
slot0_0.STATE_CANCEL = "fish_sub_state.fishcancel"
slot0_0.STATE_FAIL = "fish_sub_state.fishfail"
slot1 = 1
slot2 = 2

slot0_0.Ctor = function(slot0_1, slot1)
	local slot3
	slot0_1.player = slot1
	slot0_1.state = slot0_0.STATE_MOVEMENT
	slot0_1.hooked4LoopMaxCnt = 1
	slot0_1.hooked4LoopCnt = 0
	slot3 = slot0_1.player._animator

	slot3:GetBehaviours(Animator.StringToHash("UpperBase." .. slot0_0.STATE_THROW), 0)[0].StateEnterFixComplete = function (slot0, slot1)
		slot0_1:OnStateEnterFixComplete(slot0, slot1)
	end
end

slot0_0.SetFishRod = function(slot0, slot1)
	slot0.fishRodAnimator = slot1

	pg.ViewUtils.SetLayer(slot0.fishRodAnimator.gameObject.transform, Layer.UIHidden)
end

slot0_0.ClearFishRod = function(slot0)
	slot0.fishRodAnimator = nil
end

slot0_0.OnStateEnterFixComplete = function(slot0, slot1, slot2)
	if not slot0.fishRodAnimator then
		return
	end

	pg.ViewUtils.SetLayer(slot0.fishRodAnimator.gameObject.transform, Layer.Default)
end

slot0_0.Trigger = function(slot0, slot1, slot2, slot3)
	if slot0.state == slot1 then
		return
	end

	slot0.state = slot1
	slot0.isLoopHooked = slot0:IsLoopHookedAction(slot1)

	slot0:TriggerState(slot1, slot2, slot3)
end

slot0_0.IsLoopHookedAction = function(slot0, slot1)
	if slot1 == slot0_0.STATE_HOOKED or slot1 == slot0_0.STATE_HOOKED_2_LOOP or slot1 == slot0_0.STATE_HOOKED_3 or slot1 == slot0_0.STATE_HOOKED_4_LOOP then
		return true
	end

	return false
end

slot0_0.TriggerState = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	if slot0_1:IsLoopHookedAction(slot1_1) and not slot0_1.isLoopHooked then
		return
	end

	slot4 = slot0_1.player

	slot4:PlayAnimation(slot1_1, slot2_1, function ()
		slot0_1:OnStateFinish(slot1_1, slot2_1, slot3_1)
	end)

	if slot0_1.fishRodAnimator then
		slot0_1.fishRodAnimator:CrossFadeInFixedTime(Animator.StringToHash(string.gsub(slot1_1, "fish_sub_state.", "")), slot2_1, 0)
	end
end

slot0_0.OnStateFinish = function(slot0, slot1, slot2, slot3)
	if slot1 == slot0_0.STATE_THROW then
		slot0:TriggerState(slot0_0.STATE_IDLE, slot2, slot3)

		if slot3 then
			slot3()
		end
	elseif slot1 == slot0_0.STATE_IDLE then
		-- Nothing
	elseif slot1 == slot0_0.STATE_HOOKED then
		slot0.isLoopHooked = true

		slot0:TriggerState(slot0_0.STATE_HOOKED_2_LOOP, 0)
	elseif slot1 == slot0_0.STATE_HOOKED_2_LOOP then
		slot0:TriggerState(slot0_0.STATE_HOOKED_2_LOOP, 0)

		if slot3 then
			slot3()
		end
	elseif slot1 == slot0_0.STATE_HOOKED_3 then
		slot0.isLoopHooked = true

		slot0:TriggerState(slot0_0.STATE_HOOKED_4_LOOP, 0)
	elseif slot1 == slot0_0.STATE_HOOKED_4_LOOP then
		slot0:TriggerState(slot0_0.STATE_HOOKED_4_LOOP, 0)
	elseif slot1 == slot0_0.STATE_HOOKED_5 then
		slot0:TriggerState(slot0_0.STATE_SUCCESS, slot2, slot3)

		if slot3 then
			slot3()
		end
	elseif slot1 == slot0_0.STATE_SUCCESS then
		-- Nothing
	elseif slot1 == slot0_0.STATE_CANCEL or slot1 == slot0_0.STATE_FAIL then
		slot0:TriggerState(slot0_0.STATE_MOVEMENT, 0.25)

		if slot3 then
			slot3()
		end
	end
end

slot0_0.Dispose = function(slot0)
	slot0.player._animator:GetBehaviours(Animator.StringToHash("UpperBase." .. slot0_0.STATE_THROW), 0)[0].StateEnterFixComplete = nil
	slot0.fishRodAnimator = nil
end

return slot0_0
