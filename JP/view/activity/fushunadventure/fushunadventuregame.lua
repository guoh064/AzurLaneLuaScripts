local slot3, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("FushunAdventureGame")
slot1_0 = false
slot2_0 = 0
slot3 = 1
slot4_0 = 2
slot5_0 = 3
slot6_0 = 4

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)

	slot0.state = slot2_0
	slot0._go = slot1
	slot0.gameData = slot2
	slot0.highestScore = (slot3:GetRuntimeData("elements") or {})[1] or 0

	slot0:Init()
end

slot0_0.SetOnShowResult = function(slot0, slot1)
	slot0.OnShowResult = slot1
end

slot0_0.SetOnLevelUpdate = function(slot0, slot1)
	slot0.OnLevelUpdate = slot1
end

slot0_0.setRoomTip = function(slot0, slot1)
	slot0.helpTip = slot1
end

slot0_0.setRoomId = function(slot0, slot1)
	slot0.roomId = slot1
end

slot0_0.Init = function(slot0)
	if slot0.state ~= slot2_0 then
		return
	end

	slot0.state = slot4_0

	slot0:InitMainUI()

	slot0.helpTip = pg.gametip.fushun_adventure_help.tip
end

slot0_0.loadPrefab = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync(slot1, "", function (slot0)
		slot2_1(instantiate(slot0))
	end, true, true)
end

slot0_0.InitMainUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._go

	onButton(slot0_1, findTF(slot1, "btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1.helpTip
		})
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot1, "btn_start"), function ()
		pg.BgmMgr.GetInstance():StopPlay()
		slot0_1:StartGame()
	end, SFX_PANEL)

	slot0_1.levelList = UIItemList.New(findTF(slot1, "levels/scrollrect/content"), findTF(slot1, "levels/scrollrect/content/level"))
	slot0_1.arrUp = findTF(slot1, "levels/arr_up")
	slot0_1.arrDown = findTF(slot1, "levels/arr_bottom")

	onScroll(slot0_1, findTF(slot1, "levels/scrollrect"), function (slot0)
		setActive(slot0_1.arrUp, slot0.y < 1)
		setActive(slot0_1.arrDown, slot0.y > 0)
	end)
	slot0_1:RefreshLevels()
end

slot0_0.RefreshLevels = function(slot0_1)
	local slot1_1
	slot1_1 = nil

	slot0_1.levelList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot2:Find("Text"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/minigameui/FushunAdventureGame_atlas", "level_" .. slot1 + 1)
			slot4 = slot1 >= slot0_1.gameData.usedtime + (slot0_1.gameData.count > 0 and 1 or 0)

			setActive(slot2:Find("lock"), slot4)

			slot5 = slot1 < slot0_1.gameData.usedtime

			setActive(slot2:Find("cleared"), slot5)
			setActive(slot2:Find("Text"), not slot4)

			if not slot5 and not slot1_1 then
				slot1_1 = slot1
			end

			slot2:GetComponent(typeof(Image)).enabled = not slot4
		end
	end)
	slot0_1.levelList:align(FushunAdventureGameConst.LEVEL_CNT)
	setActive(findTF(slot0_1._go, "tip/got"), slot0_1.gameData.ultimate ~= 0)

	if slot1_1 then
		setAnchoredPosition(slot0_1.levelList.container, {
			y = slot0_1.levelList.container.anchoredPosition.y + slot1_1 * (slot0_1.levelList.item.rect.height + 50)
		})
	end

	if slot0_1.OnLevelUpdate then
		slot0_1.OnLevelUpdate()
	end
end

