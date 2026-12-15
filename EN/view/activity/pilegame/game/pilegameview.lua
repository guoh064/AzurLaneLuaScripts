slot0 = class("PileGameView")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Ctor = function(slot0, slot1)
	slot0.controller = slot1
end

slot0.SetUI = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.bg = slot0._tf:Find("AD")
	slot0.curtainTF = slot0._tf:Find("AD/curtain")
	slot0.countDown = slot0.curtainTF:Find("Text"):GetComponent(typeof(Text))
	slot0.itemTpl = slot0._tf:Find("AD/item")
	slot0.groundTpl = slot0._tf:Find("AD/ground")
	slot0.gameContainer = slot0._tf:Find("AD/game")
	slot0.itemsContainer = slot0._tf:Find("AD/game/items")
	slot2 = slot0._tf:Find("AD/score_panel/Text")
	slot0.scoreTxt = slot2:GetComponent(typeof(Text))
	slot0.heats = {
		slot0._tf:Find("AD/score_panel/heart1"),
		slot0._tf:Find("AD/score_panel/heart2"),
		slot0._tf:Find("AD/score_panel/heart3")
	}
	slot0.manjuuAnim = slot0._tf:Find("AD/npc/manjuu"):GetComponent(typeof(Animator))
	slot0.anikiAnim = slot0._tf:Find("AD/npc/aniki"):GetComponent(typeof(Animator))
	slot0.manjuuPilot = slot0._tf:Find("AD/npc/manjuu_pilot")
	slot0.backBtn = slot0._tf:Find("AD/back")
	slot0.exitPanel = slot0._tf:Find("AD/exit_panel")
	slot0.exitPanelConfirmBtn = slot0.exitPanel:Find("frame/confirm")
	slot0.exitPanelCancelBtn = slot0.exitPanel:Find("frame/cancel")
	slot0.resultPanel = slot0._tf:Find("AD/result")
	slot0.endGameBtn = slot0.resultPanel:Find("frame/endGame")
	slot0.finalScoreTxt = slot0.resultPanel:Find("frame/score/Text"):GetComponent(typeof(Text))
	slot0.highestScoreText = slot0.resultPanel:Find("frame/highestscore/Text"):GetComponent(typeof(Text))
	slot0.itemIndexTF = slot0._tf:Find("AD/score_panel/index/target")
	slot0.overviewPanel = slot0._tf:Find("overview")
	slot0.startBtn = slot0._tf:Find("overview/start")
	slot0.helpBtn = slot0._tf:Find("overview/help")
	slot0.deathLine = slot0._tf:Find("death_line")
	slot0.safeLine = slot0._tf:Find("safe_line")
	slot0.itemCollider = slot0._tf:Find("item_collider")
	slot0.items = {}
	slot0.itemRequests = {}
	slot0.bgMgr = PileGameBgMgr.New(slot0._tf:Find("AD/bgs"))
end

slot0.OnEnterGame = function(slot0_1, slot1)
	slot0_1.viewData = slot1
	slot0_1.gameHelpTip = slot0_1.viewData.tip and slot0_1.viewData.tip or nil

	setActive(slot0_1.overviewPanel, true)
	setActive(slot0_1.bg, false)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1.controller:StartGame()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1.gameHelpTip or pg.gametip.pile_game_notice.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:ShowExitMsg()
	end, SFX_PANEL)
end

slot0.ShowExitMsg = function(slot0_1)
	local slot1_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:BlurPanel(slot0_1.exitPanel)
	setActive(slot0_1.exitPanel, true)

	slot1_1 = function()
		setActive(slot0_1.exitPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.exitPanel, slot0_1.bg)
	end

	onButton(slot0_1, slot0_1.exitPanelCancelBtn, slot1_1, SFX_PANEL)
	onButton(slot0_1, slot0_1.exitPanelConfirmBtn, function ()
		slot1_1()
		slot0_1.controller:OnEndGame(false)
	end, SFX_PANEL)
