local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("MainBasePainting", import("view.base.BaseEventLogic"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = nil

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot2)
	pg.DelegateInfo.New(slot0)

	slot0.container = slot1
	slot0.state = slot1_0
	slot5_0 = pg.AssistantInfo
	slot0.wordPosition = slot1:Find("live2d")
	slot0.cvLoader = MainCVLoader.New()
	slot0.longPressEvent = slot1:GetComponent("UILongPressTrigger").onLongPressed
	slot0.replaceWord = false
	slot0._asmrFlag = false
end

slot0_0.IsUnload = function(slot0)
	return slot0.state == slot4_0
end

slot0_0.GetCenterPos = function(slot0)
	return slot0.wordPosition.position
end

slot0_0.IsLoading = function(slot0)
	return slot0.state == slot2_0
end

slot0_0.IsLoaded = function(slot0)
	return slot0.state == slot3_0
end

slot0_0.SetOnceLoadedCall = function(slot0, slot1)
end

slot0_0.Load = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot0_1.isPuase = false
	slot0_1.isExited = false
	slot0_1.state = slot2_0
	slot0_1.ship = slot1
	slot0_1.paintingName = slot1:getPainting()
	slot3_1 = slot0_1.paintingName

	slot0_1:OnLoad(function ()
		slot0_1.state = slot3_0

		if slot0_1.triggerWhenLoaded then
			slot0_1:TriggerEventAtFirstTime()
		else
			slot0_1:TriggerNextEventAuto()
		end

		if slot2_1 and slot3_1 == slot0_1.paintingName then
			slot2_1()

			slot2_1 = nil
		end

		slot0_1:InitClickEvent()
		slot0_1:emit(NewMainScene.PAINTING_LOAD_COMPLETE)
	end)
end

slot0_0.Unload = function(slot0)
	if slot0.state == slot4_0 then
		return
	end

	slot0.state = slot4_0

	removeOnButton(slot0.container)
	slot0.longPressEvent:RemoveAllListeners()
	slot0:StopChatAnimtion()
	slot0.cvLoader:Stop()
	slot0:RemoveTimer()
	slot0:OnUnload()

	slot0.paintingName = nil

	LeanTween.cancel(slot0.container.gameObject)
end

slot0_0.UnloadOnlyPainting = function(slot0)
	slot0.state = slot4_0

	removeOnButton(slot0.container)
	slot0.longPressEvent:RemoveAllListeners()
	slot0:RemoveTimer()
	slot0:OnUnload()

	slot0.paintingName = nil
end

slot0_0.InitClickEvent = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.container, function ()
		slot0_1:OnClick()
		slot0_1:TriggerPersonalTask(slot0_1.ship.groupId)
	end)

	slot1 = slot0_1.longPressEvent

	slot1:RemoveAllListeners()

	slot1 = slot0_1.longPressEvent

	slot1:AddListener(function ()
		if slot0_1._asmrFlag then
			return
		end

		if getProxy(ContextProxy):getCurrentContext().viewComponent.__cname == "NewMainScene" then
			slot0_1:OnLongPress()
		end
	end)
end

slot0_0.TriggerPersonalTask = function(slot0, slot1)
	local slot2, slot8
	if slot0.isFoldState then
		return
	end

	slot0:TriggerInterActionTask()

	slot2 = getProxy(TaskProxy)

	for slot6, slot7 in ipairs(pg.task_data_trigger.all) do
		slot8 = pg.task_data_trigger[slot7]

		if slot8.group_id == slot1 then
			local slot9_1
			slot9_1 = slot8.task_id

			if not slot2:getFinishTaskById(slot9_1) then
				slot0:CheckStoryDownload(slot9_1, function ()
					pg.m02:sendNotification(GAME.TRIGGER_TASK, slot9_1)
				end)

				break
			end
		end
	end
end

slot0_0.TriggerInterActionTask = function(slot0)
	local slot2
	slot2 = getProxy(TaskProxy):GetFlagShipInterActionTaskList()

	if slot2 and #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			pg.m02:sendNotification(GAME.UPDATE_TASK_PROGRESS, {
				taskId = slot7.id
			})
		end
	end
end

slot0_0.CheckStoryDownload = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = {}
	slot4 = slot1

	while true do
		slot5 = pg.task_data_template[slot4]

		if slot5.story_id ~= "" then
			table.insert(slot3, slot5.story_id)
		end

		if slot5.next_task == "" or slot5.next_task == "0" then
			break
		end

		slot4 = slot4 + 1
	end

	slot5 = pg.NewStoryMgr.GetInstance()

	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = _.map(slot5:GetStoryPaintingsByNameList(slot3), function (slot0)
			return "painting/" .. slot0
		end),
		finishFunc = slot2
	})
