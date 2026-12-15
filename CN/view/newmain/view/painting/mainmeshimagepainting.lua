local slot0_0
slot0_0 = class("MainMeshImagePainting", import(".MainBasePainting"))
slot0_0.DEFAULT_HEIGHT = 0
slot0_0.TOUCH_HEIGHT = 20
slot0_0.TOUCH_LOOP = 1
slot0_0.TOUCH_DURATION = 0.1
slot0_0.CHAT_HEIGHT = 15
slot0_0.CHAT_DURATION = 0.3
slot0_0.BREATH_HEIGHT = -10
slot0_0.BREATH_DURATION = 2.3
slot0_0.PAINTING_VARIANT_NORMAL = 0
slot0_0.PAINTING_VARIANT_EX = 1

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
end

slot0_0.StaticGetPaintingName = function(slot0)
	local slot1, slot3
	slot1 = slot0

	if checkABExist("painting/" .. slot1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot1, 0) ~= 0 then
		slot1 = slot1 .. "_n"
	end

	if HXSet.isHx() then
		return slot1
	end

	slot3 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(slot0) == slot0_0.PAINTING_VARIANT_EX

	if slot3 and not checkABExist("painting/" .. slot1 .. "_ex") then
		return slot1
	end

	return slot3 and slot1 .. "_ex" or slot1
end

slot0_0.GetPaintingName = function(slot0)
	return slot0_0.StaticGetPaintingName(slot0.paintingName)
end

slot0_0.OnLoad = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1:GetPaintingName()

	slot0_1:ClearScalePart()

	if IsNil(slot0_1.container) then
		return
	end

	slot3 = slot0_1:GetLoader()

	slot3:GetPaintingPrefab({
		slot0_1.container,
		slot2_1,
		"mainNormal"
	}, true, function (slot0)
		if slot0_1:IsExited() then
			slot0_1:Unload()

			return
		end

		slot0_1.loadPaintingName = slot2_1
		slot0_1._paintingGO = slot0

		slot0_1:InitSpecialDrag(slot0_1:InitSpecialTouch())

		if slot0_1.expression then
			ShipExpressionHelper.UpdateExpression(slot0_1._paintingGO, slot0_1.paintingName, slot0_1.expression)
		end

		slot0_1:InitScalePart()
		slot1_1()
	end)
end

slot0_0.GetCenterPos = function(slot0)
	local slot1
	if slot0:IsLoaded() then
		slot1 = slot0._paintingGO

		return slot1:TransformPoint(slot1.localPosition + Vector3((0.5 - slot1.pivot.x) * slot1.sizeDelta.x, 0, 0))
	else
		return slot0_0.super.GetCenterPos(slot0)
	end
end

slot0_0.PlayChangeSkinActionIn = function(slot0, slot1)
	if slot1 and slot1.callback then
		slot1.callback({
			flag = true
		})
	end
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1)
	if slot1 and slot1.callback then
		slot1.callback({
			flag = true
		})
	end
end

slot0_0.InitSpecialTouch = function(slot0_1)
	local slot1, slot2_1
	slot1 = findTF(slot0_1._paintingGO, "Touch")

	if not slot1 then
		return
	end

	setActive(slot1, true)

	slot2_1 = {}

	eachChild(slot1, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			slot0_1:TriggerEvent(slot0_1:GetSpecialTouchEvent(slot0_2.name))
			slot0_1:TriggerPersonalTask(slot0_1.ship.groupId)
		end)

		slot2_1[slot0_2] = slot0_2.rect
	end)

	return slot2_1
end