slot0_0.InitGameUI = function(slot0)
	slot1 = slot0.gameUI
	slot0.btnA = findTF(slot1, "UI/A")
	slot0.btnB = findTF(slot1, "UI/B")
	slot0.btnAEffect = slot0.btnA:Find("effect")
	slot0.btnBEffect = slot0.btnB:Find("effect")
	slot0.btnAExEffect = slot0.btnA:Find("effect_ex")
	slot2 = slot0.btnB
	slot0.btnBExEffect = slot2:Find("effect_ex")
	slot0.keys = {
		findTF(slot1, "UI/keys/1"):GetComponent(typeof(Image)),
		findTF(slot1, "UI/keys/2"):GetComponent(typeof(Image)),
		findTF(slot1, "UI/keys/3"):GetComponent(typeof(Image))
	}
	slot0.btnSprites = {
		slot0.keys[1].sprite,
		slot0.btnA:GetComponent(typeof(Image)).sprite,
		slot0.btnB:GetComponent(typeof(Image)).sprite
	}
	slot0.hearts = {
		findTF(slot1, "UI/heart_score/hearts/1/mark"),
		findTF(slot1, "UI/heart_score/hearts/2/mark"),
		findTF(slot1, "UI/heart_score/hearts/3/mark")
	}
	slot0.numbers = {
		findTF(slot1, "UI/countdown_panel/timer/3"),
		findTF(slot1, "UI/countdown_panel/timer/2"),
		findTF(slot1, "UI/countdown_panel/timer/1")
	}
	slot0.scoreTxt = findTF(slot1, "UI/heart_score/score/Text"):GetComponent(typeof(Text))
	slot0.energyBar = findTF(slot1, "UI/ex/bar"):GetComponent(typeof(Image))
	slot0.energyIcon = findTF(slot1, "UI/ex/icon")
	slot0.energyLight = findTF(slot1, "UI/ex/light")
	slot0.exTipPanel = findTF(slot1, "UI/ex_tip_panel")
	slot0.comboTxt = findTF(slot1, "UI/combo/Text"):GetComponent(typeof(Text))
	slot0.countdownPanel = findTF(slot1, "UI/countdown_panel")
	slot0.resultPanel = findTF(slot1, "UI/result_panel")
	slot0.resultCloseBtn = findTF(slot0.resultPanel, "frame/close")
	slot0.resultHighestScoreTxt = findTF(slot0.resultPanel, "frame/highest/Text"):GetComponent(typeof(Text))
	slot0.resultScoreTxt = findTF(slot0.resultPanel, "frame/score/Text"):GetComponent(typeof(Text))
	slot0.msgboxPanel = findTF(slot1, "UI/msg_panel")
	slot0.exitMsgboxWindow = findTF(slot0.msgboxPanel, "frame/exit_mode")
	slot0.pauseMsgboxWindow = findTF(slot0.msgboxPanel, "frame/pause_mode")
	slot0.helpWindow = findTF(slot1, "UI/help")
	slot0.lightTF = findTF(slot1, "game/range")
	slot0.lightMark = slot0.lightTF:Find("Image")
	slot0.pauseBtn = findTF(slot1, "UI/pause")
	slot0.exitBtn = findTF(slot1, "UI/back")
	slot0.energyBar.fillAmount = 0
end

slot0_0.EnterAnimation = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	setActive(slot0_1.countdownPanel, true)

	slot2_1 = function(slot0)
		for slot4, slot5 in ipairs(slot0_1.numbers) do
			setActive(slot5, slot4 == slot0)
		end
	end

	slot3_1 = 1
	slot0_1.countdownTimer = Timer.New(function ()
		slot3_1 = slot3_1 + 1

		if slot3_1 > 3 then
			setActive(slot0_1.countdownPanel, false)
			slot1_1()
		else
			slot2_1(slot3_1)
		end
	end, 1, 3)

	slot2_1(slot3_1)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.COUNT_DOWN_VOICE)
	slot0_1.countdownTimer:Start()
end

slot0_0.ShowHelpWindow = function(slot0_1, slot1_1)
	setActive(slot0_1.helpWindow, true)
	onButton(slot0_1, slot0_1.helpWindow, function ()
		setActive(slot0_1.helpWindow, false)
		PlayerPrefs.SetInt("FushunAdventureGame" .. getProxy(PlayerProxy):getRawData().id, 1)
		slot1_1()
	end, SFX_PANEL)