end

slot0_0.TriggerEventAtFirstTime = function(slot0)
	if not slot0:IsLoaded() then
		slot0.triggerWhenLoaded = true

		return
	end

	slot0.triggerWhenLoaded = false

	slot0:OnFirstTimeTriggerEvent()
end

slot0_0.OnFirstTimeTriggerEvent = function(slot0_1)
	local slot1
	slot1 = getProxy(PlayerProxy)
	slot0_1._loginAction = slot1:getFlag("login")
	slot1 = getProxy(PlayerProxy)
	slot0_1._battleAction = slot1:getFlag("battle")
	slot1 = getProxy(PlayerProxy)

	slot1:setFlag("login", false)

	slot1 = getProxy(PlayerProxy)

	slot1:setFlag("battle", false)

	slot1 = function(slot0)
		slot0_1:PrepareTriggerAction(slot0)
	end

	if slot0_1._loginAction then
		slot0_1._loginAction = false

		slot1("event_login")
	elseif slot0_1._battleAction then
		slot0_1._battleAction = false

		slot1("home")
	else
		slot0_1:TriggerNextEventAuto()
	end
end

slot0_0.PrepareTriggerAction = function(slot0, slot1)
	slot0:TryToTriggerEvent(slot1)
end

slot0_0.TryToTriggerEvent = function(slot0, slot1)
	slot0:_TriggerEvent(slot1)
end

slot0_0._TriggerEvent = function(slot0, slot1)
	local slot2
	slot2 = pg.AssistantInfo.GetAssistantEvents(slot1)

	if slot2.dialog ~= "" then
		slot0:DisplayWord(slot2.dialog)
	else
		slot0:TriggerNextEventAuto()
	end
end

slot0_0.SetShift = function(slot0, slot1)
	slot0._shift = slot1
end

slot0_0.TriggerEvent = function(slot0, slot1)
	if slot0.isDragAndZoomState then
		return
	end

	if slot0.chatting then
		return
	end

	slot0:RemoveTimer()
	slot0:PrepareTriggerAction(slot1)
	slot0:OnTriggerEvent()
end

slot0_0.TriggerNextEventAuto = function(slot0_1)
	if slot0_1.isPuase or slot0_1.isExited and slot0_1._asmrFlag then
		return
	end

	slot0_1:OnEndChatting()
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:OnTimerTriggerEvent()
	end, 30, 1, true)

	slot0_1.timer:Start()
end

slot0_0.OnTimerTriggerEvent = function(slot0)
	if slot0:OnEnableTimerEvent() then
		slot1 = slot0:CollectIdleEvents(slot0.lastChatEvent)
		slot0.lastChatEvent = slot1[math.ceil(math.random(#slot1))]

		slot0:PrepareTriggerAction(slot0.lastChatEvent)
		slot0:OnTriggerEventAuto()
		slot0:RemoveTimer()
	end
end

slot0_0.SetTargetContainer = function(slot0, slot1)
	slot0._renderTargetContainer = slot1
end

slot0_0.GetTargetContainer = function(slot0)
	return slot0._renderTargetContainer and slot0._renderTargetContainer or slot0.container
end

slot0_0.OnEnableTimerEvent = function(slot0)
	return true
end

slot0_0.OnStartChatting = function(slot0)
	slot0.chatting = true
end

slot0_0.OnEndChatting = function(slot0)
	slot0.chatting = false
end

slot0_0.GetWordAndCv = function(slot0, slot1, slot2)
	slot3, slot4, slot5, slot6, slot7, slot8 = ShipWordHelper.GetCvDataForShip(slot0.ship, slot2)

	return slot3, slot4, slot5, slot6, slot7, slot8
end

slot0_0.DisplayWord = function(slot0, slot1)
	slot0:OnStartChatting()

	slot2, slot3, slot4, slot5, slot6, slot7 = slot0:GetWordAndCv(slot0.ship, slot1)

	if not slot4 or slot4 == nil or slot4 == "" or slot4 == "nil" then
		slot0:OnEndChatting()
		slot0:OnDisplayWordEnd()

		return
	end

	slot0:OnDisplayWorld(slot1)

	if slot0._asmrFlag then
		slot0:emit(MainAsmrChatView.SET_CONTENT, slot1, slot4)
	else
		slot0:emit(MainWordView.SET_CONTENT, slot1, slot4)
	end

	slot0:PlayCvAndAnimation(slot6, slot5, slot3)
end

slot0_0.PlayCvAndAnimation = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	if getProxy(ContextProxy):getContextByMediator(NewShipMediator) then
		slot0_1:OnEndChatting()

		return
	end

	slot4_1 = -1

	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot3_1 or not not pg.NewStoryMgr.GetInstance():IsRunning() then
				slot0_2()

				return
			end

			slot1 = slot0_1

			slot1:PlayCV(slot1_1, slot2_1, slot3_1, function (slot0)
				slot4_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:StartChatAnimtion(slot4_1, slot0)
		end
	}, function ()
		slot0_1:OnDisplayWordEnd()
	end)
end

slot0_0.OnDisplayWordEnd = function(slot0)
	slot0:TriggerNextEventAuto()
end

slot0_0.PlayCV = function(slot0, slot1, slot2, slot3, slot4)
	slot0.cvLoader:Load(pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(slot0.ship:getSkinId())), slot3, 0, slot4)
end

slot0_0.preloadCv = function(slot0, slot1)
	slot0.cvLoader:preloadCv(pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(slot0.ship:getSkinId())), slot1)
