local slot0_0
slot0_0 = class("EducateScene", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateUI"
end

slot0_0.preload = function(slot0, slot1_1)
	local slot2
	slot2 = pg.PerformMgr.GetInstance()

	slot2:CheckLoad(function ()
		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot12, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {
		"ui/EducateDatePanel",
		"ui/EducateFavorPanel",
		"ui/EducateResPanel",
		"ui/EducateTopPanel",
		"ui/EducateTargetPanel",
		"ui/EducateBottomPanel",
		"ui/EducateArchivePanel",
		"ui/educatecommonui_atlas"
	}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot5 = EducateProxy
	slot4 = getProxy(slot5)
	slot5 = slot4 and slot4:GetCharData()

	if slot5 then
		slot6 = ipairs
		slot7 = slot5:getConfig("background_prefab") or {}

		for slot9, slot10 in slot6(slot7) do
			slot3("bg/" .. slot10)
		end

		slot6 = {}
		slot7 = ipairs
		slot8 = slot5:getConfig("char_prefab") or {}

		for slot10, slot11 in slot7(slot8) do
			slot12 = slot11[3]

			if noEmptyStr(slot12) and not slot6[slot12] then
				slot6[slot12] = true

				PaintingGroupConst.AddPaintingNameWithFilteMap(slot2_1, slot12)
				slot3("paintingface/" .. slot12)
				slot3("educateavatar/" .. slot12)
				slot3("squareicon/" .. slot12)
			end
		end

		slot7 = slot5:getConfig("bgm") or {}

		for slot11, slot12 in ipairs(slot7) do
			if type(slot12) == "string" then
				slot3("cue/bgm-" .. slot12 .. ".b")
			elseif type(slot12) == "table" then
				for slot16, slot17 in ipairs(slot12) do
					if type(slot17) == "table" then
						slot3("cue/bgm-" .. slot17[2] .. ".b")
					end
				end
			end
		end
	end

	if slot4 then
		slot6 = ipairs
		slot7 = slot4:GetBuffList() or {}

		for slot9, slot10 in slot6(slot7) do
			slot3("educateprops/" .. slot10:getConfig("icon"))
		end
	end

	for slot9, slot10 in ipairs(slot2_1) do
		if not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.PlayBGM = function(slot0)
	local slot1
	slot1 = getProxy(EducateProxy):GetCharData():GetBgm()

	if slot1 then
		pg.BgmMgr.GetInstance():Push(slot0.__cname, slot1)
	end
end

slot0_0.initData = function(slot0)
end

slot0_0.findUI = function(slot0_1)
	local slot2
	slot0_1.mainAnim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.bgTF = slot0_1._tf:Find("anim_root/bg")
	slot0_1.blurPanel = slot0_1._tf:Find("anim_root/blur_panel")
	slot0_1.blurPanelAnim = slot0_1.blurPanel:GetComponent(typeof(Animation))
	slot0_1.topTF = slot0_1.blurPanel:Find("top")
	slot0_1.favorBtn = slot0_1.topTF:Find("favor")
	slot0_1.favorLvTF = slot0_1.favorBtn:Find("anim_root/Text")
	slot0_1.favorMaxTF = slot0_1.favorBtn:Find("anim_root/max")
	slot0_1.favorBtnAnim = slot0_1.favorBtn:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.favorBtnAnimEvent = slot0_1.favorBtn:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.favorBtnAnimEvent:SetTriggerEvent(function ()
		slot0_1:updateFavorBtn()
	end)

	slot0_1.mainTF = slot0_1._tf:Find("anim_root/main")
	slot0_1.paintTF = slot0_1.mainTF:Find("painting")
	slot0_1.dialogueTF = slot0_1.blurPanel:Find("dialogue")
	slot0_1.dialogueContent = slot0_1.dialogueTF:Find("content")

	setActive(slot0_1.dialogueTF, false)

	slot0_1.bubbleTF = slot0_1._tf:Find("anim_root/blur_panel/bubble")

	setActive(slot0_1.bubbleTF, false)

	slot0_1.bubbleBtn = slot0_1.bubbleTF:Find("bubble")
	slot0_1.optionsTF = slot0_1.mainTF:Find("options")
	slot0_1.chatBtn = slot0_1.optionsTF:Find("options/chat")
	slot0_1.giftBtn = slot0_1.optionsTF:Find("options/gift")

	setActive(slot0_1.optionsTF, false)

	slot0_1.bottomTF = slot0_1.blurPanel:Find("bottom")
	slot0_1.bookBtn = slot0_1.bottomTF:Find("left/btns/book")

	setText(slot0_1.bookBtn:Find("unlock/Text"), i18n("child_btn_collect"))

	slot0_1.mindBtn = slot0_1.bottomTF:Find("left/btns/mind")

	setText(slot0_1.mindBtn:Find("unlock/Text"), i18n("child_btn_mind"))

	slot0_1.bagBtn = slot0_1.bottomTF:Find("left/btns/bag")

	setText(slot0_1.bagBtn:Find("unlock/Text"), i18n("child_btn_bag"))

	slot0_1.datePanel = EducateDatePanel.New(slot0_1.topTF:Find("date"), slot0_1.event, {
		isMain = true
	})

	slot0_1.datePanel:RegisterView(slot0_1)

	slot0_1.favorPanel = EducateFavorPanel.New(slot0_1.topTF:Find("favor_panel"), slot0_1.event)

	slot0_1.favorPanel:RegisterView(slot0_1)

	slot0_1.resPanel = EducateResPanel.New(slot0_1.topTF:Find("res"), slot0_1.event)

	slot0_1.resPanel:RegisterView(slot0_1)

	slot0_1.topPanel = EducateTopPanel.New(slot0_1.topTF:Find("top_right"), slot0_1.event)

	slot0_1.topPanel:RegisterView(slot0_1)

	slot0_1.targetPanel = EducateTargetPanel.New(slot0_1.topTF:Find("target"), slot0_1.event)

	slot0_1.targetPanel:RegisterView(slot0_1)

	slot2 = slot0_1.bottomTF:Find("right")
	slot0_1.bottomPanel = EducateBottomPanel.New(slot2, slot0_1.event, {
		isMainEnter = slot0_1.contextData.isMainEnter
	})

	slot0_1.bottomPanel:RegisterView(slot0_1)

	slot2 = slot0_1.mainTF:Find("archive_panel")
	slot0_1.archivePanel = EducateArchivePanel.New(slot2, slot0_1.event, {
		isShow = true,
		isMainEnter = slot0_1.contextData.isMainEnter
	})

	slot0_1.archivePanel:RegisterView(slot0_1)
end

slot0_0._loadSubViews = function(slot0)
	slot0.datePanel:Load()
	slot0.favorPanel:Load()
	slot0.resPanel:Load()
	slot0.topPanel:Load()
	slot0.targetPanel:Load()
	slot0.bottomPanel:Load()
	slot0.archivePanel:Load()
	slot0:OverlayPanel(slot0.blurPanel, {
		pbList = {
			slot0.blurPanel:Find("bottom/left")
		}
	})
	slot0.mainAnim:Play(slot0.contextData.isMainEnter and "anim_educate_educateUI_bg_in" or "anim_educate_educateUI_bg_show")
	slot0.blurPanelAnim:Play(slot0.contextData.isMainEnter and "anim_educate_educateUI_in" or "anim_educate_educateUI_show")
end

slot0_0.addListener = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.chatBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips("触发对话[待开发]...")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.giftBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips("送礼(?)...")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.favorBtn, function ()
		slot0_1.favorPanel:Show()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bookBtn, function ()
		slot0_1:emit(slot0_0.EDUCATE_GO_SUBLAYER, Context.New({
			mediator = EducateCollectEntranceMediator,
			viewComponent = EducateCollectEntranceLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mindBtn, function ()
		if isActive(slot0_1.mindBtn:Find("lock")) then
			return
		end

		slot0_1:emit(slot0_0.EDUCATE_GO_SUBLAYER, Context.New({
			mediator = EducateMindMediator,
			viewComponent = EducateMindLayer,
			data = {
				onExit = function ()
					slot0_1:checkBubbleShow()
				end
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bagBtn, function ()
		if isActive(slot0_1.bagBtn:Find("lock")) then
			return
		end

		slot0_1:emit(slot0_0.EDUCATE_GO_SUBLAYER, Context.New({
			mediator = EducateBagMediator,
			viewComponent = EducateBagLayer
		}))
	end, SFX_PANEL)

	slot3 = slot0_1.paintTF

	onButton(slot0_1, slot3:Find("fitter"), function ()
		slot0_1:ShowDialogue()
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	if slot0.contextData.onEnter then
		slot0.contextData.onEnter()

		slot0.contextData.onEnter = nil
	end

	slot0:updatePaintingUI()
	slot0:updateUnlockBtns()
	slot0:updateNewTips()
	slot0:updateMindTip()
	slot0:updateFavorBtn()
	slot0:SeriesCheck()
end

slot0_0.SeriesCheck = function(slot0_1)
	local slot1
	slot1 = {}

	table.insert(slot1, function (slot0)
		slot0_1:CheckNewChar(slot0)
	end)
	table.insert(slot1, function (slot0)
		if getProxy(EducateProxy):GetPlanProxy():CheckExcute() then
			slot0_1:emit(EducateMediator.ON_EXECTUE_PLANS)
		else
			slot0()
		end
	end)
	table.insert(slot1, function (slot0)
		slot0_1:CheckTips(slot0)
	end)
	table.insert(slot1, function (slot0)
		if getProxy(EducateProxy):GetEventProxy():NeedGetHomeEventData() then
			slot0_1:emit(EducateMediator.ON_GET_EVENT, slot0)
		else
			slot0()
		end
	end)
	slot0_1:checkBubbleShow()
	table.insert(slot1, function (slot0)
		if not slot0_1.contextData.ingoreGuideCheck then
			EducateGuideSequence.CheckGuide(slot0_1.__cname, slot0)
		else
			slot0_1.contextData.ingoreGuideCheck = nil

			slot0()
		end
	end)
	seriesAsync(slot1, function ()
	end)
end

slot0_0.OnCheckGuide = function(slot0, slot1_1)
	EducateGuideSequence.CheckGuide(slot0.__cname, function ()
		existCall(slot1_1)
	end)
end

slot0_0.CheckTips = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(EducateTipHelper.GetSystemUnlockTips()) do
		table.insert(slot2, function (slot0)
			slot0_1:emit(slot0_0.EDUCATE_ON_UNLOCK_TIP, {
				type = EducateUnlockTipLayer.UNLOCK_TYPE_SYSTEM,
				single = slot7_1,
				onExit = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot1_1()
	end)
end

slot0_0.CheckNewChar = function(slot0_1, slot1_1)
	local slot2
	if getProxy(EducateProxy):GetCharData():GetCallName() == "" then
		setActive(slot0_1._tf, false)

		slot2 = {}

		table.insert(slot2, function (slot0)
			pg.PerformMgr.GetInstance():PlayGroup(EducateConst.FIRST_ENTER_PERFORM_IDS, slot0)
		end)
		table.insert(slot2, function (slot0)
			slot0_1:emit(slot0_0.EDUCATE_GO_SUBLAYER, Context.New({
				mediator = EducateNewCharMediator,
				viewComponent = EducateNewCharLayer,
				data = {
					callback = slot0
				}
			}))
		end)
		table.insert(slot2, function (slot0)
			pg.PerformMgr.GetInstance():PlayOne(EducateConst.AFTER_SET_CALLNAME_PERFORM_ID, slot0)
		end)
		seriesAsync(slot2, function ()
			setActive(slot0_1._tf, true)
			slot0_1:_loadSubViews()
			slot1_1()
		end)
	else
		slot0_1:_loadSubViews()
		slot1_1()
	end
end

slot0_0.showBubble = function(slot0_1, slot1_1)
	setActive(slot0_1.bubbleTF, true)
	onButton(slot0_1, slot0_1.bubbleBtn, function ()
		slot1_1()
		setActive(slot0_1.bubbleTF, false)
	end, SFX_PANEL)
end

slot0_0.PlayPerformWithDrops = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = EducateHelper.GetDialogueShowDrops(slot2)
	slot5_1 = EducateHelper.GetCommonShowDrops(slot2)

	slot6 = function()
		if #slot5_1 > 0 then
			slot0_1:emit(slot0_0.EDUCATE_ON_AWARD, {
				items = slot5_1,
				removeFunc = function ()
					if slot3_1 then
						slot3_1()
					end
				end
			})
		elseif slot3_1 then
			slot3_1()
		end
	end

	if #slot1 > 0 then
		pg.PerformMgr.GetInstance():PlayGroup(slot1, slot6, slot4)
	elseif slot6 then
		slot6()
	end
end

slot0_0.ShowFavorUpgrade = function(slot0_1, slot1_1, slot2, slot3_1)
	slot0_1:PlayPerformWithDrops(slot2, slot1_1, function ()
		if #slot1_1 > 0 then
			slot0_1:emit(slot0_0.EDUCATE_ON_AWARD, {
				items = slot1_1,
				removeFunc = function ()
					slot0_1.favorBtnAnim:Play("anim_educate_favor_levelup")

					if slot3_1 then
						slot3_1()
					end
				end
			})
		else
			slot0_1.favorBtnAnim:Play("anim_educate_favor_levelup")

			if slot3_1 then
				slot3_1()
			end
		end
	end)
end

slot0_0.ShowSpecialEvent = function(slot0_1, slot1, slot2_1, slot3_1)
	slot0_1:PlayPerformWithDrops(pg.child_event_special[slot1].performance, slot2_1, function ()
		if #slot2_1 > 0 then
			slot0_1:emit(slot0_0.EDUCATE_ON_AWARD, {
				items = slot2_1,
				removeFunc = function ()
					if slot3_1 then
						slot3_1()
					end
				end
			})
		elseif slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.checkBubbleShow = function(slot0_1)
	local slot2, slot4, slot1_1
	slot1_1 = getProxy(EducateProxy):GetEventProxy():GetHomeSpecEvents()
	slot2 = getProxy(EducateProxy):GetCharData()

	if #slot1_1 > 0 then
		slot4 = slot0_1.bubbleBtn

		setActive(slot4:Find("Text"), true)

		slot4 = slot0_1.bubbleBtn

		setActive(slot4:Find("Image"), false)
		slot0_1:showBubble(function ()
			slot0_1:emit(EducateMediator.ON_SPECIAL_EVENT_TRIGGER, {
				id = slot1_1[1].id,
				callback = function ()
					slot0_1:checkBubbleShow()
					EducateGuideSequence.CheckGuide(slot0_1.__cname, function ()
					end)
				end
			})
		end)
	elseif slot2:CheckFavor() then
		slot4 = slot0_1.bubbleBtn

		setActive(slot4:Find("Text"), false)

		slot4 = slot0_1.bubbleBtn

		setActive(slot4:Find("Image"), true)
		slot0_1:showBubble(function ()
			local slot0
			slot0 = slot0_1

			slot0:emit(EducateMediator.ON_UPGRADE_FAVOR, function ()
				local slot0
				slot0 = slot0_1

				slot0:checkBubbleShow()
				EducateGuideSequence.CheckGuide(slot0_1.__cname, function ()
				end)
			end)
		end)
	else
		setActive(slot0_1.bubbleTF, false)
		removeOnButton(slot0_1.bubbleTF)
	end
end

slot0_0.updateResPanel = function(slot0)
	slot0.resPanel:Flush()
end

slot0_0.updateArchivePanel = function(slot0)
	slot0.archivePanel:Flush()
end

slot0_0.showArchivePanel = function(slot0)
	slot0.archivePanel:showPanel()
end

slot0_0.updateDatePanel = function(slot0)
	slot0.datePanel:Flush()
	slot0:updateUnlockBtns()
end

slot0_0.updateUnlockBtns = function(slot0)
	slot1 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_MEMORY)

	setActive(slot0.bookBtn:Find("lock"), not slot1)
	setActive(slot0.bookBtn:Find("unlock"), slot1)

	slot2 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_BAG)

	setActive(slot0.bagBtn:Find("lock"), not slot2)
	setActive(slot0.bagBtn:Find("unlock"), slot2)

	slot3 = EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_FAVOR_AND_MIND)

	setActive(slot0.mindBtn:Find("lock"), not slot3)
	setActive(slot0.mindBtn:Find("unlock"), slot3)
	setActive(slot0.favorBtn, slot3)
end

slot0_0.updateMindTip = function(slot0)
	setActive(slot0.mindBtn:Find("unlock/tip"), getProxy(EducateProxy):GetTaskProxy():IsShowMindTasksTip())
end

slot0_0.updateWeekDay = function(slot0, slot1)
	slot0.datePanel:UpdateWeekDay(slot1)
end

slot0_0.updateFavorBtn = function(slot0)
	slot1 = getProxy(EducateProxy):GetCharData()
	slot2 = slot1:GetFavor()

	setText(slot0.favorLvTF, slot2.lv)
	setActive(slot0.favorMaxTF, slot2.lv == slot1:GetFavorMaxLv())
end

slot0_0.updateTargetPanel = function(slot0)
	slot0.targetPanel:Flush()
end

slot0_0.updateBottomPanel = function(slot0)
	slot0.bottomPanel:Flush()
end

slot0_0.updatePaintingUI = function(slot0)
	slot1 = getProxy(EducateProxy):GetCharData()
	slot0.bgName = slot1:GetBGName()
	slot0.paintingName = slot1:GetPaintingName()
	slot0.wordList, slot0.faceList = slot1:GetMainDialogueInfo()

	setImageSprite(slot0.bgTF, LoadSprite("bg/" .. slot0.bgName), false)
	slot0._loader:GetPaintingPrefab({
		slot0.paintTF,
		slot0.paintingName,
		"yangcheng"
	}, false, nil)
end

slot0_0.ShowDialogue = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot4_1
	if LeanTween.isTweening(slot0_1.dialogueTF) then
		return
	end

	slot1 = math.random(#slot0_1.wordList)
	slot2 = pg.child_word[slot0_1.wordList[slot1]].word

	if not slot0_1.callName then
		slot0_1.callName = getProxy(EducateProxy):GetCharData():GetCallName()
	end

	setText(slot0_1.dialogueContent, string.gsub(slot2, "$1", slot0_1.callName))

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

slot0_0.updateNewTips = function(slot0)
	slot0:updateBookNewTip()
	slot0:updateMindNewTip()
end

slot0_0.updateBookNewTip = function(slot0)
	local slot2, slot5
	slot2 = EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_POLAROID)
	slot4 = slot0.bookBtn
	slot5 = slot4

	setActive(slot4.Find(slot5, "unlock/new"), underscore.any(pg.child_memory.all, function (slot0)
		return EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_MEMORY, slot0)
	end) or slot2)
end

slot0_0.updateMindNewTip = function(slot0)
	setActive(slot0.mindBtn:Find("unlock/new"), EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_MIND_TASK))
end

slot0_0.FlushView = function(slot0)
	slot0.datePanel:Flush()
	slot0.favorPanel:Flush()
	slot0.resPanel:Flush()
	slot0.targetPanel:Flush()
	slot0.bottomPanel:Flush()
	slot0.archivePanel:Flush()
	slot0:updatePaintingUI()
	slot0:updateUnlockBtns()
	slot0:updateNewTips()
	slot0:updateMindTip()
	slot0:updateFavorBtn()
	slot0:SeriesCheck()
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(slot0_0.EDUCATE_GO_SCENE, SCENE.NEW_EDUCATE_SELECT, {
		isTb1 = true
	})
end

slot0_0.willExit = function(slot0)
	slot0.contextData.isMainEnter = nil

	slot0.datePanel:Destroy()

	slot0.datePanel = nil

	slot0.favorPanel:Destroy()

	slot0.favorPanel = nil

	slot0.resPanel:Destroy()

	slot0.resPanel = nil

	slot0.topPanel:Destroy()

	slot0.topPanel = nil

	slot0.targetPanel:Destroy()

	slot0.targetPanel = nil

	slot0.bottomPanel:Destroy()

	slot0.bottomPanel = nil

	slot0.archivePanel:Destroy()

	slot0.archivePanel = nil

	if LeanTween.isTweening(slot0.dialogueTF) then
		LeanTween.cancel(slot0.dialogueTF)
	end

	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
end

return slot0_0
