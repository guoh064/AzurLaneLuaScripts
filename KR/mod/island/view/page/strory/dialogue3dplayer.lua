local slot0_0
slot0_0 = class("Dialogue3DPlayer", import("Mgr.Story.model.animation.StoryAnimtion"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)
	pg.DelegateInfo.New(slot0)

	slot0.view = slot1
	slot0._tf = slot1._tf
	slot0.dialogueContainer = slot0._tf:Find("front/dialogue")
	slot0.asideContainer = slot0._tf:Find("front/aside")
	slot0.dialoguePanel = slot0._tf:Find("front/dialogue/1")
	slot0.nameContainer = slot0.dialoguePanel:Find("content/name/tags")
	slot0.nameTxt = slot0.dialoguePanel:Find("content/name/tags/3/Text"):GetComponent(typeof(Text))
	slot0.iconImg = slot0.dialoguePanel:Find("content/name/tags/3/icon")
	slot0.contentTxt = slot0.dialoguePanel:Find("content"):GetComponent(typeof(Text))
	slot0.typewriter = slot0.contentTxt:GetComponent(typeof(Typewriter))
	slot0.blackBg = slot0._tf:Find("black"):GetComponent(typeof(CanvasGroup))
	slot0.optionPanel = slot0.dialoguePanel:Find("options_panel")
	slot0.uiOptionList = UIItemList.New(slot0.dialoguePanel:Find("options_panel/options_l"), slot0.dialoguePanel:Find("options_panel/options_l/option_tpl"))
	slot0.asidePlayer = IslandAsidePlayer.New(slot0.asideContainer)
	slot0.canvasGroup = slot1.canvasGroup
end

slot0_0.NextOne = function(slot0)
	local slot1
	if slot0.script and slot0.script:IsSkipAll() then
		-- Nothing
	end

	if slot0.nextOneFlag then
		return
	end

	if slot0.step and not slot0.step:CanSkip() then
		return
	end

	slot0.autoNext = true

	if slot0.isRegisterEvent then
		triggerButton(slot0._tf)
	else
		slot0.nextOneFlag = true

		slot0:Clear()

		slot1 = slot0.callback
		slot0.callback = nil

		slot1()
	end
end

slot0_0.CancelAuto = function(slot0)
	slot0.autoNext = false

	slot0:ClearTimer(slot0.callback)
end

slot0_0.OnStart = function(slot0, slot1)
end

slot0_0.OnStartAction = function(slot0, slot1, slot2)
	slot0:ActiveDefaultCamera(slot1)
	slot0:StartFadeIn(slot1)
	slot2()
end

slot0_0.OnEndAction = function(slot0, slot1, slot2)
	slot0:StartFadeOut(slot1, slot2)
end

slot0_0.Reset = function(slot0, slot1)
	setActive(slot0.dialogueContainer, slot1 == Dialogue3DStep.STYLE_DIALOGUE)
	setActive(slot0.asideContainer, slot1 == Dialogue3DStep.STYLE_ASIDE)
	removeOnButton(slot0._tf)
	slot0.uiOptionList:align(0)

	slot0.isRegisterEvent = false
	slot0.nextOneFlag = false
	slot0.blackBg.alpha = 0
end

slot0_0.Play = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot6, slot5_1
	slot5_1 = slot3:GetStepByIndex(slot2)

	if not slot5_1 then
		slot4_1()

		return
	end

	slot0.isUnmarkedSkipAll = false

	if slot5_1:ExistOption() and slot3:IsSkipAll() then
		slot3:UnMarkSkipAll()

		slot0.isUnmarkedSkipAll = true
	end

	if slot3:IsSkipAll() then
		slot4_1()

		return
	end

	slot0.canvasGroup.blocksRaycasts = true
	slot0.playerUnit = slot3:GetPlayerRole()

	if not slot5_1 then
		slot4_1()

		return
	end

	slot1:Add(slot5_1)

	slot0.script = slot3
	slot0.callback = slot4_1
	slot0.autoNext = slot3:GetAutoPlayFlag()
	slot0.step = slot5_1

	slot0:SetTimeScale(1 - slot3:GetPlaySpeed() * 0.1)

	slot0.isRegisterEvent = false
	slot6 = slot5_1:GetStyle()

	slot0:Reset(slot6)

	if slot6 == Dialogue3DStep.STYLE_DIALOGUE then
		slot0:PlayDialogue(slot5_1, slot4_1)
	elseif slot6 == Dialogue3DStep.STYLE_ASIDE then
		slot0.asidePlayer:Play(slot5_1:GetAsideSequences(), slot4_1)
	elseif slot6 == Dialogue3DStep.STYLE_EXIT_GROUP then
		slot0:PlayNavObject(slot5_1, function ()
			local slot0
			slot0 = slot5_1:GetNavObject()

			if slot0 then
				IslandCameraMgr.instance:RemoveFromGroup(slot0.transform)
			end
		end, slot4_1)
	elseif slot6 == Dialogue3DStep.STYLE_JOIN_GROUP then
		slot0:PlayNavObject(slot5_1, nil, function ()
			local slot0
			slot0 = slot5_1:GetNavObject()

			if slot0 then
				IslandCameraMgr.instance:AddIntoGroup(slot0.transform, 1, 0)
			end

			slot4_1()
		end)
	end
end

slot0_0.PlayNavObject = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = slot1:GetNavData()

	slot0_1:DelayCall(slot4_1.delay, function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1.view:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.START_PATHFINDER, {
			navData = {
				unitId = slot4_1.object,
				position = slot4_1.position,
				speed = slot4_1.speed,
				hide = slot4_1.hide,
				waitUntilDone = slot4_1.waitUntilDone,
				index = slot4_1.navData
			},
			callback = slot3_1
		})
	end)
