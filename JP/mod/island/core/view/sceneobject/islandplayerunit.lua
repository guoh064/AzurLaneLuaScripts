local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot9_0, slot10_0, slot11_0
slot0_0 = require("Framework.toLua.UnityEngine.Vector3")
slot1_0 = require("Framework.toLua.UnityEngine.Vector2")
slot2_0 = slot0_0.zero
slot3_0 = class("IslandPlayerUnit", import(".IslandNavigableUnit"))
slot4_0 = 5
slot5_0 = 150
slot6_0 = slot1_0(1.8, 1.8)
slot7_0 = slot1_0(0, 2)
slot9_0 = bit.bnot(bit.lshift(1, LayerMask.NameToLayer("IgnoreIslandCharacter")))
slot10_0 = {
	LoadToolHandle = 2,
	JumpHandle = 1,
	NoMoveAndWork = 3,
	AttackHandle = 4
}

slot3_0.OnAttach = function(slot0_1, slot1)
	local slot2, slot3
	slot3_0.super.OnAttach(slot0_1, slot1)

	slot0_1.mapId = getProxy(IslandProxy):GetIsland():GetMapId()
	slot0_1._tf = slot0_1._go.transform
	slot0_1.animator = slot0_1._tf:GetChild(0):GetComponent(typeof(Animator))
	slot0_1.characterController = slot0_1._go:GetComponent(typeof(CharacterController))
	slot0_1.characterHandleController = slot0_1._go:GetComponent(typeof(CharacterHandleController))
	slot2 = pg.island_set.detection_parameters.key_value_varchar
	slot4_0 = slot2[2]
	slot5_0 = slot2[1]
	slot7_0 = slot1_0(0, slot2[3])

	slot0_1.characterHandleController:SetDrawParameter(slot4_0, slot5_0, slot2[3])
	slot0_1.characterHandleController:AddStateEnterFunc(function (slot0, slot1)
		slot0_1:StateEnterHandle(slot0, slot1)
	end)
	slot0_1.characterHandleController:AddStateExitFunc(function (slot0, slot1)
		slot0_1:StateExitHandle(slot0, slot1)
	end)
	slot0_1.characterHandleController:AddStateEnterFixCompleteFunc(function (slot0, slot1)
		slot0_1:StateEnterFixHandle(slot0, slot1)
	end)
	slot0_1.characterHandleController:AddStateExitFixCompleteFunc(function (slot0, slot1)
		slot0_1:StateExitFixHandle(slot0, slot1)
	end)

	slot0_1.targetSpeed = 0
	slot0_1.speed = 0
	slot0_1.gravitySpeed = 0
	slot0_1.jumpVector = Vector3.zero
	slot3 = pg.island_set.player_movement_parameters.key_value_varchar
	slot0_1.degreeSpeed = 720
	slot0_1.maxSpeed = slot3[1]
	slot0_1.sprintSpeed = slot3[2]
	slot0_1.upSpeedDamping = 3
	slot0_1.downSpeedDamping = 6
	slot0_1.jumpHeight = slot3[3]
	slot0_1.targetDir = Vector3.zero
	slot0_1.velocity = Vector3.zero
	slot0_1.extraVelocity = Vector3.zero
	slot0_1.isSitting = false
	slot0_1.prevStandPosition = nil
	slot0_1.checkInSet = {}
	slot0_1.lastCrossCount = 0
	slot0_1.orginTargetDir = slot2_0

	slot0_1:InitDress()
	slot0_1:InitFarmCheckWorldObject()

	slot0_1.objTfList = {}
	slot0_1.toolIdMap = {}
	slot0_1.islandid = slot0_1:GetView():GetIsland().id
	slot0_1.isSelfIsland = getProxy(PlayerProxy):getRawData().id == slot0_1.islandid
end

slot3_0.InitJump = function(slot0, slot1)
	slot0.jumpCurve = slot1
	slot0.jumpCruveAllTime = slot0.jumpCurve.keys[slot0.jumpCurve.length - 1].time
