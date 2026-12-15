local slot0_0
slot0_0 = class("LadyEnv", import("view.dorm3d.Core.BaseLadyEnv"))

slot0_0.Ctor = function(slot0, slot1)
	slot0.super.Ctor(slot0, slot1.event, slot1)
end

slot0_0.InitCharacter = function(slot0, slot1)
	slot0:InitCharacterRoot()
	slot0:InitCharacterAimIK()
	slot0:InitCharacterAnimator()
	slot0:InitCharacterHierarchy()
	slot0:InitCharacterCollider()
	slot0:InitCharacterCloth()
	slot0:InitCharacterIKRoot()
	slot0:InitCharacterTouchEvent(slot1)
	slot0:InitCharacterAnimationEvent()
	slot0:InitCharacterEffects()
	slot0:InitCharacterBlackboard(slot1)
	slot0:InitCharacterLayer()
	slot0:InitCharacterController()
	slot0:InitCharacterTransparency()
	slot0:InitCharacterAnimationDispatcher()
end

slot0_0.InitCharacterRoot = function(slot0)
	slot0.lady = slot0.ladyGameObject.transform

	slot0.lady:SetParent(slot0:Get("mainCameraTF"))
	slot0.lady:SetParent(nil)
end

slot0_0.InitCharacterAimIK = function(slot0)
	slot1 = slot0.lady
	slot0.ladyHeadIKComp = slot1:GetComponent(typeof(HeadAimIK))
	slot0.ladyHeadIKComp.AimTarget = slot0:Get("mainCameraTF"):Find("AimTarget")
	slot0.ladyHeadIKData = {
		DampTime = slot0.ladyHeadIKComp.DampTime,
		blinkSpeed = slot0.ladyHeadIKComp.blinkSpeed,
		BodyWeight = slot0.ladyHeadIKComp.BodyWeight,
		HeadWeight = slot0.ladyHeadIKComp.HeadWeight
	}
end

slot0_0.InitCharacterAnimator = function(slot0)
	slot0.ladyAnimator = slot0.lady:GetComponent(typeof(Animator))
	slot0.ladyAnimBaseLayerIndex = slot0.ladyAnimator:GetLayerIndex("Base Layer")
	slot0.ladyAnimFaceLayerIndex = slot0.ladyAnimator:GetLayerIndex("Face")
end

slot0_0.InitCharacterHierarchy = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = {}

	table.Foreach(DormConst.boneMap, function (slot0, slot1)
		slot1_1[slot1] = slot0
	end)

	slot0_1.ladyBoneMaps = {}
	slot2 = slot0_1.lady

	table.IpairsCArray(slot2:GetComponentsInChildren(typeof(Transform), true), function (slot0, slot1)
		if slot1.name == "BodyCollider" then
			slot0_1.ladyCollider = slot1

			setActive(slot1, true)
		elseif slot1.name == "SafeCollider" then
			slot0_1.ladySafeCollider = slot1

			setActive(slot1, false)
		elseif slot1.name == "Interest" then
			slot0_1.ladyInterestRoot = slot1
		elseif slot1.name == "Head Center" then
			slot0_1.ladyHeadCenter = slot1
		end

		if slot1_1[slot1.name] then
			slot0_1.ladyBoneMaps[slot1_1[slot1.name]] = slot1
		end
	end)
end

slot0_0.InitCharacterCollider = function(slot0_1)
	local slot2
	slot0_1.ladyColliders = {}
	slot0_1.ladyTouchColliders = {}
	slot2 = slot0_1.lady

	table.IpairsCArray(slot2:GetComponentsInChildren(typeof(UnityEngine.Collider), true), function (slot0, slot1)
		local slot2, slot3, slot5
		if slot1:GetType():Equals(typeof(UnityEngine.MeshCollider)) then
			return
		end

		slot2 = tf(slot1)
		slot3 = slot2.name
		slot5 = string.sub(slot3, 1, (slot3 and string.find(slot3, "Collider") or -1) - 1)

		if DormConst.BONE_TO_TOUCH[slot5] == nil then
			return
		end

		slot0_1.ladyColliders[slot5] = slot2

		table.insert(slot0_1.ladyTouchColliders, slot2)
		setActive(slot2, false)
	end)
