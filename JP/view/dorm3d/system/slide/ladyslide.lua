slot0 = class("LadySlide")

slot0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0.id = slot1
	slot0.ladyEnv = slot2
	slot0._tf = slot2.lady
	slot0.animator = slot0._tf:GetComponent(typeof(Animator))
	slot0.commandConfig = slot3
	slot0.defaultPoint = slot4
	slot0.ladderTime = pg.dorm3d_minigame_slide[slot1].ladder_time
	slot0.moveSpeed = pg.dorm3d_minigame_slide[slot1].move_speed
	slot0.onPlayVFX = slot5
end

slot0.Reset = function(slot0)
	slot0._tf.localPosition = slot0.defaultPoint.position
	slot0._tf.localRotation = slot0.defaultPoint.rotation

	slot0.ladyEnv:PlaySingleAction(SlideConst.IDLE_ANIM)
end

slot0.StartMove = function(slot0)
	slot0:Cancel()

	slot0.curIndex = 1
	slot0.curState = nil
	slot0.inProgress = true

	slot0.ladyEnv:SetCollisible(false)
	slot0.ladyEnv:EnableCharacterTransparency(true)
	slot0.ladyEnv:BlockCanWatch(true)
end

slot0.EndMove = function(slot0)
	slot0.curIndex = nil
	slot0.curState = nil
	slot0.inProgress = false

	slot0.ladyEnv:SetCollisible(true)
	slot0.ladyEnv:EnableCharacterTransparency(false)
	slot0.ladyEnv:BlockCanWatch(false)
	slot0:Reset()
end

slot0.OnUpdate = function(slot0)
	local slot1
	if not slot0.inProgress or slot0.curIndex > #slot0.commandConfig then
		return
	end

	slot1 = slot0.commandConfig[slot0.curIndex]

	if not slot0.curState then
		slot0:EnterState(slot1.type, slot1)
	elseif slot0:Check(slot1) then
		slot0.curIndex = slot0.curIndex + 1

		if slot0.curIndex > #slot0.commandConfig then
			slot0:ExitState(slot0.curState)
			slot0:EndMove()

			return
		end

		slot1 = slot0.commandConfig[slot0.curIndex]

		if slot1.type ~= slot0.curState then
			slot0:ExitState(slot0.curState)
		end

		slot0:EnterState(slot1.type, slot1)
	end

	slot0:UpdateState(slot1)
end

slot0.Check = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = function(slot0, slot1)
		slot2 = slot0.position - slot1.position
		slot2.y = 0

		return slot2.magnitude <= 0.1
	end

	return switch(slot0_1.curState, {
		[SlideConst.COMMAND_TYPE.WALK] = function ()
			return slot2_1(slot1_1.target, slot0_1._tf)
		end,
		[SlideConst.COMMAND_TYPE.LADDER] = function ()
			return slot2_1(slot1_1.target, slot0_1._tf)
		end,
		[SlideConst.COMMAND_TYPE.SLIDE] = function ()
			return slot0_1._tf.position.y <= slot1_1.target.position.y
		end,
		[SlideConst.COMMAND_TYPE.TELEPORT] = function ()
			return true
		end,
		[SlideConst.COMMAND_TYPE.ANIM] = function ()
			if slot0_1.animator:IsInTransition(slot0_1.ladyEnv.ladyAnimBaseLayerIndex) then
				return false
			end

			return slot0_1.animator:GetCurrentAnimatorStateInfo(slot0_1.ladyEnv.ladyAnimBaseLayerIndex).normalizedTime >= 1
		end,
		[SlideConst.COMMAND_TYPE.ANIM_MOVE_ROTATE] = function ()
			return slot1_1.time <= slot0_1.walkWithRotateTime
		end
	})
end

