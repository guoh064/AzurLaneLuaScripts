local slot0_0
slot0_0 = class("WSAtlasWorld", import(".WSAtlas"))
slot0_0.Fields = {
	isDragging = "boolean",
	tfAreaScene = "userdata",
	wsTimer = "table",
	tfMapModel = "userdata",
	nowArea = "number",
	dragTrigger = "userdata",
	tfModel = "userdata",
	twRotateId = "number",
	isTransAnim = "boolean",
	areaLockPressingAward = "table",
	entranceTplDic = "table",
	twFocusIds = "table"
}
slot0_0.Listeners = {
	onUpdatePressingAward = "OnUpdatePressingAward",
	onUpdatePortMark = "OnUpdatePortMark",
	onUpdateActiveEntrance = "OnUpdateActiveEntrance",
	onUpdateProgress = "OnUpdateProgress"
}
slot0_0.EventUpdateselectEntrance = "WSAtlasWorld.EventUpdateselectEntrance"
slot0_0.baseDistance = -217.4
slot0_0.frontDistance = -101.6237
slot0_0.basePoint = Vector2(1024, 550)
slot0_0.baseMoveDistance = 100
slot0_0.baseDuration = 0.8
slot0_0.selectOffsetPos = Vector2(107, 61)

slot0_0.Dispose = function(slot0)
	slot0:DisposeEntranceTplDic()
	slot0_0.super.Dispose(slot0)
end

slot0_0.Init = function(slot0)
	slot0_0.super.Init(slot0)

	slot0.entranceTplDic = {}
	slot0.twFocusIds = {}
	slot0.areaLockPressingAward = {}
end

slot0_0.UpdateAtlas = function(slot0, slot1)
	if slot0.atlas ~= slot1 then
		slot0:RemoveAtlasListener()
		slot0:DisposeEntranceTplDic()

		slot0.atlas = slot1

		slot0:AddAtlasListener()
		slot0:NewEntranceTplDic()
		slot0:UpdateModelMask()
		slot0:OnUpdateActiveEntrance(nil, nil, slot0.atlas:GetActiveEntrance())
		slot0:OnUpdatePressingAward()
	end
end

slot0_0.AddAtlasListener = function(slot0)
	if slot0.atlas then
		slot0.atlas:AddListener(WorldAtlas.EventUpdatePortMark, slot0.onUpdatePortMark)
	end

	slot0_0.super.AddAtlasListener(slot0)
end

slot0_0.RemoveAtlasListener = function(slot0)
	if slot0.atlas then
		slot0.atlas:RemoveListener(WorldAtlas.EventUpdatePortMark, slot0.onUpdatePortMark)
	end

	slot0_0.super.RemoveAtlasListener(slot0)
end