end

slot0.DoCurtain = function(slot0_1, slot1)
	seriesAsync({
		function (slot0)
			slot0_1.bgMgr:Init(slot0)
		end,
		function (slot0_2)
			local slot1_2
			setActive(slot0_1.overviewPanel, false)
			setActive(slot0_1.bg, true)
			setActive(slot0_1.curtainTF, true)
			setAnchoredPosition(slot0_1.anikiAnim.gameObject, {
				x = -177,
				y = 158
			})

			slot1_2 = 4
			slot0_1.timer = Timer.New(function ()
				slot1_2 = slot1_2 - 1

				if slot1_2 == 3 then
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_COUNTDOWN)
				end

				slot0_1.countDown.text = slot1_2

				if slot1_2 == 0 then
					setActive(slot0_1.curtainTF, false)
					slot0_2()
				end
			end, 1, 4)

			slot0_1.timer:Start()
			slot0_1.timer.func()
		end
	}, slot1)
end

slot0.UpdateScore = function(slot0, slot1, slot2)
	local slot4
	slot0.scoreTxt.text = slot1
	slot3 = false

	if slot1 > 0 and slot1 % PileGameConst.LEVEL_TO_HAPPY_ANIM == 0 then
		slot0.manjuuAnim:SetTrigger("happy")
		slot0.anikiAnim:SetTrigger("nice")

		slot3 = true
	end

	slot4 = slot0.items[slot2]

	if slot4 and slot3 then
		slot4:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("win")
	elseif slot4 then
		slot4:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("idle")
	end

	if slot2 then
		slot0.itemIndexTF.localPosition = Vector3(slot2.position.x / PileGameConst.RATIO, 0, 0)

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_SUCCESS)
	end
end

slot0.UpdateFailedCnt = function(slot0, slot1, slot2, slot3, slot4)
	for slot8, slot9 in ipairs(slot0.heats) do
		setActive(slot9, slot2 < slot8)
	end

	if slot3 then
		slot0.anikiAnim:SetTrigger("miss")
		slot0.items[slot4]:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("miss")
	end
end

slot0.AddPile = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5
	slot5 = slot0_1:GetLoader()
	slot0_1.itemRequests[slot1_1] = slot5:GetPrefab("Stacks/" .. slot1_1.gname, "", true, function (slot0)
		local slot1
		slot1 = tf(slot0)

		SetParent(slot1, slot0_1.itemsContainer)

		slot1.sizeDelta = slot1_1.sizeDelta
		slot1.pivot = slot1_1.pivot
		go(slot1).name = slot1_1.name .. "_" .. slot1_1.gname
		slot0_1.items[slot1_1] = slot1
		slot1.eulerAngles = Vector3(0, 0, 0)

		slot0_1:OnItemPositionChange(slot1_1)
		setActive(slot1, not slot2_1)

		if not slot2_1 then
			slot1:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("exit")
		end

		if PileGameConst.DEBUG then
			slot0_1:AddPileCollider(slot1_1)
		end

		slot3_1()
	end)
end

slot0.OnStartDrop = function(slot0, slot1, slot2, slot3)
	if slot3 then
		slot0.manjuuAnim:SetBool("despair", PileGameController.DROP_AREA_WARN == slot2)
	else
		slot0.manjuuAnim:SetTrigger("shock")
	end

	slot0.items[slot1]:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("drop")
end

slot0.OnItemPositionChange = function(slot0, slot1)
	local slot2
	slot2 = slot0.items[slot1]

	if slot2 then
		slot2.localPosition = slot1.position
	end
end

slot0.OnItemPositionChangeWithAnim = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.items[slot1]

	if slot3 then
		LeanTween.moveLocalY(go(slot3), slot1.position.y, PileGameConst.SINK_TIME):setOnComplete(System.Action(slot2))
	end
end