end

slot0_0.InitCharacterCloth = function(slot0_1)
	slot0_1.clothComps = {}
	slot0_1.ladyClothCompSettings = {}

	table.IpairsCArray(slot0_1.lady:GetComponentsInChildren(typeof("MagicaCloth2.MagicaCloth"), true), function (slot0, slot1)
		table.insert(slot0_1.clothComps, slot1)

		slot0_1.ladyClothCompSettings[slot1] = {
			enabled = slot1.enabled
		}
	end)

	slot0_1.clothColliderDict = {}
	slot0_1.ladyClothColliderSettings = {}

	table.IpairsCArray(slot0_1.lady:GetComponentsInChildren(typeof("MagicaCloth2.MagicaCapsuleCollider"), true), function (slot0, slot1)
		local slot2
		slot2 = slot1:GetSize()
		slot0_1.clothColliderDict[slot1.name] = slot1
		slot0_1.ladyClothColliderSettings[slot1] = {
			enabled = slot1.enabled,
			StartRadius = slot2.x,
			EndRadius = slot2.y
		}
	end)
	slot0_1:EnableCloth(false)
end

slot0_0.InitCharacterIKRoot = function(slot0)
	slot1 = slot0.lady
	slot0.ladyIKRoot = slot1:Find("IKLayers")

	eachChild(slot0.ladyIKRoot, function (slot0)
		setActive(slot0, false)
	end)
end

slot0_0.InitCharacterTouchEvent = function(slot0_1, slot1_1)
	local slot2
	slot2 = GetComponent(slot0_1.lady, typeof(EventTriggerListener))

	slot2:AddPointClickFunc(function (slot0, slot1)
		if slot1.rawPointerPress.transform == slot0_1.ladyCollider then
			slot0_1:Emit(Dorm3dRoomTemplateScene.CLICK_CHARACTER, slot1_1)
		end
	end)
end

slot0_0.InitCharacterAnimationEvent = function(slot0_1)
	local slot1
	slot1 = slot0_1.ladyAnimator
	slot1 = slot1:GetComponent("DftAniEvent")

	slot1:SetCommonEvent(function (slot0)
		local slot1
		if slot0_1.nowState and slot0.animatorStateInfo:IsName(slot0_1.nowState) then
			existCall(slot0_1.stateCallback)

			return
		end

		slot1 = slot0.animatorStateInfo

		for slot5, slot6 in pairs(slot0_1.animCallbacks) do
			if slot1:IsName(slot5) then
				warning("Active", slot5)
				existCall(table.removebykey(slot0_1.animCallbacks, slot5))

				return
			end
		end

		if slot0.stringParameter ~= "" then
			slot0_1:Func("OnAnimationEvent", slot0)
		end
	end)

	slot0_1.animEventCallbacks = {}
	slot0_1.animCallbacks = {}
end

slot0_0.InitCharacterEffects = function(slot0_1)
	local slot1
	slot1 = function(slot0, slot1, slot2_2)
		slot0_1:Get("_loader"):GetPrefab(slot0, slot1, true, function (slot0)
			slot0.name = slot2_2
			slot0_1[slot2_2] = tf(slot0)

			setActive(slot0, false)
			onNextTick(function ()
				setParent(slot0_1[slot2_2], slot0_1.ladyHeadCenter)
			end)
		end)
	end

	slot0_1.effectHeart = slot0_1.ladyHeadCenter:Find("effectHeart")

	if not slot0_1.effectHeart then
		slot1("dorm3d/effect/prefab/function/vfx_function_aixin02", "vfx_function_aixin02", "effectHeart")
	end

	slot0_1.ladyWatchFloat = slot0_1.ladyHeadCenter:Find("ladyWatchFloat")

	if not slot0_1.ladyWatchFloat then
		slot1("dorm3d/effect/prefab/function/vfx_talk_mark", "vfx_talk_mark", "ladyWatchFloat")
	end

	if slot0_1.tfPendintItem then
		onNextTick(function ()
			setParent(slot0_1.tfPendintItem, slot0_1.lady)
		end)
	end
