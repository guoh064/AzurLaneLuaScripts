local slot0_0, slot1_0, slot2_0, slot4_0, slot5_0
slot0_0 = require("Framework.toLua.UnityEngine.Vector3")
slot1_0 = require("Framework.toLua.UnityEngine.Quaternion")
slot2_0 = class("IslandDelegationFishUnit", import(".IslandSceneUnit"))
slot4_0 = bit.bnot(bit.lshift(1, LayerMask.NameToLayer("IgnoreIslandCharacter")))
slot5_0 = {
	changeTargetInterval = 4,
	noiseAmplitude = 0.8,
	noiseScale = 0.5,
	avoidBoost = 1.5,
	avoidTurnAngle = 45,
	baseSpeed = 2,
	speedChangeRate = 0.5,
	turnDetectionThreshold = 0.4,
	turnSpeed = 2,
	maxSpeedFactor = 2,
	turnSlowdownFactor = 0.6,
	avoidBoostDuration = 1,
	minSpeedFactor = 0.5,
	avoidDistance = 2
}

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot2_0.super.Ctor(slot0, slot1, slot2)

	slot0.speed = slot2.speed or slot5_0.baseSpeed
end

slot2_0.OnAttach = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.baseSpeed = slot0.speed or slot5_0.baseSpeed
	slot0.turnSpeed = slot0.turnSpeed or slot5_0.turnSpeed
	slot0.avoidDistance = slot0.avoidDistance or slot5_0.avoidDistance
	slot0.avoidTurnAngle = slot0.avoidTurnAngle or slot5_0.avoidTurnAngle
	slot0.obstacleMask = slot0.obstacleMask or slot5_0.obstacleMask
	slot0.avoidBoost = slot0.avoidBoost or slot5_0.avoidBoost
	slot0.avoidBoostDuration = slot0.avoidBoostDuration or slot5_0.avoidBoostDuration
	slot0.minSpeed = slot0.baseSpeed * slot5_0.minSpeedFactor
	slot0.maxSpeed = slot0.baseSpeed or slot5_0.maxSpeedFactor
	slot0.speedChangeRate = slot0.speedChangeRate or slot5_0.speedChangeRate
	slot0.noiseScale = slot0.noiseScale or slot5_0.noiseScale
	slot0.noiseAmplitude = slot0.noiseAmplitude or slot5_0.noiseAmplitude
	slot0.turnSlowdownFactor = slot0.turnSlowdownFactor or slot5_0.turnSlowdownFactor
	slot0.turnDetectionThreshold = slot0.turnDetectionThreshold or slot5_0.turnDetectionThreshold
	slot0.changeTargetInterval = slot5_0.changeTargetInterval
	slot0.targetPos = slot0_0.zero
	slot0.timer = 0
	slot0.currentSpeed = slot0.baseSpeed
	slot0.noiseSeed = math.random() * 100
	slot0.avoidBoostTimer = 0
	slot0.lastRotation = slot0._tf.rotation or slot1_0.identity
	slot0.animator = slot0._tf:GetChild(0):GetComponent(typeof(Animator))
end

slot2_0.SetFishPonds = function(slot0, slot1)
	slot0.pond = slot0.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot1)._go.transform:GetComponent(typeof(FishPond)):GetBounds()
end

slot2_0.GetRandomPoint = function(slot0)
	local slot1, slot2
	slot1 = slot0.pond:GetMin()
	slot2 = slot0.pond:GetMax()

	return slot0_0.New(math.random() * (slot2.x - slot1.x) + slot1.x, math.random() * (slot2.y - slot1.y) + slot1.y, math.random() * (slot2.z - slot1.z) + slot1.z)
end

slot2_0.StartFishing = function(slot0)
	slot0.startFishing = true
	slot0._tf.position = slot0:GetRandomPoint()

	slot0.animator:Play("walk")
end

slot2_0.OnUpdate = function(slot0)
	if not slot0.startFishing then
		return
	end

	slot0.timer = slot0.timer + Time.deltaTime

	if slot0.changeTargetInterval < slot0.timer then
		slot0:SetNewTarget()
	end

	slot0:UpdateSpeed()
	slot0:Move()
	slot0:KeepInsideBounds()