slot0_0.LoadModel = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if not slot0_1.tfModel then
		table.insert(slot2, function (slot0_2)
			local slot1_2
			slot1_2 = PoolMgr.GetInstance()

			slot1_2:GetPrefab("model/worldmapmodel", "WorldMapModel", true, function (slot0)
				if slot0_1.transform then
					slot0_1.tfModel = tf(slot0)

					setParent(slot0_1.tfModel, slot0_1.tfMapModel, false)
				else
					slot1_2:ReturnPrefab("model/worldmapmodel", "WorldMapModel", slot0, true)
				end

				return slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.ReturnModel = function(slot0)
	if slot0.tfModel then
		PoolMgr.GetInstance():ReturnPrefab("model/worldmapmodel", "WorldMapModel", go(slot0.tfModel), true)
	end
end

slot0_0.LoadScene = function(slot0_1, slot1_1)
	local slot2
	gcAll(true)

	slot2 = SceneOpMgr.Inst

	slot2:LoadSceneAsync("scenes/worldmap3d", "WorldMap3D", LoadSceneMode.Additive, function (slot0, slot1)
		local slot5, slot6, slot3_2, slot2_2, slot4_2
		slot0_1.transform = tf(slot0:GetRootGameObjects()[0])

		setActive(slot0_1.transform, false)

		slot3_2 = slot0_1.transform
		slot0_1.tfEntity = slot3_2:Find("entity")
		slot3_2 = slot0_1.tfEntity
		slot0_1.tfAreaScene = slot3_2:Find("area_scene")
		slot3_2 = slot0_1.tfEntity
		slot0_1.tfMapScene = slot3_2:Find("map_scene")
		slot3_2 = slot0_1.tfEntity
		slot0_1.tfMapModel = slot3_2:Find("model")
		slot3_2 = slot0_1.tfMapScene
		slot0_1.tfMapSelect = slot3_2:Find("selected_layer")
		slot3_2 = slot0_1.tfEntity
		slot0_1.tfSpriteScene = slot3_2:Find("sprite_scene")
		slot3_2 = slot0_1.transform
		slot0_1.tfCamera = slot3_2:Find("Main Camera")
		slot2_2 = slot0_1.tfCamera
		slot2_2:GetComponent("Camera").depthTextureMode = UnityEngine.DepthTextureMode.Depth
		slot3_2 = slot0_1.tfEntity
		slot3_2 = slot3_2:Find("decolation_layer/edge")
		slot0_1.defaultSprite = slot3_2:GetComponent("SpriteRenderer").material
		slot3_2 = slot0_1.tfEntity
		slot3_2 = slot3_2:Find("map_scene/mask_layer")
		slot0_1.addSprite = slot3_2:GetComponent("SpriteRenderer").material
		slot2_2 = math.deg2Rad * 30
		slot3_2 = slot0_1.frontDistance / UnityEngine.Screen.height
		slot5 = slot0_1.tfEntity
		slot5 = slot5:Find("Plane")
		slot0_1.dragTrigger = slot5:GetComponent("EventTriggerListener")
		slot4_2 = slot0_1.dragTrigger

		slot4_2:AddDragFunc(function (slot0, slot1)
			slot0_1.isDragging = true

			if not slot0_1.nowArea or slot0_1:CheckIsTweening() then
				return
			end

			if slot0_1.selectEntrance then
				slot0_1:UpdateSelect()
			end

			slot0_1.tfCamera.localPosition = slot0_1.tfCamera.localPosition + Vector3(slot1.delta.x, 0, slot1.delta.y / math.cos(slot2_2)) * slot3_2
		end)

		slot4_2 = slot0_1.dragTrigger

		slot4_2:AddDragEndFunc(function (slot0, slot1)
			slot0_1.isDragging = false
		end)

		slot4_2 = slot0_1

		slot4_2:UpdateCenterEffectDisplay()

		slot4_2 = slot0_1

		slot4_2:BuildActiveMark()

		slot4_2 = nowWorld()
		slot6 = slot0_1.tfEntity
		slot6 = slot6:Find("Plane")
		slot0_1.cmPointer = slot6:GetComponent(typeof(PointerInfo))
		slot5 = slot0_1.cmPointer

		slot5:AddColorMaskClickListener(function (slot0, slot1)
			local slot2
			if slot0_1.isDragging then
				return
			end

			slot2 = slot4_2:ColorToEntrance(slot0)

			if slot2 then
				slot0_1.onClickColor(slot2, slot1.position)
			end
		end)

		return existCall(slot1_1)
	end)
end

slot0_0.ReturnScene = function(slot0)
	slot0:ReturnModel()

	if slot0.transform then
		slot1 = slot0.tfMapScene:GetComponent("FMultiSpriteRenderCtrl")
		slot1.alpha = 1

		slot1:UpdateAlpha()

		slot2 = slot0.tfAreaScene:GetComponent("FMultiSpriteRenderCtrl")
		slot2.alpha = 1

		slot2:UpdateAlpha()
		SceneOpMgr.Inst:UnloadSceneAsync("scene/worldmap3d", "WorldMap3D")

		slot0.cmPointer = nil
	end
end

slot0_0.ShowOrHide = function(slot0, slot1)
	slot0_0.super.ShowOrHide(slot0, slot1)

	if slot1 then
		SceneManager.SetActiveScene(SceneManager.GetSceneByName("WorldMap3D"))
	else
		SceneManager.SetActiveScene(SceneManager.GetSceneByName("main"))
	end
end

slot0_0.GetOffsetMapPos = function(slot0)
	local slot1, slot3
	slot1 = slot0_0.selectOffsetPos
	slot3 = math.rad(-slot0.tfEntity.localEulerAngles.y)

	return Vector2(slot1.x * math.cos(slot3) - slot1.y * math.sin(slot3), slot1.y * math.cos(slot3) + slot1.x * math.sin(slot3))
end

slot0_0.UpdateSelect = function(slot0_1, slot1_1, slot2_1, slot3_1)
	if slot1_1 then
		slot0_1.nowArea = slot1_1:GetAreaId()

		slot0_1:FocusPos(Vector2(slot1_1.config.area_pos[1], slot1_1.config.area_pos[2]) + slot0_1:GetOffsetMapPos(), nil, 1, true, function ()
			slot0_0.super.UpdateSelect(slot0_1, slot1_1)
			slot0_1:DispatchEvent(slot0_0.EventUpdateselectEntrance, slot1_1, slot2_1, slot3_1)
		end)
	else
		slot0_0.super.UpdateSelect(slot0_1, slot1_1)
		slot0_1:DispatchEvent(slot0_0.EventUpdateselectEntrance, slot1_1, slot2_1, slot3_1)
	end
end

slot0_0.UpdateModelMask = function(slot0)
	slot0_0.super.UpdateModelMask(slot0)
	slot0:UpdateAreaLock()
end

slot0_0.UpdateEntranceMask = function(slot0, slot1)
	local slot2
	slot2 = slot0.entranceTplDic[slot1.id]

	if slot1:HasPort() then
		slot2:UpdatePort(slot0.atlas:GetEntrancePortInfo(slot1.id))
	end

	slot0_0.super.UpdateEntranceMask(slot0, slot1)
end

slot0_0.OnUpdateProgress = function(slot0, slot1, slot2, slot3)
	slot0_0.super.OnUpdateProgress(slot0, slot1, slot2, slot3)
	slot0:UpdateAreaLock()
end

slot0_0.UpdateAreaLock = function(slot0)
	for slot4 = 1, 5 do
		slot5 = nowWorld():CheckAreaUnlock(slot4)

		setActive(slot0.tfAreaScene:Find("lock_layer/" .. slot4), not slot5)
		setActive(slot0.tfMapScene:Find("mask_layer/" .. slot4), slot5)

		if slot5 and slot0.areaLockPressingAward[slot4] then
			for slot9, slot10 in ipairs(slot0.areaLockPressingAward[slot4]) do
				slot0.entranceTplDic[slot10]:UpdatePressingAward()
			end

			slot0.areaLockPressingAward[slot4] = nil
		end
	end
end

slot0_0.OnUpdateActiveEntrance = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0_0.super.OnUpdateActiveEntrance

	slot4(slot0, slot1, slot2, slot3)

	if slot3 then
		slot4 = slot3:HasPort()

		slot0:DoUpdatExtraMark(slot0.tfActiveMark, "mark_active_1", not slot4)
		slot0:DoUpdatExtraMark(slot0.tfActiveMark, "mark_active_port", slot4)
	end

	slot4 = slot3 and slot3:GetAreaId()

	for slot8 = 1, 5 do
		setActive(slot0.tfAreaScene:Find("selected_layer/B" .. slot8 .. "_2"), slot8 == slot4)
		setActive(slot0.tfAreaScene:Find("base_layer/B" .. slot8), slot8 ~= slot4)
	end
end

slot0_0.OnUpdatePressingAward = function(slot0, slot1, slot2, slot3)
	local slot9
	slot3 = slot3 or slot0.atlas.transportDic

	for slot7, slot8 in pairs(slot3) do
		if slot8 then
			slot9 = slot0.atlas:GetEntrance(slot7):GetAreaId()

			if nowWorld():CheckAreaUnlock(slot9) then
				slot0.entranceTplDic[slot7]:UpdatePressingAward()
			else
				slot0.areaLockPressingAward[slot9] = slot0.areaLockPressingAward[slot9] or {}

				table.insert(slot0.areaLockPressingAward[slot9], slot7)
			end
		end
	end

	slot0_0.super.OnUpdatePressingAward(slot0, slot1, slot2, slot3)
end

slot0_0.OnUpdatePortMark = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in pairs(slot3) do
		if slot8 then
			slot0.entranceTplDic[slot7]:UpdatePort(slot0.atlas:GetEntrancePortInfo(slot7))
		end
	end
end

slot0_0.NewEntranceTplDic = function(slot0)
	for slot4, slot5 in pairs(slot0.atlas.entranceDic) do
		slot0.entranceTplDic[slot5.id] = slot0:NewEntranceTpl(slot5)
	end
end

slot0_0.DisposeEntranceTplDic = function(slot0)
	WPool:ReturnArray(_.values(slot0.entranceTplDic))

	slot0.entranceTplDic = {}
end

slot0_0.NewEntranceTpl = function(slot0, slot1)
	slot2 = WPool:Get(WSEntranceTpl)

	slot2.transform:SetParent(slot0.tfSpriteScene, false)

	slot2.transform.localPosition = WorldConst.CalcModelPosition(slot1, slot0.spriteBaseSize)
	slot2.tfArea = slot0.tfAreaScene:Find("display_layer")
	slot2.tfMap = slot0.tfMapScene:Find("display_layer")

	slot2:Setup()
	slot2:UpdateEntrance(slot1)

	return slot2
end

slot0_0.FindEntranceTpl = function(slot0, slot1)
	return slot0.entranceTplDic[slot1.id]
end

slot0_0.UpdateScale = function(slot0, slot1)
	local slot2, slot4
	slot1 = slot1 or 0
	slot2 = slot0.tfCamera.localEulerAngles.x / 180 * math.pi
	slot4 = slot0_0.baseDistance * (1 - slot1) + slot0.frontDistance * slot1 - slot0.tfCamera.localPosition.y / -math.sin(slot2)
	slot0.tfCamera.localPosition = slot0.tfCamera.localPosition + Vector3(0, -math.sin(slot2) * slot4, math.cos(slot2) * slot4)
end

slot0_0.FocusPos = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5_1)
	local slot6, slot8, slot9, slot12, slot15, slot10_1
	if slot0_1.twRotateId then
		LeanTween.cancel(slot0_1.twRotateId)

		slot0_1.twRotateId = nil
	end

	slot3 = slot3 or 0
	slot2_1 = 0

	if not slot1 then
		slot6 = math.rad(-slot2_1)
		slot1 = slot0_0.basePoint - slot0_0.spriteBaseSize / 2
		slot1 = Vector2(slot1.x * math.cos(slot6) - slot1.y * math.sin(slot6), slot1.y * math.cos(slot6) + slot1.x * math.sin(slot6)) + slot0_0.spriteBaseSize / 2
	end

	slot6 = math.rad(slot0_1.tfEntity.localEulerAngles.y - slot2_1)
	slot1 = slot1 - slot0_0.spriteBaseSize / 2
	slot1 = Vector2(slot1.x * math.cos(slot6) - slot1.y * math.sin(slot6), slot1.y * math.cos(slot6) + slot1.x * math.sin(slot6))
	slot8 = slot0_1.transform:InverseTransformPoint(slot0_1.tfSpriteScene:TransformPoint(Vector3(slot1.x, 0, slot1.y) / PIXEL_PER_UNIT))
	slot9 = math.rad(slot0_1.tfCamera.localEulerAngles.x)
	slot10_1 = slot8 - Vector3(0, slot8.y, slot8.y / -math.tan(slot9)) + Vector3(0, slot0_1.tfCamera.localPosition.y, slot0_1.tfCamera.localPosition.y / -math.tan(slot9))
	slot12 = slot0_0.baseDistance * (1 - slot3) + slot0_0.frontDistance * slot3 - slot10_1.y / -math.sin(slot9)
	slot10_1 = slot10_1 + Vector3(0, -math.sin(slot9) * slot12, math.cos(slot9) * slot12)

	if slot4 then
		local slot13_1, slot14_1
		slot13_1 = math.min(Vector3.Distance(slot0_1.tfCamera.localPosition, slot10_1) / slot0_0.baseMoveDistance, 1) * slot0_0.baseDuration
		slot14_1 = math.min(math.abs(slot2_1 - slot0_1.tfEntity.localEulerAngles.y) / 180, 1) * slot0_0.baseDuration
		slot15 = {}

		table.insert(slot15, function (slot0)
			local slot1
			slot1 = LeanTween.moveLocal(go(slot0_1.tfCamera), slot10_1, slot13_1):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot0)).uniqueId

			table.insert(slot0_1.twFocusIds, slot1)
			slot0_1.wsTimer:AddTween(slot1)
		end)
		table.insert(slot15, function (slot0)
			local slot1
			slot1 = LeanTween.rotateY(go(slot0_1.tfEntity), slot2_1, slot14_1):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot0)).uniqueId

			table.insert(slot0_1.twFocusIds, slot1)
			slot0_1.wsTimer:AddTween(slot1)
		end)
		parallelAsync(slot15, function ()
			existCall(slot5_1)
		end)

		return
	end

	slot0_1.tfCamera.localPosition = slot10_1
	slot0_1.tfEntity.localEulerAngles = Vector3(0, slot2_1, 0)

	return existCall(slot5_1)