slot0_0.InitSpecialDrag = function(slot0_1, slot1_1)
	local slot3, slot5, slot2_1, slot4_1
	slot2_1 = findTF(slot0_1._paintingGO, "Drag")

	if not slot2_1 then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		setActive(slot2_1, false)

		return
	end

	setActive(slot2_1, true)

	slot3 = GetOrAddComponent(slot2_1, typeof(EventTriggerListener))
	slot4_1 = Vector2(0, 0)
	slot0_1.isDrag = false

	slot3:AddBeginDragFunc(function (slot0, slot1)
		slot0_1.isDrag = true
		slot4_1 = slot1.position
	end)
	slot3:AddDragEndFunc(function (slot0, slot1)
		local slot3
		slot0_1.isDrag = false
		slot3 = slot1.position - slot4_1

		if math.abs(slot3.x) > 50 or math.abs(slot3.y) > 50 then
			slot0_1:SwitchToVariant(slot2_1)
		end
	end)

	if slot1_1 and table.getCount(slot1_1) > 0 then
		slot3:AddPointUpFunc(function (slot0, slot1)
			local slot2
			if slot0_1.isDrag then
				return
			end

			slot2 = nil

			for slot6, slot7 in pairs(slot1_1) do
				if slot7:Contains(LuaHelper.ScreenToLocal(slot6, slot1.position, slot0_1.uiCamera)) then
					slot2 = slot6

					break
				end
			end

			if slot2 then
				triggerButton(slot2)
			else
				triggerButton(slot0_1.container)
			end
		end)
	end

	slot5 = GetOrAddComponent(slot2_1, "UILongPressTrigger").onLongPressed

	slot5:RemoveAllListeners()
	slot5:AddListener(function ()
		slot0_1:OnLongPress()
	end)
end

slot0_0.SwitchToVariant = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOn(false)

	slot2 = getProxy(SettingsProxy)

	slot2:SwitchMainPaintingVariantFlag(slot0_1.paintingName)
	seriesAsync({
		function (slot0)
			pg.PoolMgr.GetInstance():PreloadAsset("painting/" .. slot0_1:GetPaintingName(), "", nil, true, slot0)
		end,
		function (slot0)
			slot0_1:PlayVariantEffect(slot1_1, slot0)
		end,
		function (slot0)
			onDelayTick(slot0, 0.5)
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1

			slot1:UnloadOnlyPainting()

			slot1 = slot0_1

			slot1:Load(slot0_1.ship, function ()
			end)
			onDelayTick(slot0, 1)
		end
	}, function ()
		slot0_1:ClearEffect()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.PlayVariantEffect = function(slot0_1, slot1_1, slot2_1)
	local slot6, slot4_1, slot5_1
	slot4_1 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(slot0_1.paintingName) == slot0_0.PAINTING_VARIANT_EX
	slot5_1 = slot4_1 and "lihui_qiehuan01" or "lihui_qiehuan02"

	if slot0_1.effectRequest then
		slot0_1:GetLoader():CancelRequest(slot0_1.effectRequest)

		slot0_1.effectRequest = nil
	end

	slot6 = slot0_1:GetLoader()
	slot0_1.effectRequest = slot6:GetPrefab("ui/" .. slot5_1, "", true, function (slot0)
		pg.ViewUtils.SetLayer(slot0.transform, Layer.UI)

		slot0_1.effectGo = slot0
		slot0_1.effectGo.name = slot5_1

		if slot0_1:IsExited() then
			slot0_1:ClearEffect()

			return
		end

		setParent(slot0, slot0_1.container)

		slot0_1.effectGo.transform.position = slot1_1.position

		if slot4_1 then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_EXPLOSIVE_SKIN)
		else
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_ANTI_EXPLOSIVE_SKIN)
		end

		slot2_1()
	end)
end

slot0_0.ClearEffect = function(slot0)
	if slot0.effectTimer then
		slot0.effectTimer:Stop()

		slot0.effectTimer = nil
	end

	if slot0.effectRequest then
		slot0:GetLoader():CancelRequest(slot0.effectRequest)

		slot0.effectRequest = nil
	end
end

slot0_0.ClearSpecialDrag = function(slot0)
	local slot1
	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		return
	end

	slot1 = findTF(slot0._paintingGO, "Drag")

	if not slot1 then
		return
	end

	slot2 = GetOrAddComponent(slot1, typeof(EventTriggerListener))

	slot2:AddBeginDragFunc(nil)
	slot2:AddDragEndFunc(nil)
	slot2:AddPointUpFunc(nil)
	GetOrAddComponent(slot1, "UILongPressTrigger").onLongPressed:RemoveAllListeners()
end