slot0.UpdateState = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1.target

	switch(slot0_1.curState, {
		[SlideConst.COMMAND_TYPE.WALK] = function ()
			slot0_1.ladyEnv:MoveToTarget(slot2_1.position, slot0_1.moveSpeed)
		end,
		[SlideConst.COMMAND_TYPE.LADDER] = function ()
			local slot0
			slot0_1.ladderMoveTime = slot0_1.ladderMoveTime + Time.deltaTime
			slot0 = math.min(slot0_1.ladderMoveTime / slot0_1.ladderTime, 1)
			slot0_1._tf.localPosition = slot0_1.ladderStartPos + slot0_1.ladderForward * SlideConst.LADDER_DISPLACEMENT.z * slot0 + Vector3.up * SlideConst.LADDER_DISPLACEMENT.y * slot0

			if slot0 >= 1 then
				slot0_1.ladderMoveTime = 0
				slot0_1.ladderStartPos = slot0_1._tf.localPosition
			end
		end,
		[SlideConst.COMMAND_TYPE.SLIDE] = function ()
			slot0_1.slideMoveTime = slot0_1.slideMoveTime + Time.deltaTime

			slot0_1.ladyEnv.characterController:Move(slot0_1.slideTotalDelta.normalized * slot0_1.slideMoveTime * SlideConst.SLIDE_GRAVITY * Time.deltaTime)
		end,
		[SlideConst.COMMAND_TYPE.TELEPORT] = function ()
			slot0_1._tf.localPosition = slot2_1.position
			slot0_1._tf.localRotation = slot2_1.rotation
		end,
		[SlideConst.COMMAND_TYPE.ANIM] = function ()
		end,
		[SlideConst.COMMAND_TYPE.ANIM_MOVE_ROTATE] = function ()
			local slot0
			slot0_1.walkWithRotateTime = slot0_1.walkWithRotateTime + Time.deltaTime
			slot0 = math.min(slot0_1.walkWithRotateTime / slot1_1.time, 1)
			slot0_1._tf.localRotation = Quaternion.Slerp(slot0_1.cacheRotation, slot1_1.target.rotation, slot0)
			slot0_1._tf.localPosition = Vector3.Lerp(slot0_1.cachePosition, slot1_1.target.position, slot0)
		end
	})
end

slot0.EnterState = function(slot0_1, slot1, slot2_1)
	local slot3
	if slot2_1:HasEffect() then
		local slot4_1
		slot3, slot4_1 = slot2_1:GetEffect()
		slot0_1.vfxLTId = LeanTween.delayedCall(slot3, System.Action(function ()
			slot0_1.onPlayVFX(slot4_1)
		end)).uniqueId
	end

	if slot2_1:HasWet() then
		local slot4_1_1
		slot3, slot4_1_1 = slot2_1:GetWet()
		slot0_1.wetLTId = LeanTween.delayedCall(slot3, System.Action(function ()
			slot0_1:ShowWetness(slot4_1_1)
		end)).uniqueId
	end

	switch(slot1, {
		[SlideConst.COMMAND_TYPE.WALK] = function ()
			slot0_1.ladyEnv:PlaySingleAction(SlideConst.WALK_ANIM, nil, slot2_1:GetFadeInTime())

			slot0_1.ladyEnv.characterController.enabled = true
		end,
		[SlideConst.COMMAND_TYPE.LADDER] = function ()
			local slot1
			slot0_1.ladyEnv:PlaySingleAction(SlideConst.LADDER_ANIM, nil, slot2_1:GetFadeInTime())

			slot1 = slot2_1.target.position - slot0_1._tf.position
			slot1.y = 0

			if slot1.sqrMagnitude > 0 then
				slot0_1._tf.rotation = Quaternion.LookRotation(slot1.normalized, Vector3.up)
			end

			slot0_1.ladderMoveTime = 0
			slot0_1.ladderStartPos = slot0_1._tf.localPosition
			slot0_1.ladderForward = slot0_1._tf.forward
		end,
		[SlideConst.COMMAND_TYPE.SLIDE] = function ()
			local slot1
			slot0_1.ladyEnv.characterController.enabled = true

			slot0_1.ladyEnv:PlaySingleAction(SlideConst.SLIDE_ANIM, nil, slot2_1:GetFadeInTime())

			slot1 = slot2_1.target.position - slot0_1._tf.position

			if slot1.sqrMagnitude > 0 then
				slot0_1._tf.rotation = Quaternion.LookRotation(slot1.normalized, Vector3.up)
			end

			slot0_1.slideMoveTime = 0
			slot0_1.slideTotalDelta = slot2_1.target.position - slot0_1._tf.localPosition
		end,
		[SlideConst.COMMAND_TYPE.TELEPORT] = function ()
		end,
		[SlideConst.COMMAND_TYPE.ANIM] = function ()
			slot0_1.ladyEnv:PlaySingleAction(slot2_1.anim, nil, slot2_1:GetFadeInTime())
		end,
		[SlideConst.COMMAND_TYPE.ANIM_MOVE_ROTATE] = function ()
			slot0_1.ladyEnv:PlaySingleAction(slot2_1.anim, nil, slot2_1:GetFadeInTime())

			slot0_1.cacheRotation = slot0_1._tf.localRotation
			slot0_1.cachePosition = slot0_1._tf.localPosition
			slot0_1.walkWithRotateTime = 0
		end
	})

	slot0_1.curState = slot1
