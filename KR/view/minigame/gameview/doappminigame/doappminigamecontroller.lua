local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("DOAPPMiniGameController")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot1

	slot0:InitTimer()
	slot0:InitGameUI(slot2)
end

slot1_0 = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:GetComponentsInChildren(typeof(Animator), true):ToTable()) do
		slot7.speed = slot1
	end
end

slot0.InitTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:OnTimer(DOAPPGameConfig.TIME_INTERVAL)
	end, DOAPPGameConfig.TIME_INTERVAL, -1)

	if IsUnityEditor and not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.AddDebugInput, slot0_1)

		UpdateBeat:AddListener(slot0_1.handle)
	end
end

slot0.AddDebugInput = function(slot0)
	local slot1
	slot1 = {
		"E",
		"S",
		"W",
		"N"
	}

	for slot6, slot7 in ipairs({
		"D",
		"S",
		"A",
		"W"
	}) do
		if Input.GetKeyDown(KeyCode[slot7]) then
			slot0.cacheInput = slot1[slot6]
		end

		if Input.GetKeyUp(KeyCode[slot7]) and slot0.cacheInput == slot1[slot6] then
			slot0.cacheInput = nil
		end
	end
end

slot2_0 = {
	"Light",
	"Heavy",
	"Dodge"
}

