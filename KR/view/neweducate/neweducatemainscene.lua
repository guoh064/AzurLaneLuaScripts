local slot0_0
slot0_0 = class("NewEducateMainScene", import("view.newEducate.base.NewEducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewEducateMainUI"
end

slot0_0.PlayBGM = function(slot0)
	local slot1
	slot1 = slot0.contextData.char:GetBgm()

	if slot1 then
		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1)
	end
end

slot0_0.init = function(slot0)
	slot0.rootTF = slot0._tf:Find("root")
	slot0.mainAnim = slot0.rootTF:GetComponent(typeof(Animation))
	slot0.bgTF = slot0.rootTF:Find("bg")
	slot0.paintTF = slot0.rootTF:Find("painting")
	slot0.dialogueTF = slot0.rootTF:Find("main/dialogue")
	slot0.dialogueContent = slot0.dialogueTF:Find("content")

	setActive(slot0.dialogueTF, false)
	setActive(slot0.dialogueTF:Find("arrows"), false)

	slot0.topicBtn = slot0.rootTF:Find("main/topic")

	setActive(slot0.topicBtn, false)

	slot0.mindBtn = slot0.rootTF:Find("main/mind")

	setActive(slot0.mindBtn, false)

	slot0.adaptTF = slot0.rootTF:Find("adapt")
	slot0.favorTF = slot0.adaptTF:Find("favor")
	slot0.normalBtns = slot0.adaptTF:Find("normal")
	slot0.scheduleBtn = slot0.normalBtns:Find("schedule")
	slot0.mapBtn = slot0.normalBtns:Find("map")
	slot0.endingBtn = slot0.adaptTF:Find("ending")
	slot0.resetInEndlessBtn = slot0.adaptTF:Find("reset_endless")
	slot0.resetBtns = slot0.adaptTF:Find("reset")
	slot0.resetBtn = slot0.resetBtns:Find("reset")
	slot0.endlessBtn = slot0.resetBtns:Find("endless")
	slot0.topPanel = NewEducateTopPanel.New(slot0.adaptTF, slot0.event, setmetatable({
		hideBlurBg = true
	}, {
		__index = slot0.contextData
	}))

	slot0.topPanel:RegisterView(slot0)

	slot0.infoPanel = NewEducateInfoPanel.New(slot0.adaptTF, slot0.event, slot0.contextData)

	slot0.infoPanel:RegisterView(slot0)

	slot0.roundTipPanel = NewEducateRoundTipPanel.New(slot0.adaptTF, slot0.event, slot0.contextData)

	slot0.roundTipPanel:RegisterView(slot0)

	slot0.assessPanel = NewEducateAssessPanel.New(slot0.adaptTF, slot0.event, slot0.contextData)

	slot0.assessPanel:RegisterView(slot0)

	slot0.favorPanel = NewEducateFavorPanel.New(slot0.adaptTF, slot0.event, slot0.contextData)

	slot0.favorPanel:RegisterView(slot0)

	slot0.personalityTipPanel = NewEducatePersonalityTipPanel.New(slot0.adaptTF, slot0.event, slot0.contextData)

	slot0.personalityTipPanel:RegisterView(slot0)

	slot0.nodePanel = NewEducateNodePanel.New(slot0.adaptTF, slot0.event, setmetatable({
		view = slot0
	}, {
		__index = slot0.contextData
	}))

	slot0.nodePanel:RegisterView(slot0)
end

slot0_0.didEnter = function(slot0_1)
	LoadImageSpriteAsync("neweducateicon/" .. slot0_1.contextData.char:getConfig("child2_data_personality_icon")[2], "", slot0_1.mindBtn, true)
	onButton(slot0_1, slot0_1.paintTF:Find("fitter"), function ()
		slot0_1:ShowDialogue()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mindBtn, function ()
		if slot0_1.contextData.char:GetFSM():CheckPriorityStystem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

			return
		end

		setActive(slot0_1.mindBtn, false)
		slot0_1:emit(NewEducateMainMediator.ON_SELECT_MIND, function ()
			slot0_1:SeriesCheck()
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.favorTF, function ()
		if slot0_1.contextData.char:GetFSM():CheckPriorityStystem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

			return
		end

		slot0_1.favorPanel:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.scheduleBtn, function ()
		if slot0_1.contextData.char:GetFSM():CheckPriorityStystem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

			return
		end

		slot0_1:emit(slot0_0.GO_SCENE, SCENE.NEW_EDUCATE_SCHEDULE, {
			scheduleDataTable = slot0_1.contextData.scheduleDataTable
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mapBtn, function ()
		if slot0_1.contextData.char:GetFSM():CheckPriorityStystem() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

			return
		end

		if not slot0_1.contextData.char:IsUnlock("out") then
			return
		end

		slot0_1:emit(slot0_0.GO_SCENE, SCENE.NEW_EDUCATE_MAP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endingBtn, function ()
		slot0_1:OnEndingClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		slot0_1:OnClickResetBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetInEndlessBtn, function ()
		slot0_1:OnClickResetInEndlessBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endlessBtn, function ()
		slot0_1:OnClickEndlessBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topicBtn, function ()
		local slot0
		setActive(slot0_1.topicBtn, false)

		slot0 = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.TOPIC):GetTopics()

		if slot0[1] then
			slot0_1:emit(NewEducateMainMediator.ON_SELECT_TOPIC, slot0[1])
		end
	end, SFX_PANEL)
	slot0_1:UpdatePaintingUI()
	slot0_1:UpdateFavorInfo()
	slot0_1:UpdateUnlockUI()

	slot0_1.contextData.scheduleDataTable = slot0_1.contextData.scheduleDataTable or {}

	seriesAsync({
		function (slot0)
			slot0_1:CheckNewChar(slot0)
		end
	}, function ()
		local slot0
		if slot0_1.contextData.scheduleDataTable.OnScheduleDone then
			slot0 = slot0_1.contextData.scheduleDataTable.OnScheduleDone
			slot0_1.contextData.scheduleDataTable.OnScheduleDone = nil

			if #slot0.drops == 0 then
				existCall(slot0.callback)
			else
				slot0_1:emit(NewEducateBaseUI.ON_DROP, {
					items = slot0.drops,
					removeFunc = slot0.callback
				})
			end
		else
			slot0_1:SeriesCheck()
		end
	end)

	slot0_1.newRoundDrops = {}
end

slot0_0._loadSubViews = function(slot0)
	slot0.topPanel:Load()
	slot0.infoPanel:Load()
end

slot0_0.SeriesCheck = function(slot0_1)
	local slot1
	slot1 = {}

	table.insert(slot1, function (slot0)
		slot0_1:CheckFavorUpgrade(slot0)
	end)
	seriesAsync(slot1, function ()
		slot0_1:CheckFSM()
	end)
end

slot0_0.UpdatePaintingUI = function(slot0)
	setImageSprite(slot0.bgTF, LoadSprite("bg/" .. slot0.contextData.char:GetRoundData():getConfig("main_background")), false)

	slot0.paintingName = slot0.contextData.char:GetPaintingName()

	slot0._loader:GetPaintingPrefab({
		slot0.paintTF,
		slot0.paintingName,
		"yangcheng"
	}, false, nil)

	slot0.wordList, slot0.faceList = slot0.contextData.char:GetMainDialogueInfo()
end

slot0_0.HideDialogueUI = function(slot0)
	slot0.isShowInfoPanel = slot0.infoPanel:isShowing() and slot0.infoPanel:IsShowPanel()

	slot0.infoPanel:ExecuteAction("HidePanel")
	slot0.topPanel:ExecuteAction("PlayHide")
	slot0.mainAnim:Play("anim_educate_mainui_icon_hide")
end

slot0_0.ShowDialogueUI = function(slot0)
	if slot0.isShowInfoPanel then
		slot0.infoPanel:ExecuteAction("ShowPanel")
	end

	slot0.topPanel:ExecuteAction("PlayShow")
	slot0.mainAnim:Play("anim_educate_mainui_icon_show")
end

slot0_0.UpdatePaintingFace = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	if slot0.paintTF:Find("fitter").childCount == 0 then
		return
	end

	slot2 = slot0.paintTF:Find("fitter"):GetChild(0):Find("face")

	if slot1 == 0 then
		if slot2 then
			setActive(slot2, false)
		end

		slot0:ShowDialogueUI()

		return
	end

	slot3 = pg.child2_node[slot1]

	if slot3.type == NewEducateNodePanel.NODE_TYPE.MAIN_TEXT then
		slot5 = pg.child2_word[slot3.text].main_character_face

		if slot5 == 0 then
			if slot2 then
				setActive(slot2, false)
			end
		else
			slot6 = LoadSprite("paintingface/" .. slot0.paintingName, slot5)

			if slot2 and slot6 then
				setImageSprite(slot2, slot6)
				setActive(slot2, true)
			end
		end
	end
end

slot0_0.ShowDialogue = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	if LeanTween.isTweening(slot0_1.dialogueTF) then
		return
	end

	slot1 = math.random(#slot0_1.wordList)

	setText(slot0_1.dialogueContent, string.gsub(pg.child2_word[slot0_1.wordList[slot1]].word, "$1", slot0_1.contextData.char:GetCallName()))

	slot3 = LoadSprite("paintingface/" .. slot0_1.paintingName, slot0_1.faceList[slot1])
	slot4_1 = slot0_1.paintTF:Find("fitter"):GetChild(0):Find("face")

	if slot4_1 and slot3 then
		setImageSprite(slot4_1, slot3)
		setActive(slot4_1, true)
	end

	slot0_1.dialogueTF.localScale = Vector3.zero

	setActive(slot0_1.dialogueTF, true)

	slot5 = LeanTween.scale(slot0_1.dialogueTF, Vector3.one, 0.3)
	slot5 = slot5:setEase(LeanTweenType.easeOutBack)

	slot5:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.scale(slot0_1.dialogueTF, Vector3.zero, 0.3)
		slot0 = slot0:setEase(LeanTweenType.easeInBack)
		slot0 = slot0:setDelay(3)

		slot0:setOnComplete(System.Action(function ()
			setActive(slot0_1.dialogueTF, false)

			if slot4_1 then
				setActive(slot4_1, false)
			end
		end))
	end))
end

slot0_0.UpdataTopicAndMind = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.contextData.char:GetFSM()
	slot2 = slot0.contextData.char:GetRoundData()
	slot3 = slot1:GetState(NewEducateFSM.SYSTEM.TOPIC)

	if slot2:IsTemp() or slot3 and slot3:IsFinish() then
		setActive(slot0.topicBtn, false)
	else
		setActive(slot0.topicBtn, true)
	end

	slot4 = slot2:getConfig("main_event_chat_node_id")

	if slot4 ~= "" and #slot4 > 0 and not slot2:IsTemp() then
		setActive(slot0.mindBtn, not slot1:GetState(NewEducateFSM.SYSTEM.MIND))
	else
		setActive(slot0.mindBtn, false)
	end
end

slot0_0.CheckNewChar = function(slot0_1, slot1_1)
	local slot3
	if slot0_1.contextData.char:GetCallName() == "" then
		local slot2_1
		setActive(slot0_1._tf, false)

		slot2_1 = slot0_1.contextData.char
		slot2_1 = slot2_1:getConfig("special_memory")
		slot3 = {}

		table.insert(slot3, function (slot0)
			NewEducateHelper.PlaySpecialStoryList(slot2_1.pre_name, slot0, true)
		end)
		table.insert(slot3, function (slot0)
			slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
				mediator = NewEducateSetCallediator,
				viewComponent = NewEducateSetCallLayer,
				data = {
					callback = slot0
				}
			}))
		end)
		table.insert(slot3, function (slot0)
			NewEducateHelper.PlaySpecialStoryList(slot2_1.after_name, slot0, true)
		end)

		slot0_1.lockBackPressed = true

		seriesAsync(slot3, function ()
			setActive(slot0_1._tf, true)
			slot0_1:_loadSubViews()
			slot1_1()

			slot0_1.lockBackPressed = false
		end)

		return
	end

	slot0_1:_loadSubViews()
	slot1_1()