end

slot0_0.DisplayKey = function(slot0_1)
	local slot1
	slot1 = function(slot0, slot1)
		local slot2
		slot2 = nil

		if not slot1 or slot1 == "" then
			slot2 = slot0_1.btnSprites[1]
		elseif slot1 == "A" then
			slot2 = slot0_1.btnSprites[2]
		elseif slot1 == "B" then
			slot2 = slot0_1.btnSprites[3]
		end

		if slot0.sprite ~= slot2 then
			slot0.sprite = slot2
		end
	end

	for slot5, slot6 in ipairs(slot0_1.keys) do
		slot1(slot6, string.sub(slot0_1.key, slot5, slot5) or "")
	end
end

slot0_0.DisplayeHearts = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.hearts) do
		setActive(slot6, slot5 <= slot1)
	end
end

slot0_0.DisplayScore = function(slot0)
	slot0.scoreTxt.text = slot0.score
end

slot0_0.DisplayeEnergy = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = math.min(1, slot1 / slot2)
	slot0.energyBar.fillAmount = slot3
	slot4 = slot0.energyIcon.parent.rect.width * slot3

	setAnchoredPosition(slot0.energyIcon, {
		x = math.max(0, slot4 - slot0.energyIcon.rect.width)
	})

	slot6 = 0

	if slot3 >= 1 then
		slot6 = tf(slot0.energyBar.gameObject).rect.width
	elseif slot4 > 0 then
		slot6 = slot4
	end

	setActive(slot0.energyLight, slot3 >= 0.01)

	slot0.energyLight.sizeDelta = Vector2(slot6, slot0.energyLight.sizeDelta.y)
end

slot0_0.SetGameStateCallback = function(slot0, slot1, slot2)
	slot0._startCallback = slot1
	slot0._endCallback = slot2
end

slot0_0.StartGame = function(slot0_1)
	if slot0_1.state ~= slot4_0 then
		return
	end

	if slot0_1._startCallback then
		slot0_1._startCallback()
	end

	slot0_1.enemys = {}
	slot0_1.hitList = {}
	slot0_1.missFlags = {}
	slot0_1.score = 0
	slot0_1.combo = 0
	slot0_1.pause = false
	slot0_1.schedule = FushunSchedule.New()
	slot0_1.specailSchedule = FushunSchedule.New()

	slot0_1:LoadScene(function ()
		slot0_1:EnterGame()
		pg.BgmMgr.GetInstance():Push(slot0_1.__cname, FushunAdventureGameConst.GAME_BGM_NAME)
	end)

	slot0_1.state = slot5_0
end

slot0_0.LoadScene = function(slot0_1, slot1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if slot0_1.gameUI then
				setActive(slot0_1.gameUI, true)
				slot0_2()
			else
				slot1 = slot0_1

				slot1:loadPrefab("ui/FushunAdventureGame", function (slot0)
					slot0_1.gameUI = slot0

					slot0.transform:SetParent(slot0_1._go.transform, false)
					slot0_1:InitGameUI()
					slot0_2()
				end)
			end
		end,
		function (slot0)
			slot0_1:DisplayeHearts(3)
			slot0_1:DisplayScore()
			slot0_1:DisplayeEnergy(0, 1)

			if not (PlayerPrefs.GetInt("FushunAdventureGame" .. getProxy(PlayerProxy):getRawData().id, 0) > 0) then
				slot0_1:ShowHelpWindow(slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			parallelAsync({
				function (slot0)
					slot0_1:EnterAnimation(slot0)
				end,
				function (slot0_3)
					local slot1
					slot1 = slot0_1

					slot1:loadPrefab("ui/fa_fushun", function (slot0)
						slot0_1.fushun = FushunChar.New(slot0)

						slot0_1.fushun:SetPosition(FushunAdventureGameConst.FUSHUN_INIT_POSITION)
						slot0.transform:SetParent(slot0_1.gameUI.transform:Find("game"), false)
						slot0_3()
					end)
				end
			}, slot0)
		end
	}, slot1)