end

slot3_0.OnLateUpdate = function(slot0)
end

slot3_0.OnUpdate = function(slot0)
	slot0:RefreshTemp()

	slot1 = Time.deltaTime

	slot0:PositionTween(slot1)
	slot0:Rotation(slot1)
	slot0:Move(slot1)
	slot0:Detectionobject()
end

slot3_0.RefreshTemp = function(slot0)
	local slot1
	slot0.ignoreStepdown = false
	slot0.gravityAcc = IslandConst.GRAVITYACC

	if slot0.orginTargetDir.x ~= 0 or slot0.orginTargetDir.z ~= 0 then
		slot1 = IslandCameraMgr.instance._mainCamera.transform:TransformVector(slot0.orginTargetDir)
		slot0.targetDir = slot0_0(slot1.x, 0, slot1.z).normalized

		if slot0.targetDir ~= Vector3.zero then
			slot0.targetRotation = Quaternion.LookRotation(slot0.targetDir)
		end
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

	slot0.animator:SetFloat(IslandConst.SPEED_FLAG_HASH, slot0.speed)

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

	slot0.animator:SetBool(IslandConst.GROUD_FLAG, slot0.onGroud)

	slot4 = Vector3(0, IslandConst.GRAVITYDIR.y * slot3, 0)

	if slot0.ignoreStepdown then
		slot4 = slot2_0
	end

	slot0.characterController:Move((slot0.velocity + Vector3(0, IslandConst.GRAVITYDIR.y * slot0.gravitySpeed, 0)) * Time.deltaTime + slot0.jumpVector + slot4 + slot0.extraVelocity * Time.deltaTime)
end

slot3_0.PositionTween = function(slot0, slot1)
	local slot2, slot5
	if slot0._positionTweenCom ~= nil then
		slot0._positionTweenCom.elapse = slot0._positionTweenCom.elapse + slot1
		slot2 = slot0.jumpCurve:Evaluate(slot0._positionTweenCom.elapse)
		slot0._positionTweenCom.oldPosition = slot2
		slot5 = UnityEngine.Matrix4x4.TRS(slot0._tf.position, slot0._tf.rotation, Vector3.one):MultiplyVector(slot0_0.New(0, slot2 - slot0._positionTweenCom.oldPosition, 0))
		slot0.gravityAcc = 0
		slot0.ignoreStepdown = true

		if slot0._positionTweenCom.elapse >= slot0._positionTweenCom.duration - 0.001 then
			slot0._positionTweenCom = nil
			slot0.gravitySpeed = Vector3.Dot(Vector3(0, -1, 0), slot5) / slot1
			slot0.jumpVector = slot2_0
		else
			slot0.jumpVector = slot5
			slot0.gravitySpeed = 0
		end
	end
end

slot3_0.CalcGrounded = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = Physics.SphereCast(slot0._tf.position + slot0.characterController.center, slot0.characterController.radius, Vector3.down, nil, 2 * slot0.characterController.skinWidth + 0.5 * slot0.characterController.height - slot0.characterController.radius, slot9_0)

	if slot1 then
		slot3 = slot0._tf.position.y + slot0.characterController.skinWidth - slot2.point.y

		if slot2.collider.isTrigger then
			return true, 0
		end

		return true, slot3
	end

	return false
end

slot3_0.CalcNotFalling = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = Physics.SphereCast(slot0._tf.position + slot0.characterController.center, slot0.characterController.radius, Vector3.down, nil, 0.3 + 2 * slot0.characterController.skinWidth + 0.5 * slot0.characterController.height - slot0.characterController.radius, slot9_0)

	if slot1 then
		slot3 = slot0._tf.position.y + slot0.characterController.skinWidth - slot2.point.y

		if slot2.collider.isTrigger then
			return false
		end

		return true, slot3
	end

	return false
end