end

slot0_0.InitCharacterBlackboard = function(slot0_1, slot1)
	slot0_1.ladyOwner = GetComponent(slot0_1.lady, "GraphOwner")
	slot0_1.ladyBlackboard = GetComponent(slot0_1.lady, "Blackboard")

	slot0_1:SetBlackboardValue("groupId", slot1)
	onNextTick(function ()
		slot0_1.ladyOwner.enabled = true
	end)
end

slot0_0.InitCharacterLayer = function(slot0)
	pg.ViewUtils.SetLayer(slot0.lady, Layer.Character3D)
end

slot0_0.InitCharacterController = function(slot0)
	slot0.characterController = GetOrAddComponent(slot0.ladyGameObject, typeof(CharacterController))
	slot0.characterController.enabled = false
	slot0.characterController.center = DormConst.CHARACTER_CONTROLLER.center
	slot0.characterController.radius = DormConst.CHARACTER_CONTROLLER.radius
	slot0.characterController.height = DormConst.CHARACTER_CONTROLLER.height
	slot0.characterController.stepOffset = DormConst.CHARACTER_CONTROLLER.stepOffset
end

slot0_0.InitCharacterTransparency = function(slot0)
	slot0.transparencyComp = GetOrAddComponent(slot0.lady, typeof(CharacterTransparency))
	slot0.transparencyComp.player = slot0:Get("player")
	slot0.transparencyComp.minDistance = DormConst.TRANSPARENCY_MIN_DISTANCE
	slot0.transparencyComp.maxDistance = DormConst.TRANSPARENCY_MAX_DISTANCE
end

slot0_0.InitCharacterAnimationDispatcher = function(slot0)
	slot0.animationEventDispatcher = GetOrAddComponent(slot0.lady, typeof(DormAnimationEventDispatcher))
	slot0.animationEventDispatcher.listenLayer = slot0.ladyAnimBaseLayerIndex
end

slot0_0.SwitchCharacterSkin = function(slot0, slot1, slot2, slot3)
	local slot5
	assert(table.contains(slot0.skinIdList, slot2))

	slot5 = slot0:GetCurrentAnim()
	slot7 = slot0:Get("skinDict")[slot0.skinId].ladyGameObject

	setActive(slot7, false)

	slot0.skinId = slot2

	setActive(slot0:Get("skinDict")[slot2].ladyGameObject, true)

	slot0.ladyGameObject = slot0:Get("skinDict")[slot2].ladyGameObject
	slot0.ladyCollider = nil

	slot0:InitCharacter(slot1)
	slot0:Func("HXCharacter", slot0.lady, slot0.skinId)
	pg.NodeCanvasMgr.GetInstance():CopyAllBlackBoardValue(slot0.ladyBlackboard, slot0.ladyBlackboard)
	slot0.ladyAnimator:Play(slot5, slot0.ladyAnimBaseLayerIndex)
	slot0.ladyAnimator:Update(0)
	slot0.lady:SetPositionAndRotation(slot7.transform.position, slot7.transform.rotation)
	slot0:Func("InitHolyLight")
	existCall(slot3)
end

slot0_0.SetBlackboardValue = function(slot0, slot1, slot2)
	slot0.blackboard = slot0.blackboard or {}
	slot0.blackboard[slot1] = slot2

	pg.NodeCanvasMgr.GetInstance():SetBlackboradValue(slot1, slot2, slot0.ladyBlackboard)
end

slot0_0.GetBlackboardValue = function(slot0, slot1)
	slot0.blackboard = slot0.blackboard or {}

	return slot0.blackboard[slot1]
end

slot0_0.GetCurrentAnim = function(slot0)
	return slot0.ladyAnimator:GetCurrentAnimatorStateInfo(slot0.ladyAnimBaseLayerIndex).shortNameHash
