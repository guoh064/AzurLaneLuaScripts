local slot0_0, slot1_0
slot0_0 = class("Dorm3dStockingMgr", import("view.dorm3d.Core.BaseSystem"))
slot0_0.SET_STOCKING_STATUS = "Dorm3dStockingMgr.SET_STOCKING_STATUS"
slot0_0.EXIT_STOCKING_STATUS = "Dorm3dStockingMgr.EXIT_STOCKING_STATUS"
slot0_0.GET_TIP_SHOW_INFO = "Dorm3dStockingMgr.GET_TIP_SHOW_INFO"
slot0_0.ON_BEGIN_DRAG = "Dorm3dStockingMgr.ON_BEGIN_DRAG"
slot0_0.ON_DRAG = "Dorm3dStockingMgr.ON_DRAG"
slot0_0.ON_END_DRAG = "Dorm3dStockingMgr.ON_END_DRAG"
slot0_0.ON_EXIT_TOUCH_MODE = "Dorm3dStockingMgr.ON_EXIT_TOUCH_MODE"
slot0_0.L_COLLIDERS = {
	"LeftThighCollider",
	"LeftCalfCollider",
	"LeftFootCollider"
}
slot0_0.R_COLLIDERS = {
	"RightThighCollider",
	"RightCalfCollider",
	"RightFootCollider"
}
slot0_0.UNLOCK_CONFIG = {
	[307071.0] = 1222
}
slot1_0 = nil

