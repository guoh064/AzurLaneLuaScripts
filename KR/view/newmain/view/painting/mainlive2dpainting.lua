local slot0_0
slot0_0 = class("MainLive2dPainting", import(".MainBasePainting"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_0.super.Ctor(slot0_1, slot1, slot2)

	slot0_1.live2dContainer = slot1:Find("live2d")
	slot3 = slot0_1.live2dContainer
	slot0_1.cg = slot3:GetComponent(typeof(CanvasGroup))
	slot0_1.currentWidth = Screen.width
	slot0_1.currentHeight = Screen.height
	slot0_1.isModifyOrder = false
	slot0_1.actionWaiting = false
	slot0_1.eventTrigger = GetOrAddComponent(slot0_1.live2dContainer, typeof(EventTriggerListener))
	slot3 = slot0_1.eventTrigger

	slot3:AddPointClickFunc(function ()
		slot0_1:OnClick()
		slot0_1:TriggerPersonalTask(slot0_1.ship.groupId)
	end)
end

slot0_0.GetHalfBodyOffsetY = function(slot0)
	if not slot0:IslimitYPos() then
		return 0
	end

	return MainPaintingShift.GetHalfBodyOffsetY(slot0.container.parent, slot0.live2dContainer)
end

slot0_0.OnLoad = function(slot0_1, slot1_1)
	local slot3, slot4
	if slot0_1.live2dChar then
		slot0_1:OnUnload()
	end

	slot3 = Live2DPainting.GenerateData({
		loadPrefs = true,
		ship = slot0_1.ship,
		position = Vector3(0, 0, 100),
		parent = slot0_1.live2dContainer
	})
	slot0_1.actionWaiting = false
	slot0_1.cg.blocksRaycasts = true
	slot0_1.live2dChar = Live2DPainting.New(slot3, function (slot0)
		local slot6
		if slot0:IsDispose() then
			print("live2d已经被释放,不再初始化")

			return
		end

		if not slot0_1.live2dChar then
			slot0_1.live2dChar = slot0
		end

		slot0_1:AdJustOrderInLayer(slot0)

		if Live2dConst.l2d_bound_open then
			slot0_1:CreateL2dDragBound(slot0)
		end

		if slot0_1._initTriggerAction then
			for slot4, slot5 in ipairs(slot0_1._initTriggerAction) do
				slot6 = pg.AssistantInfo.GetAssistantEvents(slot5).action

				if slot0_1.live2dChar:checkActionExist(slot6) then
					slot0_1.live2dChar:TriggerAction(slot6)

					slot0_1._initTriggerAction = nil

					break
				end
			end

			slot0_1._initTriggerAction = nil
		end

		if slot1_1 then
			slot1_1()

			slot1_1 = nil
		end
	end)
	slot4 = getProxy(CollectionProxy)
	slot0_1.shipGroup = slot4:getShipGroup(slot0_1.ship.groupId)

	slot0_1:UpdateContainerPosition()
	slot0_1:AddScreenChangeTimer()

	slot0_1.cvLoaded = false

	slot0_1:preloadCv(function ()
		slot0_1.cvLoaded = true

		if slot0_1.pretriggerEvent then
			slot0_1:_TriggerEvent(slot0_1.pretriggerEvent)

			slot0_1.pretriggerEvent = nil
		end
	end)
end

slot0_0.ResetState = function(slot0)
	if not slot0.live2dChar then
		return
	end

	slot0.live2dChar:resetL2dData()
end

slot0_0.AdJustOrderInLayer = function(slot0, slot1)
	slot1:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
end

slot0_0.ResetOrderInLayer = function(slot0)
	if not slot0.live2dChar then
		return
	end

	slot0.live2dChar._go:GetComponent(typeof(CubismRenderController)).SortingOrder = 0
end

slot0_0.CreateL2dDragBound = function(slot0_1, slot1_1)
	local slot2
	if not slot1_1 then
		return
	end

	if not slot0_1._dragBoundsUI then
		slot0_1._dragBoundsUI = L2dBoundsUI.New()
	end

	slot1_1:SetLive2dPlayingCallback(function ()
		if slot1_1 then
			slot0_1._dragBoundsUI:ActionChange(slot1_1)
		end
	end)

	slot2 = slot0_1._dragBoundsUI

	slot2:InitUI(nil, function ()
		if slot0_1._dragBoundsUI and slot1_1 then
			slot0_1._dragBoundsUI:SetData(slot1_1:GetDragBounds(), slot0_1.ship:getSkinId())
			slot0_1._dragBoundsUI:SetParent(slot0_1.container)
			slot0_1._dragBoundsUI:ActionChange(slot1_1:GetLive2DStateData())
		end
	end)
end

slot0_0.AddScreenChangeTimer = function(slot0_1)
	slot0_1:RemoveScreenChangeTimer()

	if not slot0_1:IslimitYPos() then
		return
	end

	slot0_1.screenTimer = Timer.New(function ()
		if slot0_1.currentWidth ~= Screen.width or slot0_1.currentHeight ~= Screen.height then
			slot0_1.currentWidth = Screen.width
			slot0_1.currentHeight = Screen.height

			slot0_1:ResetContainerPosition()
			slot0_1:UpdateContainerPosition()
		end
	end, 0.5, -1)

	slot0_1.screenTimer:Start()
end

slot0_0.RemoveScreenChangeTimer = function(slot0)
	if slot0.screenTimer then
		slot0.screenTimer:Stop()

		slot0.screenTimer = nil
	end
end

slot0_0.UpdateContainerPosition = function(slot0)
	local slot1
	slot1 = nil
	slot1 = (not slot0._shift or slot0._shift:GetL2dShift()) and slot0.live2dContainer.localPosition

	if slot0:IslimitYPos() then
		slot1.y = slot0:GetHalfBodyOffsetY()
	end

	slot0.live2dContainer.localPosition = slot1
end

slot0_0.ResetContainerPosition = function(slot0)
	local slot1
	slot1 = nil

	if slot0._shift then
		slot1 = slot0._shift:GetL2dShift()
	else
		slot1 = slot0.live2dContainer.localPosition
		slot1.z = 0
	end

	if slot0:IslimitYPos() then
		slot1.y = slot0:GetHalfBodyOffsetY()
	end

	slot0.live2dContainer.localPosition = slot1
end

slot0_0.OnUnload = function(slot0)
	if slot0.live2dChar then
		print("释放live2d")
		slot0:RemoveScreenChangeTimer()
		slot0:ResetContainerPosition()

		if slot0.isModifyOrder then
			slot0.isModifyOrder = false

			slot0:ResetOrderInLayer()
		end

		slot0.cg.blocksRaycasts = false

		slot0.live2dChar:saveLive2dData()
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end

	if slot0._dragBoundsUI then
		slot0._dragBoundsUI:Dispose()

		slot0._dragBoundsUI = nil
	end
end

slot0_0.OnClick = function(slot0)
	local slot1, slot3
	slot1 = nil

	if slot0.live2dChar and slot0.live2dChar.state == Live2DPainting.STATE_INITED and not slot0.live2dChar.ignoreReact then
		if not Input.mousePosition then
			return
		end

		slot3 = slot0.live2dChar:GetTouchPart()

		if slot3 > 0 then
			slot4 = slot0:GetTouchEvent(slot3)
			slot1 = slot4[math.ceil(math.random(#slot4))]
		else
			slot4 = slot0:GetIdleEvents()
			slot1 = slot4[math.floor(math.Random(0, #slot4)) + 1]
		end
	end

	if slot1 then
		slot0:TriggerEvent(slot1)
	end
end

slot0_0._TriggerEvent = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot2_1
	if not slot0_1.cvLoaded then
		slot0_1.pretriggerEvent = slot1

		return
	end

	if not slot1 then
		return
	end

	if slot0_1.actionWaiting then
		return
	end

	slot2_1 = slot0_1:GetEventConfig(slot1)

	slot3 = function(slot0)
		if slot0 then
			if slot2_1.dialog ~= "" then
				slot0_1:DisplayWord(slot2_1.dialog)
			else
				slot0_1:TriggerNextEventAuto()
			end
		end

		slot0_1.actionWaiting = false
	end

	slot4, slot5, slot6, slot7, slot8, slot9 = ShipWordHelper.GetCvDataForShip(slot0_1.ship, slot2_1.dialog)
	slot10 = slot2_1.action
	slot11 = string.gsub(slot2_1.dialog, "main_", "main")

	if slot0_1.ship.propose and pg.character_voice[slot11] and slot0_1.shipGroup and slot0_1.shipGroup:VoiceReplayCodition(pg.character_voice[slot11]) and slot0_1.live2dChar:checkActionExist(slot10 .. "_ex") then
		slot10 = slot10 .. "_ex"
	end

	if not slot9 then
		slot0_1.actionWaiting = true

		slot3(slot0_1.live2dChar:TriggerAction(slot10))
	else
		slot0_1.actionWaiting = true

		if not slot6 or slot6 == nil or slot6 == "" or slot6 == "nil" then
			slot0_1.actionWaiting = false

			slot3(true)
		end

		if not slot0_1.live2dChar:TriggerAction(slot10, nil, nil, slot3) then
			slot0_1.actionWaiting = false
		end
	end
end

slot0_0.PlayCV = function(slot0, slot1_1, slot2, slot3, slot4)
	slot0:RemoveSeTimer()

	if slot1_1 then
		slot0.seTimer = Timer.New(function ()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/" .. slot1_1[1])
		end, slot1_1[2], 1)

		slot0.seTimer:Start()
	end

	slot0.cvLoader:Load(pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(slot0.ship:getSkinId())), slot3, slot2, slot4)
end

slot0_0.RemoveSeTimer = function(slot0)
	if slot0.seTimer then
		slot0.seTimer:Stop()

		slot0.seTimer = nil
	end
end

slot0_0.PlayChangeSkinActionIn = function(slot0, slot1)
	if slot0.live2dChar and slot0.live2dChar:IsLoaded() then
		if slot0.live2dChar:checkActionExist("change_in") then
			slot0:TriggerEvent("event_change_in")
		else
			slot0:TriggerEvent("event_login")
		end
	else
		slot0._initTriggerAction = {
			"event_change_in",
			"event_login"
		}
	end

	if slot1 and slot1.callback then
		slot1.callback({
			flag = true
		})
	end
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1)
	if slot0.live2dChar:IsLoaded() and slot0.live2dChar:checkActionExist("change_out") then
		slot0:playSkinOut(slot1)
	elseif slot1 and slot1.callback then
		slot1.callback({
			flag = true
		})
	end
end

slot0_0.UpdateBound = function(slot0)
	if not slot0._dragBoundsUI and slot0.live2dChar then
		slot0:CreateL2dDragBound(slot0.live2dChar)
		slot0._dragBoundsUI:SetVisible(Live2dConst.l2d_bound_open)
	elseif slot0._dragBoundsUI then
		if slot0._dragBoundsUI:GetDragsCount() == 0 then
			slot0._dragBoundsUI:SetData(slot0.live2dChar:GetDragBounds(), slot0.ship:getSkinId())
		end

		slot0._dragBoundsUI:SetVisible(Live2dConst.l2d_bound_open)
	end
end

slot0_0.playSkinOut = function(slot0, slot1_1)
	local slot3, slot2_1
	slot2_1 = function()
		if slot1_1 and slot1_1.callback then
			slot1_1.callback({
				flag = true
			})
		end
	end

	slot3 = slot0.live2dChar

	if not slot3:TriggerAction("change_out", function ()
	end, false, function ()
		if slot2_1 then
			slot2_1()

			slot2_1 = nil
		end
	end) and slot2_1 then
		slot2_1()

		slot2_1 = nil
	end
end

slot0_0.OnDisplayWorld = function(slot0)
end

slot0_0.OnPause = function(slot0)
	print("pause")
	slot0:RemoveScreenChangeTimer()
	slot0:ResetContainerPosition()

	slot0.actionWaiting = false

	slot0:OnUnload()
end

slot0_0.OnUpdateShip = function(slot0, slot1)
	if slot1 then
		slot0.live2dChar:updateShip(slot1)
	end
end

slot0_0.IsLoaded = function(slot0)
	if not slot0.live2dChar then
		return false
	end

	return slot0_0.super.IsLoaded(slot0)
end

slot0_0.OnResume = function(slot0_1)
	slot0_1:AddScreenChangeTimer()
	slot0_1:UpdateContainerPosition()
	onNextTick(function ()
		if slot0_1.ship then
			slot0_1:Load(slot0_1.ship)
		end
	end)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:RemoveSeTimer()
	slot0:RemoveScreenChangeTimer()

	if slot0._dragBoundsUI then
		slot0._dragBoundsUI:Dispose()

		slot0._dragBoundsUI = nil
	end

	if slot0.eventTrigger then
		ClearEventTrigger(slot0.eventTrigger)
	end
end

slot0_0.GetPaintingTransform = function(slot0)
	if slot0.live2dChar then
		return slot0.live2dChar:GetLive2dTransform()
	end

	return nil
end

slot0_0.GetOffset = function(slot0)
	return slot0.live2dContainer.localPosition.x
end

slot0_0.GetCenterPos = function(slot0)
	return slot0.live2dContainer.position
end

slot0_0.IslimitYPos = function(slot0)
	return MainPaintingShift.IsLimitYPos(slot0.ship:getPainting())
end

return slot0_0