end

slot0_0.EnableCloth = function(slot0_1, slot1_1, slot2)
	slot1_1 = slot1_1 or {}

	table.Foreach(slot0_1.clothComps, function (slot0, slot1)
		if slot1 == nil then
			return
		end

		setActive(slot1, slot1_1[slot0] == 1)
	end)
	table.Foreach(slot0_1.clothColliderDict, function (slot0, slot1)
		if slot1 == nil then
			return
		end

		setActive(slot1, false)
	end)

	if slot2 then
		table.Foreach(slot2, function (slot0, slot1)
			local slot2
			slot2 = slot0_1.clothColliderDict[slot1[1]]

			if slot2 == nil then
				return
			end

			setActive(slot2, slot1[2] == 1)

			if slot1[2] ~= 1 then
				return
			end

			slot0_0.SetMagicaCollider(slot2, slot1[3], slot1[4])
		end)
	end
end

slot0_0.PlaySingleAction = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot7, slot8_1, slot9_1
	warning("Play", slot1_1)

	if tobool(string.find(slot1_1, "^Face_")) or tobool(string.find(slot1_1, "^face_")) then
		slot0_1:PlayFaceAnim(slot1_1, slot2)

		return
	end

	if slot0_1.ladyAnimator:GetCurrentAnimatorStateInfo(slot0_1.ladyAnimBaseLayerIndex):IsName(slot1_1) then
		return
	end

	existCall(slot0_1.animExtraItemCallback)

	slot0_1.animExtraItemCallback = nil
	slot8_1 = pg.dorm3d_anim_extraitem.get_id_list_by_ship_id[slot0_1:GetBlackboardValue("groupId")]
	slot8_1 = slot8_1 or {}
	slot7 = _.detect(slot8_1, function (slot0)
		return pg.dorm3d_anim_extraitem[slot0].anim == slot1_1
	end)
	slot8_1 = slot7 and pg.dorm3d_anim_extraitem[slot7]
	slot9_1 = nil
	slot3_1 = slot3_1 or DormConst.DEFAULT_ANIM_FADE_IN_TIME

	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot8_1 or slot8_1.item_prefab == "" then
				slot0_2()

				return
			end

			slot1 = string.lower("dorm3d/furniture/item/" .. slot8_1.item_prefab)

			if slot0_1.requestAnimExtraItem then
				slot0_1:Get("_loader"):CancelRequest(slot0_1.requestAnimExtraItem)

				slot0_1.requestAnimExtraItem = nil
			end

			slot0_1.requestAnimExtraItem = slot0_1:Get("_loader"):GetPrefab(slot1, "", true, function (slot0)
				local slot6
				setParent(slot0, slot0_1.lady)

				if slot8_1.item_shield ~= "" then
					slot9_1 = {}

					for slot4, slot5 in ipairs(slot8_1.item_shield) do
						slot6 = slot0_1:Get("modelRoot"):Find(slot5)

						if not slot6 then
							warning(string.format("dorm3d_anim_extraitem:%d without hide item:%s", slot8_1.id, slot5))
						else
							slot9_1[slot5] = isActive(slot6)

							setActive(slot6, false)
						end
					end
				end

				slot0_1.animExtraItemCallback = function()
					if slot0_1.requestAnimExtraItem then
						slot0_1:Get("_loader"):CancelRequest(slot0_1.requestAnimExtraItem)

						slot0_1.requestAnimExtraItem = nil
					end

					if slot9_1 then
						for slot3, slot4 in pairs(slot9_1) do
							setActive(slot0_1:Get("modelRoot"):Find(slot3), slot4)
						end
					end
				end

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1.nowState = slot1_1
			slot0_1.stateCallback = slot0

			if IsUnityEditor and not slot0_1.ladyAnimator:HasState(slot0_1.ladyAnimBaseLayerIndex, Animator.StringToHash(slot1_1)) then
				errorMsg("！！！！！！！！动画不存在>>>>>>>>>>>>>", slot1_1)
			end

			slot0_1.ladyAnimator:CrossFadeInFixedTime(slot1_1, slot3_1, slot0_1.ladyAnimBaseLayerIndex)
		end,
		function (slot0)
			slot0_1.nowState = nil
			slot0_1.stateCallback = nil

			existCall(slot0_1.animExtraItemCallback)

			slot0_1.animExtraItemCallback = nil

			slot0()
		end,
		slot2
	})