end

slot0_0.OnAsmrTurnning = function(slot0, slot1)
	slot0._asmrFlag = slot1
end

slot0_0.setReplaceWord = function(slot0, slot1)
	slot0.replaceWord = slot1
end

slot0_0.getReplaceWord = function(slot0)
	return slot0.replaceWord
end

slot0_0.StartChatAnimtion = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = 0.3
	slot4 = 0
	slot4 = slot1 > slot4 and slot1 or 3

	if slot0_1._asmrFlag then
		slot0_1:emit(MainAsmrChatView.START_CHAT, slot3, slot4)
	else
		slot0_1:emit(MainWordView.START_ANIMATION, slot3, slot4)
	end

	slot0_1:AddCharTimer(function ()
		if slot0_1:IsUnload() then
			return
		end

		slot2_1()
	end, slot3 * 3 + slot4)
end

slot0_0.AddCharTimer = function(slot0, slot1, slot2)
	slot0:RemoveChatTimer()

	slot0.chatTimer = Timer.New(slot1, slot2, 1)

	slot0.chatTimer:Start()
end

slot0_0.RemoveChatTimer = function(slot0)
	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end
end

slot0_0.StopChatAnimtion = function(slot0)
	if not slot0._asmrFlag then
		slot0:emit(MainWordView.STOP_ANIMATION)
	end

	slot0:OnEndChatting()
end

slot0_0.OnStopVoice = function(slot0)
	slot0.cvLoader:Stop()
end

slot0_0.CollectIdleEvents = function(slot0, slot1)
	local slot2
	slot2 = {}

	if getProxy(EventProxy):hasFinishState() and slot1 ~= "event_complete" then
		table.insert(slot2, "event_complete")
	else
		if getProxy(TaskProxy):getCanReceiveCount() > 0 and slot1 ~= "mission_complete" then
			table.insert(slot2, "mission_complete")
		end

		if getProxy(MailProxy):GetUnreadCount() > 0 and slot1 ~= "mail" then
			table.insert(slot2, "mail")
		end

		if #slot2 == 0 then
			slot2 = slot5_0.GetShipMainEvents(slot0.ship:getSkinId(), slot0.ship:getCVIntimacy())

			if getProxy(TaskProxy):getNotFinishCount() and getProxy(TaskProxy):getNotFinishCount() > 0 and slot1 ~= "mission" then
				table.insert(slot2, "mission")
			end
		end
	end

	return slot2
end

slot0_0.CollectTouchEvents = function(slot0)
	local slot1
	slot1 = slot0.ship:getCVIntimacy()

	return slot5_0.filterAssistantEvents(slot5_0.GetShipTouchEvents(slot0.ship:getSkinId(), slot1), slot0.ship:getSkinId(), slot1)
end

slot0_0.GetTouchEvent = function(slot0, slot1)
	local slot2
	slot2 = slot0.ship:getCVIntimacy()

	return slot5_0.filterAssistantEvents(slot5_0.getAssistantTouchEvents(slot1, slot0.ship:getSkinId()), slot0.ship:getSkinId(), 0)
end

slot0_0.GetIdleEvents = function(slot0)
	local slot1
	slot1 = slot0.ship:getCVIntimacy()

	return slot5_0.filterAssistantEvents(slot5_0.GetShipMainEvents(slot0.ship:getSkinId(), 0), slot0.ship:getSkinId(), 0)