slot0_0.OnInit = function(slot0)
	local slot1
	slot1 = slot0:GetCurrentLadyEnv()

	if slot1 then
		for slot5, slot6 in pairs(slot1.skinIdList) do
			slot0:InitDormStocking(slot0:GetSkinDict()[slot6].ladyGameObject.transform, slot6)
		end
	end
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.SET_STOCKING_STATUS, function (slot0, slot1)
		slot0_1:SetStockingStatus(slot1)
	end)
	slot0_1:Bind(slot0_0.EXIT_STOCKING_STATUS, function (slot0)
		slot0_1:ExitStockingStatus()
	end)
	slot0_1:Bind(slot0_0.GET_TIP_SHOW_INFO, function (slot0, slot1)
		return slot0_1:GetTipShowInfo(slot1)
	end)
	slot0_1:Bind(slot0_0.ON_BEGIN_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnBeginDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_END_DRAG, function (slot0, slot1, slot2)
		slot0_1:OnEndDrag(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.ON_EXIT_TOUCH_MODE, function (slot0)
		slot0_1:OnExitTouchMode()
	end)
end

slot0_0.OnHandleNotification = function(slot0, slot1, slot2)
	local slot3
	if slot1 == GAME.APARTMENT_REPLACE_FURNITURE_DONE then
		slot3 = slot0:GetCurrentLadyEnv()

		if not slot3 then
			return
		end

		for slot7, slot8 in pairs(slot3.skinIdList) do
			slot0:InitDormStocking(slot0:GetSkinDict()[slot8].ladyGameObject.transform, slot8)
		end
	end
end

slot0_0.GetInterests = function()
	return {
		GAME.APARTMENT_REPLACE_FURNITURE_DONE
	}
end

slot0_0.OnBeginDrag = function(slot0, slot1, slot2)
	local slot4, slot6, slot7, slot8, slot9, slot10
	if slot0.blockingDrag then
		return
	end

	slot4 = CameraMgr.instance:Raycast(slot0:GetSceneRaycaster(), slot2.position):ToTable()

	if #slot4 > 0 then
		local slot5_1
		slot5_1 = slot4[1].gameObject.transform
		slot6, slot7 = table.Find(slot0_0.L_COLLIDERS, function (slot0, slot1)
			return slot5_1.name == slot1
		end)
		slot8, slot9 = table.Find(slot0_0.R_COLLIDERS, function (slot0, slot1)
			return slot5_1.name == slot1
		end)
		slot10 = slot7 and 1 or slot9 and 2 or nil

		warning(slot5_1, slot10)

		if not slot10 or slot1_0.enable_drag[slot10] == 0 or not slot0.isShow[slot10] then
			return
		end

		slot0.inDragStocking = slot10

		if slot0.inDragStocking then
			slot0.startStockingPos = GraphicsInterface.Instance:GetStockingPos(slot0.stockingTFs[slot0.inDragStocking].gameObject)
			slot0.preMax = slot0.startStockingPos
			slot0.preMin = slot0.startStockingPos

			GraphicsInterface.Instance:StockingMouseDown(slot0.stockingTFs[slot0.inDragStocking].gameObject, slot2.position, slot0.mainCamera)
		end
	end
end

slot0_0.OnDrag = function(slot0, slot1, slot2)
	if slot0.blockingDrag then
		return
	end

	if slot0.inDragStocking then
		GraphicsInterface.Instance:StockingMouseDrag(slot0.stockingTFs[slot0.inDragStocking].gameObject, slot2.position, slot0.mainCamera)

		slot3 = GraphicsInterface.Instance:GetStockingPos(slot0.stockingTFs[slot0.inDragStocking].gameObject)
		slot0.preMin = math.min(slot0.preMin, slot3)
		slot0.preMax = math.max(slot0.preMax, slot3)

		return
	end

	slot0:Emit(Dorm3dRoomTemplateScene.ON_STICK_MOVE, slot2.delta)
end

slot0_0.OnEndDrag = function(slot0, slot1, slot2)
	if slot0.blockingDrag then
		return
	end

	if slot0.inDragStocking then
		GraphicsInterface.Instance:StockingMouseUp(slot0.stockingTFs[slot0.inDragStocking].gameObject)

		slot0.endStockingPos = GraphicsInterface.Instance:GetStockingPos(slot0.stockingTFs[slot0.inDragStocking].gameObject)

		slot0:TryTriggerEvent()
		slot0:CheckStockingShow()
	end

	slot0.inDragStocking = nil
end

slot0_0.TryTriggerEvent = function(slot0)
	local slot1
	warning("TryTriggerEvent", slot0.inDragStocking, slot0.startStockingPos, slot0.endStockingPos, slot0.preMin, slot0.preMax)

	slot1 = slot0.inDragStocking
	slot1 = slot0.startStockingPos < slot0.endStockingPos and slot1 * 2 - 1 or slot1 * 2

	for slot5, slot6 in ipairs(slot0.triggerDic[slot1]) do
		if slot6:Check(slot0.endStockingPos, slot0.preMax, slot0.preMin) then
			slot7, slot8, slot9 = slot6:Trigger()

			slot0:TriggerEvent(slot7, slot8, slot9)

			break
		end
	end
end

slot0_0.TriggerEvent = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	warning("TriggerEvent", slot1, slot2_1, slot3_1)

	slot0_1.blockingDrag = true

	slot4_1 = function()
		slot0_1.blockingDrag = false

		if slot3_1 then
			slot0_1:ExitStockingStatus()
		else
			slot0_1:ResetLady()
		end
	end

	switch(slot1, {
		function ()
			slot0_1:Emit(Dorm3dRoomScene.EXTRA_DO_TALK, slot2_1[1], slot4_1)
		end
	})
end

slot0_0.CheckStockingShow = function(slot0)
	if not slot0.useHideMode then
		return
	end

	if slot0.endStockingPos <= 0.01 then
		slot0.isShow[slot0.inDragStocking] = false

		setActive(slot0.stockingTFs[slot0.inDragStocking], false)
		setActive(slot0.sceneStockingTFs[slot0.inDragStocking], true)
	end
end

slot0_0.InitStatus = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot6
	slot0_1.ladyEnv = slot0_1:GetCurrentLadyEnv()
	slot1_0 = pg.dorm3d_stocking[slot1]
	slot0_1.inDragStocking = false
	slot0_1.stockingL, slot0_1.stockingR = slot0_0.GetStockingGeo(slot0_1.ladyEnv.lady, slot1_0.skin_id)
	slot0_1.stockingTFs = {
		slot0_1.stockingL,
		slot0_1.stockingR
	}
	slot2 = slot0_1:GetMainCameraTF()
	slot0_1.mainCamera = slot2:GetComponent(typeof(Camera))
	slot3 = slot0_1.ladyEnv.lady
	slot3 = slot0_1.ladyEnv.lady
	slot0_1.tiptransforms = {
		slot3:Find(slot1_0.tip_show_path[1]),
		slot3:Find(slot1_0.tip_show_path[2])
	}
	slot4 = slot0_1.ladyEnv.lady
	slot4 = slot0_1.ladyEnv.lady
	slot4 = slot0_1.ladyEnv.lady
	slot4 = slot0_1.ladyEnv.lady
	slot6 = slot1_0.r_tip_bone_path[2]
	slot0_1.tipDirections = {
		{
			slot4:Find(slot1_0.l_tip_bone_path[1]),
			slot4:Find(slot1_0.l_tip_bone_path[2])
		},
		{
			slot4:Find(slot1_0.r_tip_bone_path[1]),
			slot4:Find(slot6)
		}
	}
	slot0_1.triggerDic = {
		{},
		{},
		{},
		{}
	}

	slot2 = function(slot0, slot1)
		local slot2, slot3, slot9
		slot2 = {}
		slot3 = {}

		for slot7, slot8 in ipairs(slot1) do
			slot9 = StockingTrigger.New(slot8)

			if slot9:GetCompareType() == 0 then
				table.insert(slot2, slot9)
			else
				table.insert(slot3, slot9)
			end
		end

		StockingTrigger.Sort(slot2)
		StockingTrigger.Sort(slot3)

		slot0_1.triggerDic[slot0 * 2 - 1] = slot2
		slot0_1.triggerDic[slot0 * 2] = slot3
	end

	for slot6, slot7 in ipairs({
		slot1_0.l_trigger,
		slot1_0.r_trigger
	}) do
		slot2(slot6, slot7)
	end

	slot0_1.inited = true
end

slot0_0.InitHideMode = function(slot0_1)
	local slot1
	slot0_1.useHideMode = slot1_0.scene_stocking_path ~= "" and #slot1_0.scene_stocking_path == 2
	slot0_1.isShow = {
		isActive(slot0_1.stockingL),
		isActive(slot0_1.stockingR)
	}

	if slot0_1.useHideMode then
		slot0_1.sceneStockingTFs = {
			slot0_1:GetSceneItem(slot1_0.scene_stocking_path[1]),
			slot0_1:GetSceneItem(slot1_0.scene_stocking_path[2])
		}

		slot1 = function(slot0_2, slot1)
			local slot2
			slot2 = GetOrAddComponent(slot1, typeof(EventTriggerListener))

			slot2:AddPointClickFunc(function (slot0, slot1)
				slot0_1.isShow[slot0_2] = true

				setActive(slot0_1.stockingTFs[slot0_2], true)
				setActive(slot0_1.sceneStockingTFs[slot0_2], false)
				GraphicsInterface.Instance:SetStockingPos(slot0_1.stockingTFs[slot0_2].gameObject, slot1_0.wear_initial_pos[slot0_2])
			end)
		end

		for slot5, slot6 in ipairs(slot0_1.sceneStockingTFs) do
			slot1(slot5, slot6)
			setActive(slot6, not slot0_1.isShow[slot5])
		end
	end
end

slot0_0.ResetLady = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetIKPointByName(slot1_0.character_position)

	assert(slot1, "找不到角色位置点 " .. slot1_0.character_position)

	slot2 = slot1:Find("StayPoint")

	slot0.ladyEnv:SetPosition(slot2.position)
	slot0.ladyEnv:SetRotation(slot2.rotation)
	slot0.ladyEnv:PlaySingleAction(slot1_0.character_action)
end

slot0_0.SetStockingStatus = function(slot0_1, slot1)
	slot0_1:InitStatus(slot1)
	slot0_1:InitHideMode()
	warning(">>>>>>>>>>> enter stocking mode <<<<<<<<<<", slot1)
	seriesAsync({
		function (slot0)
			slot0_1:Emit(RoomIKSystem.ENTER_STOCKING_IK_MODE, slot0)
		end,
		function (slot0)
			slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "stocking")
		end,
		function (slot0)
			local slot2, slot3
			slot0_1:ResetLady()
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_ACTIVE_CAMERA_BY_NAME, slot1_0.camera)

			slot2 = slot0_1:GetCameraRoot():Find(slot1_0.camera):GetComponent(typeof(Cinemachine.CinemachineFreeLook))

			if slot2 then
				slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_REGISTER_ORBITS, slot2)
			end

			slot3 = slot0_1

			slot3:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_SCENE_ANIM, slot1_0.enter_scene_anim)

			slot3 = slot0_1

			slot3:Emit(Dorm3dRoomTemplateScene.EXTRA_PLAY_ENTER_EXTRA_ITEM, slot0_1.ladyEnv, slot1_0.enter_extra_item)

			slot3 = slot0_1

			slot3:Emit(Dorm3dRoomTemplateScene.EXTRA_HIDE_SCENE_ITEM, slot1_0.hide_scene_item)
			setActive(slot0_1.ladyEnv.ladyCollider, false)
			_.each(slot0_1.ladyEnv.ladyTouchColliders, function (slot0)
				setActive(slot0, true)
			end)
			slot0()
		end
	})