end

slot0.ExitState = function(slot0_1, slot1)
	switch(slot0_1.curState, {
		[SlideConst.COMMAND_TYPE.WALK] = function ()
			slot0_1.ladyEnv.characterController.enabled = false
		end,
		[SlideConst.COMMAND_TYPE.LADDER] = function ()
			slot0_1.ladderMoveTime = nil
			slot0_1.ladderStartPos = nil
			slot0_1.ladderForward = nil
		end,
		[SlideConst.COMMAND_TYPE.SLIDE] = function ()
			local slot0
			slot0_1.ladyEnv.characterController.enabled = false
			slot0 = slot0_1._tf.rotation.eulerAngles
			slot0_1._tf.rotation = Quaternion.Euler(0, slot0.y, slot0.z)
			slot0_1.slideMoveTime = nil
			slot0_1.slideTotalDelta = nil
		end,
		[SlideConst.COMMAND_TYPE.TELEPORT] = function ()
		end,
		[SlideConst.COMMAND_TYPE.ANIM] = function ()
		end,
		[SlideConst.COMMAND_TYPE.ANIM_MOVE_ROTATE] = function ()
		end
	})

	slot0_1.curState = nil
end

slot0.ShowWetness = function(slot0_1, slot1_1)
	local slot2_1
	if slot0_1.wetTimer then
		slot0_1.wetTimer:Stop()
	end

	slot2_1 = 0
	slot0_1.wetTimer = Timer.New(function ()
		local slot0
		if SlideConst.WET_FADE_IN_TIME <= slot2_1 then
			slot0_1.wetTimer:Stop()

			slot0_1.wetTimer = nil

			return
		end

		slot2_1 = slot2_1 + 0.016666666666666666
		slot0 = slot2_1 / SlideConst.WET_FADE_IN_TIME

		if not slot1_1 then
			slot0 = 1 - slot0
		end

		GraphicsInterface.Instance:SetWetness(go(slot0_1._tf), math.max(math.min(slot0, 1), 0))
	end, 0.016666666666666666, -1)

	slot0_1.wetTimer:Start()
end

slot0.Cancel = function(slot0)
	if slot0.vfxLTId then
		LeanTween.cancel(slot0.vfxLTId)

		slot0.vfxLTId = nil
	end

	if slot0.wetLTId then
		LeanTween.cancel(slot0.wetLTId)

		slot0.wetLTId = nil
	end

	if slot0.wetTimer then
		slot0.wetTimer:Stop()

		slot0.wetTimer = nil
	end

	GraphicsInterface.Instance:SetWetness(go(slot0._tf), 0)
end

slot0.Dispose = function(slot0)
	slot0:Cancel()
	slot0.ladyEnv:SetCollisible(true)
	slot0.ladyEnv:EnableCharacterTransparency(false)
	slot0.ladyEnv:BlockCanWatch(false)
end

return slot0