end

slot0_0.GetEventConfig = function(slot0, slot1)
	return pg.AssistantInfo.GetAssistantEvents(slot1)
end

slot0_0.GetSpecialTouchEvent = function(slot0, slot1)
	return slot5_0.getPaintingTouchEvents(slot1)
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.IsExited = function(slot0)
	return slot0.isExited
end

slot0_0.Fold = function(slot0, slot1, slot2)
	slot0.isFoldState = slot1

	slot0:RemoveMoveTimer()
	slot0:OnFold(slot1)
end

slot0_0.RemoveMoveTimer = function(slot0)
	if slot0.moveTimer then
		slot0.moveTimer:Stop()

		slot0.moveTimer = nil
	end
end

slot0_0.EnableOrDisableMove = function(slot0, slot1)
	slot0.isDragAndZoomState = slot1

	slot0:RemoveMoveTimer()

	if slot1 then
		slot0:StopChatAnimtion()
		slot0:RemoveTimer()
		slot0.cvLoader:Stop()
	else
		slot0:TriggerNextEventAuto()
	end

	slot0:OnEnableOrDisableDragAndZoom(slot1)
end

slot0_0.GetOffset = function(slot0)
	return 0
end

slot0_0.UpdateBound = function(slot0)
end

slot0_0.IslimitYPos = function(slot0)
	return false
end

slot0_0.PlayChangeSkinActionIn = function(slot0, slot1)
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1)
end

slot0_0.PauseForSilent = function(slot0)
	if SettingsMainScenePanel.IsEnableFlagShipInteraction() then
		return
	end

	if slot0:IsLoaded() then
		slot0:_Pause()
	end
end

slot0_0._Pause = function(slot0)
	slot0.isPuase = true

	slot0:RemoveMoveTimer()
	slot0:StopChatAnimtion()
	slot0:RemoveChatTimer()
	slot0:RemoveTimer()
	slot0.cvLoader:Stop()
end

slot0_0.Pause = function(slot0)
	slot0:_Pause()
	slot0:OnPause()
end

slot0_0.ResumeForSilent = function(slot0)
	if SettingsMainScenePanel.IsEnableFlagShipInteraction() then
		return
	end

	if slot0:IsLoaded() then
		slot0:_Resume()
	end
end

slot0_0._Resume = function(slot0)
	slot0.isPuase = false

	slot0:TriggerNextEventAuto()
end

slot0_0.Resume = function(slot0)
	slot0:_Resume()
	slot0:OnResume()
end

slot0_0.updateShip = function(slot0, slot1)
	if slot1 and slot0.ship.id == slot1.id then
		slot0.ship = slot1
	end

	slot0:OnUpdateShip(slot1)
end

slot0_0.OnUpdateShip = function(slot0, slot1)
end

slot0_0.OnPaintingFade = function(slot0, slot1)
end

slot0_0.InitScalePart = function(slot0_1)
	local slot1, slot2, slot9
	slot1 = slot0_1:GetPartScaleData()

	if slot1 and #slot1 > 0 then
		slot0_1.partScaleList = {}
		slot0_1.partScaleSelectList = {}
		slot2 = slot0_1:GetPaintingTransform()

		if slot2 then
			for slot6, slot7_1 in ipairs(slot1) do
				local slot8_1
				slot8_1 = findTF(slot2, slot7_1)

				if slot8_1 then
					local slot10_1
					slot9 = GetOrAddComponent(slot8_1, typeof(PinchZoom))
					slot9.enabled = false
					slot10_1 = nil
					slot10_1 = slot0_1:GetLoader():GetPrefab("ui/mainuiscalepart", "", false, function (slot0)
						SetParent(slot0, slot8_1)
						setActive(slot0, false)
						table.insert(slot0_1.partScaleSelectList, {
							tf = tf(slot0),
							name = slot7_1
						})
						slot0_1:GetLoader():RegisterInst(slot0, slot10_1)
					end)

					onButton(slot0_1._event, slot8_1, function ()
						if slot0_1.partScaleFlag then
							slot0_1.selectPartName = slot7_1

							slot0_1:updateSelectPartScale()
						end
					end)
					slot0_1:ResetPartScale(true)
					table.insert(slot0_1.partScaleList, {
						name = slot7_1,
						tf = slot8_1,
						com = slot9
					})
				end
			end
		end
	end
end