end

slot0_0.EnterGame = function(slot0_1)
	local slot1, slot4
	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.UpdateGame, slot0_1)
	end

	slot1 = UpdateBeat

	slot1:AddListener(slot0_1.handle)

	slot0_1.lightTF.sizeDelta = Vector2(FushunAdventureGameConst.FUSHUN_ATTACK_RANGE, slot0_1.lightTF.sizeDelta.y)
	slot4 = slot0_1.fushun
	slot0_1.lightTF.localPosition = Vector2(FushunAdventureGameConst.FUSHUN_ATTACK_DISTANCE + slot4:GetPosition().x, slot0_1.lightTF.localPosition.y)

	slot0_1:SpawnEnemys()
	slot0_1:RegisterEventListener()

	slot0_1.key = ""
	slot1 = slot0_1.fushun

	slot1:SetOnAnimEnd(function ()
		slot0_1.key = ""

		slot0_1:DisplayKey()
	end)
end

slot0_0.UpdateGame = function(slot0)
	local slot1, slot6
	if slot0.state == slot6_0 then
		slot0:ExitGame(true)

		return
	end

	if not slot0.pause then
		slot0.spawner:Update()
		slot0:AddDebugInput()

		if slot0.fushun:IsDeath() then
			slot0.fushun:Die()

			slot0.state = slot6_0

			return
		elseif slot0.fushun:ShouldInvincible() then
			slot0:EnterInvincibleMode()
		elseif slot0.fushun:ShouldVincible() then
			slot0:ExitInvincibleMode()
		end

		slot1 = false

		for slot5 = #slot0.enemys, 1, -1 do
			slot6 = slot0.enemys[slot5]

			if slot6:IsFreeze() then
				-- Nothing
			elseif slot0:CheckEnemyDeath(slot5) then
				-- Nothing
			else
				slot6:Move()
				slot0:CheckCollision(slot0.fushun, slot6)

				if slot0:CheckAttackRange(slot6) then
					slot1 = true
				end
			end
		end

		slot0:RangeLightDisplay(slot1)
		slot0:DisplayeEnergy(slot0.fushun:GetEnergy(), slot0.fushun:GetEnergyTarget())
		slot0.specailSchedule:Update()
	else
		for slot4 = #slot0.enemys, 1, -1 do
			slot0:CheckEnemyDeath(slot4)
		end
	end

	slot0.schedule:Update()
end

slot0_0.RangeLightDisplay = function(slot0, slot1)
	setActive(slot0.lightMark, slot1)
end

slot0_0.CheckAttackRange = function(slot0, slot1)
	return slot1:GetPosition().x <= slot0.fushun:GetAttackPosition().x
end

slot0_0.CheckEnemyDeath = function(slot0, slot1)
	local slot3
	slot2 = false
	slot3 = slot0.enemys[slot1]

	if slot3:IsDeath() then
		if slot0.hitList[slot3.index] and not slot3:IsEscape() then
			slot0:AddScore(slot3:GetScore())
			slot0:AddEnergy(slot3:GetEnergyScore())
		end

		slot3:Vanish()
		table.remove(slot0.enemys, slot1)

		slot2 = true
	end

	return slot2
end