end

slot2_0.Move = function(slot0)
	local slot2, slot5
	slot2 = slot0.targetPos - slot0._tf.position

	if slot2.sqrMagnitude < 0.01 then
		return
	end

	slot2 = slot2.normalized

	if slot2 ~= slot0_0.zero then
		slot0._tf.rotation = slot1_0.Slerp(slot0._tf.rotation, slot1_0.LookRotation(slot2), slot0.turnSpeed * Time.deltaTime)
	end

	slot0.lastRotation = slot0._tf.rotation
	slot5 = 1

	if slot0.turnDetectionThreshold < slot1_0.Angle(slot0._tf.rotation, slot0.lastRotation) * Mathf.Deg2Rad then
		slot5 = slot5 * slot0.turnSlowdownFactor
	end

	if slot0.avoidBoostTimer > 0 then
		slot0.avoidBoostTimer = slot0.avoidBoostTimer - Time.deltaTime
		slot5 = slot5 * slot0.avoidBoost
	end

	slot0._tf.position = slot0._tf.position + slot0._tf.forward * slot0.currentSpeed * slot5 * Time.deltaTime
end

slot2_0.UpdateSpeed = function(slot0)
	slot0.currentSpeed = Mathf.Lerp(slot0.currentSpeed, Mathf.Lerp(slot0.minSpeed, slot0.maxSpeed, Mathf.PerlinNoise(slot0.noiseSeed, Time.time * slot0.noiseScale) * slot0.noiseAmplitude), Time.deltaTime * slot0.speedChangeRate)
end

slot2_0.SetNewTarget = function(slot0)
	local slot1
	slot0.timer = 0
	slot1 = slot0.pond
	slot0.targetPos = slot0_0.New(Mathf.Lerp(slot1.min.x, slot1.max.x, math.random()), Mathf.Lerp(slot1.min.y, slot1.max.y, math.random()), Mathf.Lerp(slot1.min.z, slot1.max.z, math.random()))
	slot0.changeTargetInterval = (slot0.targetPos - slot0._tf.position).magnitude / slot0.speed
end

slot2_0.AvoidCollision = function(slot0)
	local slot5, slot6
	slot5, slot6 = Physics.SphereCast(slot0._tf.position, 0.5, slot0._tf.forward, nil, slot0.avoidDistance or slot5_0.avoidDistance, slot4_0)

	if slot5 and slot6 and slot6.collider then
		slot0._tf.rotation = slot1_0.Slerp(slot0._tf.rotation, slot1_0.LookRotation(slot1_0.Euler(0, (math.random() - 0.5) * 2 * slot0.avoidTurnAngle, 0) * slot0._tf.forward), slot0.turnSpeed * Time.deltaTime)

		slot0:SetNewTarget()

		slot0.avoidBoostTimer = slot0.avoidBoostDuration
	end
end

slot2_0.KeepInsideBounds = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.pond
	slot2 = slot0._tf.position
	slot3 = false

	if not ((not slot1.Contains or slot1:Contains(slot2)) and slot1.min.x <= slot2.x and slot2.x <= slot1.max.x and slot1.min.y <= slot2.y and slot2.y <= slot1.max.y and slot1.min.z <= slot2.z and slot2.z <= slot1.max.z) then
		slot4 = (slot0.pond.center - slot2).normalized

		if slot4 ~= slot0_0.zero then
			slot0._tf.rotation = slot1_0.Slerp(slot0._tf.rotation, slot1_0.LookRotation(slot4), slot0.turnSpeed * Time.deltaTime)
		end

		if slot1.ClosestPoint then
			slot0._tf.position = slot0_0.Lerp(slot2, slot1:ClosestPoint(slot2), 0.5)
		else
			slot0._tf.position = slot0_0.Lerp(slot2, slot0.pond.center, 0.5)
		end

		slot0:SetNewTarget()
	end
end

return slot2_0