end

slot0_0.FocusPosInArea = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot1 then
		slot4 = pg.world_regions_data[slot1]

		slot0:FocusPos(Vector2(slot4.regions_pos[1], slot4.regions_pos[2]), slot4.regions_rotation[1], 1, slot2, slot3)
	else
		slot0:FocusPos(slot0_0.basePoint, 0, 0, slot2, slot3)
	end
end

slot0_0.SwitchArea = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = {}

	if slot2_1 and tobool(slot1_1) ~= tobool(slot0_1.nowArea) then
		table.insert(slot4_1, function (slot0)
			slot0_1:SwitchMode(slot1_1, slot2_1, slot0)
		end)
	end

	table.insert(slot4_1, function (slot0)
		setActive(slot0_1.tfAreaScene, not slot1_1)
		setActive(slot0_1.tfMapScene, slot1_1)
		setActive(slot0_1.tfMapModel, not slot1_1)
		slot0()
	end)

	slot0_1.nowArea = slot1_1

	parallelAsync({
		function (slot0)
			seriesAsync(slot4_1, slot0)
		end,
		function (slot0)
			slot0_1:FocusPosInArea(slot1_1, slot2_1, slot0)
		end
	}, function ()
		return existCall(slot3_1)
	end)
end

slot0_0.SwitchMode = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7_1
	slot4 = function(slot0_2)
		local slot2, slot1_2
		setActive(slot0_1.tfAreaScene, true)

		slot1_2 = slot0_1.tfAreaScene:GetComponent("FMultiSpriteRenderCtrl")

		slot1_2:Init()

		slot1_2.alpha = slot1_1 and 1 or 0

		slot1_2:UpdateAlpha()

		slot2 = LeanTween.value(go(slot0_1.tfAreaScene), slot1_1 and 1 or 0, slot1_1 and 0 or 1, slot0_0.baseDuration):setOnUpdate(System.Action_float(function (slot0)
			slot1_2.alpha = slot0
		end)):setOnComplete(System.Action(function ()
			slot1_2.alpha = 1

			slot1_2:UpdateAlpha()
			setActive(slot0_1.tfAreaScene, not slot1_1)

			return slot0_2()
		end)).uniqueId

		table.insert(slot0_1.twFocusIds, slot2)
		slot0_1.wsTimer:AddTween(slot2)
	end

	slot5 = function(slot0_2)
		local slot2, slot1_2
		setActive(slot0_1.tfMapScene, true)

		slot1_2 = slot0_1.tfMapScene:GetComponent("FMultiSpriteRenderCtrl")

		slot1_2:Init()

		slot1_2.alpha = slot1_1 and 0 or 1

		slot1_2:UpdateAlpha()

		slot2 = LeanTween.value(go(slot0_1.tfMapScene), slot1_1 and 0 or 1, slot1_1 and 1 or 0, slot0_0.baseDuration):setOnUpdate(System.Action_float(function (slot0)
			slot1_2.alpha = slot0
		end)):setOnComplete(System.Action(function ()
			slot1_2.alpha = 1

			slot1_2:UpdateAlpha()
			setActive(slot0_1.tfMapScene, slot1_1)

			return slot0_2()
		end)).uniqueId

		table.insert(slot0_1.twFocusIds, slot2)
		slot0_1.wsTimer:AddTween(slot2)
	end

	slot6 = function(slot0_2)
		local slot1, slot2_2
		setActive(slot0_1.tfMapModel, true)

		slot1 = {}
		slot2_2 = slot0_0.baseDuration

		table.insert(slot1, function (slot0_3)
			local slot1, slot3, slot2_3
			slot1 = slot0_1.tfModel:Find("Terrain_LOD9_perfect")
			slot2_3 = slot1:GetComponent("MeshRenderer").material

			slot2_3:SetFloat("_Invisible", slot1_1 and 1 or 0)

			slot3 = LeanTween.value(go(slot1), slot1_1 and 1 or 0, slot1_1 and 0 or 1, slot2_2):setOnUpdate(System.Action_float(function (slot0)
				slot2_3:SetFloat("_Invisible", slot0)
			end)):setOnComplete(System.Action(function ()
				slot2_3:SetFloat("_Invisible", slot1_1 and 0 or 1)
				slot0_3()
			end)).uniqueId

			table.insert(slot0_1.twFocusIds, slot3)
			slot0_1.wsTimer:AddTween(slot3)
		end)
		table.insert(slot1, function (slot0_3)
			local slot1, slot3, slot2_3
			slot1 = slot0_1.tfModel:Find("decolation_model")
			slot2_3 = slot1:GetComponent("FMultiSpriteRenderCtrl")

			slot2_3:Init()

			slot2_3.alpha = slot1_1 and 1 or 0

			slot2_3:UpdateAlpha()

			slot3 = LeanTween.value(go(slot1), slot1_1 and 1 or 0, slot1_1 and 0 or 1, slot2_2):setOnUpdate(System.Action_float(function (slot0)
				slot2_3.alpha = slot0
			end)):setOnComplete(System.Action(function ()
				slot2_3.alpha = 1

				slot2_3:UpdateAlpha()
				slot0_3()
			end)).uniqueId

			table.insert(slot0_1.twFocusIds, slot3)
			slot0_1.wsTimer:AddTween(slot3)
		end)
		parallelAsync(slot1, function ()
			setActive(slot0_1.tfMapModel, not slot1_1)

			return slot0_2()
		end)
	end

	slot7_1 = function()
		slot0_1:BreathRotate(not slot1_1)

		return existCall(slot3_1)
	end

	if slot2 then
		parallelAsync({
			slot4,
			slot5,
			slot6
		}, function ()
			return slot7_1()
		end)
	else
		return slot7_1()
	end
