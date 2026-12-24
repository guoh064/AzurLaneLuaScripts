local slot0_0
slot0_0 = class("MainSpinePainting", import(".MainBasePainting"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.bgTr = slot3
	slot0.spTF = findTF(slot1, "spinePainting")
	slot0.spBg = findTF(slot3, "spinePainting")
	slot0.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
	slot0._initCallback = {}
end

slot0_0.GetCenterPos = function(slot0)
	return slot0.spTF.position
end

slot0_0.OnLoad = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = SpinePainting.GenerateData({
		ship = slot0_1.ship,
		position = Vector3(0, 0, 0),
		parent = slot0_1.spTF,
		effectParent = slot0_1.spBg
	})

	slot0_1:ClearScalePart()

	slot0_1.spinePainting = SpinePainting.New(slot2, function (slot0)
		if not slot0_1.spinePainting then
			slot0_1.spinePainting = slot0
		end

		slot0_1:AdJustOrderInLayer(slot0)
		slot0_1:InitSpecialTouch(slot0)

		for slot4, slot5 in ipairs(slot0_1._initCallback) do
			slot5()
		end

		slot0_1._initCallback = {}

		if getProxy(PlayerProxy):getFlag("login") then
			getProxy(PlayerProxy):setFlag("login", nil)
			slot0_1:TriggerEvent("event_login")
		end

		slot0_1:InitScalePart()

		if slot1_1 then
			slot1_1(slot0_1)
		end
	end)
	slot3 = slot0_1.spinePainting

	slot3:setEventTriggerCallback(function (slot0)
		slot0_1:onSpinePaintingEvent(slot0)
	end)
end

slot0_0.AdJustOrderInLayer = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = 0
	slot3 = slot0.container:GetComponent(typeof(Canvas))

	if slot3 and slot3.overrideSorting and slot3.sortingOrder ~= 0 then
		for slot8, slot9 in ipairs(slot0.spTF:GetComponentsInChildren(typeof(Canvas)):ToTable()) do
			slot9.overrideSorting = true
			slot2 = slot9.sortingOrder - slot3.sortingOrder
			slot9.sortingOrder = slot3.sortingOrder
		end
	end

	slot4 = slot0.bgTr:GetComponent(typeof(Canvas))

	if slot4 and slot4.overrideSorting and slot4.sortingOrder ~= 0 then
		for slot9, slot10 in ipairs(slot0.spBg:GetComponentsInChildren(typeof(Canvas)):ToTable()) do
			slot10.overrideSorting = true
			slot10.sortingOrder = slot10.sortingOrder - slot2
		end

		for slot10, slot11 in ipairs(slot0.spBg:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()) do
			slot11.sortingOrder = slot11.sortingOrder - slot2
		end
	end
end

slot0_0.InitSpecialTouch = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot0_1.ship:getPainting()
	slot0_1.specialClickDic = {}
	slot3 = findTF(slot1:GetSpineTransform(), "hitArea")

	if not slot3 then
		return
	end

	eachChild(slot3, function (slot0_2)
		local slot1
		if slot0_1:getDragTouchAble(slot0_2.name, slot2_1) then
			slot0_1.dragEvent = GetOrAddComponent(slot0_2, typeof(EventTriggerListener))
			slot1 = slot0_1.dragEvent

			slot1:AddPointDownFunc(function (slot0, slot1)
				slot0_1.dragActive = true
				slot0_1.dragStart = slot1.position
			end)

			slot1 = slot0_1.dragEvent

			slot1:AddPointUpFunc(function (slot0, slot1)
				local slot2, slot3, slot8, slot9
				if slot0_1.dragActive then
					slot0_1.dragActive = false
					slot0_1.dragOffset = Vector2(slot0_1.dragStart.x - slot1.position.x, slot0_1.dragStart.y - slot1.position.y)

					if math.abs(slot0_1.dragOffset.x) < 200 or math.abs(slot0_1.dragOffset.y) < 200 then
						slot0_1.dragUp = slot1.position

						if slot0_1.spinePainting:isInAction() then
							return
						end

						slot2 = nil

						if slot0_1:getDragTouchAble(slot0_2.name, slot2_1) then
							slot2 = slot0_1.spinePainting:readyDragAction(slot0_2.name, false)
						end

						if not slot2 then
							slot3 = slot0_1.uiCam:ScreenToWorldPoint(slot1.position)

							for slot7 = 1, #slot0_1.specialClickDic do
								slot8 = slot0_1.specialClickDic[slot7]
								slot9 = slot8.tf:InverseTransformPoint(slot3)

								if math.abs(slot9.x) < slot8.bound.x / 2 and math.abs(slot9.y) < slot8.bound.y / 2 then
									slot0_1:PrepareTriggerAction(slot8.name)
									slot0_1:TriggerPersonalTask(slot8.task)
								end
							end
						end
					end
				end
			end)

			slot1 = slot0_1.dragEvent

			slot1:AddDragFunc(function (slot0, slot1)
				if slot0_1.dragActive then
					if slot0_1.isDragAndZoomState then
						slot0_1.dragActive = false

						return
					end

					if slot0_1.chatting then
						slot0_1.dragActive = false

						return
					end

					slot0_1.dragOffset = Vector2(slot0_1.dragStart.x - slot1.position.x, slot0_1.dragStart.y - slot1.position.y)

					if (math.abs(slot0_1.dragOffset.x) > 200 or math.abs(slot0_1.dragOffset.y) > 200) and slot0_1.spinePainting:readyDragAction(slot0_2.name, true) then
						slot0_1.dragActive = false
					end

					slot0_1.spinePainting:OnDragMove(slot0_2.name, slot0_1.dragOffset)
				end
			end)
		else
			slot1 = slot0_1:GetSpecialTouchEvent(slot0_2.name)

			if slot1 then
				table.insert(slot0_1.specialClickDic, {
					name = slot1,
					task = slot0_1.ship.groupId,
					bound = slot0_2.sizeDelta,
					tf = slot0_2
				})
			end

			onButton(slot0_1, slot0_2, function ()
				local slot0
				if slot0_1.spinePainting:isInAction() then
					return
				end

				slot0 = slot0_1:GetSpecialTouchEvent(slot0_2.name)

				if slot0_1:getDragTouchAble(slot0_2.name, slot2_1) then
					if slot0_1.isDragAndZoomState then
						return
					end

					if slot0_1.chatting then
						return
					end

					slot0_1.spinePainting:readyDragAction(slot0_2.name, false)
				elseif slot0 and not slot0_1._asmrFlag then
					slot0_1:TriggerEvent(slot0)
					slot0_1:TriggerPersonalTask(slot0_1.ship.groupId)
				end
			end)
		end
	end)
end

slot0_0.OnPaintingFade = function(slot0, slot1)
	if slot0.spinePainting then
		slot0.spinePainting:UpdateGraphic()
	end
end

slot0_0.OnClick = function(slot0)
	if slot0.spinePainting:isInAction() or slot0._asmrFlag then
		return
	end

	slot1 = slot0:CollectTouchEvents()

	slot0:TriggerEvent(slot1[math.ceil(math.random(#slot1))])
end

slot0_0.OnEnableTimerEvent = function(slot0)
	return not slot0.spinePainting:isInAction() and not slot0._asmrFlag
end

slot0_0.PrepareTriggerAction = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	if slot0_1._asmrFlag then
		return
	end

	slot2 = nil
	slot3 = false
	slot4 = ""

	if pg.AssistantInfo.GetAssistantEvents(slot1_1) then
		slot3 = slot0_1.spinePainting:getAnimationExist(pg.AssistantInfo.GetAssistantEvents(slot1_1).action)
		slot4 = slot0_1.spinePainting:getIdleName()
	end

	if slot3 and slot4 == "normal" then
		slot5 = slot0_1.spinePainting

		slot5:SetOnceAction(slot2, nil, function ()
			slot0_1:TryToTriggerEvent(slot1_1)
		end, true)
	else
		slot0_1:TryToTriggerEvent(slot1_1)
	end
end

slot0_0.GetEventExit = function(slot0, slot1)
	slot2 = false

	if pg.AssistantInfo.GetAssistantEvents(slot1) then
		slot2 = slot0.spinePainting:getAnimationExist(pg.AssistantInfo.GetAssistantEvents(slot1).action)
	end

	return slot2
end

slot0_0.TryToTriggerEvent = function(slot0, slot1)
	slot0:_TriggerEvent(slot1)
end

slot0_0.onSpinePaintingEvent = function(slot0, slot1)
	slot0:TryToTriggerEvent(slot1)
	slot0:TriggerPersonalTask(slot0.ship.groupId)
end

slot0_0.GetPaintingTransform = function(slot0)
	if slot0.spinePainting then
		return slot0.spinePainting:GetSpineTransform()
	end

	return nil
end

slot0_0.GetPartScaleData = function(slot0)
	return pg.ship_skin_template[slot0.ship:getSkinId()].part_scale.spine
end

slot0_0.GetPartStateType = function(slot0)
	return MainPaintingView.STATE_SPINE_PAINTING
end

slot0_0.getDragTouchAble = function(slot0, slot1, slot2)
	local slot3
	slot3 = SpinePaintingConst.ship_drag_datas[slot2]

	if not slot3 then
		return false
	end

	if slot3.hit_area then
		return table.contains(slot3.hit_area, slot1)
	end

	return false
end

slot0_0.OnDisplayWorld = function(slot0, slot1)
	local slot3
	slot3 = ShipExpressionHelper.GetExpression(slot0.paintingName, slot1, slot0.ship:getCVIntimacy(), slot0.ship:getSkinId())

	if slot3 and slot3 ~= "" then
		slot0.spinePainting:SetAction(slot3, 1)
		slot0.spinePainting:displayWord(true)
	end
end

slot0_0.OnDisplayWordEnd = function(slot0)
	slot0_0.super.OnDisplayWordEnd(slot0)
	slot0.spinePainting:SetEmptyAction(1)
	slot0.spinePainting:displayWord(false)
end

slot0_0.OnLongPress = function(slot0)
	if slot0.isFoldState then
		return
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
		shipId = slot0.ship.id
	})
end

slot0_0.PlayChangeSkinActionIn = function(slot0_1, slot1_1)
	local slot3
	if slot0_1.spinePainting then
		local slot2_1
		slot2_1 = function()
			if slot1_1 and slot1_1.callback then
				slot1_1.callback({
					flag = true
				})
			end
		end

		slot3 = function()
			local slot0
			slot0 = slot0_1.spinePainting:GetDragDataConfig("change_in_hit")

			if slot0 and #slot0 > 0 then
				slot0_1.spinePainting:readyDragAction(slot0, false)
				slot2_1()
			elseif slot0_1.spinePainting:getAnimationExist("change_in") and slot0_1.spinePainting:checkActionPlayAble("change_in", false, 0) then
				slot0_1.spinePainting:SetOnceAction("change_in", nil, function ()
					slot2_1()
				end, true)
			else
				slot0_1:TriggerEvent("event_login")
				slot2_1()
			end
		end

		if slot0_1.spinePainting:getInitFlag() then
			slot3()
		else
			slot0_1:pullInitCallback(slot3)
		end
	end
end

slot0_0.pullInitCallback = function(slot0, slot1)
	table.insert(slot0._initCallback, slot1)
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1_1)
	local slot2
	if slot0.spinePainting and slot0.spinePainting:getAnimationExist("change_out") then
		if slot0.spinePainting:checkActionPlayAble("change_out", false, 0) then
			slot2 = slot0.spinePainting

			slot2:SetOnceAction("change_out", function ()
			end, function ()
				if slot1_1 and slot1_1.callback then
					slot1_1.callback({
						flag = true
					})
				end
			end, true)
		elseif slot1_1 and slot1_1.callback then
			slot1_1.callback({
				flag = true
			})
		end
	elseif slot1_1 and slot1_1.callback then
		slot1_1.callback({
			flag = true
		})
	end
end

slot0_0.OnUnload = function(slot0)
	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end

	if slot0.dragEvent then
		ClearEventTrigger(slot0.dragEvent)
	end
end

slot0_0.GetOffset = function(slot0)
	return slot0.spTF.localPosition.x
end

slot0_0.OnPause = function(slot0)
	if slot0.spinePainting then
		slot0.spinePainting:SetVisible(false)
	end
end

slot0_0.OnResume = function(slot0)
	if slot0.spinePainting then
		slot0.spinePainting:SetVisible(true)
		slot0.spinePainting:SetEmptyAction(1)
		slot0:emit(NewMainScene.PAINTING_LOAD_COMPLETE)
	end
end

return slot0_0