slot0_0.OnClick = function(slot0)
	slot1 = slot0:CollectTouchEvents()

	slot0:TriggerEvent(slot1[math.ceil(math.random(#slot1))])
end

slot0_0.OnLongPress = function(slot0)
	if slot0.isFoldState then
		return
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
		shipId = slot0.ship.id
	})
end

slot0_0.OnEnableTimerEvent = function(slot0)
	if slot0._nextChatTime and Time.realtimeSinceStartup < slot0._nextChatTime then
		return false
	end

	return true
end

slot0_0.StartChatAnimtion = function(slot0, slot1, slot2)
	slot0_0.super.StartChatAnimtion(slot0, slot1, slot2)

	slot0._nextChatTime = Time.realtimeSinceStartup + slot1
end

slot0_0.OnDisplayWorld = function(slot0, slot1)
	slot3, slot0.expression = ShipExpressionHelper.SetExpression(slot0._paintingGO, slot0.paintingName, slot1, slot0.ship:getCVIntimacy(), slot0.ship:getSkinId())
end

slot0_0.OnTriggerEvent = function(slot0)
	slot0:Shake(slot0_0.TOUCH_HEIGHT, slot0_0.TOUCH_DURATION, slot0_0.TOUCH_LOOP)
end

slot0_0.OnTriggerEventAuto = function(slot0)
	slot0:Shake(slot0_0.CHAT_HEIGHT, slot0_0.CHAT_DURATION)
end

slot0_0.Shake = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = nil
	slot5 = slot1

	if slot4 then
		slot5 = slot1 - slot0_0.DEFAULT_HEIGHT + slot4
	end

	slot3 = slot3 or math.random(3) - 1

	if slot3 == 0 then
		return
	end

	slot6 = slot0_1._paintingGO

	if not slot6 then
		return
	end

	LeanTween.cancel(go(slot6))

	slot7 = LeanTween.moveY(rtf(slot6), slot5, 0.1)
	slot7 = slot7:setLoopPingPong(slot3)

	slot7:setOnComplete(System.Action(function ()
		slot0_1:Breath()
	end))
end

slot0_0.Breath = function(slot0)
	local slot1, slot2
	slot1 = slot0._paintingGO

	if not slot1 then
		return
	end

	print("start breath")

	slot2 = nil

	LeanTween.cancel(go(slot1))
	LeanTween.moveY(rtf(slot1), slot2 and slot2 - 10 or slot0_0.DEFAULT_HEIGHT, slot0_0.BREATH_DURATION):setLoopPingPong():setEase(LeanTweenType.easeInOutCubic):setFrom(slot2 or slot0_0.BREATH_HEIGHT)
end

slot0_0.StopBreath = function(slot0)
	local slot1
	slot1 = slot0._paintingGO

	if not slot1 then
		return
	end

	print("stop breath")
	LeanTween.cancel(go(slot1))
end

slot0_0.OnEnableOrDisableDragAndZoom = function(slot0, slot1)
	if slot1 then
		slot0:StopBreath()
	else
		slot0:Breath()
	end
end

slot0_0.OnPaintingFade = function(slot0, slot1)
	if not slot0:IsLoaded() then
		return
	end

	if slot1 then
		slot0:StopBreath()
	else
		slot0:Breath()
	end
end

slot0_0.GetPaintingTransform = function(slot0)
	return tf(slot0._paintingGO)
end

slot0_0.GetPartScaleData = function(slot0)
	return pg.ship_skin_template[slot0.ship:getSkinId()].part_scale.paint
end

slot0_0.GetPartStateType = function(slot0)
	return MainPaintingView.STATE_PAINTING
end

slot0_0.OnFold = function(slot0, slot1)
	if not slot1 then
		slot0:Breath()
	end
end

slot0_0.GetOffset = function(slot0)
	return MainPaintingView.MESH_POSITION_X_OFFSET
end

slot0_0.OnResume = function(slot0)
	checkCullResume(slot0._paintingGO)
	slot0:Breath()
	slot0:emit(NewMainScene.PAINTING_LOAD_COMPLETE)
end

slot0_0.Unload = function(slot0)
	slot0_0.super.Unload(slot0)

	slot0.expression = nil
end

slot0_0.OnUnload = function(slot0)
	local slot1
	slot0:ClearSpecialDrag()

	if slot0.loadPaintingName and slot0._paintingGO then
		slot1 = slot0._paintingGO.transform.parent.parent

		if slot1 then
			slot0:GetLoader():RemoveInst(slot1)
		else
			Destroy(slot0._paintingGO)
		end

		slot0.loadPaintingName = nil
	end
end

slot0_0.OnPause = function(slot0)
	slot0:StopBreath()
	slot0:ClearEffect()
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:ClearEffect()
end

return slot0_0
