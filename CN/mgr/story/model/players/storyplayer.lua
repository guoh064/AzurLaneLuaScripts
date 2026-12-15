local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0
slot0_0 = class("StoryPlayer", import("..animation.StoryAnimtion"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4
slot6_0 = 5
slot7_0 = 6
slot8_0 = 7
slot9_0 = 0
slot10_0 = 1
slot11_0 = 2

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.animationPlayer = slot0._tf:GetComponent(typeof(Animation))
	slot0.front = slot0._tf:Find("front")
	slot0.actorTr = slot0._tf:Find("actor")
	slot0.frontTr = slot0._tf:Find("front")
	slot0.backPanel = slot0._tf:Find("back")
	slot0.goCG = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.asidePanel = slot0._tf:Find("front/aside_panel")
	slot0.bgGlitch = slot0._tf:Find("back/bg_glitch")
	slot0.oldPhoto = slot0._tf:Find("front/oldphoto"):GetComponent(typeof(Image))
	slot0.bgPanel = slot0._tf:Find("back/bg")
	slot0.bgPanelCg = slot0.bgPanel:GetComponent(typeof(CanvasGroup))

	setActive(slot0._tf:Find("back/bg/sub"), false)

	slot0.bgImage = slot0.bgPanel:Find("image"):GetComponent(typeof(Image))
	slot0.mainImg = slot0._tf:GetComponent(typeof(Image))
	slot0.castPanel = slot0._tf:Find("front/cast_panel")
	slot0.spAnimPanel = slot0._tf:Find("front/sp_anim_panel")
	slot0.centerPanel = slot0._tf:Find("center")
	slot0.actorPanel = slot0._tf:Find("actor")
	slot0.dialoguePanel = slot0._tf:Find("front/dialogue")
	slot0.effectPanel = slot0._tf:Find("front/effect")
	slot0.movePanel = slot0._tf:Find("front/move_layer")
	slot0.curtain = slot0._tf:Find("back/curtain")
	slot0.curtainCg = slot0.curtain:GetComponent(typeof(CanvasGroup))
	slot0.flash = slot0._tf:Find("front/flash")
	slot0.flashImg = slot0.flash:GetComponent(typeof(Image))
	slot0.flashCg = slot0.flash:GetComponent(typeof(CanvasGroup))
	slot0.curtainF = slot0._tf:Find("back/curtain_front")
	slot0.curtainFCg = slot0.curtainF:GetComponent(typeof(CanvasGroup))
	slot0.locationTr = slot0._tf:Find("front/location")
	slot0.locationTxt = slot0._tf:Find("front/location/Text"):GetComponent(typeof(Text))
	slot0.locationTrPos = slot0.locationTr.localPosition
	slot0.locationAnim = slot0.locationTr:GetComponent(typeof(Animation))
	slot0.locationAniEvent = slot0.locationTr:GetComponent(typeof(DftAniEvent))
	slot0.iconImage = slot0._tf:Find("front/icon"):GetComponent(typeof(Image))
	slot0.topEffectTr = slot0._tf:Find("top/effect")
	slot0.dialogueWin = nil
	slot0.bgs = {}
	slot0.branchCodeList = {}
	slot0.stop = false
	slot0.pause = false
	slot0.spineChars = {}
end

slot0_0.Disable = function(slot0)
	setActive(slot0._tf, false)
end

slot0_0.Enable = function(slot0)
	setActive(slot0._tf, true)
end

slot0_0.StoryStart = function(slot0, slot1)
	slot0.branchCodeList = {}

	eachChild(slot0.dialoguePanel, function (slot0)
		setActive(slot0, false)
	end)

	slot0.dialogueWin = slot0.dialoguePanel:Find(slot1:GetDialogueStyleName())

	setActive(slot0.dialogueWin, true)

	slot0.optionLUIlist = UIItemList.New(slot0.dialogueWin:Find("options_panel/options_l"), slot0.dialogueWin:Find("options_panel/options_l/option_tpl"))
	slot0.optionCUIlist = UIItemList.New(slot0.dialogueWin:Find("options_panel/options_c"), slot0.dialogueWin:Find("options_panel/options_c/option_tpl"))
	slot0.optionsCg = slot0.dialogueWin:Find("options_panel"):GetComponent(typeof(CanvasGroup))

	slot0:OnStart(slot1)
end

slot0_0.GetOptionContainer = function(slot0, slot1)
	slot2 = slot1:GetOptionCnt()

	if slot0.script:IsDialogueStyle2() then
		setActive(slot0.optionLUIlist.container, true)
		setActive(slot0.optionCUIlist.container, false)

		return slot0.optionLUIlist, true
	end

	if slot2 <= 3 or slot1:IsOptionForceCenter() then
		setActive(slot0.optionLUIlist.container, false)
		setActive(slot0.optionCUIlist.container, true)

		return slot0.optionCUIlist, false
	else
		setActive(slot0.optionLUIlist.container, true)
		setActive(slot0.optionCUIlist.container, false)

		return slot0.optionLUIlist, true
	end
end

slot0_0.Pause = function(slot0)
	slot0.pause = true

	slot0:PauseAllAnimation()
	pg.ViewUtils.SetLayer(slot0.effectPanel, Layer.UIHidden)
end

slot0_0.Resume = function(slot0)
	slot0.pause = false

	slot0:ResumeAllAnimation()
	pg.ViewUtils.SetLayer(slot0.effectPanel, Layer.UI)
end

slot0_0.Stop = function(slot0)
	slot0.stop = true

	slot0:NextOneImmediately()
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot5, slot4_1, slot6_1, slot7_1, slot8_1
	if not slot1_1 then
		slot3()

		return
	end

	if slot1_1:GetNextScriptName() or slot0_1.stop then
		slot3()

		return
	end

	slot4_1 = slot1_1:GetStepByIndex(slot2_1)

	if not slot4_1 then
		slot3()

		return
	end

	if slot4_1:GetMode() == Story.MODE_SUBPAGE and not slot4_1:ShouldShowSubPage() then
		slot3()

		return
	end

	pg.NewStoryMgr.GetInstance():AddRecord(slot4_1)

	if slot4_1:ShouldJumpToNextScript() then
		slot1_1:SetNextScriptName(slot4_1:GetNextScriptName())
		slot3()

		return
	end

	slot5 = slot1_1:ShouldSkipAll()

	if slot5 then
		slot0_1:ClearEffects()
	end

	slot6_1 = false

	if slot5 and slot4_1:IsImport() and not pg.NewStoryMgr.GetInstance():IsReView() then
		slot6_1 = true
	elseif slot5 then
		slot3()

		return
	end

	slot0_1.script = slot1_1
	slot0_1.callback = slot3
	slot0_1.step = slot4_1
	slot0_1.autoNext = slot1_1:GetAutoPlayFlag()
	slot0_1.stage = slot1_0
	slot7_1 = slot1_1:GetTriggerDelayTime()

	slot4_1:MarkIsExecuted()

	if slot0_1.autoNext and slot4_1:IsImport() and not slot4_1.optionSelCode then
		slot0_1.autoNext = nil
	end

	slot0_1:SetTimeScale(1 - slot1_1:GetPlaySpeed() * 0.1)

	slot8_1 = slot1_1:GetPrevStep(slot2_1)

	seriesAsync({
		function (slot0)
			if not slot0_1:NextStage(slot2_0) then
				return
			end

			parallelAsync({
				function (slot0)
					slot0_1:Reset(slot4_1, slot8_1, slot0)
					slot0_1:UpdateBg(slot4_1)
					slot0_1:PlayBgm(slot4_1)
				end,
				function (slot0)
					slot0_1:LoadEffects(slot4_1, slot0)
				end,
				function (slot0)
					slot0_1:ApplyEffects(slot4_1, slot0)
				end,
				function (slot0)
					slot0_1:flashin(slot4_1, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			if slot6_1 then
				slot1_1:StopSkip()
			end

			slot6_1 = false

			slot0()
		end,
		function (slot0)
			if not slot0_1:NextStage(slot3_0) then
				return
			end

			parallelAsync({
				function (slot0)
					slot0_1:OnInit(slot4_1, slot8_1, slot0)
				end,
				function (slot0)
					slot0_1:PlaySoundEffect(slot4_1)
					slot0_1:StartUIAnimations(slot4_1, slot0)
				end,
				function (slot0)
					slot0_1:OnEnter(slot4_1, slot8_1, slot0)
				end,
				function (slot0)
					slot0_1:StartMoveNode(slot4_1, slot0)
				end,
				function (slot0)
					slot0_1:UpdateIcon(slot4_1, slot0)
				end,
				function (slot0)
					slot0_1:SetLocation(slot4_1, slot0)
				end,
				function (slot0)
					if slot0_1:DispatcherEvent(slot4_1, slot0) then
						slot0_1.autoNext = true
						slot7_1 = 0
					end
				end
			}, slot0)
		end,
		function (slot0)
			slot0_1:ClearCheckDispatcher()

			if not slot0_1:NextStage(slot4_0) then
				return
			end

			if not slot4_1:ShouldDelayEvent() then
				slot0()

				return
			end

			slot0_1:DelayCall(slot4_1:GetEventDelayTime(), slot0)
		end,
		function (slot0)
			if not slot0_1:NextStage(slot5_0) then
				return
			end

			if slot0_1.skipOption then
				slot0()

				return
			end

			if slot4_1:SkipEventForOption() then
				slot0()

				return
			end

			if slot0_1:ShouldAutoTrigger() then
				slot0_1:UnscaleDelayCall(slot7_1, slot0)

				return
			end

			slot0_1:RegisetEvent(slot4_1, slot0)
			slot0_1:TriggerEventIfAuto(slot7_1)
		end,
		function (slot0_2)
			local slot1
			if not slot0_1:NextStage(slot6_0) then
				return
			end

			if not slot4_1:ExistOption() then
				slot0_2()

				return
			end

			if slot0_1.skipOption then
				slot0_1.skipOption = false

				slot0_2()

				return
			end

			slot1 = slot0_1

			slot1:InitBranches(slot1_1, slot4_1, function (slot0)
				slot0_2()
			end, function ()
				slot0_1:TriggerOptionIfAuto(slot7_1, slot4_1)
			end)
		end,
		function (slot0)
			local slot1_2
			if not slot0_1:NextStage(slot7_0) then
				return
			end

			slot0_1.autoNext = nil
			slot1_2 = slot1_1
			slot1_2 = slot1_2:GetNextStep(slot2_1)

			seriesAsync({
				function (slot0)
					slot0_1:ClearAnimation()
					slot0_1:ClearApplyEffect()
					slot0_1:OnWillExit(slot4_1, slot1_2, slot0)
				end,
				function (slot0)
					parallelAsync({
						function (slot0)
							if not slot1_2 then
								slot0()

								return
							end

							slot0_1:Flashout(slot1_2, slot0)
						end,
						function (slot0)
							if slot1_2 then
								slot0()

								return
							end

							slot0_1:FadeOutStory(slot0_1.script, slot0)
						end
					}, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			if not slot0_1:NextStage(slot8_0) then
				return
			end

			slot0_1:OnWillClear(slot4_1)
			slot0_1:Clear(slot0)
		end
	}, slot3)
end

slot0_0.NextStage = function(slot0, slot1)
	if slot0.stage == slot1 - 1 then
		slot0.stage = slot1

		return true
	end

	return false
end

slot0_0.ApplyEffects = function(slot0, slot1, slot2)
	if slot1:ShouldShake() then
		slot0:ApplyShakeEffect(slot1)
	end

	slot2()
end

slot0_0.ApplyShakeEffect = function(slot0_1, slot1)
	local slot2
	if not slot1:ShouldShake() then
		return
	end

	slot2 = slot0_1.animationPlayer

	slot2:Play("anim_storyrecordUI_shake_loop")

	slot2 = slot1:GetShakeTime()
	slot0_1.playingShakeAnim = true

	slot0_1:DelayCall(slot2, function ()
		slot0_1:ClearShakeEffect()
	end)
end

slot0_0.ClearShakeEffect = function(slot0)
	if slot0.playingShakeAnim then
		slot0.animationPlayer:Play("anim_storyrecordUI_shake_reset")

		slot0.playingShakeAnim = nil
	end
end

slot0_0.ClearApplyEffect = function(slot0)
	slot0:ClearShakeEffect()
end

slot0_0.DispatcherEvent = function(slot0, slot1, slot2)
	local slot3
	if not slot1:ExistDispatcher() then
		slot2()

		return
	end

	slot3 = slot1:GetDispatcher()

	pg.NewStoryMgr.GetInstance():ClearStoryEvent()
	pg.m02:sendNotification(slot3.name, {
		data = slot3.data,
		callbackData = slot3.callbackData,
		flags = slot0.branchCodeList[slot1:GetId()] or {}
	})

	if slot1:ShouldHideUI() then
		setActive(slot0._tf, false)
	end

	if slot1:IsRecallDispatcher() then
		slot0:CheckDispatcher(slot1, slot2)
	else
		slot2()
	end

	return slot3.nextOne
end

slot0_0.WaitForEvent = function(slot0)
	return slot0.checkTimer ~= nil
end

slot0_0.CheckDispatcher = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot1_1:GetDispatcherRecallName()

	slot0_1:ClearCheckDispatcher()

	slot0_1.checkTimer = Timer.New(function ()
		local slot0
		if pg.NewStoryMgr.GetInstance():CheckStoryEvent(slot3_1) then
			slot0 = pg.NewStoryMgr.GetInstance():GetStoryEventArg(slot3_1)

			if slot0 then
				existCall(slot0.notifiCallback)
			end

			if slot0 and slot0.optionIndex then
				slot0_1:SetBranchCode(slot0_1.script, slot1_1, slot0.optionIndex)

				slot0_1.skipOption = true
			end

			if slot1_1:ShouldHideUI() then
				setActive(slot0_1._tf, true)
			end

			slot0_1:ClearCheckDispatcher()
			slot2_1()
		end
	end, 1, -1)

	slot0_1.checkTimer:Start()
	slot0_1.checkTimer.func()
end

slot0_0.ClearCheckDispatcher = function(slot0)
	if slot0.checkTimer then
		slot0.checkTimer:Stop()

		slot0.checkTimer = nil
	end
end

slot0_0.TriggerEventIfAuto = function(slot0_1, slot1)
	if not slot0_1:ShouldAutoTrigger() then
		return
	end

	slot0_1:UnscaleDelayCall(slot1, function ()
		if not slot0_1.autoNext then
			setButtonEnabled(slot0_1._go, true)

			return
		end

		triggerButton(slot0_1._go)
	end)
end

slot0_0.TriggerOptionIfAuto = function(slot0_1, slot1, slot2_1)
	if not slot0_1:ShouldAutoTrigger() then
		return
	end

	if not slot2_1 or not slot2_1:ExistOption() then
		return
	end

	slot0_1:UnscaleDelayCall(slot1, function ()
		local slot0
		if not slot0_1.autoNext then
			return
		end

		slot0 = slot2_1:GetOptionIndexByAutoSel()

		if slot0 ~= nil then
			triggerButton(slot0_1:GetOptionContainer(slot2_1).container:GetChild(slot0 - 1))
		end
	end)
end

slot0_0.ShouldAutoTrigger = function(slot0)
	if slot0.pause or slot0.stop then
		return false
	end

	return slot0.autoNext
end

slot0_0.CanSkip = function(slot0)
	return slot0.step and not slot0.step:IsImport()
end

slot0_0.CancelAuto = function(slot0)
	slot0.autoNext = false
end

slot0_0.NextOne = function(slot0)
	slot0.timeScale = 0.0001

	if slot0.stage == slot1_0 then
		slot0.autoNext = true
	elseif slot0.stage == slot5_0 then
		slot0.autoNext = true

		slot0:TriggerEventIfAuto(0)
	elseif slot0.stage == slot6_0 then
		slot0:TriggerOptionIfAuto(0, slot0.step)
	end
end

slot0_0.NextOneImmediately = function(slot0)
	local slot1
	slot1 = slot0.callback

	if slot1 then
		slot0:ClearAnimation()
		slot0:Clear()
		slot1()
	end
end

slot0_0.SetLocation = function(slot0_1, slot1, slot2_1)
	local slot4_1, slot5_1
	if not slot1:ExistLocation() then
		slot0_1.locationAniEvent:SetEndEvent(nil)
		slot2_1()

		return
	end

	setActive(slot0_1.locationTr, true)

	slot4_1 = slot1:GetLocation()
	slot0_1.locationTxt.text = slot4_1.text

	slot5_1 = function()
		slot0_1:DelayCall(slot4_1.time, function ()
			slot0_1.locationAnim:Play("anim_newstoryUI_iocation_out")

			slot0_1.locationStatus = slot11_0
		end)
	end

	slot0_1.locationAniEvent:SetEndEvent(function ()
		if slot0_1.locationStatus == slot10_0 then
			slot5_1()
			slot2_1()
		elseif slot0_1.locationStatus == slot11_0 then
			setActive(slot0_1.locationTr, false)

			slot0_1.locationStatus = slot9_0
		end
	end)
	slot0_1.locationAnim:Play("anim_newstoryUI_iocation_in")

	slot0_1.locationStatus = slot10_0
end

slot0_0.UpdateIcon = function(slot0, slot1, slot2)
	local slot3, slot4
	if not slot1:ExistIcon() then
		setActive(slot0.iconImage.gameObject, false)
		slot2()

		return
	end

	slot3 = slot1:GetIconData()
	slot0.iconImage.sprite = LoadSprite(slot3.image)

	slot0.iconImage:SetNativeSize()

	slot4 = slot0.iconImage.gameObject.transform

	if slot3.pos then
		slot4.localPosition = Vector3(slot3.pos[1], slot3.pos[2], 0)
	else
		slot4.localPosition = Vector3.one
	end

	slot4.localScale = Vector3(slot3.scale or 1, slot3.scale or 1, 1)

	setActive(slot0.iconImage.gameObject, true)
	slot2()
end

slot0_0.UpdateOptionTxt = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot8, slot9, slot10
	slot5 = slot2:GetComponent(typeof(LayoutElement))
	slot6 = slot2:Find("content")

	if slot1 then
		slot10 = "content_max"
		slot8 = slot2:Find(slot10)
		slot9 = GetPerceptualSize(slot3) >= 17
		slot10 = slot9 and slot8 or slot6

		setActive(slot6, not slot9)
		setActive(slot8, slot9)
		setText(slot10:Find("Text"), slot3)

		slot5.preferredHeight = slot10.rect.height
	else
		setText(slot6:Find("Text"), slot3)

		slot5.preferredHeight = slot6.rect.height
	end

	slot0:UpdateOptionBGWithTB(slot6, slot4)
end

slot0_0.UpdateOptionBGWithTB = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = getProxy(NewEducateProxy):GetCurChar()
	slot4 = slot1:Find("type1")
	slot6 = slot1
	slot5 = slot1.Find(slot6, "type2")

	if slot4 then
		slot6 = setActive

		slot6(slot4, false)
	end

	if slot5 then
		slot6 = setActive

		slot6(slot5, false)
	end

	if slot3 and slot4 then
		slot6 = slot2 and slot2 == 1

		if slot6 then
			LoadImageSpriteAsync("neweducateicon/" .. slot3:GetPersonalityTagOptionBg(slot2), "", slot4)
		end

		setActive(slot4, slot6)
	end

	if slot3 and slot5 then
		slot6 = slot2 and slot2 == 2

		if slot6 then
			LoadImageSpriteAsync("neweducateicon/" .. slot3:GetPersonalityTagOptionBg(slot2), "", slot5)
		end

		setActive(slot5, slot6)
	end

	if slot1:Find("type3") then
		if slot2 and slot2 == 3 then
			slot1:Find("Text").localPosition = Vector2(20, 0)

			setActive(slot1:Find("type3"), true)
		else
			slot1:Find("Text").localPosition = Vector2.zero

			setActive(slot1:Find("type3"), false)
		end
	end

	if slot2 and slot2 == 3 and slot1:Find("icon") then
		setActive(slot1:Find("icon"), false)
		setImageSprite(slot1, LoadSprite("ui/story_atlas", "option_bg_left_global"))
	end
end

slot0_0.InitBranches = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot7, slot5_1, slot6_1, slot8_1, slot10_1, slot11_1
	slot5_1 = false
	slot6_1 = slot2_1:GetOptions()
	slot7, slot8_1 = slot0_1:GetOptionContainer(slot2_1)
	slot10_1 = slot0_1.branchCodeList[slot2_1:GetId()]
	slot10_1 = slot10_1 or {}
	slot11_1 = GetOrAddComponent(slot7.container, typeof(CanvasGroup))
	slot11_1.blocksRaycasts = true
	slot0_1.selectedBranchID = nil

	slot7:make(function (slot0, slot1_2, slot2_2)
		local slot6, slot8
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2, slot5_2, slot7_2
			slot3_2 = slot2_2
			slot4_2 = slot6_1[slot1_2 + 1][1]
			slot5_2 = slot6_1[slot1_2 + 1][2]
			slot6 = slot6_1[slot1_2 + 1][3]
			slot7_2 = slot6_1[slot1_2 + 1][4]
			slot8 = table.contains(slot10_1, slot5_2)

			onButton(slot0_1, slot3_2, function ()
				if slot0_1.pause or slot0_1.stop then
					return
				end

				if not slot5_1 then
					return
				end

				slot5_1 = false

				seriesAsync({
					function (slot0)
						slot0_1:PlayOptionEffect(slot1_1, slot2_1, slot1_2, slot2_2, slot4_2, slot5_2, slot7_2, slot11_1, slot5_1, slot0)
					end
				}, function ()
					pg.m02:sendNotification(STORY_EVENT.OPTION_SELECTED, {
						optionalFlag = slot5_2
					})
					slot3_1(slot4_2)
				end)
			end, SFX_PANEL)
			setButtonEnabled(slot3_2, not slot8)

			GetOrAddComponent(slot2_2, typeof(CanvasGroup)).alpha = slot8 and 0.5 or 1

			if slot7_2 then
				slot6 = 3
			end

			slot0_1:UpdateOptionTxt(slot8_1, slot3_2, slot4_2, slot6)

			if slot0_1.script:IsDialogueStyle2() then
				setActive(slot3_2, slot1_2 == 0)

				if slot1_2 > 0 then
					LeanTween.delayedCall(0.066 * slot1_2, System.Action(function ()
						setActive(slot3_2, true)
					end))
				end
			end
		end
	end)
	slot7:align(#slot6_1)
	slot0_1:ShowBranches(slot2_1, function ()
		slot5_1 = true

		if slot4_1 then
			slot4_1()
		end
	end)
end

slot0_0.PlayOptionEffect = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1)
	local slot11, slot12, slot16, slot20, slot13_1, slot14_1, slot17_1, slot18_1, slot19_1
	slot11, slot12 = slot2_1:GetOptionEffects()

	if not slot11 or #slot11 <= 0 then
		slot0_1:OnBranchSelected(slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1)

		return
	end

	slot13_1 = slot11[1]
	slot14_1 = slot11[2]
	slot16 = slot12 == StoryStep.OPTION_ANIM_ONLY_ICON or slot12 == StoryStep.OPTION_ANIM_BOTH
	slot17_1 = pg.PoolMgr.GetInstance()

	slot18_1 = function(slot0_2, slot1_2, slot2_2)
		slot17_1:LoadPoolAssetAsync("ui/" .. slot0_2, "", typeof(GameObject), function (slot0_3)
			local slot1, slot2_3
			slot1 = slot0_3.transform

			setParent(slot1, slot1_2, false)

			slot2_3 = slot1:GetComponent(typeof(DftAniEvent))

			slot2_3:SetEndEvent(function ()
				slot2_3:SetEndEvent(nil)
				slot17_1:ReturnPoolAsset(slot0_2, "", slot0_3)
				slot2_2()
			end)
			setActive(slot1, true)
		end)
	end

	slot19_1 = {}

	if slot12 == StoryStep.OPTION_ANIM_ONLY_BTN or slot12 == StoryStep.OPTION_ANIM_BOTH then
		table.insert(slot19_1, function (slot0)
			slot18_1(slot13_1, slot4_1, slot0)
		end)
	end

	table.insert(slot19_1, function (slot0)
		slot0_1:OnBranchSelected(slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot0)
	end)

	slot20 = {
		function (slot0)
			seriesAsync(slot19_1, slot0)
		end
	}

	if slot16 then
		table.insert(slot20, function (slot0)
			slot18_1(slot14_1, slot0_1.frontTr, slot0)
		end)
	end

	slot8_1.blocksRaycasts = false

	parallelAsync(slot20, function ()
		slot8_1.blocksRaycasts = true

		slot10_1()
	end)
end

slot0_0.OnBranchSelected = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5, slot6, slot7, slot8_1, slot9, slot10_1)
	local slot11, slot12, slot14
	slot0_1.selectedBranchID = slot3

	slot0_1:SetBranchCode(slot1, slot2_1, slot6)

	if slot7 then
		slot0_1:SetGlobalOptionFlag(slot7)
	end

	pg.NewStoryMgr.GetInstance():TrackingOption(slot2_1:GetOptionIndex(), slot6)

	slot11 = slot4:GetComponent(typeof(Animation))

	if slot11 then
		slot8_1.blocksRaycasts = false
		slot14 = slot0_1.script

		slot11:Play(slot14:GetAnimPrefix() .. "confirm")

		slot12 = slot4:GetComponent(typeof(DftAniEvent))

		slot12:SetEndEvent(function ()
			setActive(slot0_1.optionsCg.gameObject, false)

			slot8_1.blocksRaycasts = true

			slot0_1:HideBranchesWithoutSelected(slot2_1)
			slot10_1()
		end)
	else
		setActive(slot0_1.optionsCg.gameObject, false)
		slot0_1:HideBranchesWithoutSelected(slot2_1)
		slot10_1()
	end
end

slot0_0.SetBranchCode = function(slot0, slot1, slot2, slot3)
	local slot4
	slot2:SetBranchCode(slot3)
	slot1:SetBranchCode(slot3)

	slot4 = slot2:GetId()

	if not slot0.branchCodeList[slot4] then
		slot0.branchCodeList[slot4] = {}
	end

	table.insert(slot0.branchCodeList[slot4], slot3)
end

slot0_0.SetGlobalOptionFlag = function(slot0, slot1)
	PlayerPrefs.SetInt(StoryStep.GetGlobalFlagKey(slot1.flagID) .. slot1.flagIndex, slot1.flagValue)
end

slot0_0.ShowBranches = function(slot0, slot1, slot2)
	local slot3, slot9
	setActive(slot0.optionsCg.gameObject, true)

	slot3 = slot0:GetOptionContainer(slot1)

	for slot7 = 0, slot3.container.childCount - 1 do
		slot9 = slot3.container:GetChild(slot7):GetComponent(typeof(Animation))

		if slot9 then
			slot9:Play(slot0.script:GetAnimPrefix() .. "in")
		end
	end

	slot2()
end

slot0_0.HideBranchesWithoutSelected = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot0:GetOptionContainer(slot1)

	for slot6 = 0, slot2.container.childCount - 1 do
		if slot6 ~= slot0.selectedBranchID then
			slot8 = slot2.container:GetChild(slot6):GetComponent(typeof(Animation))

			if slot8 then
				slot8:Play(slot0.script:GetAnimPrefix() .. "unselected")
			end
		end
	end
end

slot0_0.StartMoveNode = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1, slot5_1
	if not slot1_1:ExistMovableNode() then
		slot2_1()

		return
	end

	slot3_1 = slot1_1:GetMovableNode()
	slot4 = {}
	slot5_1 = {}

	for slot9_1, slot10_1 in pairs(slot3_1) do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:LoadMovableNode(slot10_1, function (slot0)
				slot5_1[slot9_1] = slot0

				slot0_2()
			end)
		end)
	end

	parallelAsync(slot4, function ()
		slot0_1:MoveAllNode(slot1_1, slot5_1, slot3_1)
		slot2_1()
	end)
end

slot0_0.MoveAllNode = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot4 = {}

	for slot8_1, slot9_1 in pairs(slot2) do
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = slot3_1[slot8_1]

			slot0_1:moveLocalPath(slot9_1, slot1.path, slot1.time, slot1.delay, slot1.easeType, slot0)
		end)
	end

	slot0_1.moveTargets = slot2

	parallelAsync(slot4, function ()
		slot0_1:ClearMoveNodes(slot1_1)
	end)
end

slot12_0 = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1
	slot5_1 = SpineAnimChar.New()

	slot5_1:SetPaint(slot1_1)
	slot5_1:Load(true, function (slot0)
		slot0:SetParent(slot0_1.movePanel)
		slot0:SetLocalScale(Vector3(slot2_1.scale, slot2_1.scale, 0))
		slot0:SetLocalPosition(slot3_1)
		slot0:SetAction(slot2_1.action, 0)
		slot0:SetName(slot1_1)

		slot0_1.spineChars[slot5_1:GetModel()] = slot5_1

		if slot4_1 then
			slot4_1(slot5_1:GetModel())
		end
	end)
end

slot13_0 = function(slot0, slot1, slot2_1, slot3_1)
	local slot4, slot5_1, slot6_1
	slot4 = GameObject.New("movable")
	slot5_1 = slot4.transform

	slot5_1:SetParent(slot0.movePanel)

	slot4.transform.localScale = Vector3.zero
	slot5_1 = GetOrAddComponent(slot4, typeof(RectTransform))
	slot6_1 = GetOrAddComponent(slot4, typeof(Image))

	LoadSpriteAsync(slot1, "", function (slot0)
		slot6_1.sprite = slot0

		slot6_1:SetNativeSize()

		slot5_1.localScale = Vector3.one
		slot5_1.localPosition = slot2_1

		slot3_1(slot5_1.gameObject)
	end)
end

slot0_0.LoadMovableNode = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1.path[1]
	slot3 = slot3 or Vector3.zero

	if slot1.isSpine then
		slot12_0(slot0, slot1.name, slot1.spineData, slot3, slot2)
	else
		slot13_0(slot0, slot1.name, slot3, slot2)
	end
end

slot0_0.ClearMoveNodes = function(slot0, slot1)
	if not slot1:ExistMovableNode() then
		return
	end

	if slot0.movePanel.childCount <= 0 then
		return
	end

	slot2 = ipairs
	slot3 = slot0.moveTargets or {}

	for slot5, slot6 in slot2(slot3) do
		if slot6:GetComponent(typeof(SpineAnimUI)) == nil then
			Destroy(slot0.movePanel:GetChild(slot5 - 1))
		end
	end

	slot0.moveTargets = {}

	for slot5, slot6 in pairs(slot0.spineChars) do
		slot6:Dispose()

		slot0.spineChars[slot5] = nil
	end

	slot0.spineChars = {}
end

slot0_0.FadeOutStory = function(slot0, slot1, slot2)
	local slot3
	if not slot1:ShouldFadeout() then
		slot2()

		return
	end

	slot3 = slot1:GetFadeoutTime()

	if not slot1:ShouldWaitFadeout() then
		slot0:fadeTransform(slot0._go, 1, 0.3, slot3, true)
		slot2()
	else
		slot0:fadeTransform(slot0._go, 1, 0.3, slot3, true, slot2)
	end
end

slot0_0.GetFadeColor = function(slot0, slot1)
	local slot2, slot3, slot10
	slot2 = {}
	slot3 = {}

	for slot8, slot9 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot10 = {
			name = "_Color",
			color = Color.white
		}

		if slot9.material.shader.name == "UI/GrayScale" then
			slot10 = {
				name = "_GrayScale",
				color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
			}
		elseif slot9.material.shader.name == "UI/Line_Add_Blue" then
			slot10 = {
				name = "_GrayScale",
				color = Color.New(1, 1, 1, 0.5882352941176471)
			}
		end

		table.insert(slot3, slot10)

		if slot9.material == slot9.defaultGraphicMaterial then
			slot9.material = Material.Instantiate(slot9.defaultGraphicMaterial)
		end

		table.insert(slot2, slot9.material)
	end

	return slot2, slot3
end

slot0_0._SetFadeColor = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in ipairs(slot1) do
		if not IsNil(slot8) then
			slot8:SetColor(slot2[slot7].name, slot2[slot7].color * Color.New(slot3, slot3, slot3))
		end
	end
end

slot0_0.SetFadeColor = function(slot0, slot1, slot2)
	slot3, slot4 = slot0:GetFadeColor(slot1)

	slot0:_SetFadeColor(slot3, slot4, slot2)
end

slot0_0._RevertFadeColor = function(slot0, slot1, slot2)
	slot0:_SetFadeColor(slot1, slot2, 1)
end

slot0_0.RevertFadeColor = function(slot0, slot1)
	slot2, slot3 = slot0:GetFadeColor(slot1)

	slot0:_RevertFadeColor(slot2, slot3)
end

slot0_0.fadeTransform = function(slot0_1, slot1, slot2, slot3, slot4, slot5_1, slot6_1)
	local slot9, slot7_1, slot8_1
	if slot4 <= 0 then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	slot7_1, slot8_1 = slot0_1:GetFadeColor(slot1)
	slot9 = LeanTween.value(go(slot1), slot2, slot3, slot4)
	slot9 = slot9:setOnUpdate(System.Action_float(function (slot0)
		slot0_1:_SetFadeColor(slot7_1, slot8_1, slot0)
	end))

	slot9:setOnComplete(System.Action(function ()
		if slot5_1 then
			slot0_1:_RevertFadeColor(slot7_1, slot8_1)
		end

		if slot6_1 then
			slot6_1()
		end
	end))
end

slot0_0.setPaintingAlpha = function(slot0, slot1, slot2)
	local slot3, slot4, slot11
	slot3 = {}
	slot4 = {}

	for slot9, slot10 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot11 = {
			name = "_Color",
			color = Color.white
		}

		if slot10.material.shader.name == "UI/GrayScale" then
			slot11 = {
				name = "_GrayScale",
				color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
			}
		elseif slot10.material.shader.name == "UI/Line_Add_Blue" then
			slot11 = {
				name = "_GrayScale",
				color = Color.New(1, 1, 1, 0.5882352941176471)
			}
		end

		table.insert(slot4, slot11)

		if slot10.material == slot10.defaultGraphicMaterial then
			slot10.material = Material.Instantiate(slot10.defaultGraphicMaterial)
		end

		table.insert(slot3, slot10.material)
	end

	for slot9, slot10 in ipairs(slot3) do
		if not IsNil(slot10) then
			slot10:SetColor(slot4[slot9].name, slot4[slot9].color * Color.New(slot2, slot2, slot2))
		end
	end
end

slot0_0.RegisetEvent = function(slot0_1, slot1, slot2_1)
	setButtonEnabled(slot0_1._go, not slot0_1.autoNext)
	onButton(slot0_1, slot0_1._go, function ()
		if slot0_1.pause or slot0_1.stop then
			return
		end

		removeOnButton(slot0_1._go)
		slot2_1()
	end, SFX_PANEL)
end

slot0_0.flashEffect = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	slot0.flashImg.color = slot4 and Color(0, 0, 0) or Color(1, 1, 1)
	slot0.flashCg.alpha = slot1

	setActive(slot0.flash, true)
	slot0:TweenValueForcanvasGroup(slot0.flashCg, slot1, slot2, slot3, slot5, slot6)
end

slot0_0.Flashout = function(slot0, slot1, slot2)
	slot3, slot4, slot5, slot6 = slot1:GetFlashoutData()

	if not slot3 then
		slot2()

		return
	end

	slot0:flashEffect(slot3, slot4, slot5, slot6, 0, slot2)
end

slot0_0.flashin = function(slot0, slot1, slot2)
	slot3, slot4, slot5, slot6, slot7 = slot1:GetFlashinData()

	if not slot3 then
		slot2()

		return
	end

	slot0:flashEffect(slot3, slot4, slot5, slot6, slot7, slot2)
end

slot0_0.UpdateBg = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	if slot1:ShouldBgGlitchArt() then
		slot0:SetBgGlitchArt(slot1)
	else
		slot2 = slot1:GetBgName()

		if slot2 then
			setActive(slot0.bgPanel, true)

			slot0.bgPanelCg.alpha = 1
			slot3 = slot0.bgImage
			slot3.color = Color.New(1, 1, 1)
			slot3.sprite = slot0:GetBg(slot2)
		end

		slot3 = slot1:GetBgShadow()

		if slot3 then
			local slot4_1
			slot4_1 = slot0.bgImage

			slot0:TweenValue(slot4_1, slot3[1], slot3[2], slot3[3], 0, function (slot0)
				slot4_1.color = Color.New(slot0, slot0, slot0)
			end, nil)
		end

		if slot1:IsBlackBg() then
			setActive(slot0.curtain, true)

			slot0.curtainCg.alpha = 1
		end

		slot4, slot5 = slot1:IsBlackFrontGround()

		if slot4 then
			slot0.curtainFCg.alpha = slot5
		end

		setActive(slot0.curtainF, slot4)
	end

	slot0:ApplyOldPhotoEffect(slot1)
	slot0:OnBgUpdate(slot1)

	slot0.curtain:GetComponent(typeof(Image)).color = slot1:GetBgColor()
end

slot0_0.ApplyOldPhotoEffect = function(slot0, slot1)
	local slot2
	slot2 = slot1:OldPhotoEffect()
	slot3 = slot2 ~= nil

	setActive(slot0.oldPhoto.gameObject, slot3)

	if slot3 then
		if type(slot2) == "table" then
			slot0.oldPhoto.color = Color.New(slot2[1], slot2[2], slot2[3], slot2[4])
		else
			slot0.oldPhoto.color = Color.New(0.62, 0.58, 0.14, 0.36)
		end
	end
end

slot0_0.SetBgGlitchArt = function(slot0, slot1)
	setActive(slot0.bgPanel, false)
	setActive(slot0.bgGlitch, true)
end

slot0_0.GetBg = function(slot0, slot1)
	if not slot0.bgs[slot1] then
		slot0.bgs[slot1] = LoadSprite("bg/" .. slot1)
	end

	return slot0.bgs[slot1]
end

slot0_0.LoadEffects = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot15
	slot3 = slot1:GetEffects()

	if #slot3 <= 0 then
		slot2()

		return
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot3) do
		local slot10_1, slot11_1, slot12_1, slot13_1, slot14_1
		slot10_1 = slot9.name
		slot11_1 = slot9.active
		slot12_1 = slot9.interlayer
		slot13_1 = slot9.center
		slot14_1 = slot9.adapt
		slot15 = slot0_1.effectPanel:Find(slot10_1)
		slot15 = slot15 or slot0_1.centerPanel:Find(slot10_1)

		if slot15 then
			setActive(slot15, slot11_1)
			setParent(slot15, slot13_1 and slot0_1.centerPanel or slot0_1.effectPanel.transform)

			if slot12_1 then
				slot0_1:UpdateEffectInterLayer(slot10_1, slot15)
			end

			if not slot11_1 then
				slot0_1:ClearEffectInterlayer(slot10_1)
			elseif isActive(slot15) then
				setActive(slot15, false)
				setActive(slot15, true)
			end

			if slot14_1 then
				slot0_1:AdaptEffect(slot15)
			end
		else
			local slot16_1
			slot16_1 = ""

			if checkABExist("ui/" .. slot10_1) then
				slot16_1 = "ui"
			elseif checkABExist("effect/" .. slot10_1) then
				slot16_1 = "effect"
			end

			if slot16_1 and slot16_1 ~= "" then
				table.insert(slot4, function (slot0_2)
					LoadAnyAsync(slot16_1 .. "/" .. slot10_1, "", typeof(GameObject), function (slot0)
						setParent(slot0, slot13_1 and slot0_1.centerPanel or slot0_1.effectPanel.transform)

						slot0.transform.localScale = Vector3.one

						setActive(slot0, slot11_1)

						slot0.name = slot10_1

						if slot12_1 then
							slot0_1:UpdateEffectInterLayer(slot10_1, slot0)
						end

						if slot11_1 == false then
							slot0_1:ClearEffectInterlayer(slot10_1)
						end

						if slot14_1 then
							slot0_1:AdaptEffect(slot0)
						end

						slot0_2()
					end)
				end)
			else
				originalPrint("not found effect", slot10_1)
			end
		end
	end

	parallelAsync(slot4, slot2)
end

slot0_0.AdaptEffect = function(slot0, slot1)
	local slot2, slot4, slot5
	slot2 = 1.7777777777777777
	slot3 = pg.UIMgr.GetInstance().OverlayMain.parent.sizeDelta
	slot4 = slot3.x / slot3.y
	slot5 = 1
	slot5 = slot2 < slot4 and slot4 / slot2 or slot2 / slot4
	tf(slot1).localScale = Vector3(slot5, slot5, slot5)
end

slot0_0.UpdateEffectInterLayer = function(slot0, slot1, slot2)
	local slot3, slot10
	slot3 = slot0._go:GetComponent(typeof(Canvas)).sortingOrder

	for slot8, slot9 in ipairs(slot2:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()) do
		slot10 = slot9.sortingOrder

		if slot3 < slot10 then
			slot3 = slot10
		end
	end

	slot3 = slot3 + 1
	slot5 = GetOrAddComponent(slot0.actorTr, typeof(Canvas))
	slot5.overrideSorting = true
	slot5.sortingOrder = slot3
	slot6 = GetOrAddComponent(slot0.frontTr, typeof(Canvas))
	slot6.overrideSorting = true
	slot6.sortingOrder = slot3 + 10
	slot0.activeInterLayer = slot1

	GetOrAddComponent(slot0.frontTr, typeof(GraphicRaycaster))
end

slot0_0.ClearEffectInterlayer = function(slot0, slot1)
	if slot0.activeInterLayer == slot1 then
		RemoveComponent(slot0.frontTr, "GraphicRaycaster")
		RemoveComponent(slot0.actorTr, "Canvas")
		RemoveComponent(slot0.frontTr, "Canvas")

		slot0.activeInterLayer = nil
	end
end

slot0_0.ClearEffects = function(slot0)
	removeAllChildren(slot0.effectPanel)
	removeAllChildren(slot0.centerPanel)

	if slot0.activeInterLayer ~= nil then
		slot0:ClearEffectInterlayer(slot0.activeInterLayer)
	end
end

slot0_0.PlaySoundEffect = function(slot0, slot1)
	local slot3
	if slot1:ShouldPlaySoundEffect() then
		local slot2_1
		slot2_1, slot3 = slot1:GetSoundeffect()

		slot0:DelayCall(slot3, function ()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_1)
		end)
	end

	if slot1:ShouldPlayVoice() then
		slot0:PlayVoice(slot1)
	elseif slot1:ShouldStopVoice() then
		slot0:StopVoice()
	end
end

slot0_0.StopVoice = function(slot0)
	if slot0.currentVoice then
		slot0.currentVoice:Stop(true)

		slot0.currentVoice = nil
	end
end

slot0_0.PlayVoice = function(slot0_1, slot1)
	local slot3, slot2_1, slot4_1
	if slot0_1.voiceDelayTimer then
		slot0_1.voiceDelayTimer:Stop()

		slot0_1.voiceDelayTimer = nil
	end

	slot0_1:StopVoice()

	slot2_1, slot3 = slot1:GetVoice()
	slot4_1 = nil
	slot4_1 = slot0_1:CreateDelayTimer(slot3, function ()
		local slot0
		if slot4_1 then
			slot4_1:Stop()
		end

		if slot0_1.voiceDelayTimer then
			slot0_1.voiceDelayTimer = nil
		end

		slot0 = pg.CriMgr.GetInstance()

		slot0:PlaySoundEffect_V3(slot2_1, function (slot0)
			if slot0 then
				slot0_1.currentVoice = slot0.playback
			end
		end)
	end)
	slot0_1.voiceDelayTimer = slot4_1
end

slot0_0.Reset = function(slot0, slot1, slot2, slot3)
	setActive(slot0.spAnimPanel, false)
	setActive(slot0.castPanel, false)
	setActive(slot0.bgPanel, false)
	setActive(slot0.frontTr, true)

	if not slot1 or not slot1:IsDialogueMode() or not slot2 or not slot2:IsDialogueMode() then
		setActive(slot0.dialoguePanel, false)
	end

	setActive(slot0.asidePanel, false)
	setActive(slot0.curtain, false)
	setActive(slot0.flash, false)
	setActive(slot0.optionsCg.gameObject, false)
	setActive(slot0.bgGlitch, false)
	setActive(slot0.locationTr, false)

	slot0.locationTr.localPosition = slot0.locationTrPos
	slot0.locationStatus = slot9_0
	slot0.flashCg.alpha = 1
	slot0.goCG.alpha = 1

	slot0.animationPlayer:Stop()
	slot0:OnReset(slot1, slot2, slot3)
end

slot0_0.Clear = function(slot0, slot1)
	if slot0.step then
		slot0:ClearMoveNodes(slot0.step)
	end

	slot0.bgs = {}
	slot0.skipOption = nil
	slot0.step = nil
	slot0.goCG.alpha = 1
	slot0.callback = nil
	slot0.autoNext = nil
	slot0.script = nil
	slot0.bgImage.sprite = nil

	slot0:OnClear()

	if slot1 then
		slot1()
	end

	pg.DelegateInfo.New(slot0)
end

slot0_0.StoryEnd = function(slot0, slot1)
	setActive(slot0.iconImage.gameObject, false)

	slot0.iconImage.sprite = nil
	slot0.branchCodeList = {}
	slot0.stop = false
	slot0.pause = false

	if slot0.voiceDelayTimer then
		slot0.voiceDelayTimer:Stop()

		slot0.voiceDelayTimer = nil
	end

	if slot0.currentVoice then
		slot0.currentVoice:Stop(true)

		slot0.currentVoice = nil
	end

	slot0:ClearCheckDispatcher()
	slot0:ClearEffects()
	slot0:Clear()
	slot0:OnEnd(slot1)
end

slot0_0.PlayBgm = function(slot0_1, slot1)
	local slot3, slot4
	if slot1:ShouldStopBgm() then
		slot0_1:StopBgm()
	end

	if slot1:ShoulePlayBgm() then
		local slot2_1
		slot2_1, slot3, slot4 = slot1:GetBgmData()

		slot0_1:DelayCall(slot3, function ()
			slot0_1:RevertBgmVolume()
			pg.BgmMgr.GetInstance():TempPlay(slot2_1)
		end)

		if slot4 and slot4 > 0 then
			slot0_1.defaultBgmVolume = pg.CriMgr.GetInstance():getBGMVolume()

			pg.CriMgr.GetInstance():setBGMVolume(slot4)
		end
	end
end

slot0_0.StopBgm = function(slot0, slot1)
	slot0:RevertBgmVolume()
	pg.BgmMgr.GetInstance():StopPlay()
end

slot0_0.RevertBgmVolume = function(slot0)
	if slot0.defaultBgmVolume then
		pg.CriMgr.GetInstance():setBGMVolume(slot0.defaultBgmVolume)

		slot0.defaultBgmVolume = nil
	end
end

slot0_0.StartUIAnimations = function(slot0_1, slot1_1, slot2)
	parallelAsync({
		function (slot0)
			slot0_1:StartBlinkAnimation(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:StartBlinkWithColorAnimation(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:OnStartUIAnimations(slot1_1, slot0)
		end
	}, slot2)
end

slot0_0.StartBlinkAnimation = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7, slot11
	if slot1:ShouldBlink() then
		local slot6_1, slot8_1, slot9_1, slot10_1
		slot3 = slot1:GetBlinkData()
		slot5 = slot3.number
		slot6_1 = slot3.dur
		slot7 = slot3.delay
		slot8_1 = slot3.alpha[1]
		slot9_1 = slot3.alpha[2]
		slot10_1 = slot3.wait
		slot0_1.flashImg.color = slot3.black and Color(0, 0, 0) or Color(1, 1, 1)

		setActive(slot0_1.flash, true)

		slot11 = {}

		for slot15 = 1, slot5 do
			table.insert(slot11, function (slot0_2)
				local slot1
				slot1 = slot0_1

				slot1:TweenAlpha(slot0_1.flash, slot8_1, slot9_1, slot6_1 / 2, 0, function ()
					slot0_1:TweenAlpha(slot0_1.flash, slot9_1, slot8_1, slot6_1 / 2, slot10_1, slot0_2)
				end)
			end)
		end

		seriesAsync(slot11, function ()
			setActive(slot0_1.flash, false)
		end)
	end

	slot2()
end

slot0_0.StartBlinkWithColorAnimation = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot6, slot10, slot11
	if slot1:ShouldBlinkWithColor() then
		slot3 = slot1:GetBlinkWithColorData()
		slot4 = slot3.color
		slot10 = slot4[3]
		slot11 = slot4[4]
		slot0_1.flashImg.color = Color(slot4[1], slot4[2], slot10, slot11)

		setActive(slot0_1.flash, true)

		slot6 = {}

		for slot10, slot11 in ipairs(slot3.alpha) do
			local slot12_1, slot13_1, slot14_1, slot15_1
			slot12_1 = slot11[1]
			slot13_1 = slot11[2]
			slot14_1 = slot11[3]
			slot15_1 = slot11[4]

			table.insert(slot6, function (slot0)
				local slot1
				slot1 = slot0_1

				slot1:TweenValue(slot0_1.flash, slot12_1, slot13_1, slot14_1, slot15_1, function (slot0)
					slot0_1.flashCg.alpha = slot0
				end, slot0)
			end)
		end

		parallelAsync(slot6, function ()
			setActive(slot0_1.flash, false)
		end)
	end

	slot2()
end

slot0_0.OnStart = function(slot0, slot1)
end

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	slot3()
end

slot0_0.OnBgUpdate = function(slot0, slot1)
end

slot0_0.OnInit = function(slot0, slot1, slot2, slot3)
	if slot3 then
		slot3()
	end
end

slot0_0.OnStartUIAnimations = function(slot0, slot1, slot2)
	if slot2 then
		slot2()
	end
end

slot0_0.OnEnter = function(slot0, slot1, slot2, slot3)
	if slot3 then
		slot3()
	end
end

slot0_0.OnWillExit = function(slot0, slot1, slot2, slot3)
	slot3()
end

slot0_0.OnWillClear = function(slot0, slot1)
end

slot0_0.OnClear = function(slot0)
end

slot0_0.OnEnd = function(slot0, slot1)
end

return slot0_0