slot3_0.StandOnWorldObject = function(slot0)
	local slot1, slot2
	slot1, slot2 = Physics.SphereCast(slot0._tf.position + slot0.characterController.center, slot0.characterController.radius * 1.2, Vector3.down, nil, 0.3 + 2 * slot0.characterController.skinWidth + 0.5 * slot0.characterController.height - slot0.characterController.radius, slot9_0)

	if slot1 then
		if slot2.collider.isTrigger then
			return false
		end

		if slot2.collider.gameObject:GetComponent(typeof(WorldObjectItem)) then
			return true
		end
	end

	return false
end

slot3_0.Sit = function(slot0, slot1, slot2)
	slot0.characterController.enabled = false
	slot0.prevStandPosition = slot0._tf.position
	slot0._tf.position = slot1
	slot3 = slot0._tf:Find("all/foot_l_d_mount")
	slot0._tf.rotation = Quaternion.LookRotation(slot2, Vector3.New(0, 1, 0))

	slot0.animator:SetBool(IslandConst.SIT_HASH, true)

	slot0.isSitting = true
end

slot3_0.MoveHandle = function(slot0, slot1, slot2)
	if slot0.cantMove then
		return
	end

	if slot0.isSitting and slot0.prevStandPosition then
		slot0.characterController.enabled = true
		slot0._tf.position = slot0.prevStandPosition

		slot0.animator:SetBool(IslandConst.SIT_HASH, false)

		slot0.isSitting = false

		return
	end

	if slot0.animator then
		slot0.animator:SetFloat(IslandConst.INPUT_MAGNITUDE, slot2)
	end

	slot0.orginTargetDir = slot1
	slot0.lastTargetSpeed = slot2 * slot0.maxSpeed
	slot0.targetSpeed = slot0.isSprint and slot0.sprintSpeed or slot0.lastTargetSpeed
end

slot3_0.StopMoveHandle = function(slot0)
	slot0.targetSpeed = 0
	slot0.speed = 0

	slot0.animator:SetFloat(IslandConst.SPEED_FLAG_HASH, 0)
	slot0.animator:SetFloat(IslandConst.INPUT_MAGNITUDE, 0)

	slot0.orginTargetDir = slot2_0
	slot0.isSprint = false
end

slot3_0.StopMoveHandleByInput = function(slot0)
	slot0.targetSpeed = 0

	slot0.animator:SetFloat(IslandConst.SPEED_FLAG_HASH, 0)
	slot0.animator:SetFloat(IslandConst.INPUT_MAGNITUDE, 0)

	slot0.orginTargetDir = slot2_0
	slot0.isSprint = false
end

slot3_0.JumpHandle = function(slot0)
	if slot0.cantMove then
		return
	end

	if slot0:CheckCanJump() then
		slot0.animator:SetTrigger(IslandConst.JUMP_FLAG)
	end
end

slot3_0.WorkHandle = function(slot0, slot1, slot2)
	local slot4
	if slot0.cantMove then
		return
	end

	if slot2 then
		slot0.unitData = slot2
		slot4 = slot2.position - slot0:GetCurrentPosition()
		slot0.targetRotation = Quaternion.LookRotation(slot0_0(slot4.x, 0, slot4.z).normalized)
	end

	slot0.animator:SetTrigger(slot1)
end

slot3_0.DeviceStateHandle = function(slot0, slot1)
	if not slot0.animator then
		return
	end

	if slot0.view:GetController():IsPlayerInTimeline() then
		return
	end

	if slot1 then
		slot0.animator:SetTrigger(IslandConst.DEVICE_SHOW_FLAG)
		slot0.animator:ResetTrigger(IslandConst.UN_DEVICE_SHOW_FLAG)
	else
		slot0.animator:SetTrigger(IslandConst.UN_DEVICE_SHOW_FLAG)
	end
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