end

slot0_0.LowRotation = -5
slot0_0.HeightRotation = 5
slot0_0.BreathTime = 18

slot0_0.BreathRotate = function(slot0_1, slot1)
	local slot3_1, slot2_1
	if slot0_1.twRotateId then
		slot3_1 = slot0_1.twRotateId

		LeanTween.cancel(slot3_1)

		slot0_1.twRotateId = nil
	end

	if not slot1 then
		return
	end

	slot2_1 = -1

	slot3_1 = function()
		slot2_1 = -1 * slot2_1
		slot0_1.twRotateId = LeanTween.rotateY(go(slot0_1.tfEntity), slot2_1 == 1 and slot0_0.HeightRotation or slot0_0.LowRotation, slot0_0.BreathTime):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(function ()
			slot3_1()
		end)).uniqueId
	end

	slot0_1.twRotateId = LeanTween.rotateY(go(slot0_1.tfEntity), slot0_0.LowRotation, slot0_0.BreathTime / 2):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(function ()
		slot3_1()
	end)):setDelay(1).uniqueId
end

slot0_0.CheckIsTweening = function(slot0)
	while #slot0.twFocusIds > 0 and not LeanTween.isTweening(slot0.twFocusIds[1]) do
		table.remove(slot0.twFocusIds, 1)
	end

	return slot0.isTransAnim or #slot0.twFocusIds > 0