end

slot0_0.UpdateFavorInfo = function(slot0)
	setText(slot0.favorTF:Find("Text"), "Lv" .. slot0.contextData.char:GetFavorInfo().lv)
end

slot0_0.CheckFavorUpgrade = function(slot0, slot1)
	if slot0.contextData.char:CheckFavor() then
		slot0:emit(NewEducateMainMediator.ON_UPGRADE_FAVOR, slot1)
	else
		existCall(slot1)
	end
end

slot0_0.CheckFSM = function(slot0)
	if slot0.contextData.char:GetFSM():CheckPriorityStystem() then
		slot0:emit(slot0_0.ON_PRIORITY_STATE)
	else
		slot0:CheckGameFSM()
	end
end

slot0_0.CheckGameFSM = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.char
	slot1 = slot1:GetFSM()
	slot2 = slot1:CheckStystem()

	warning("CheckGameFSM", slot1:GetSystemNo() .. "->" .. slot2)
	slot0_1:UpdateStateUI(slot2)
	switch(slot2, {
		[NewEducateFSM.SYSTEM.EVENT] = function ()
			slot0_1:EventHandler()
		end,
		[NewEducateFSM.SYSTEM.TALENT] = function ()
			slot0_1:TalentHandler()
		end,
		[NewEducateFSM.SYSTEM.TOPIC] = function ()
			slot0_1:TopicHandler()
		end,
		[NewEducateFSM.SYSTEM.MAP] = function ()
			slot0_1:MapHandler()
		end,
		[NewEducateFSM.SYSTEM.PLAN] = function ()
			slot0_1:PlanHandler()
		end,
		[NewEducateFSM.SYSTEM.ASSESS] = function ()
			slot0_1:AssessHandler()
		end,
		[NewEducateFSM.SYSTEM.PHASE] = function ()
			slot0_1:StageHandler()
		end,
		[NewEducateFSM.SYSTEM.ENDING] = function ()
			slot0_1:EndingHandler()
		end,
		[NewEducateFSM.SYSTEM.MIND] = function ()
			slot0_1:MindHandler()
		end,
		[NewEducateFSM.SYSTEM.CHOOSE] = function ()
			slot0_1:ChooseHandler()
		end,
		[NewEducateFSM.SYSTEM.FAIL] = function ()
			slot0_1:FailHandler()
		end
	}, function ()
		assert(false, "不合法FSM状态")
	end)