slot3_0.LoadInteractiveTool = function(slot0, slot1)
	local slot2
	if slot1 == 0 then
		slot0.toolId = slot0.unitData:GetToolId()
	else
		slot0.toolId = slot1
	end

	slot0.currentToolId = IslandAnimationAttachmentHelper.ResolveId(slot0.animator, slot0.toolId)
	slot0.toolIdMap[slot1] = slot0.currentToolId
	slot0.toolIdMap[slot0.toolId] = slot0.currentToolId
	slot2 = slot0.objTfList[slot0.currentToolId]

	if slot2 then
		setActive(slot2, true)
		setParent(slot2, slot0._tf)
		pg.ViewUtils.SetLayer(slot2, Layer.UIHidden)

		return
	end

	slot3 = pg.island_animation_attachments[slot0.currentToolId]
	slot0.objTfList[slot0.currentToolId] = Object.Instantiate(LoadAny(slot3.model, nil)).transform
	GetOrAddComponent(slot0.objTfList[slot0.currentToolId], typeof(Animator)).runtimeAnimatorController = LoadAny(slot3.animator, nil, typeof(RuntimeAnimatorController))

	setParent(slot0.objTfList[slot0.currentToolId], slot0._tf)
	pg.ViewUtils.SetLayer(slot0.objTfList[slot0.currentToolId], Layer.UIHidden)
end

slot3_0.UnLoadInteractiveTool = function(slot0, slot1)
	local slot2
	slot2 = slot0.toolIdMap[slot1]
	slot2 = slot2 or slot0.currentToolId or IslandAnimationAttachmentHelper.ResolveId(slot0.animator, slot1)

	if slot0.objTfList[slot2] then
		setActive(slot0.objTfList[slot2], false)
	end
end

slot3_0.NoMoveHandle = function(slot0_1, slot1)
	slot0_1.cantMove = true

	if slot0_1.delayMoveTimer then
		slot0_1.delayMoveTimer:Stop()

		slot0_1.delayMoveTimer = nil
	end

	slot0_1.delayMoveTimer = Timer.New(function ()
		slot0_1.cantMove = false
	end, slot1, 1)

	slot0_1.delayMoveTimer:Start()
end

slot3_0.AttackHandle = function(slot0_1, slot1)
	if slot0_1.delayAttackTimer then
		slot0_1.delayAttackTimer:Stop()

		slot0_1.delayAttackTimer = nil
	end

	slot0_1.delayAttackTimer = Timer.New(function ()
		if slot0_1.unitData then
			slot0_1:NotifiyCore(ISLAND_EVT.Take_Plant_Attact, {
				type = slot0_1.unitData.unitType,
				id = slot0_1.unitData.id
			})
		end
	end, slot1, 1)

	slot0_1.delayAttackTimer:Start()
end

slot3_0.StateEnterHandle = function(slot0, slot1, slot2)
	if slot1 == slot10_0.JumpHandle then
		slot0:OnEnterJumpState()
	elseif slot1 == slot10_0.LoadToolHandle then
		slot0:LoadInteractiveTool(slot2)
	elseif slot1 == slot10_0.NoMoveAndWork then
		slot0:NoMoveHandle(slot2)
	elseif slot1 == slot10_0.AttackHandle then
		slot0:AttackHandle(slot2)
	end
end

slot3_0.StateEnterFixHandle = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.toolIdMap[slot2]
	slot3 = slot3 or slot0.currentToolId

	if slot1 == slot10_0.LoadToolHandle and slot3 and slot0.objTfList[slot3] then
		pg.ViewUtils.SetLayer(slot0.objTfList[slot3], Layer.Default)
	end
end

slot3_0.StateExitFixHandle = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.toolIdMap[slot2]
	slot3 = slot3 or slot0.currentToolId

	if slot1 == slot10_0.LoadToolHandle and slot3 and slot0.objTfList[slot3] then
		pg.ViewUtils.SetLayer(slot0.objTfList[slot3], Layer.UIHidden)
	end
end

slot3_0.StateExitHandle = function(slot0, slot1, slot2)
	if slot1 == slot10_0.LoadToolHandle then
		slot0:UnLoadInteractiveTool(slot2)
	end
end

