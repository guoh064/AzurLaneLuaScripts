local slot1, slot0_0, slot2_0, slot3_0, slot5_0
slot0_0 = require("Framework.toLua.UnityEngine.Vector3")
slot1 = require("Framework.toLua.UnityEngine.Vector2")
slot2_0 = slot0_0.zero
slot3_0 = class("IslandTakePhotoUnit", import(".IslandSceneUnit"))
slot5_0 = bit.bnot(bit.lshift(1, LayerMask.NameToLayer("IgnoreIslandCharacter")))

slot3_0.OnAttach = function(slot0, slot1)
	local slot2
	slot3_0.super.OnAttach(slot0, slot1)

	slot0._tf = slot0._go.transform
	slot0.characterController = slot0._go:GetComponent(typeof(CharacterController))
	slot0.targetSpeed = 0
	slot0.speed = 0
	slot0.gravitySpeed = 0
	slot0.jumpVector = Vector3.zero
	slot2 = pg.island_set.player_movement_parameters.key_value_varchar
	slot0.degreeSpeed = 720
	slot0.maxSpeed = slot2[1]
	slot0.sprintSpeed = slot2[2]
	slot0.upSpeedDamping = 3
	slot0.downSpeedDamping = 6
	slot0.jumpHeight = slot2[3]
	slot0.targetDir = Vector3.zero
	slot0.velocity = Vector3.zero
	slot0.extraVelocity = Vector3.zero
	slot0.orginTargetDir = slot2_0

	setActive(slot0._go, false)
	slot0:ActiveOrDisactive(false)
end

slot3_0.OnLateUpdate = function(slot0)
end

slot3_0.OnUpdate = function(slot0)
	slot0:RefreshTemp()

	slot1 = Time.deltaTime

	slot0:Rotation(slot1)
	slot0:Move(slot1)
end

slot3_0.RefreshTemp = function(slot0)
	local slot1
	slot0.ignoreStepdown = false
	slot0.gravityAcc = IslandConst.GRAVITYACC

	if slot0.orginTargetDir.x ~= 0 or slot0.orginTargetDir.z ~= 0 then
		slot1 = IslandCameraMgr.instance._mainCamera.transform:TransformVector(slot0.orginTargetDir)
		slot0.targetDir = slot0_0(slot1.x, 0, slot1.z).normalized
		slot0.targetRotation = Quaternion.LookRotation(slot0.targetDir)
	end
end

slot3_0.Rotation = function(slot0, slot1)
	if slot0.targetRotation then
		slot0._tf.rotation = Quaternion.RotateTowards(slot0._tf.rotation, slot0.targetRotation, slot0.degreeSpeed * slot1)
	end
end

slot3_0.SetTargetRotation = function(slot0, slot1)
	slot0.targetRotation = slot1
end

slot3_0.Move = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7
	if Mathf.Approximately(slot0.speed, slot0.targetSpeed) then
		slot0.speed = slot0.targetSpeed
	elseif slot0.speed < slot0.targetSpeed then
		slot0.speed = Mathf.Lerp(slot0.speed, slot0.targetSpeed, slot0.upSpeedDamping * slot1)
	else
		slot0.speed = Mathf.Lerp(slot0.speed, slot0.targetSpeed, slot0.downSpeedDamping * slot1)
	end

	slot0.velocity = slot0.targetDir * slot0.speed
	slot0.gravitySpeed = slot0.gravitySpeed + slot0.gravityAcc * slot1
	slot0.onGroud = true
	slot3 = 0

	if slot0.gravitySpeed >= 0 then
		slot4, slot5 = slot0:CalcGrounded()

		if slot4 then
			slot0.gravitySpeed = 0
			slot3 = slot5
		else
			slot6, slot7 = slot0:CalcNotFalling()

			if slot6 then
				slot0.gravitySpeed = 0
				slot3 = slot7
			else
				slot0.onGroud = false
			end
		end
	else
		slot0.onGroud = false
	end

	slot4 = Vector3(0, IslandConst.GRAVITYDIR.y * slot3, 0)

	if slot0.ignoreStepdown then
		slot4 = slot2_0
	end

	slot0.characterController:Move((slot0.velocity + Vector3(0, IslandConst.GRAVITYDIR.y * slot0.gravitySpeed, 0)) * Time.deltaTime + slot0.jumpVector + slot4 + slot0.extraVelocity * Time.deltaTime)
end

slot3_0.CalcGrounded = function(slot0)
	local slot1, slot2
	slot1, slot2 = Physics.SphereCast(slot0._tf.position + slot0.characterController.center, slot0.characterController.radius, Vector3.down, nil, 2 * slot0.characterController.skinWidth + 0.5 * slot0.characterController.height - slot0.characterController.radius, slot5_0)

	if slot1 then
		return true, slot0._tf.position.y + slot0.characterController.skinWidth - slot2.point.y
	end

	return false
end

slot3_0.CalcNotFalling = function(slot0)
	local slot1, slot2
	slot1, slot2 = Physics.SphereCast(slot0._tf.position + slot0.characterController.center, slot0.characterController.radius, Vector3.down, nil, 0.3 + 2 * slot0.characterController.skinWidth + 0.5 * slot0.characterController.height - slot0.characterController.radius, slot5_0)

	if slot1 then
		return true, slot0._tf.position.y + slot0.characterController.skinWidth - slot2.point.y
	end

	return false
end

slot3_0.OnPlayerPlayerSprint = function(slot0)
	if slot0.targetSpeed ~= 0 then
		slot0.isSprint = true
		slot0.lastTargetSpeed = slot0.targetSpeed
		slot0.targetSpeed = slot0.sprintSpeed
		slot0.speed = slot0.targetSpeed
	end
end

slot3_0.OnStopPlayerSprint = function(slot0)
	if slot0.isSprint and slot0.targetSpeed ~= 0 then
		slot0.targetSpeed = slot0.lastTargetSpeed
		slot0.speed = slot0.lastTargetSpeed
		slot0.isSprint = false
	end
end

slot3_0.MoveHandle = function(slot0, slot1, slot2)
	slot0.orginTargetDir = slot1
	slot0.lastTargetSpeed = slot2 * slot0.maxSpeed
	slot0.targetSpeed = slot0.isSprint and slot0.sprintSpeed or slot0.lastTargetSpeed
end

slot3_0.StopMoveHandle = function(slot0)
	slot0.targetSpeed = 0
	slot0.speed = 0
	slot0.orginTargetDir = slot2_0
	slot0.isSprint = false
end

return slot3_0