slot0.OnItemIndexPositionChange = function(slot0, slot1)
	local slot2
	slot2 = slot1.position.x
	slot3 = slot1.position.y
	slot0.prevPosition = slot0.prevPosition or slot0.manjuuPilot.localPosition.x
	slot4 = 0
	slot5 = 1

	if slot2 - slot0.prevPosition <= 0 then
		slot4 = slot2 + 140
		slot5 = -1
	else
		slot4 = slot2 - 140
	end

	slot0.manjuuPilot.localPosition = Vector3(slot4, slot3 + slot1.sizeDelta.y + slot0.manjuuPilot.rect.height / 2, 0)
	slot0.manjuuPilot.localScale = Vector3(slot5, 1, 1)
	slot0.prevPosition = slot2
end

slot0.OnExceedingTheHighestScore = function(slot0)
	slot0.manjuuAnim:SetTrigger("satisfied")
end

slot0.DoSink = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = getAnchoredPosition(slot0_1.anikiAnim.gameObject)

	LeanTween.value(slot0_1.anikiAnim.gameObject, slot3.y, slot3.y - slot1, PileGameConst.SINK_TIME):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.anikiAnim.gameObject, {
			y = slot0
		})
	end)):setOnComplete(System.Action(slot2))
	slot0_1.bgMgr:DoMove(slot1)
end

slot0.OnRemovePile = function(slot0, slot1)
	local slot2
	slot2 = slot0.items[slot1]

	if slot2 then
		if PileGameConst.DEBUG then
			Destroy(slot2:Find("collider").gameObject)
		end

		slot2:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("exit")

		slot2.eulerAngles = Vector3(0, 0, 0)
		slot0.items[slot1] = nil
	end

	if slot0.itemRequests[slot1] then
		slot0:GetLoader():CancelRequest(slot0.itemRequests[slot1])

		slot0.itemRequests[slot1] = nil
	end
end

slot0.PlaySpeAction = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.items[slot1]

	if slot2 then
		slot3 = slot1.speActionCount

		if slot3 == 0 then
			return
		end

		slot4 = math.random(1, slot3) - 1

		slot2:Find("anim"):GetComponent(typeof(Animator)):SetTrigger(slot4 == 0 and "spe" or "spe" .. slot4)
	end
end

slot0.OnGameStart = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1.controller:Drop()
	end, SFX_PANEL)
end

slot0.OnGameExited = function(slot0)
	setActive(slot0.overviewPanel, true)
	setActive(slot0.bg, false)

	slot0.itemsContainer.eulerAngles = Vector3(0, 0, 0)
	slot0.itemsContainer.pivot = Vector2(0.5, 0.5)

	slot0.bgMgr:Clear()

	if PileGameConst.DEBUG then
		Destroy(slot0.gameContainer:Find("ground").gameObject)
		Destroy(slot0.gameContainer:Find("deathLineR").gameObject)
		Destroy(slot0.gameContainer:Find("deathLineL").gameObject)
		Destroy(slot0.gameContainer:Find("safeLineL").gameObject)
		Destroy(slot0.gameContainer:Find("safeLineR").gameObject)
	end
end

slot0.OnGameEnd = function(slot0_1, slot1_1, slot2_1)
	(function ()
		local slot0
		slot0 = pg.UIMgr.GetInstance()

		slot0:BlurPanel(slot0_1.resultPanel)
		setActive(slot0_1.resultPanel, true)
		onButton(slot0_1, slot0_1.endGameBtn, function ()
			setActive(slot0_1.resultPanel, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.resultPanel, slot0_1.bg)
			slot0_1.controller:ExitGame()
		end)

		slot0_1.finalScoreTxt.text = slot1_1
		slot0_1.highestScoreText.text = slot2_1
	end)()
end

slot0.OnShake = function(slot0, slot1)
	setAnchoredPosition(slot0.anikiAnim, {
		x = getAnchoredPosition(slot0.anikiAnim).x + slot1
	})
end