slot3_0.OnEnterJumpState = function(slot0)
	slot0._positionTweenCom = {
		elapse = 0,
		oldPosition = 0,
		duration = slot0.jumpCruveAllTime
	}
end

slot11_0 = slot1_0(0, 0)

slot3_0.InitFarmCheckWorldObject = function(slot0)
	if not slot0:IsSpecialMap() then
		return
	end

	slot0.detectionList = {}
	slot1 = ipairs
	slot2 = pg.island_production_place.get_id_list_by_map_id[slot0.mapId] or {}

	for slot4, slot5 in slot1(slot2) do
		slot6 = ipairs
		slot7 = pg.island_production_farm.get_id_list_by_place_id[slot5] or {}

		for slot9, slot10 in slot6(slot7) do
			slot12 = pg.island_world_objects[pg.island_production_farm[slot10].objId]

			table.insert(slot0.detectionList, {
				id = slot12.id,
				position = slot12.param.position
			})
		end
	end
end

slot3_0.IsSpecialMap = function(slot0)
	return slot0.mapId == 1001 or slot0.mapId == 1005
end

slot3_0.IsSelf = function(slot0)
end

slot3_0.Detectionobject = function(slot0_1)
	local slot1, slot2, slot10, slot11, slot12, slot13, slot14, slot17, slot18, slot19, slot26, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1
	if not slot0_1:IsSpecialMap() or not slot0_1.isSelfIsland then
		return
	end

	slot1 = {}

	slot2 = function(slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6, slot9, slot10
		slot1 = slot0.position[1]
		slot2 = slot0.position[3]
		slot3 = slot6_0.x / 2
		slot4 = slot0_1._tf.position.x
		slot5 = slot0_1._tf.position.z
		slot6 = slot4_0
		slot9 = math.max(slot1 - slot3, math.min(slot4, slot1 + slot3)) - slot4
		slot10 = math.max(slot2 - slot3, math.min(slot5, slot2 + slot3)) - slot5

		return slot9 * slot9 + slot10 * slot10 <= slot6 * slot6
	end

	for slot6_1, slot7_1 in ipairs(slot0_1.detectionList) do
		if slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot7_1.id):CanCheckByPlayer() and slot2(slot7_1) then
			table.insert(slot1, slot7_1)
		end
	end

	slot3_1 = function(slot0, slot1, slot2)
		return (slot2.x - slot0.x) * (slot1.y - slot0.y) - (slot2.y - slot0.y) * (slot1.x - slot0.x)
	end

	slot4_1 = function(slot0, slot1, slot2)
		return Mathf.Min(slot0.x, slot1.x) <= slot2.x and slot2.x <= Mathf.Max(slot0.x, slot1.x) and Mathf.Min(slot0.y, slot1.y) <= slot2.y and slot2.y <= Mathf.Max(slot0.y, slot1.y)
	end

	slot5_1 = function(slot0, slot1)
		local slot2, slot7
		slot2 = #slot1

		for slot6 = 0, slot2 do
			slot7 = slot1[slot6]

			if slot1_0.Dot((slot1[(slot6 + 1) % slot2] - slot7).normalized, slot0 - slot7) > 0 then
				return false
			end
		end

		return true
	end

	slot6_1 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7
		slot4 = slot3_1(slot2, slot3, slot0)
		slot5 = slot3_1(slot2, slot3, slot1)
		slot6 = slot3_1(slot0, slot1, slot2)
		slot7 = slot3_1(slot0, slot1, slot3)

		if (slot4 > 0 and slot5 < 0 or slot4 < 0 and slot5 > 0) and (slot6 > 0 and slot7 < 0 or slot6 < 0 and slot7 > 0) then
			return true
		end

		if slot4 == 0 and slot4_1(slot2, slot3, slot0) then
			return true
		end

		if slot5 == 0 and slot4_1(slot2, slot3, slot1) then
			return true
		end

		if slot6 == 0 and slot4_1(slot0, slot1, slot2) then
			return true
		end

		if slot7 == 0 and slot4_1(slot0, slot1, slot3) then
			return true
		end

		return false
	end

	slot7_1 = function(slot0, slot1)
		local slot3, slot4, slot5, slot6
		slot3 = slot1 * Mathf.Deg2Rad
		slot4 = Mathf.Cos(slot3)
		slot5 = Mathf.Sin(slot3)
		slot6 = slot6_0 * 0.5

		return {
			[0] = slot0 + slot1_0(-slot6.x * slot4 - slot6.y * slot5, -slot6.x * slot5 + slot6.y * slot4),
			slot0 + slot1_0(slot6.x * slot4 - slot6.y * slot5, slot6.x * slot5 + slot6.y * slot4),
			slot0 + slot1_0(slot6.x * slot4 + slot6.y * slot5, slot6.x * slot5 - slot6.y * slot4),
			slot0 + slot1_0(-slot6.x * slot4 + slot6.y * slot5, -slot6.x * slot5 - slot6.y * slot4)
		}
	end

	slot8_1 = function(slot0, slot1, slot2, slot3)
		local slot4
		slot4 = slot7_1(slot0, slot1)

		for slot8 = 0, 3 do
			if slot6_1(slot2, slot3, slot4[slot8], slot4[(slot8 + 1) % 4]) then
				return true
			end
		end

		if slot5_1(slot2, slot4) or slot5_1(slot3, slot4) then
			return true
		end

		return false
	end

	slot9_1 = function(slot0, slot1, slot2)
		local slot3, slot6, slot8, slot12
		slot3 = slot0 - slot2
		slot6 = slot1_0(slot1_0.Dot(slot3, slot1), slot1_0.Dot(slot3, slot1_0(-slot1.y, slot1.x)))
		slot8 = slot1_0.Max(slot6 - slot1_0.zero, slot1_0.zero - slot6)
		slot12 = slot8_1(slot8, 0, slot1_0.zero, slot1_0(slot4_0 * Mathf.Cos(15 * Mathf.Deg2Rad), slot4_0 * Mathf.Sin(15 * Mathf.Deg2Rad)))

		return (180 - slot5_0) / 2 <= slot1_0.Angle(slot1_0.Max(slot8 - slot6_0 * 0.5, slot1_0.zero), slot1_0.right) or slot12
	end

	slot10 = function(slot0)
		if slot0_0.Dot(slot0_0(slot0.position[1], slot0.position[2], slot0.position[3]) - slot0_1._tf.position, slot0_1._tf.forward) < 0 then
			return
		end

		return slot9_1(slot1_0(slot0.position[1], slot0.position[3]), slot0_1:Vector3ToVector2(slot0_1._tf.right), slot0_1:Vector3ToVector2(slot0_1._tf.position) + slot11_0)
	end

	slot11 = {}

	for slot15, slot16 in ipairs(slot1) do
		if slot10(slot16) then
			table.insert(slot11, slot16)
		end
	end

	slot12 = #slot11
	slot13 = false

	if slot12 ~= 0 then
		slot14 = nil
		slot17 = slot0_1:Vector3ToVector2(slot0_1._tf.position) + slot11_0 + slot0_1:Vector3ToVector2(slot0_1._tf.forward) * 2
		slot18 = 10
		slot19 = {}

		for slot23, slot24 in ipairs(slot11) do
			slot26 = (slot1_0(slot24.position[1], slot24.position[3]) - slot17):Magnitude()

			if slot26 < slot18 then
				slot18 = slot26
				slot14 = slot24
			end
		end

		if slot14 then
			itemId = slot14.id

			if itemId ~= slot0_1.nearId then
				slot0_1.nearId = itemId
				slot0_1.nearItem = slot14
				slot13 = true
			end
		end
	end

	if slot12 ~= slot0_1.lastCrossCount or slot13 then
		slot0_1.lastCrossCount = slot12

		if slot12 == 0 then
			slot0_1:NotifiyCore(ISLAND_EVT.HIDE_UNIT_HUD_OP, {
				isHighLightControl = true,
				id = tonumber(slot0_1.nearId),
				type = IslandConst.UNIT_LIST_OBJ
			})

			slot0_1.nearId = 0
		else
			slot0_1:NotifiyCore(ISLAND_EVT.SHOW_UNIT_HUD_OP, {
				isHighLightControl = true,
				id = tonumber(slot0_1.nearId),
				operationType = IslandOpView.OperationType.Plant,
				type = IslandConst.UNIT_LIST_OBJ
			})
		end
	end