slot0_0.EnterInvincibleMode = function(slot0_1)
	local slot2_1
	slot2_1 = FushunAdventureGameConst.EX_TIME

	slot0_1.fushun:Invincible()
	setActive(slot0_1.exTipPanel, true)

	slot0_1.pause = true

	blinkAni(slot0_1.energyBar.gameObject, 0.5, -1)
	slot0_1.schedule:AddSchedule(FushunAdventureGameConst.EX_TIP_TIME, 1, function ()
		local slot1_2
		setActive(slot0_1.exTipPanel, false)
		slot0_1.spawner:CarzyMode()

		slot0_1.pause = false

		slot0_1.fushun:StartAction("EX")
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.ENTER_EX_VOICE)

		slot1_2 = slot0_1.fushun:GetEnergyTarget() / slot2_1

		slot0_1.specailSchedule:AddSchedule(1, slot2_1, function ()
			slot0_1.fushun:ReduceEnergy(slot1_2)
		end)
	end)
	setActive(slot0_1.btnAExEffect, true)
	setActive(slot0_1.btnBExEffect, true)

	slot0_1.key = ""

	slot0_1:DisplayKey()
end

slot0_0.ExitInvincibleMode = function(slot0)
	slot0.fushun:Vincible()

	slot4 = 1
	slot5 = 1
	slot0.energyBar.color = Color.New(1, slot4, slot5, 1)

	LeanTween.cancel(slot0.energyBar.gameObject)

	for slot4, slot5 in ipairs(slot0.enemys) do
		slot0.hitList[slot5.index] = nil

		slot5:Die()
	end

	slot0.spawner:NormalMode()
	setActive(slot0.btnAExEffect, false)
	setActive(slot0.btnBExEffect, false)
end

slot0_0.CheckCollision = function(slot0, slot1, slot2)
	if slot0_0.IsCollision(slot2.effectCollider2D, slot1.collider2D) then
		slot1:Hurt()
		slot2:OnHit()
		slot0:DisplayeHearts(slot0.fushun:GetHp())
		slot0:AddCombo(-slot0.combo)
	elseif slot0.fushun:InvincibleState() and not slot2:IsDeath() and slot2:GetPosition().x <= slot1:GetAttackPosition().x then
		slot2:Hurt(1)

		slot0.hitList[slot2.index] = true

		slot0:AddHitEffect(slot2)
	elseif slot0_0.IsNearby(slot1:GetPosition(), slot2:GetAttackPosition()) then
		slot2:Attack()
	end
end

slot0_0.AddHitEffect = function(slot0_1, slot1)
	local slot6_1
	slot6_1 = Vector3(slot0_1.gameUI.transform:InverseTransformPoint(slot1.collider2D.bounds:GetMin()).x, slot0_1.gameUI.transform:InverseTransformPoint(slot0_1.fushun.effectCollider2D.bounds.center).y, 0)

	slot0_1:loadPrefab("ui/fa_attack_effect", function (slot0_2)
		local slot1_2
		slot0_2.transform:SetParent(slot0_1.gameUI.transform, false)

		slot0_2.transform.localPosition = slot6_1
		slot1_2 = slot0_2:GetComponent(typeof(DftAniEvent))

		slot1_2:SetEndEvent(function ()
			slot1_2:SetEndEvent(nil)

			if slot0_2 then
				Destroy(slot0_2)
			end
		end)
	end)
	slot0_1:ShakeScreen(slot0_1.gameUI)
end

slot0_0.ShakeScreen = function(slot0, slot1_1)
	local slot2
	if LeanTween.isTweening(slot1_1) then
		LeanTween.cancel(slot1_1)
	end

	slot2 = LeanTween.rotateAroundLocal(slot1_1, Vector3(0, 0, 1), FushunAdventureGameConst.SHAKE_RANGE, FushunAdventureGameConst.SHAKE_TIME)
	slot2 = slot2:setLoopPingPong(FushunAdventureGameConst.SHAKE_LOOP_CNT)
	slot2 = slot2:setFrom(-1 * FushunAdventureGameConst.SHAKE_RANGE)

	slot2:setOnComplete(System.Action(function ()
		slot1_1.transform.localEulerAngles = Vector3(0, 0, 0)
	end))
end