end

slot0_0.ActiveTrans = function(slot0_1, slot1_1)
	local slot5
	if not slot0_1.entranceTplDic[slot1_1.id].portCamp then
		local slot3_1, slot4_1
		slot3_1 = slot0_1.tfMapSelect
		slot3_1 = slot3_1:Find("A" .. slot1_1:GetColormaskUniqueID() .. "_2")

		setActive(slot3_1, true)

		slot4_1 = slot3_1:GetComponent("SpriteRenderer").color
		slot4_1.a = 0
		slot3_1:GetComponent("SpriteRenderer").color = slot4_1
		slot5 = LeanTween.alpha(go(slot3_1), 1, 0.3)

		slot5:setOnComplete(System.Action(function ()
			local slot0
			slot0 = LeanTween.alpha(go(slot3_1), 0, 0.2)
			slot0 = slot0:setDelay(0.1)

			slot0:setOnComplete(System.Action(function ()
				setActive(slot3_1, slot0_1.selectEntrance == slot1_1)

				slot4_1.a = 1
				slot3_1:GetComponent("SpriteRenderer").color = slot4_1
			end))
		end))
	end
end

slot0_0.DisplayTransport = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8 in pairs(slot0.atlas.transportDic) do
		if slot8 and not slot1[slot7] then
			slot3[slot7] = true
		end
	end

	slot0:UpdateTransMark(slot3, slot2)
end

slot0_0.UpdateTransMark = function(slot0_1, slot1, slot2_1)
	for slot6, slot7 in pairs(slot1) do
		if slot7 then
			slot0_1.isTransAnim = true

			slot0_1:ActiveTrans(slot0_1.atlas:GetEntrance(slot6))
		end
	end

	if slot0_1.isTransAnim then
		slot0_1.wsTimer:AddTimer(function ()
			slot0_1.isTransAnim = false

			slot2_1()
		end, 0.6):Start()
	else
		slot2_1()
	end
end

slot0_0.UpdateActiveMark = function(slot0)
	local slot1_1
	slot1_1 = nowWorld()
	slot1_1 = slot1_1:GetActiveMap()
	slot1_1 = slot1_1:CkeckTransport()

	eachChild(slot0.tfActiveMark, function (slot0)
		setActive(slot0:Find("base"), slot1_1)
		setActive(slot0:Find("limit"), not slot1_1)
	end)
end

return slot0_0