end

slot3_0.Vector3ToVector2 = function(slot0, slot1)
	return slot1_0(slot1.x, slot1.z)
end

slot3_0.GetNearItemId = function(slot0)
	return slot0.nearId
end

slot3_0.OnGrouded = function(slot0)
	return slot0.onGroud
end

slot3_0.GetCurrentPosition = function(slot0)
	return slot0._tf.position
end

slot3_0.LastGroundedPosition = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0._tf.eulerAngles

	if not slot0.onGroud then
		slot2, slot3 = Physics.Raycast(slot0._tf.position, Vector3.down, nil, math.huge, slot9_0)

		if slot2 then
			return slot3.point, slot1
		end
	end

	return slot0._tf.position, slot1
end

slot3_0.CheckCanJump = function(slot0)
	local slot1, slot2
	if slot0.onGroud then
		return true
	end

	if slot0.jumpVector.y > 0 then
		return false
	end

	slot1, slot2 = Physics.Raycast(slot0._tf.position + slot0.characterController.center, Vector3.down, nil, 2, slot9_0)

	if slot1 then
		return true
	end

	return false
end

slot3_0.OnDetach = function(slot0)
	if slot0.delayMoveTimer then
		slot0.delayMoveTimer:Stop()

		slot0.delayMoveTimer = nil
	end

	if slot0.delayAttackTimer then
		slot0.delayAttackTimer:Stop()

		slot0.delayAttackTimer = nil
	end

	slot0:ClearAnimationTools()
	slot0.shipDressHelper:Destroy()
	slot0.characterHandleController:AddStateEnterFunc(nil)
	slot0.characterHandleController:AddStateExitFunc(nil)