slot0_0.SpawnEnemys = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = {
		FushunBeastChar,
		FushunEliteBeastChar,
		FushunEliteBeastChar
	}

	slot2_1 = function(slot0)
		local slot1
		slot1 = FushunAdventureGameConst.SPEED_ADDITION
		slot2 = nil

		for slot6, slot7 in ipairs(slot1) do
			slot9 = slot7[1][2]

			if slot7[1][1] <= slot0 and slot0 <= slot9 then
				slot2 = slot7

				break
			end
		end

		return (slot2 or slot1[#slot1])[2]
	end

	slot0_1.spawner = FuShunEnemySpawner.New(slot0_1.gameUI.transform:Find("game").transform, function (slot0)
		local slot1, slot3, slot4, slot6
		slot1 = slot0.config
		slot3 = slot0.index
		slot4 = slot1_1[slot1.id].New(slot0.go, slot3, slot1)
		slot6 = slot0.speed + slot2_1(slot0_1.score)

		slot0_0.LOG("  顺序 :", slot3, " id :", slot1.id, " speed :", slot6)
		slot4:SetSpeed(slot6)
		slot4:SetPosition(FushunAdventureGameConst.ENEMY_SPAWN_POSITION)
		table.insert(slot0_1.enemys, slot4)
	end)

	slot0_1.spawner:NormalMode()
end

slot0_0.AddScore = function(slot0, slot1)
	slot0:AddCombo(1)

	slot0.score = slot0.score + slot1 + (FushunAdventureGameConst.COMBO_SCORE_TARGET <= slot0.combo and FushunAdventureGameConst.COMBO_EXTRA_SCORE or 0)

	slot0:DisplayScore()
	slot0.spawner:UpdateScore(slot0.score)
end

slot0_0.AddEnergy = function(slot0, slot1)
	slot0.fushun:AddEnergy(slot1)
end

slot0_0.AddCombo = function(slot0_1, slot1)
	if slot1 > 0 then
		slot0_1:loadPrefab("UI/fushun_combo", function (slot0_2)
			local slot1_2
			slot0_2.transform:SetParent(slot0_1.gameUI.transform:Find("UI"), false)

			slot1_2 = nil
			slot1_2 = Timer.New(function ()
				if slot0_2 then
					Destroy(slot0_2)
				end

				if slot1_2 then
					slot1_2:Stop()

					slot1_2 = nil
				end
			end, 1, 1)

			slot1_2:Start()
		end)
	end

	slot0_1.combo = slot0_1.combo + slot1
	slot0_1.comboTxt.text = slot0_1.combo

	setActive(slot0_1.comboTxt.gameObject.transform.parent, slot0_1.combo > 0)
end

slot0_0.Action = function(slot0, slot1)
	if slot0.fushun:InvincibleState() then
		slot0:AddScore(FushunAdventureGameConst.EX_CLICK_SCORE)
	else
		slot0:OnFushunAttack(slot1)
	end
end

slot0_0.OnFushunAttack = function(slot0_1, slot1)
	local slot3, slot4, slot9, slot2_1
	if #slot0_1.key == 3 or slot0_1.fushun:IsMissState() or slot0_1.fushun:IsDamageState() then
		return
	end

	slot0_1.key = slot0_1.key .. slot1

	slot0_1:DisplayKey()

	slot2_1 = {}
	slot3 = slot0_1.fushun

	for slot7, slot8 in ipairs(slot0_1.enemys) do
		if not slot8:WillDeath() and slot8:GetPosition().x <= slot3:GetAttackPosition().x then
			table.insert(slot2_1, slot7)
		end
	end

	slot4 = slot0_1.fushun

	slot4:TriggerAction(slot0_1.key, function ()
		if #slot2_1 == 0 then
			slot0_1.fushun:Miss()
		end

		slot0_1.key = ""

		slot0_1:DisplayKey()
	end)

	if #slot2_1 > 0 then
		for slot7, slot8 in ipairs(slot2_1) do
			slot9 = slot0_1.enemys[slot8]

			slot9:Hurt(1)

			slot0_1.hitList[slot9.index] = true

			slot0_1:AddHitEffect(slot9)
		end
	end
end

slot0_0.PauseGame = function(slot0)
	slot0.pause = true
end

slot0_0.ResumeGame = function(slot0)
	slot0.pause = false
end

slot0_0.ExitGame = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = function()
		slot0_1:ClearGameScene()
	end

	if slot0_1.btnA then
		ClearEventTrigger(slot0_1.btnA:GetComponent("EventTriggerListener"))
	end

	if slot0_1.btnB then
		ClearEventTrigger(slot0_1.btnB:GetComponent("EventTriggerListener"))
	end

	if slot0_1.handle then
		UpdateBeat:RemoveListener(slot0_1.handle)

		slot0_1.handle = nil
	end

	if slot0_1.schedule then
		slot0_1.schedule:Dispose()

		slot0_1.schedule = nil
	end

	if slot0_1.specailSchedule then
		slot0_1.specailSchedule:Dispose()

		slot0_1.specailSchedule = nil
	end

	if slot1 then
		if slot0_1.OnShowResult then
			slot0_1.OnShowResult(slot0_1.score)
		end

		slot0_1:ShowResultWindow(function ()
			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.ClearGameScene = function(slot0)
	if slot0.fushun then
		slot0.fushun:Destory()

		slot0.fushun = nil
	end

	if slot0.spawner then
		slot0.spawner:Dispose()

		slot0.spawner = nil
	end

	if slot0.enemys then
		for slot4, slot5 in ipairs(slot0.enemys) do
			slot5:Dispose()
		end

		slot0.enemys = nil
	end

	slot0.state = slot4_0

	if slot0.gameUI then
		slot0:HideExitMsgbox()
		slot0:HideResultWindow()
		slot0:HidePauseMsgbox()
		setActive(slot0.gameUI, false)
		pg.BgmMgr.GetInstance():Push(slot0.__cname, FushunAdventureGameConst.BGM_NAME)
	end

	if slot0._endCallback then
		slot0._endCallback()
	end
end

slot0_0.IsStarting = function(slot0)
	return slot0.state == slot5_0
end

slot0_0.Dispose = function(slot0)
	if slot0.countdownTimer then
		slot0.countdownTimer:Stop()

		slot0.countdownTimer = nil
	end

	slot0._startCallback = nil
	slot0._endCallback = nil

	slot0:ExitGame()
	pg.DelegateInfo.Dispose(slot0)

	if slot0.gameUI then
		Destroy(slot0.gameUI)

		slot0.gameUI = nil
	end

	slot0._go = nil
	slot0.btnSprites = nil
	slot0.state = slot2_0
	slot0.OnShowResult = nil
	slot0.OnLevelUpdate = nil
end

slot0_0.AddDebugInput = function(slot0)
	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.A) then
			slot0:OnShowBtnEffect("A", true)
		end

		if Input.GetKeyUp(KeyCode.A) then
			slot0:Action("A")
			slot0:OnShowBtnEffect("A", false)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.A_BTN_VOICE)
		end

		if Input.GetKeyDown(KeyCode.S) then
			slot0:OnShowBtnEffect("B", true)
		end

		if Input.GetKeyUp(KeyCode.S) then
			slot0:Action("B")
			slot0:OnShowBtnEffect("B", false)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.B_BTN_VOICE)
		end
	end