end

slot0_0.ExitStockingStatus = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:Emit(Dorm3dRoomScene.EXTRA_SET_UI, slot0, "back")
		end,
		function (slot0)
			warning(">>>>>>>>>>> exit stocking mode <<<<<<<<<<")

			if slot0_1.useHideMode then
				for slot4, slot5 in ipairs(slot0_1.sceneStockingTFs) do
					GetOrAddComponent(slot5, typeof(EventTriggerListener)):RemovePointClickFunc()
				end
			end

			setActive(slot0_1.ladyEnv.ladyCollider, true)
			_.each(slot0_1.ladyEnv.ladyTouchColliders, function (slot0)
				setActive(slot0, false)
			end)
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_SCENE_ITEM_ANIMATORS)
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_RESET_TEMP_HIDE_SCENE_ITEMS)
			slot0_1:Emit(Dorm3dRoomTemplateScene.EXTRA_REVERT_CAMERA_ORBIT)
			slot0_1:Emit(RoomIKSystem.EXIT_STOCKING_IK_MODE)
			slot0()
		end
	})
end

slot0_0.OnExitTouchMode = function(slot0)
	if slot0.inited then
		slot0.inited = false
	end
end

slot0_0.GetTipShowInfo = function(slot0, slot1)
	local slot2, slot3, slot8, slot9, slot10
	slot2 = {}

	for slot6, slot7 in ipairs(slot1_0.enable_drag) do
		if slot7 == 1 then
			slot8 = {}

			slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot8, slot0.tipDirections[slot6][1].position, slot0.mainCamera)

			slot9 = {}

			slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot9, slot0.tipDirections[slot6][2].position, slot0.mainCamera)

			slot10 = {}

			slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot10, slot0.tiptransforms[slot6].position, slot0.mainCamera)
			table.insert(slot2, {
				pos = slot10.value,
				dir = slot9.value - slot8.value
			})
		end
	end

	slot3 = {}

	if slot0.useHideMode then
		for slot7, slot8 in ipairs(slot0.sceneStockingTFs) do
			if not slot0.isShow[slot7] then
				slot9 = {}

				slot0:Emit(Dorm3dRoomTemplateScene.EXTRA_GET_SCREEN_POSITION, slot9, slot8.position, slot0.mainCamera)
				table.insert(slot3, {
					pos = slot9.value
				})
			end
		end
	end

	if slot1 then
		table.insert(slot1, slot2)
		table.insert(slot1, slot3)
	end

	return slot2, slot3