end

slot0_0.OnReset = function(slot0_1)
	local slot1, slot2
	slot0_1:HideDialogueUI()

	slot1 = slot0_1.infoPanel

	slot1:ExecuteAction("Hide")

	slot2 = getProxy(NewEducateProxy)
	slot0_1.contextData.char = slot2:GetCurChar()

	setActive(slot0_1.topicBtn, false)
	setActive(slot0_1.mindBtn, false)

	slot1 = slot0_1.infoPanel

	slot1:ExecuteAction("Flush")

	slot1 = slot0_1.topPanel

	slot1:ExecuteAction("Flush", NewEducateFSM.SYSTEM.INIT)
	slot0_1:UpdatePaintingUI()
	slot0_1:UpdateUnlockUI()
	seriesAsync({
		function (slot0)
			slot0_1:CheckNewChar(slot0)
		end
	}, function ()
		slot0_1:ShowDialogueUI()
		slot0_1.infoPanel:ExecuteAction("Show")
		slot0_1:SeriesCheck()
	end)
end

slot0_0.UpdateStateUI = function(slot0, slot1)
	slot0:UpdateBtns(slot1)
	slot0.topPanel:ExecuteAction("FlushProgress", slot1)
end

slot0_0.UpdateBtns = function(slot0, slot1)
	local slot2, slot3, slot6
	setActive(slot0.endingBtn, false)
	setActive(slot0.resetBtns, false)
	setActive(slot0.endlessBtn, false)

	slot2 = slot0.contextData.char:GetRoundData()

	setActive(slot0.resetInEndlessBtn, slot2:IsEndless())
	setActive(slot0.normalBtns, slot1 ~= NewEducateFSM.SYSTEM.ENDING and not slot2:IsEndlessFail())

	slot3 = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP)
	slot5 = slot0.mapBtn
	slot6 = slot5

	setActive(slot5.Find(slot6, "tip"), slot3 and slot3:IsSpecial())
