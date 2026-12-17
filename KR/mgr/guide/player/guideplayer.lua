local slot0, slot1_0, slot2_0
slot0 = class("GuidePlayer")

slot0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0.bgCg = slot1:Find("BG"):GetComponent(typeof(CanvasGroup))
	slot0.windowContainer = slot1:Find("windows")
	slot0.charContainer = slot1:Find("char")
	slot0.maskTr = slot1:Find("mask")
	slot0.dialogueWindows = pg.NewGuideMgr.GetInstance().dialogueWindows
	slot0.counsellors = pg.NewGuideMgr.GetInstance().counsellors
	slot0.uiFinder = pg.NewGuideMgr.GetInstance().uiFinder
	slot0.uiDuplicator = pg.NewGuideMgr.GetInstance().uiDuplicator
	slot0.uiLoader = pg.NewGuideMgr.GetInstance().uiLoader
	slot0.uiFloatCollctor = pg.NewGuideMgr.GetInstance().uiFloatCollctor
	slot0.root = slot1:Find("target")
end

slot0.Execute = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0)
			slot0_1:UpdateCanClickMask(slot1_1)
			slot0_1:HideDialogueWindows()
			slot0_1:UpdateStyle(slot1_1)
			slot0_1:DoDelay(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:WaitUntilSceneEnter(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckBaseUI(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckSprite(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:ShowDialogueWindow(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdateHighLight(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:OnExecution(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:RegisterEvent(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:Clear()
			slot0()
		end
	}, slot2)
end

slot0.UpdateCanClickMask = function(slot0, slot1)
	setActive(slot0.maskTr, not slot1:CanClick())
end

slot0.CheckBaseUI = function(slot0, slot1, slot2_1)
	if not slot1:ShouldCheckBaseUI() then
		slot2_1()

		return
	end

	slot0:SearchUI(slot1:GetBaseUI(), function (slot0)
		if not slot0 then
			pg.NewGuideMgr.GetInstance():Stop()

			return
		end

		slot2_1()
	end)
end

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetComponent(typeof(Image))

	return not (IsNil(slot2.sprite) or slot1 and slot2.sprite.name == slot1)
end

slot0.CheckSprite = function(slot0_1, slot1, slot2_1)
	local slot3_1
	if not slot1:ShouldCheckSpriteUI() then
		slot2_1()

		return
	end

	slot3_1 = slot1:GetSpriteUI()

	slot0_1:SearchUI(slot3_1, function (slot0)
		local slot1_2, slot2_2, slot3_2
		if not slot0 then
			pg.NewGuideMgr.GetInstance():Stop()

			return
		end

		slot1_2 = slot3_1.childPath and slot0:Find(slot3_1.childPath) or slot0

		slot0_1:ClearSpriteTimer()

		slot2_2 = 0
		slot3_2 = 10
		slot0_1.spriteTimer = Timer.New(function ()
			slot2_2 = slot2_2 + 1

			if slot2_2 == slot3_2 then
				slot0_1:ClearSpriteTimer()

				return
			end

			if slot1_0(slot1_2, slot3_1.defaultName) then
				slot0_1:ClearSpriteTimer()
				slot2_1()
			end
		end, 0.5, -1)

		slot0_1.spriteTimer:Start()
	end)
end

slot0.ClearSpriteTimer = function(slot0)
	if slot0.spriteTimer then
		slot0.spriteTimer:Stop()

		slot0.spriteTimer = nil
	end
end

slot0.UpdateStyle = function(slot0, slot1)
	slot0.bgCg.alpha = slot1:GetAlpha()
end

slot0.DoDelay = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetDelay()

	if slot3 <= 0 then
		slot2()

		return
	end

	slot0.delayTimer = Timer.New(slot2, slot3, 1)

	slot0.delayTimer:Start()
end

slot0.OnSceneEnter = function(slot0)
	if slot0.waitSceneData and pg.NewGuideMgr.GetInstance():ExistScene(slot0.waitSceneData.sceneName) then
		slot0:ClearWaitUntilSceneTimer()
		slot0.waitSceneData.callback()

		slot0.waitSceneData = nil
	end
end

slot0.WaitUntilSceneEnter = function(slot0, slot1, slot2)
	local slot3
	if not slot1:ShouldWaitScene() then
		slot2()

		return
	end

	slot0:ClearWaitUntilSceneTimer()

	slot3 = slot1:GetWaitScene()

	if pg.NewGuideMgr.GetInstance():ExistScene(slot3) then
		slot2()
	else
		slot0.waitSceneData = {
			sceneName = slot3,
			callback = slot2
		}

		slot0:AddWaitUntilSceneTimer()
	end
end

slot0.AddWaitUntilSceneTimer = function(slot0_1)
	slot0_1.waitUntilSceneTimer = Timer.New(function ()
		slot0_1:ClearWaitUntilSceneTimer()
		pg.NewGuideMgr.GetInstance():Stop()
	end, 10, 1)

	slot0_1.waitUntilSceneTimer:Start()
end

slot0.ClearWaitUntilSceneTimer = function(slot0)
	if slot0.waitUntilSceneTimer then
		slot0.waitUntilSceneTimer:Stop()

		slot0.waitUntilSceneTimer = nil
	end
end

slot0.ShowDialogueWindow = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1
	if not slot1_1:ShouldShowDialogue() then
		slot0_1:HideDialogueWindows()
		slot2()

		return
	end

	slot3 = {}
	slot4_1 = slot1_1:GetDialogueType()

	if not slot0_1.dialogueWindows[slot4_1] then
		table.insert(slot3, function (slot0)
			slot0_1:LoadDialogueWindow(slot4_1, slot0)
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1:UpdateDialogue(slot1_1, slot0_1.dialogueWindows[slot4_1], slot0)
	end)
	seriesAsync(slot3, slot2)
end

slot0.UpdateDialogue = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6_1
	slot0_1:ActiveDialogueWindow(slot2_1)

	slot4 = slot1:GetStyleData()

	setText(slot2_1:Find("content"), slot4.text)

	slot2_1.localScale = slot4.scale
	slot2_1.localPosition = slot4.position
	slot2_1:Find("content").localScale = slot4.scale
	slot5 = slot2_1:Find("hand")

	if not IsNil(slot5) then
		slot5.localPosition = slot4.handPosition
		slot5.eulerAngles = slot4.handAngle
	end

	slot6_1 = slot4.counsellor

	if slot6_1 then
		seriesAsync({
			function (slot0)
				slot0_1:LoadCounsellor(slot6_1.name, slot0)
			end,
			function (slot0)
				local slot1
				slot1 = slot0_1.counsellors[slot6_1.name]

				setActive(slot1, true)

				slot1.localPosition = slot2_1.localPosition + Vector3(slot6_1.position.x, slot6_1.position.y, 0)
				slot1.localScale = Vector3(slot6_1.scale.x, slot6_1.scale.y, 1)

				slot0()
			end
		}, slot3)
	else
		for slot10, slot11 in pairs(slot0_1.counsellors) do
			setActive(slot11, false)
		end

		slot3()
	end
end

slot0.LoadCounsellor = function(slot0_1, slot1_1, slot2_1)
	if not slot0_1.counsellors[slot1_1] then
		LoadAnyAsync("guideitem/" .. slot1_1, "", nil, function (slot0)
			if IsNil(slot0) then
				return
			end

			SetParent(slot0, slot0_1.charContainer)

			slot0_1.counsellors[slot1_1] = slot0.transform

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0.LoadDialogueWindow = function(slot0_1, slot1_1, slot2_1)
	LoadAnyAsync("guideitem/window_" .. slot1_1, "", nil, function (slot0)
		if IsNil(slot0) then
			return
		end

		setParent(slot0, slot0_1.windowContainer)

		slot0_1.dialogueWindows[slot1_1] = slot0.transform

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0.ActiveDialogueWindow = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.dialogueWindows) do
		setActive(slot6, slot6 == slot1)
	end
end

slot0.HideDialogueWindows = function(slot0)
	for slot4, slot5 in pairs(slot0.dialogueWindows) do
		setActive(slot5, false)
	end
end

slot2_0 = function(slot0, slot1, slot2, slot3)
	if slot3.type == GuideStep.HIGH_TYPE_GAMEOBJECT then
		slot0.uiDuplicator:Duplicate(slot2, {
			clearAllEvent = true
		})
	elseif slot3.type == GuideStep.HIGH_TYPE_LINE then
		slot4 = slot2.rect
		slot5 = slot0._tf:InverseTransformPoint(slot2.position)

		slot0.uiLoader:LoadHighLightArea({
			position = Vector3(slot5.x, slot5.y, 0) + Vector3(slot4.x, slot4.y, 0),
			size = Vector2(slot4.width, slot4.height),
			length = slot1:GetHighlightLength(),
			name = slot1:GetHighlightName()
		})
	elseif slot3.type == GuideStep.HIGH_TYPE_FLOAT then
		slot0.uiFloatCollctor:SetFloat(slot2)
	end
end

slot0.UpdateHighLight = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	slot3 = slot1_1:GetHighLightTarget()

	if #slot3 <= 0 then
		slot2()

		return
	end

	slot4 = {}

	for slot8, slot9_1 in ipairs(slot3) do
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:SearchUI(slot9_1, function (slot0)
				if not slot0 then
					pg.NewGuideMgr.GetInstance():Stop()

					return
				end

				slot2_0(slot0_1, slot1_1, slot0, slot9_1)
				slot0_2()
			end)
		end)
	end

	parallelAsync(slot4, slot2)
end

slot0.SearchUI = function(slot0, slot1, slot2)
	slot0.uiFinder:Search({
		path = slot1.path,
		delay = slot1.delay,
		childIndex = slot1.pathIndex,
		conditionData = slot1.conditionData,
		callback = slot2
	})
end

slot0.SearchWithoutDelay = function(slot0, slot1, slot2)
	slot0.uiFinder:SearchWithoutDelay({
		path = slot1.path,
		delay = slot1.delay,
		childIndex = slot1.pathIndex,
		conditionData = slot1.conditionData,
		callback = slot2
	})
end

slot0.RegisterEvent = function(slot0_1, slot1_1, slot2_1)
	if slot1_1:ExistTrigger() then
		removeOnButton(slot0_1._tf)
		slot2_1()

		return
	end

	onButton(pg.NewGuideMgr.GetInstance(), slot0_1._tf, function ()
		local slot0, slot2
		if slot1_1:ShouldGoScene() then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE[slot1_1.sceneName])
			slot2_1()
		elseif slot1_1:ShouldTriggerOtherTarget() then
			slot0 = slot0_1
			slot2 = slot1_1

			slot0:SearchUI(slot2:GetOtherTriggerTarget(), function (slot0)
				triggerButton(slot0)
				slot2_1()
			end)
		else
			slot2_1()
		end
	end, SFX_PANEL)
end

slot0.NextOne = function(slot0)
	triggerButton(slot0._tf)
end

slot0.HideCounsellors = function(slot0)
	for slot4, slot5 in pairs(slot0.counsellors) do
		setActive(slot5, false)
	end
end

slot0.Clear = function(slot0)
	slot0:HideCounsellors()
	slot0:HideDialogueWindows()
	slot0:ClearSpriteTimer()
	setActive(slot0.maskTr, false)
	removeOnButton(slot0._tf)
	slot0:OnClear()

	if slot0.delayTimer then
		slot0.delayTimer:Stop()

		slot0.delayTimer = nil
	end

	slot0.uiFinder:Clear()
	slot0.uiDuplicator:Clear()
	slot0.uiLoader:Clear()
	slot0.uiFloatCollctor:Clear()
end

slot0.OnExecution = function(slot0, slot1, slot2)
	slot2()
end

slot0.OnClear = function(slot0)
end

return slot0