slot0.OnCollapse = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4_1
	slot4_1 = function(slot0, slot1, slot2, slot3)
		LeanTween.value(go(slot0_1.itemsContainer), slot0, slot1, slot2):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.itemsContainer.eulerAngles = Vector3(0, 0, slot0)
		end)):setOnComplete(System.Action(slot3))
	end

	seriesAsync({
		function (slot0_2)
			local slot3_2
			slot0_1.manjuuAnim:SetTrigger("shock")

			slot0_1.itemsContainer.pivot = Vector2(0.5 + slot1_1 / slot0_1.itemsContainer.rect.width, 0)
			slot3_2 = slot2_1 == 1 and -35 or 35

			slot4_1(0, slot3_2, 0.5, function ()
				slot0_2(slot3_2)
			end)
		end,
		function (slot0, slot1_2)
			local slot2, slot3
			slot2 = {}
			slot3 = _.values(slot0_1.items)

			table.sort(slot3, function (slot0, slot1)
				return slot0.localPosition.y < slot1.localPosition.y
			end)

			for slot7_2, slot8_2 in ipairs(slot3) do
				table.insert(slot2, function (slot0)
					local slot1_3
					slot1_3 = slot2_1 == 1 and -90 or 90

					parallelAsync({
						function (slot0)
							slot4_1(slot1_2, slot1_3, 1, slot0)
						end,
						function (slot0)
							LeanTween.value(go(slot8_2), 0, slot2_1 == 1 and -356 or 356, 1):setOnUpdate(System.Action_float(function (slot0)
								slot8_2.eulerAngles = Vector3(0, 0, slot0)
							end)):setOnComplete(System.Action(slot0))
						end,
						function (slot0)
							LeanTween.moveLocalY(go(slot8_2), slot8_2.localPosition.y + 50 * slot7_2, 1):setOnComplete(System.Action(slot0))
						end
					}, slot0)
				end)
			end

			parallelAsync(slot2, slot0)
		end
	}, slot3)
end

slot0.InitSup = function(slot0, slot1)
	if PileGameConst.DEBUG then
		slot2 = slot1.ground
		slot3 = cloneTplTo(slot0.groundTpl, slot0.gameContainer, "ground")
		slot3.sizeDelta = slot2.sizeDelta
		slot3.pivot = slot2.pivot
		slot3.localPosition = slot2.position
		cloneTplTo(slot0.deathLine, slot0.gameContainer, "deathLineR").localPosition = Vector3(slot1.deathLine.y, 0, 0)
		cloneTplTo(slot0.deathLine, slot0.gameContainer, "deathLineL").localPosition = Vector3(slot1.deathLine.x, 0, 0)
		cloneTplTo(slot0.safeLine, slot0.gameContainer, "safeLineL").localPosition = Vector3(slot1.safeLine.x, 0, 0)
		cloneTplTo(slot0.safeLine, slot0.gameContainer, "safeLineR").localPosition = Vector3(slot1.safeLine.y, 0, 0)
	end
end

slot0.AddPileCollider = function(slot0, slot1)
	slot3 = cloneTplTo(slot0.itemCollider, slot0.items[slot1], "collider")
	slot4 = slot1.collider
	slot3.localPosition = Vector3((0.5 - slot1.pivot.x) * slot1.sizeDelta.x + slot4.offset.x, (0.5 - slot1.pivot.y) * slot1.sizeDelta.y + slot4.offset.y, 0)
	slot3.sizeDelta = slot4.sizeDelta
end

slot0.onBackPressed = function(slot0)
	if isActive(slot0.resultPanel) then
		setActive(slot0.resultPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.resultPanel, slot0.bg)
		slot0.controller:ExitGame()

		return true
	elseif isActive(slot0.exitPanel) then
		setActive(slot0.exitPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.exitPanel, slot0.bg)

		return true
	elseif isActive(slot0.bg) then
		slot0.controller:ExitGame()

		if slot0.timer then
			slot0.timer:Stop()

			slot0.timer = nil
		end

		return true
	end

	return false
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.bgMgr:Clear()
end

return slot0