end

slot0_0.AddNewRoundDrops = function(slot0, slot1)
	slot0.newRoundDrops = slot1
end

slot0_0.ContinuePlayNode = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_0.ON_BOX, {
				hideClose = true,
				content = i18n("child2_replay_tip"),
				noText = i18n("child2_replay_clear"),
				yesText = i18n("child2_replay_continue"),
				onYes = slot0,
				onNo = function ()
					slot0_1:emit(NewEducateMainMediator.ON_CLEAR_NODE_CHAIN)
				end
			})
		end
	}, function ()
		slot0_1:OnNodeStart(slot0_1.contextData.char:GetFSM():GetCurNode())
	end)
end

slot0_0.EventHandler = function(slot0_1)
	if slot0_1.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0_1:ContinuePlayNode()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1.roundTipPanel:ExecuteAction("Show", slot0)
		end,
		function (slot0)
			if #slot0_1.newRoundDrops > 0 then
				slot0_1:emit(NewEducateBaseUI.ON_DROP, {
					items = slot0_1.newRoundDrops,
					removeFunc = slot0
				})
			else
				slot0()
			end
		end
	}, function ()
		slot0_1.newRoundDrops = {}

		slot0_1:emit(NewEducateMainMediator.ON_TRIGGER_MAIN_EVENT)
	end)