slot0.InitGameUI = function(slot0_1, slot1)
	slot0_1.rtViewport = slot1:Find("Viewport")
	slot0_1.rtBg = slot0_1.rtViewport:Find("MainContent/bg")
	slot0_1.rtCharacter = slot0_1.rtViewport:Find("MainContent/character")
	slot0_1.rtPlayContent = slot0_1.rtViewport:Find("MainContent/playContent")
	slot0_1.rtBtns = slot1:Find("Controller/middle/btn")

	eachChild(slot0_1.rtBtns, function (slot0_2)
		onButton(slot0_1.binder, slot0_2, function ()
			slot0_1.selectAction = table.indexof(slot2_0, slot0_2.name)

			setActive(slot0_1.rtBtns, false)
			slot0_1:AfterSelect()
		end, SFX_CONFIRM)
	end)
	setActive(slot0_1.rtBtns, false)

	slot0_1.rtFloatUI = slot1:Find("Controller/middle/targetUI")

	setActive(slot0_1.rtFloatUI, false)
	eachChild(slot0_1.rtPlayContent:Find("middle/EffectObject"), function (slot0_2)
		slot0_2:Find("Image"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)
	eachChild(slot0_1.rtPlayContent:Find("middle/EffectOtherObject"), function (slot0_2)
		slot0_2:Find("Image"):GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)

	slot0_1.rtPointShow = slot1:Find("Controller/middle/point")
	slot0_1.textTime = slot1:Find("Controller/top/panel/time")
	slot0_1.rtPoint = slot1:Find("Controller/top/self")
	slot0_1.rtPointOther = slot1:Find("Controller/top/others")
end

slot3_0 = {
	"Misaki",
	"Marie",
	"Tamaki",
	"Luna"
}

slot0.SetCharacter = function(slot0_1, slot1_1)
	local slot2, slot3, slot4_1
	slot2 = table.indexof(slot3_0, slot1_1)
	slot0_1.rtTarget = cloneTplTo(slot0_1.rtCharacter:Find(slot1_1), slot0_1.rtPlayContent:Find("front"), slot1_1)
	slot3 = slot0_1.rtTarget:Find("Image"):GetComponent(typeof(DftAniEvent))

	slot3:SetEndEvent(function ()
		if math.abs(slot0_1.deltaMove) > 2 then
			slot0_1:ReadyPoint()
		else
			slot0_1:UpdateReady(slot0_1.rtTarget)
		end
	end)
	slot3:SetTriggerEvent(function ()
		slot0_1.countTarget = slot0_1.countTarget + 1

		eachChild(slot0_1.rtTarget:Find("effect"), function (slot0)
			if slot0.name == slot0_1.statusTarget .. "_" .. slot0_1.countTarget then
				setActive(slot0, true)
			end
		end)
	end)
	eachChild(slot0_1.rtTarget:Find("effect"), function (slot0_2)
		slot0_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)
	eachChild(slot0_1.rtPoint:Find("icon/mask"), function (slot0)
		setActive(slot0, slot0.name == slot1_1)
	end)

	slot4_1 = slot3_0[(slot2 + math.random(3) + 3) % 4 + 1]
	slot0_1.rtOtherTarget = cloneTplTo(slot0_1.rtCharacter:Find(slot4_1), slot0_1.rtPlayContent:Find("back"), slot4_1)

	eachChild(slot0_1.rtOtherTarget, function (slot0)
		setAnchoredPosition(slot0, {
			x = 5
		})
	end)
	setLocalScale(slot0_1.rtOtherTarget, {
		x = -1
	})

	slot3 = slot0_1.rtOtherTarget:Find("Image"):GetComponent(typeof(DftAniEvent))

	slot3:SetEndEvent(function ()
		if math.abs(slot0_1.deltaMove) > 2 then
			slot0_1:ReadyPoint()
		else
			slot0_1:UpdateReady(slot0_1.rtOtherTarget)
		end
	end)
	slot3:SetTriggerEvent(function ()
		slot0_1.countOther = slot0_1.countOther + 1

		eachChild(slot0_1.rtOtherTarget:Find("effect"), function (slot0)
			if slot0.name == slot0_1.statusOther .. "_" .. slot0_1.countOther then
				setActive(slot0, true)
			end
		end)
	end)
	eachChild(slot0_1.rtOtherTarget:Find("effect"), function (slot0_2)
		slot0_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)
	eachChild(slot0_1.rtPointOther:Find("icon/mask"), function (slot0)
		setActive(slot0, slot0.name == slot4_1)
	end)

	slot0_1.rtEffectObject = slot0_1.rtPlayContent:Find("middle/EffectObject")
end

slot4_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0:Find("point")

	for slot6 = slot2.childCount, 1, -1 do
		triggerToggle(slot2:GetChild(slot6 - 1), slot6 <= slot1)
	end
end

slot0.UpdatePoint = function(slot0)
	slot4_0(slot0.rtPoint, slot0.myPoint)
	slot4_0(slot0.rtPointOther, slot0.otherPoint)
end

slot0.UpdateReady = function(slot0_1, slot1_1)
	onNextTick(function ()
		if slot1_1 == slot0_1.rtTarget then
			setActive(slot0_1.rtBtns, true)
		elseif slot1_1 == slot0_1.rtOtherTarget then
			setAnchoredPosition(slot0_1.rtFloatUI, {
				x = slot0_1.deltaMove * 60
			})

			slot0_1.otherSelectAction = math.random(3)

			eachChild(slot0_1.rtFloatUI, function (slot0)
				setActive(slot0, slot0.name == tostring(slot0_1.otherSelectAction))
			end)

			slot0_1.selectCountdown = DOAPPGameConfig.SELECT_TIME

			setSlider(slot0_1.rtFloatUI:Find(slot0_1.otherSelectAction .. "/Slider"), 0, DOAPPGameConfig.SELECT_TIME, DOAPPGameConfig.SELECT_TIME - slot0_1.selectCountdown)
			setActive(slot0_1.rtFloatUI, true)
			slot0_1:AfterSelect()
		else
			assert(false)
		end

		setAnchoredPosition(slot1_1, {
			x = slot0_1.deltaMove * 10
		})
	end)
	quickPlayAnimator(slot1_1:Find("Image"), "Idle")
end

slot0.PlayEffect = function(slot0, slot1)
	setAnchoredPosition(slot0.rtEffectObject, {
		x = slot0.deltaMove * 10
	})

	slot0.effectCountdownDic[slot1] = DOAPPGameConfig.EFFECT_COUNTDOWN[slot1]
end

slot0.AfterSelect = function(slot0_1)
	if slot0_1.selectAction and slot0_1.otherSelectAction then
		setActive(slot0_1.rtFloatUI, false)
		switch((slot0_1.selectAction - slot0_1.otherSelectAction + 3) % 3, {
			[0] = function ()
				quickPlayAnimator(slot0_1.rtTarget:Find("Image"), "Draw")
				quickPlayAnimator(slot0_1.rtOtherTarget:Find("Image"), "Draw")

				slot0_1.stopTarget = nil

				slot0_1:PlayEffect("Draw")

				slot0_1.blockMoveBg = true
			end,
			function ()
				local slot0
				slot0_1.deltaMove = slot0_1.deltaMove + 1
				slot0 = math.abs(slot0_1.deltaMove) > 2 and {
					"Win_",
					"Lose_"
				}
				slot0 = slot0 or {
					"Attack_",
					"Damage_"
				}

				setParent(slot0_1.rtTarget, slot0_1.rtPlayContent:Find("front"))
				quickPlayAnimator(slot0_1.rtTarget:Find("Image"), slot0[1] .. slot2_0[slot0_1.selectAction])

				slot0_1.statusTarget = slot0[1] .. slot2_0[slot0_1.selectAction]
				slot0_1.countTarget = 0

				setParent(slot0_1.rtOtherTarget, slot0_1.rtPlayContent:Find("back"))
				quickPlayAnimator(slot0_1.rtOtherTarget:Find("Image"), slot0[2] .. slot2_0[slot0_1.otherSelectAction])

				slot0_1.statusOther = slot0[2] .. slot2_0[slot0_1.otherSelectAction]
				slot0_1.countOther = 0
				slot0_1.rtEffectObject = slot0_1.rtPlayContent:Find("middle/EffectObject")
				slot0_1.stopTarget = slot0_1.rtOtherTarget

				slot0_1:PlayEffect(slot2_0[slot0_1.selectAction])

				slot0_1.blockMoveBg = true

				if math.abs(slot0_1.deltaMove) > 2 then
					slot0_1.loseDropCountdown = DOAPPGameConfig.LOSE_SOUND_COUNTDOWN[slot2_0[slot0_1.otherSelectAction]] + defaultValue(DOAPPGameConfig.EFFECT_STOP_TIME[slot2_0[slot0_1.selectAction]], 0)
				end
			end,
			function ()
				local slot0
				slot0_1.deltaMove = slot0_1.deltaMove - 1
				slot0 = math.abs(slot0_1.deltaMove) > 2 and {
					"Win_",
					"Lose_"
				}
				slot0 = slot0 or {
					"Attack_",
					"Damage_"
				}

				setParent(slot0_1.rtTarget, slot0_1.rtPlayContent:Find("back"))
				quickPlayAnimator(slot0_1.rtTarget:Find("Image"), slot0[2] .. slot2_0[slot0_1.selectAction])

				slot0_1.statusTarget = slot0[2] .. slot2_0[slot0_1.selectAction]
				slot0_1.countTarget = 0

				setParent(slot0_1.rtOtherTarget, slot0_1.rtPlayContent:Find("front"))
				quickPlayAnimator(slot0_1.rtOtherTarget:Find("Image"), slot0[1] .. slot2_0[slot0_1.otherSelectAction])

				slot0_1.statusOther = slot0[1] .. slot2_0[slot0_1.otherSelectAction]
				slot0_1.countOther = 0
				slot0_1.rtEffectObject = slot0_1.rtPlayContent:Find("middle/EffectOtherObject")
				slot0_1.stopTarget = slot0_1.rtTarget

				slot0_1:PlayEffect(slot2_0[slot0_1.otherSelectAction])

				slot0_1.blockMoveBg = true

				if math.abs(slot0_1.deltaMove) > 2 then
					slot0_1.loseDropCountdown = DOAPPGameConfig.LOSE_SOUND_COUNTDOWN[slot2_0[slot0_1.selectAction]] + defaultValue(DOAPPGameConfig.EFFECT_STOP_TIME[slot2_0[slot0_1.otherSelectAction]], 0)
				end
			end
		})

		slot0_1.selectAction = nil
		slot0_1.otherSelectAction = nil
		slot0_1.selectCountdown = nil
	end
end

slot0.ReadyPoint = function(slot0_1)
	local slot2
	if slot0_1.readyPointCount > 0 then
		slot0_1.readyPointCount = 0

		if slot0_1.deltaMove > 0 then
			slot0_1.myPoint = slot0_1.myPoint + 1
		else
			slot0_1.otherPoint = slot0_1.otherPoint + 1
		end

		slot0_1:UpdatePoint()

		if slot0_1.myPoint > 2 or slot0_1.otherPoint > 2 then
			slot0_1:EndGame(slot0_1.myPoint - slot0_1.otherPoint)
		else
			slot0_1.nextCountdown = DOAPPGameConfig.NEXT_ROUND_COUNTDOWN
			slot2 = slot0_1.rtPointShow

			eachChild(slot2:Find("left"), function (slot0)
				setActive(slot0, slot0.name == tostring(slot0_1.myPoint))
			end)

			slot2 = slot0_1.rtPointShow

			eachChild(slot2:Find("right"), function (slot0)
				setActive(slot0, slot0.name == tostring(slot0_1.otherPoint))
			end)
			setActive(slot0_1.rtPointShow, true)
		end
	else
		slot0_1.readyPointCount = slot0_1.readyPointCount + 1
	end
end

slot0.GetResultInfo = function(slot0, slot1)
	if slot1 then
		return slot0.rtOtherTarget.name, slot0.otherPoint, slot0.result * -1
	else
		return slot0.rtTarget.name, slot0.myPoint, slot0.result
	end
end

slot0.ResetGame = function(slot0)
	slot0.timeCount = DOAPPGameConfig.ALL_TIME

	setText(slot0.textTime, string.format("%02ds", slot0.timeCount))

	slot0.deltaMove = 0

	if not IsNil(slot0.rtTarget) then
		Destroy(slot0.rtTarget)

		slot0.rtTarget = nil
	end

	if not IsNil(slot0.rtOtherTarget) then
		Destroy(slot0.rtOtherTarget)

		slot0.rtOtherTarget = nil
	end

	slot2 = slot0.rtViewport

	setAnchoredPosition(slot2:Find("MainContent"), {
		x = 0
	})

	slot2 = slot0.rtViewport

	eachChild(slot2:Find("MainContent/bg"), function (slot0)
		setAnchoredPosition(slot0, {
			x = 0
		})
	end)

	slot0.myPoint = 0
	slot0.otherPoint = 0
	slot0.readyPointCount = 0

	setActive(slot0.rtPointShow, false)

	slot0.effectCountdownDic = {}
end

slot0.ReadyGame = function(slot0, slot1)
	slot0:SetCharacter(slot1.name)
	slot0:UpdatePoint()
	slot0:PauseGame()
end

slot0.StartGame = function(slot0)
	slot0.isStart = true

	slot0:UpdateReady(slot0.rtTarget)
	slot0:UpdateReady(slot0.rtOtherTarget)
	slot0:ResumeGame()
end

slot0.EndGame = function(slot0, slot1)
	slot0.isStart = false

	slot0:PauseGame()

	slot0.result = slot1 or 0

	slot0.binder:openUI("result")
end

slot0.ResumeGame = function(slot0)
	slot0.isPause = false

	slot0.timer:Start()
	slot1_0(slot0.rtViewport, 1)
end

slot0.PauseGame = function(slot0)
	slot0.isPause = true

	slot0.timer:Stop()
	slot1_0(slot0.rtViewport, 0)
end

slot0.OnTimer = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot0_1.timeCount = slot0_1.timeCount - slot1_1

	setText(slot0_1.textTime, string.format("%02ds", slot0_1.timeCount))

	if slot0_1.timeCount <= 0 then
		slot0_1:EndGame(slot0_1.myPoint - slot0_1.otherPoint)

		return
	end

	if slot0_1.selectCountdown then
		slot0_1.selectCountdown = slot0_1.selectCountdown - slot1_1

		setSlider(slot0_1.rtFloatUI:Find(slot0_1.otherSelectAction .. "/Slider"), 0, DOAPPGameConfig.SELECT_TIME, DOAPPGameConfig.SELECT_TIME - slot0_1.selectCountdown)
		setText(slot0_1.rtFloatUI:Find(slot0_1.otherSelectAction .. "/Text"), string.format("%2d%%", (DOAPPGameConfig.SELECT_TIME - slot0_1.selectCountdown) * 100 / DOAPPGameConfig.SELECT_TIME))

		if slot0_1.selectCountdown <= 0 then
			slot0_1.selectAction = (slot0_1.otherSelectAction + 1) % 3 + 1

			setActive(slot0_1.rtBtns, false)
			slot0_1:AfterSelect()
		end
	end

	if slot0_1.nextCountdown then
		slot0_1.nextCountdown = slot0_1.nextCountdown - slot1_1

		if slot0_1.nextCountdown <= 0 then
			slot0_1.nextCountdown = nil

			setActive(slot0_1.rtPointShow, false)

			slot0_1.deltaMove = 0

			slot0_1:UpdateReady(slot0_1.rtTarget)
			slot0_1:UpdateReady(slot0_1.rtOtherTarget)
		end
	end

	for slot5, slot6 in pairs(slot0_1.effectCountdownDic) do
		slot0_1.effectCountdownDic[slot5] = slot0_1.effectCountdownDic[slot5] - slot1_1

		if slot0_1.effectCountdownDic[slot5] <= 0 then
			slot0_1.effectCountdownDic[slot5] = nil

			setActive(slot0_1.rtEffectObject:Find(slot5), true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(DOAPPGameConfig.SOUND_EFFECT_PP)

			slot0_1.blockMoveBg = false

			if slot0_1.stopTarget then
				slot0_1.stopCount = DOAPPGameConfig.EFFECT_STOP_TIME[slot5]

				if slot0_1.stopCount then
					onNextTick(function ()
						slot1_0(slot0_1.stopTarget, 0)
					end)
				end
			end
		end
	end

	if slot0_1.stopCount then
		slot0_1.stopCount = slot0_1.stopCount - slot1_1

		if slot0_1.stopCount <= 0 then
			slot0_1.stopCount = nil

			slot1_0(slot0_1.stopTarget, 1)
		end
	end

	if slot0_1.loseDropCountdown then
		slot0_1.loseDropCountdown = slot0_1.loseDropCountdown - slot1_1

		if slot0_1.loseDropCountdown <= 0 then
			slot0_1.loseDropCountdown = nil

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(DOAPPGameConfig.SOUND_EFFECT_DROP)
		end
	end

	if not slot0_1.blockMoveBg then
		slot2 = function(slot0, slot1)
			local slot2, slot3, slot4
			slot2 = slot0.anchoredPosition.x / slot1
			slot3 = slot2 + (slot0_1.deltaMove - slot2 > 0 and 1 or -1) * slot1_1 / DOAPPGameConfig.BG_MOVE_TIME
			slot4 = slot2 < slot0_1.deltaMove and {
				slot2,
				slot0_1.deltaMove
			}

			setAnchoredPosition(slot0, {
				x = math.clamp(slot3, unpack(slot4 or {
					slot0_1.deltaMove,
					slot2
				})) * slot1
			})
		end

		slot3 = slot0_1.rtViewport:Find("MainContent")

		if slot3.anchoredPosition.x ~= slot0_1.deltaMove * DOAPPGameConfig.BG_DISTANCE then
			slot2(slot3, -1 * DOAPPGameConfig.BG_DISTANCE)

			slot4 = slot3:Find("bg")
			slot5 = slot4.childCount

			for slot9 = 1, slot5 - 1 do
				slot2(slot4:GetChild(slot9 - 1), (slot9 - slot5) * DOAPPGameConfig.BG_DISTANCE)
			end
		end
	end
end

slot0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

return slot0