end

slot0_0.RegisterEventListener = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.btnA
	slot1 = slot1:GetComponent("EventTriggerListener")

	slot1:AddPointDownFunc(function ()
		slot0_1:OnShowBtnEffect("A", true)
	end)
	slot1:AddPointExitFunc(function ()
		slot0_1:OnShowBtnEffect("A", false)
	end)
	slot1:AddPointUpFunc(function ()
		if slot0_1.pause then
			return
		end

		slot0_1:Action("A")
		slot0_1:OnShowBtnEffect("A", false)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.A_BTN_VOICE)
	end)

	slot2 = slot0_1.btnB
	slot2 = slot2:GetComponent("EventTriggerListener")

	slot2:AddPointDownFunc(function ()
		slot0_1:OnShowBtnEffect("B", true)
	end)
	slot2:AddPointExitFunc(function ()
		slot0_1:OnShowBtnEffect("B", false)
	end)
	slot2:AddPointUpFunc(function ()
		if slot0_1.pause then
			return
		end

		slot0_1:Action("B")
		slot0_1:OnShowBtnEffect("B", false)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(FushunAdventureGameConst.B_BTN_VOICE)
	end)
	onButton(slot0_1, slot0_1.pauseBtn, function ()
		slot0_1:ShowPauseMsgbox()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exitBtn, function ()
		slot0_1:ShowExitMsgbox()
	end, SFX_PANEL)