end

slot0_0.TalentHandler = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.char
	slot1_1 = slot1_1:GetFSM()
	slot1_1 = slot1_1:GetState(NewEducateFSM.SYSTEM.TALENT)

	seriesAsync({
		function (slot0)
			if not slot1_1 then
				slot0_1:emit(NewEducateMainMediator.ON_REQ_TALENTS, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			if slot0_1.contextData.char:GetRoundData():IsTalentRound() then
				slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
					mediator = NewEducateTalentMediator,
					viewComponent = NewEducateTalentLayer,
					data = {
						onExit = slot0
					}
				}))
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:SeriesCheck()
	end)
end

slot0_0.ReqParallelData = function(slot0_1)
	local slot1
	slot1 = slot0_1.contextData.char
	slot1 = slot1:GetFSM()

	seriesAsync({
		function (slot0)
			if not slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.TOPIC) then
				slot0_1:emit(NewEducateMainMediator.ON_REQ_TOPICS, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			if not slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP) then
				slot0_1:emit(NewEducateMainMediator.ON_REQ_MAP)
			else
				slot0()
			end
		end
	}, function ()
		slot0_1:UpdataTopicAndMind()
		NewEducateGuideSequence.CheckGuide(slot0_1.__cname)
	end)
end

slot0_0.TopicHandler = function(slot0)
	if slot0.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0:ContinuePlayNode()

		return
	end

	slot0:ReqParallelData()
end

slot0_0.MindHandler = function(slot0)
	if slot0.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0:ContinuePlayNode()

		return
	end

	slot0:ReqParallelData()
end

slot0_0.MapHandler = function(slot0_1)
	if slot0_1.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0_1:emit(slot0_0.ON_BOX, {
			hideClose = true,
			content = i18n("child2_replay_tip"),
			noText = i18n("child2_replay_clear"),
			yesText = i18n("child2_replay_continue"),
			onYes = function ()
				slot0_1:emit(slot0_0.GO_SCENE, SCENE.NEW_EDUCATE_MAP)
			end,
			onNo = function ()
				slot0_1:emit(NewEducateMainMediator.ON_CLEAR_NODE_CHAIN)
			end
		})

		return
	end

	slot0_1:ReqParallelData()
end

slot0_0.PlanHandler = function(slot0)
	if slot0.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0:ContinuePlayNode()

		return
	end

	slot0:emit(NewEducateMainMediator.ON_NEXT_PLAN, true)
end

slot0_0.AssessHandler = function(slot0_1)
	local slot1_1, slot2_1
	if slot0_1.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0_1:ContinuePlayNode()

		return
	end

	slot1_1 = slot0_1.contextData.char
	slot1_1 = slot1_1:GetAssessPreStory()
	slot2_1 = slot0_1.contextData.char
	slot2_1 = slot2_1:GetAssessRankIdx()

	seriesAsync({
		function (slot0)
			if not (slot0_1.contextData.char:GetFSM():GetSystemNo() == NewEducateFSM.SYSTEM.ASSESS) then
				slot0_1:emit(NewEducateMainMediator.ON_ENTER_ASSESS, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			if slot1_1 and slot1_1 ~= "" then
				NewEducateHelper.PlaySpecialStory(slot1_1, slot0, true)
			else
				slot0()
			end
		end,
		function (slot0)
			if slot2_1 ~= 0 then
				slot0_1.assessPanel:ExecuteAction("Show", slot0)
			else
				slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.ASSESS):MarkFinish()
				slot0()
			end
		end
	}, function (slot0)
		slot0_1:SeriesCheck()
	end)
end