end

slot0_0.PlayDialogue = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0)
			slot0_1:SetCustomCameraBlend(slot1_1, slot0)
		end,
		function (slot0)
			parallelAsync({
				function (slot0)
					slot0_1:ActiveCamera(slot1_1, slot0)
				end,
				function (slot0)
					slot0_1:ShakeCamera(slot1_1, slot0)
				end,
				function (slot0)
					slot0_1:StartAction(slot1_1, slot0)
				end
			}, slot0)
		end,
		function (slot0)
			slot0_1:Clear()
			slot0()
		end
	}, slot2)
end

slot0_0.StartFadeIn = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetFadeInTime()

	if slot3 <= 0 then
		if slot2 then
			slot2()
		end

		return
	end

	slot4 = {}

	slot0:CollectFadeInFunc(slot4, slot3)
	seriesAsync(slot4, slot2)
end

slot0_0.StartFadeOut = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetFadeOutTime()

	if slot3 <= 0 then
		if slot2 then
			slot2()
		end

		return
	end

	slot4 = {}

	slot0:CollectFadeOutFunc(slot4, slot3)
	seriesAsync(slot4, slot2)
end

slot0_0.ActiveDefaultCamera = function(slot0, slot1)
	local slot5, slot6
	slot2, slot3, slot4 = slot1:GetLookGroup()
	slot5 = System.Array.CreateInstance(typeof(Transform), #slot2)
	slot6 = System.Array.CreateInstance(typeof(UnityEngine.Vector2), #slot2)

	for slot10 = 0, #slot2 - 1 do
		slot5[slot10] = slot2[slot10 + 1].transform
		slot6[slot10] = UnityEngine.Vector2.New(slot3[slot10 + 1] or 1, slot4[slot10 + 1] or 0)
	end

	if slot5.Length > 1 then
		if slot1:ShouldSetCamOffset() then
			IslandCameraMgr.instance:SetVirtualCameraBodyOffset(IslandConst.INTERACTION_CAMERA_NAME, slot1:GetFollowOffset())
		end

		IslandCameraMgr.instance:LookAtGroup(slot5, slot6)
	elseif slot5.Length == 1 then
		IslandCameraMgr.instance:SetVirtualCameraBodyOffset(IslandConst.SOLO_INTERACTION_CAMERA_NAME, slot1:IsFacingWhenSolo())
		IslandCameraMgr.instance:LookAt(IslandConst.SOLO_INTERACTION_CAMERA_NAME, slot5[0])
	else
		assert(false, "should have at least one target")
	end
end

slot0_0.DisactiveDefaultCamera = function(slot0)
	IslandCameraMgr.instance:LookAt(slot0.playerUnit.transform)
end

slot0_0.ShowOptions = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetOptionList()

	slot0_1.uiOptionList:make(function (slot0, slot1, slot2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			setText(slot2.transform:Find("main/content/Text"), HXSet.hxLan(slot3_2.content))

			slot5 = slot2.transform:Find("main/icon"):GetComponent(typeof(Image))
			slot5.sprite = GetSpriteFromAtlas("ui/story_atlas", slot3_2.icon)

			slot5:SetNativeSize()
			onButton(slot0_1, slot2, function ()
				slot0_1:ResponseOption(slot3_2, slot2_1)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiOptionList:align(#slot3_1)
end

slot0_0.ResponseOption = function(slot0, slot1, slot2)
	if slot1.type == Dialogue3DStep.OPTION_TYPE_TEXT then
		slot0.script:SetBranchCode(slot1.param)
	elseif slot1.type == Dialogue3DStep.OPTION_TYPE_PAGE then
		slot0.script:MarkSkipAll()
		slot0.view:emit(ISLAND_EX_EVT.OPEN_PAGE, _G[slot1.param])
	elseif slot1.type == Dialogue3DStep.OPTION_TYPE_TASK then
		slot0.script:MarkSkipAll()
		slot0.view:emit(ISLAND_EX_EVT.TRIGGER_TASK, slot1.param)
	elseif slot1.type == Dialogue3DStep.OPTION_TYPE_EXIT then
		slot0.script:MarkSkipAll()
	end

	slot0:PlayOptionExitAnimation(slot2)
end

slot0_0.PlayOptionExitAnimation = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = {}
	slot3 = slot0_1.uiOptionList

	slot3:eachActive(function (slot0, slot1_2)
		table.insert(slot2_1, function (slot0_3)
			slot1_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
				slot0_3()
			end)
			slot1_2:GetComponent(typeof(Animation)):Play("anim_IslandStoryUI_Tpl_Out")
		end)
	end)
	parallelAsync(slot2_1, function ()
		local slot0
		slot0 = slot0_1.uiOptionList

		slot0:each(function (slot0, slot1)
			slot1:GetComponent(typeof(DftAniEvent)):SetEndEvent(nil)
		end)
		slot1_1()
	end)
end

slot0_0.SetCustomCameraBlend = function(slot0, slot1, slot2)
	slot2()
end

slot0_0.ClearCustomCameraBlend = function(slot0)
end

slot0_0.StartAction = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	slot3 = slot1:GetPlayMode()

	if slot3 == Dialogue3DStep.PLAY_MODE_SCENE_TIMELINE then
		setActive(slot0_1._tf, false)

		slot4 = slot0_1.view

		slot4:emit(ISLAND_EX_EVT.PLAY_TIMELINE, slot1:GetSceneTimelinePath(), {}, function ()
			setActive(slot0_1._tf, true)
			slot2_1()
		end)
	elseif slot3 == Dialogue3DStep.PLAY_MODE_TIMELINE then
		slot2_1()
	elseif slot3 == Dialogue3DStep.PLAY_MODE_DIALOGUE then
		slot0_1:UpdateDialogue(slot1, slot2_1)
	else
		assert(false, "not support play mode")
		slot2_1()
	end
end

slot0_0.CollectFadeInFunc = function(slot0_1, slot1, slot2_1)
	slot0_1.blackBg.alpha = 1

	table.insert(slot1, function (slot0)
		local slot6
		slot6 = slot2_1

		slot0_1:TweenValueForcanvasGroup(slot0_1.blackBg, 1, 0, slot6 or 0.5, 0, slot0)
	end)
	table.insert(slot1, function (slot0)
		slot0_1:UnscaleDelayCall(1, slot0)
	end)
end

slot0_0.CollectFadeOutFunc = function(slot0_1, slot1, slot2_1)
	slot0_1.blackBg.alpha = 0

	table.insert(slot1, function (slot0)
		local slot6
		slot6 = slot2_1

		slot0_1:TweenValueForcanvasGroup(slot0_1.blackBg, 0, 1, slot6 or 0.5, 0, slot0)
	end)
end

slot0_0.ActiveCamera = function(slot0, slot1_1, slot2)
	local slot3, slot4
	if not slot1_1:ShouldActiveCamera() then
		slot2()

		return
	end

	slot3 = slot1_1:ShouldFadeCamera()
	slot4 = {}

	if slot3 then
		slot0:CollectFadeOutFunc(slot4)
	end

	table.insert(slot4, function (slot0)
		IslandCameraMgr.instance:ActiveVirtualCamera(slot1_1:GetActiveCamera())
		slot0()
	end)

	if slot3 then
		slot0:CollectFadeInFunc(slot4)
	end

	seriesAsync(slot4, slot2)
end

slot0_0.ShakeCamera = function(slot0_1, slot1_1, slot2)
	if not slot1_1:ShouldCameraShake() then
		slot2()

		return
	end

	seriesAsync({
		function (slot0)
			slot0_1:LoadShakeSrc(slot1_1, slot0)
		end,
		function (slot0)
			if slot0_1.shakeCameraSrc then
				slot0_1.shakeCameraSrc:GetComponent("Cinemachine.CinemachineImpulseSource"):GenerateImpulse()
			end

			slot0()
		end
	}, slot2)
end

slot0_0.LoadShakeSrc = function(slot0_1, slot1, slot2_1)
	local slot4
	slot4 = PoolMgr.GetInstance()

	slot4:GetUI(slot1:GetCameraShakeSrc(), true, function (slot0)
		slot0_1.shakeCameraSrc = slot0

		slot2_1()
	end)
end

slot0_0.UpdateDialogue = function(slot0_1, slot1_1, slot2_1)
	parallelAsync({
		function (slot0)
			slot0_1:LoadContentAndIcon(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:PlayCharatorAnimation(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdateTypeWriter(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:StartUIAnimations(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:TryFace2Face(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:TryTurn2Unit(slot1_1, slot0)
		end
	}, function ()
		slot0_1:RegisterEvent(slot1_1, slot2_1)
	end)
end

slot0_0.TryTurn2Unit = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1:GetTurntoList()) do
		table.insert(slot3, function (slot0)
			local slot1, slot2
			slot1 = slot0_1.script:GetRole(slot8_1[1])
			slot2 = slot0_1.script:GetRole(slot8_1[2])

			if slot2 == nil or slot1 == nil then
				slot0()

				return
			end

			slot0_1:Turn2Unit(slot1.transform, slot2.transform, slot0)
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0_0.Turn2Unit = function(slot0, slot1, slot2, slot3)
	slot1.rotation = Quaternion.Euler(0, Quaternion.LookRotation(slot2.position - slot1.position).eulerAngles.y, 0)

	slot3()
end

slot0_0.TryFace2Face = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1:GetFace2FaceList()) do
		table.insert(slot3, function (slot0)
			local slot1, slot2
			slot1 = slot0_1.script:GetRole(slot8_1[1])
			slot2 = slot0_1.script:GetRole(slot8_1[2])

			if slot2 == nil or slot1 == nil then
				slot0()

				return
			end

			slot0_1:Face2Face(slot1.transform, slot2.transform, slot0)
		end)
	end

	seriesAsync(slot3, slot2)
end

slot0_0.Face2Face = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot2.position - slot1.position
	slot5 = slot1.position - slot2.position

	if slot4.sqrMagnitude > 0.0001 then
		slot1.rotation = Quaternion.Euler(0, Quaternion.LookRotation(slot4).eulerAngles.y, 0)
	end

	if slot5.sqrMagnitude > 0.0001 then
		slot2.rotation = Quaternion.Euler(0, Quaternion.LookRotation(slot5).eulerAngles.y, 0)
	end

	if slot3 then
		slot3()
	end
end

slot0_0.StartUIAnimations = function(slot0, slot1, slot2)
	if not slot1:ShouldShakeDailogue() then
		slot2()

		return
	end

	slot3 = slot1:GetShakeDailogueData()

	slot0:TweenMovex(slot0.dialoguePanel, slot3.x, slot0.dialoguePanel.localPosition.x, slot3.speed, slot3.delay, slot3.number, slot2)
end

slot0_0.RegisterEvent = function(slot0, slot1, slot2)
	if not slot0.callback then
		return
	end

	setActive(slot0.optionPanel, slot1:ExistOption())

	if slot1:ExistOption() then
		slot0:ShowOptions(slot1, slot2)
	elseif slot0.autoNext then
		slot0:UnscaleDelayCall(slot0.script:GetTriggerDelayTime(), slot2)
	else
		onButton(slot0, slot0._tf, slot2, SFX_PANEL)
	end

	slot0.isRegisterEvent = true
end

slot0_0.UpdateTypeWriter = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6_1
	slot3 = slot1:GetSay()
	slot4 = 999

	if slot3 and slot3 ~= "" then
		slot4 = System.String.New(slot3).Length
	end

	if not slot3 or slot3 == "" or slot3 == "…" or #slot3 <= 1 or slot4 <= 1 then
		slot2_1()

		return
	end

	slot5 = slot1:GetTypewriter()

	if not slot5 or slot0_1.isUnmarkedSkipAll then
		slot2_1()

		return
	end

	slot0_1.typewriter.endFunc = function()
		slot0_1.typewriterSpeed = 0
		slot0_1.typewriter.endFunc = nil

		removeOnButton(slot0_1._tf)
		slot2_1()
	end

	slot0_1.typewriterSpeed = math.max((slot5.speed or 0.1) * slot0_1.timeScale, 0.001)
	slot6_1 = slot5.speedUp
	slot6_1 = slot6_1 or slot0_1.typewriterSpeed

	slot0_1.typewriter:setSpeed(slot0_1.typewriterSpeed)
	slot0_1.typewriter:Play()
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.puase or slot0_1.stop then
			return
		end

		slot0_1.typewriterSpeed = math.min(slot0_1.typewriterSpeed, slot6_1)

		slot0_1.typewriter:setSpeed(slot0_1.typewriterSpeed)
	end, SFX_PANEL)
end

slot0_0.LoadContentAndIcon = function(slot0, slot1, slot2)
	local slot4
	setActive(slot0.nameContainer, not slot1:IsHideName())

	slot0.nameTxt.text = slot1:GetName() .. ("<size=24>" .. slot1:GetSubName() .. "</size>")
	slot0.contentTxt.text = slot1:GetSay()
	slot4 = slot1:GetActorIcon()

	if slot4 then
		GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. slot4, "", slot0.iconImg)
	end

	setActive(slot0.iconImg, not slot1:IsHideIcon())
	slot2()
end

slot0_0.PlayCharatorAnimation = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	if not slot1:ExistAnimation() then
		slot2()

		return
	end

	slot3 = slot0.script:GetRole(slot1:GetUnitData())

	if not slot3 then
		slot2()

		return
	end

	slot4 = slot1:GetAnimation()
	slot5 = slot3:GetComponent(typeof(Animator))
	slot5 = slot5 or slot3.transform:GetChild(0):GetComponent(typeof(Animator))

	if not slot5:GetCurrentAnimatorStateInfo(0):IsName(slot4) then
		slot6 = Animator.StringToHash(slot4)

		for slot10 = 1, slot5.layerCount do
			slot5:CrossFadeInFixedTime(slot6, 0.2, slot10 - 1)
		end
	end

	slot2()
end

slot0_0.Clear = function(slot0)
	slot0.asidePlayer:Clear()

	slot0.canvasGroup.blocksRaycasts = true

	slot0.uiOptionList:align(0)
	removeOnButton(slot0._tf)
	slot0:ClearAnimation()

	slot0.blackBg.alpha = 0

	if slot0.shakeCameraSrc then
		Object.Destroy(slot0.shakeCameraSrc)

		slot0.shakeCameraSrc = nil
	end
end

slot0_0.OnEnd = function(slot0)
	slot0:DisactiveDefaultCamera()
	slot0:ClearCustomCameraBlend()
end

slot0_0.Dispose = function(slot0)
	slot0.asidePlayer:Dispose()

	slot0.asidePlayer = nil

	pg.DelegateInfo.Dispose(slot0)
end

return slot0_0