end

slot3_0.ClearAnimationTools = function(slot0)
	for slot4, slot5 in pairs(slot0.objTfList) do
		Object.Destroy(slot5.gameObject)
	end

	slot0.objTfList = {}
end

slot3_0.SetActiveByLayer = function(slot0, slot1)
	if slot1 then
		pg.ViewUtils.SetLayer(slot0._tf, Layer.Default)
	else
		pg.ViewUtils.SetLayer(slot0._tf, Layer.UIHidden)
	end
end

slot3_0.SetShipDressHelper = function(slot0, slot1)
	slot0.shipDressHelper = slot1
end

slot3_0.OnChangeDress = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot6, slot12, slot13, slot5_1
	slot3 = {}
	slot4 = getProxy(IslandProxy)
	slot4 = slot4:GetIsland()
	slot5_1 = slot4:GetDressUpAgency()

	slot6 = function(slot0)
		for slot4, slot5 in ipairs(slot2_1) do
			if slot0 == slot5.id then
				return slot5.color, true
			end
		end

		return slot5_1:GetCurrentColorByDressId(slot0), false
	end

	for slot10, slot11 in ipairs(slot1) do
		slot12, slot13 = slot6(slot11.id)

		if slot13 then
			slot3[slot11.id] = true
		end

		slot0.shipDressHelper:ChangeDressByType(slot11.type, {
			id = slot11.id,
			colorId = slot12
		})
	end

	for slot10, slot11 in ipairs(slot2_1) do
		slot12 = slot11.id

		if not slot3[slot12] then
			slot0.shipDressHelper:ChangeCommanderPartColor(pg.island_dress_template[slot12].type, slot11.color)
		end
	end
end

slot3_0.InitDress = function(slot0)
end

return slot3_0