slot0_0.StageHandler = function(slot0)
	if slot0.assessPanel:isShowing() then
		slot0.assessPanel:ExecuteAction("Hide")
	end

	if slot0.contextData.char:GetFSM():GetCurNode() ~= 0 then
		slot0:ContinuePlayNode()

		return
	end

	slot0:emit(NewEducateMainMediator.ON_STAGE_CHANGE)
end

slot0_0.EndingHandler = function(slot0_1)
	local slot1, slot2, slot3, slot5
	if slot0_1.assessPanel:isShowing() then
		slot0_1.assessPanel:ExecuteAction("Hide")
	end

	slot1 = slot0_1.contextData.char:GetFSM()
	slot2 = slot1
	slot1 = slot1.GetState(slot2, NewEducateFSM.SYSTEM.ENDING)
	slot2 = slot1 and slot1:IsFinish()

	setActive(slot0_1.resetBtns, slot2)

	slot5 = slot2

	setActive(slot0_1.resetBtn, slot5)
	setActive(slot0_1.endlessBtn, slot2 and slot0_1.contextData.char:GetRoundData():ExistEndless())
	setActive(slot0_1.endingBtn, not slot2)

	if slot2 then
		slot3 = slot0_1.contextData.char:getConfig("special_memory").after_ending

		if not pg.NewStoryMgr.GetInstance():IsPlayed(slot3) then
			NewEducateHelper.PlaySpecialStory(slot3, function ()
				if getProxy(EducateProxy):GetSelectInfo().gameCnt == 1 and CultivatingPlantTools.IsPopActivity(slot0_1.contextData.char.id) then
					slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
						mediator = CultivatingPlantMediator,
						viewComponent = CultivatingPlantScene,
						data = {
							id = slot0_1.contextData.char.id
						}
					}))
				end
			end)
		end
	else
		slot3 = slot0_1.contextData.char:getConfig("special_memory").pre_ending

		if slot3 ~= "" then
			NewEducateHelper.PlaySpecialStory(slot3, function ()
			end)
		end
	end
end

slot0_0.OnEndingClick = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.contextData.char
	slot1_1 = slot1_1:GetFSM()
	slot1_1 = slot1_1:GetState(NewEducateFSM.SYSTEM.ENDING)

	seriesAsync({
		function (slot0)
			if not slot1_1 then
				slot0_1:emit(NewEducateMainMediator.ON_REQ_ENDINGS, slot0)
			else
				slot0()
			end
		end
	}, function ()
		local slot1
		slot1 = slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.ENDING):GetEndings()

		if #slot1 == 1 then
			slot0_1:emit(NewEducateMainMediator.ON_SELECT_ENDING, slot1[1])
		else
			slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
				mediator = NewEducateSelEndingMediator,
				viewComponent = NewEducateSelEndingLayer,
				data = {
					onExit = function ()
						slot0_1:SeriesCheck()
					end
				}
			}))
		end
	end)
end

slot0_0.ChooseHandler = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:emit(NewEducateMainMediator.ON_REQ_CHOOSE, slot0)
		end
	}, function ()
		slot0_1:SeriesCheck()
	end)
end

slot0_0.FailHandler = function(slot0)
	if slot0.assessPanel:isShowing() then
		slot0.assessPanel:ExecuteAction("Hide")
	end

	setActive(slot0.resetBtns, true)
	setActive(slot0.resetBtn, true)
	setActive(slot0.endlessBtn, false)
	setActive(slot0.resetInEndlessBtn, false)
end

slot0_0.OnSelDone = function(slot0_1, slot1)
	NewEducateHelper.PlaySpecialStory(pg.child2_ending[slot1].performance, function ()
		slot0_1:SeriesCheck()
	end, true)
end

slot0_0.OnClickResetBtn = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_0.ON_BOX, {
				content = i18n("child2_reset_sure_tip"),
				onYes = slot0
			})
		end,
		function (slot0)
			slot0_1:emit(NewEducateMainMediator.ON_RESET, slot0)
		end
	}, function ()
		slot0_1:OnReset()
	end)
end

slot0_0.OnClickResetInEndlessBtn = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_0.GO_SUBLAYER, Context.New({
				viewComponent = NewEducateMsgBoxLayer,
				mediator = NewEducateMsgBoxMediator,
				data = {
					type = NewEducateMsgBoxLayer.TYPE.RESET,
					onYes = slot0
				}
			}))
		end,
		function (slot0)
			slot0_1:emit(NewEducateMainMediator.ON_RESET, slot0)
		end
	}, function ()
		slot0_1:OnReset()
	end)