slot0_0.updatePartCotent = function(slot0, slot1)
	for slot5 = 1, #slot0.partScaleSelectList do
		if slot1 then
			slot0:emit(NewMainScene.SET_SCALE_PART_CONTENT, slot0.partScaleSelectList[slot5].tf)
		else
			setParent(slot0.partScaleSelectList[slot5].tf, slot0:GetPaintingTransform(), true)
		end
	end
end

slot0_0.updateSelectPartScale = function(slot0)
	local slot5
	for slot4 = 1, #slot0.partScaleList do
		slot5 = slot0.partScaleList[slot4]
		slot5.com.enabled = slot0.partScaleFlag and slot5.name == slot0.selectPartName

		setActive(slot0.partScaleSelectList[slot4].tf, slot0.partScaleFlag and slot0.partScaleSelectList[slot4].name == slot0.selectPartName)
	end
end

slot0_0.ClearScalePart = function(slot0)
	if slot0.partScaleList and #slot0.partScaleList > 0 then
		for slot4 = 1, #slot0.partScaleList do
			if slot0.partScaleList[slot4].tf then
				removeOnButton(slot0.partScaleList[slot4].tf)
			end
		end

		slot0.partScaleList = nil
	end

	if slot0.partScaleSelectList and #slot0.partScaleSelectList > 0 then
		for slot4 = 1, #slot0.partScaleSelectList do
			if slot0.partScaleSelectList[slot4].tf then
				slot0:GetLoader():RemoveInst(go(slot0.partScaleSelectList[slot4].tf))
			end
		end

		slot0.partScaleSelectList = nil
	end
end

slot0_0.OnEnablePartScale = function(slot0, slot1)
	if slot0.partScaleList then
		slot0.partScaleFlag = slot1
		slot0.selectPartName = nil

		for slot5 = 1, #slot0.partScaleList do
			GetOrAddComponent(slot0.partScaleList[slot5].tf, typeof(CanvasGroup)).blocksRaycasts = slot1
		end

		slot0:updateSelectPartScale()
		slot0:updatePartCotent(slot1)

		if not slot1 then
			slot0:ResetPartScale(true)
		end
	end
end

slot0_0.ResetPartScale = function(slot0, slot1)
	local slot8
	if slot0.partScaleList and #slot0.partScaleList > 0 then
		for slot5 = 1, #slot0.partScaleList do
			slot6 = slot0.partScaleList[slot5].tf
			slot7 = slot0.partScaleList[slot5].name
			slot8 = slot1 and getProxy(SettingsProxy):getSkinScaleSetting(slot0.ship, slot0:GetPartStateType(), slot7)
			slot8 = slot8 or 1
			slot6.localScale = Vector3(slot8, slot8, slot8)
		end
	end
end

slot0_0.SavePartScaleData = function(slot0)
	if not slot0.partScaleList or #slot0.partScaleList == 0 then
		return
	end

	if not slot0.ship then
		return
	end

	for slot4 = 1, #slot0.partScaleList do
		slot5 = slot0.partScaleList[slot4]

		getProxy(SettingsProxy):setSkinScaleSetting(slot0.ship, slot0:GetPartStateType(), slot5.name, slot5.tf.localScale.x)
	end
end

slot0_0.GetPaintingTransform = function(slot0)
	return nil
end

slot0_0.GetPartScaleData = function(slot0)
	return nil
end

slot0_0.GetPartStateType = function(slot0)
end

slot0_0.Dispose = function(slot0)
	slot0._renderTargetContainer = nil

	slot0:disposeEvent()

	slot0.isExited = true

	pg.DelegateInfo.Dispose(slot0)

	if slot0.state == slot3_0 then
		slot0:UnLoad()
	end

	slot0.cvLoader:Dispose()

	slot0.cvLoader = nil
	slot0.triggerWhenLoaded = false

	slot0:RemoveTimer()
	slot0:RemoveMoveTimer()
	slot0:RemoveChatTimer()
	slot0:ClearScalePart()
end

slot0_0.OnLoad = function(slot0, slot1)
	slot1()
end

slot0_0.OnUnload = function(slot0)
end

slot0_0.OnClick = function(slot0)
end

slot0_0.OnLongPress = function(slot0)
end

slot0_0.OnTriggerEvent = function(slot0)
end

slot0_0.OnTriggerEventAuto = function(slot0)
end

slot0_0.OnDisplayWorld = function(slot0, slot1)
end

slot0_0.OnFold = function(slot0, slot1)
end

slot0_0.OnEnableOrDisableDragAndZoom = function(slot0, slot1)
end

slot0_0.OnPause = function(slot0)
end

slot0_0.OnResume = function(slot0)
end

return slot0_0