end

slot0_0.OnShowBtnEffect = function(slot0, slot1, slot2)
	setActive(slot0["btn" .. slot1 .. "Effect"], slot2)
end

slot0_0.ShowResultWindow = function(slot0_1, slot1_1)
	setActive(slot0_1.resultPanel, true)
	onButton(slot0_1, slot0_1.resultCloseBtn, function ()
		slot0_1:HideResultWindow()

		if slot1_1 then
			slot1_1()
		end
	end, SFX_PANEL)

	if slot0_1.roomId then
		slot0_1.highestScore = getProxy(GameRoomProxy):getRoomScore(slot0_1.roomId)
	end

	slot0_1.resultHighestScoreTxt.text = slot0_1.highestScore
	slot0_1.resultScoreTxt.text = slot0_1.score

	if slot0_1.highestScore < slot0_1.score then
		slot0_1.highestScore = slot0_1.score
	end
end

slot0_0.HideResultWindow = function(slot0)
	setActive(slot0.resultPanel, false)
end

slot0_0.ShowPauseMsgbox = function(slot0_1)
	local slot3
	slot0_1:PauseGame()
	setActive(slot0_1.msgboxPanel, true)
	setActive(slot0_1.pauseMsgboxWindow, true)
	setActive(slot0_1.exitMsgboxWindow, false)

	slot3 = slot0_1.pauseMsgboxWindow

	onButton(slot0_1, slot3:Find("continue_btn"), function ()
		slot0_1:ResumeGame()
		slot0_1:HidePauseMsgbox()
	end, SFX_PANEL)
end

slot0_0.HidePauseMsgbox = function(slot0)
	setActive(slot0.msgboxPanel, false)
	setActive(slot0.pauseMsgboxWindow, false)
end

slot0_0.ShowExitMsgbox = function(slot0_1)
	local slot3
	slot0_1:PauseGame()
	setActive(slot0_1.msgboxPanel, true)
	setActive(slot0_1.pauseMsgboxWindow, false)
	setActive(slot0_1.exitMsgboxWindow, true)

	slot3 = slot0_1.exitMsgboxWindow

	onButton(slot0_1, slot3:Find("cancel_btn"), function ()
		slot0_1:ResumeGame()
		slot0_1:HideExitMsgbox()
	end, SFX_PANEL)

	slot3 = slot0_1.exitMsgboxWindow

	onButton(slot0_1, slot3:Find("confirm_btn"), function ()
		slot0_1:HideExitMsgbox()

		if slot0_1.OnShowResult then
			slot0_1.OnShowResult(slot0_1.score)
		end

		slot0_1:ExitGame()
	end, SFX_PANEL)
end

slot0_0.HideExitMsgbox = function(slot0)
	setActive(slot0.msgboxPanel, false)
	setActive(slot0.exitMsgboxWindow, false)
end

slot0_0.IsCollision = function(slot0, slot1)
	return slot0.enabled and slot1.enabled and slot0.gameObject.activeSelf and slot0.bounds:Intersects(slot1.bounds)
end

slot0_0.IsNearby = function(slot0, slot1)
	return slot1.x - slot0.x <= 0
end

slot0_0.LOG = function(...)
	if slot1_0 then
		print(...)
	end
end

return slot0_0