end

slot0_0.OnClickEndlessBtn = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:emit(slot0_0.ON_BOX, {
				content = i18n("child2_endless_sure_tip"),
				onYes = slot0
			})
		end,
		function (slot0)
			slot0_1:emit(NewEducateMainMediator.ON_START_ENDLESS, slot0)
		end
	}, function ()
		slot0_1:CheckFSM()
	end)
end

slot0_0.OnResUpdate = function(slot0)
	slot0.topPanel:ExecuteAction("FlushRes")
	slot0:CheckFavorUpgrade()
end

slot0_0.OnAttrUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushAttrs")
	slot0.topPanel:ExecuteAction("FlushProgress")
end

slot0_0.OnPersonalityUpdate = function(slot0, slot1, slot2)
	slot0.personalityTipPanel:ExecuteAction("FlushPersonality", slot1, slot2)

	if slot0.contextData.char:GetPersonalityTag() ~= slot2 then
		slot0:UpdatePaintingUI()
		slot0:PlayBGM()
	end
end

slot0_0.OnTalentUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushTalents")
end

slot0_0.OnStatusUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushStatus")
end

slot0_0.OnTarotUpdate = function(slot0)
	slot0.infoPanel:ExecuteAction("FlushTarot")
end

slot0_0.UpdateUnlockUI = function(slot0)
	setActive(slot0.mapBtn:Find("lock"), not slot0.contextData.char:IsUnlock("out"))
end

slot0_0.OnNextRound = function(slot0)
	slot0.topPanel:ExecuteAction("Flush")
	slot0.infoPanel:ExecuteAction("Flush")
	slot0:UpdatePaintingUI()
	slot0:UpdateUnlockUI()
end

slot0_0.OnNodeStart = function(slot0, slot1)
	if slot1 == 0 then
		return
	end

	assert(pg.child2_node[slot1], "child2_node缺少id:" .. slot1)
	slot0.nodePanel:ExecuteAction("StartNode", slot1)

	if pg.child2_node[slot1].type == NewEducateNodePanel.NODE_TYPE.MAIN_TEXT then
		slot0:HideDialogueUI()
		slot0:UpdatePaintingFace(slot1)
	end
end

slot0_0.OnNextNode = function(slot0, slot1)
	slot0.nodePanel:ExecuteAction("ProceedNode", slot1.node, slot1.drop, slot1.noNextCb)

	if slot0.contextData.char:GetFSM():GetSystemNo() ~= NewEducateFSM.SYSTEM.PLAN then
		slot0:UpdatePaintingFace(slot1.node)
	end
end

slot0_0.UpdateCallName = function(slot0)
	slot0.nodePanel:ExecuteAction("UpdateCallName")
end

slot0_0.onBackPressed = function(slot0)
	if slot0.lockBackPressed then
		return
	end

	if slot0.assessPanel:isShowing() then
		return
	end

	if slot0.nodePanel:isShowing() then
		return
	end

	if slot0.roundTipPanel:isShowing() then
		return
	end

	slot0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.contextData.isMainEnter = nil

	if slot0.topPanel then
		slot0.topPanel:Destroy()

		slot0.topPanel = nil
	end

	if slot0.infoPanel then
		slot0.infoPanel:Destroy()

		slot0.infoPanel = nil
	end

	if slot0.roundTipPanel then
		slot0.roundTipPanel:Destroy()

		slot0.roundTipPanel = nil
	end

	if slot0.assessPanel then
		slot0.assessPanel:Destroy()

		slot0.assessPanel = nil
	end

	if slot0.favorPanel then
		slot0.favorPanel:Destroy()

		slot0.favorPanel = nil
	end

	if slot0.personalityTipPanel then
		slot0.personalityTipPanel:Destroy()

		slot0.personalityTipPanel = nil
	end

	if slot0.nodePanel then
		slot0.nodePanel:Destroy()

		slot0.nodePanel = nil
	end

	if LeanTween.isTweening(slot0.dialogueTF) then
		LeanTween.cancel(slot0.dialogueTF)
	end
end

return slot0_0