end

slot0_0.GetStockingGeo = function(slot0, slot1)
	local slot2
	slot2 = pg.dorm3d_resource[slot1].stocking_geo_path

	if slot2 == "" then
		return nil, nil
	end

	return slot0:Find(slot2[1]), slot0:Find(slot2[2])
end

slot0_0.InitDormStocking = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3, slot4 = slot0:IsUnlockStocking(slot2)

	if not slot3 then
		return
	end

	slot5 = pg.dorm3d_resource[slot2].stocking_pos
	slot6, slot7 = slot0_0.GetStockingGeo(slot1, slot2)

	if slot4 then
		setActive(slot6, true)
		setActive(slot7, true)
		GraphicsInterface.Instance:SetStockingPos(slot6.gameObject, slot5[1])
		GraphicsInterface.Instance:SetStockingPos(slot7.gameObject, slot5[2])
	else
		setActive(slot6, false)
		setActive(slot7, false)

		slot8 = slot1:Find("all/body_geo"):GetComponent(typeof(SkinnedMeshRenderer))

		slot8:SetBlendShapeWeight(0, 0)
		slot8:SetBlendShapeWeight(1, 0)
	end
end

slot0_0.IsUnlockStocking = function(slot0, slot1)
	if not slot0_0.UNLOCK_CONFIG[slot1] then
		return false, false
	end

	return true, slot0:GetRoom():IsFurnitureSetIn(slot0_0.UNLOCK_CONFIG[slot1])
end

return slot0_0