end

slot0_0.PlayFaceAnim = function(slot0, slot1, slot2)
	if IsUnityEditor and not slot0.ladyAnimator:HasState(slot0.ladyAnimFaceLayerIndex, Animator.StringToHash(slot1)) then
		errorMsg("！！！！！！！！动画不存在>>>>>>>>>>>>>", slot1)
	end

	slot0.ladyAnimator:CrossFadeInFixedTime(slot1, 0, slot0.ladyAnimFaceLayerIndex)
	existCall(slot2)
end

slot0_0.SwitchAnim = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot6
	if tobool(string.find(slot1_1, "^Face_")) then
		slot0_1:PlayFaceAnim(slot1_1, slot2)

		return
	end

	existCall(slot0_1.animExtraItemCallback)

	slot0_1.animExtraItemCallback = nil
	slot6 = {}

	table.insert(slot6, function (slot0)
		slot0_1.nowState = slot1_1
		slot0_1.stateCallback = slot0

		slot0_1.ladyAnimator:PlayInFixedTime(slot1_1, slot0_1.ladyAnimBaseLayerIndex, slot3_1 and 0 or -math.huge)
	end)
	table.insert(slot6, function (slot0)
		slot0_1.nowState = nil
		slot0_1.stateCallback = nil

		slot0()
	end)
	seriesAsync(slot6, slot2)
end

slot0_0.RevertClothComps = function(slot0)
	table.Foreach(slot0.ladyClothCompSettings, function (slot0, slot1)
		slot0.enabled = slot1.enabled
	end)
	table.Foreach(slot0.ladyClothColliderSettings, function (slot0, slot1)
		slot0.enabled = slot1.enabled

		slot0_0.SetMagicaCollider(slot0, slot1.StartRadius, slot1.EndRadius)
	end)
end

slot0_0.SetMagicaCollider = function(slot0, slot1, slot2)
	slot3 = typeof("MagicaCloth2.MagicaCapsuleCollider")
	slot4 = slot0:GetSize()
	slot4.x = slot1
	slot4.y = slot2

	slot0:SetSize(slot4)
end

slot0_0.MoveToTarget = function(slot0, slot1, slot2, slot3)
	local slot4
	slot2 = slot2 or DormConst.LADY_MOVE_SPEED
	slot3 = slot3 or DormConst.LADY_ROTATE_SPEED
	slot4 = slot1 - slot0.lady.position
	slot4.y = 0

	if slot4 ~= Vector3.zero then
		slot0.lady.rotation = Quaternion.Slerp(slot0.lady.rotation, Quaternion.LookRotation(slot4), Time.deltaTime * slot3)
	end

	slot0.characterController:Move(slot4.normalized * slot2 * Time.deltaTime)
end

slot0_0.SetCollisible = function(slot0, slot1)
	local slot2
	slot2 = slot0.ladyCollider:GetComponent(typeof(UnityEngine.CapsuleCollider))

	if slot1 then
		slot2.excludeLayers = LayerMask.GetMask("Nothing")
		slot0.characterController.excludeLayers = LayerMask.GetMask("Nothing")
	else
		slot2.excludeLayers = LayerMask.GetMask("Player")
		slot0.characterController.excludeLayers = LayerMask.GetMask("Player")
	end
end

slot0_0.EnableCharacterTransparency = function(slot0, slot1)
	slot0.transparencyComp.Enable = slot1
end

slot0_0.BlockCanWatch = function(slot0, slot1)
	slot0.blockCanWatch = slot1
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0.lady.position = slot1
end

slot0_0.SetRotation = function(slot0, slot1)
	slot0.lady.rotation = slot1
end

return slot0_0
