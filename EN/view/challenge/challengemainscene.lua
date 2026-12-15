local slot0_0
slot0_0 = class("ChallengeMainScene", import("..base.BaseUI"))
slot0_0.BOSS_NUM = 5
slot0_0.FADE_TIME = 5

slot0_0.getUIName = function(slot0)
	return "ChallengeMainUI"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	slot0:updateGrade(slot0.challengeInfo:getGradeList())
	slot0:updateTimePanel()
	slot0:updateSwitchModBtn()
	slot0:updateAwardPanel()
	slot0:updatePaintingList(slot0.nameList, slot0.showingIndex)
	slot0:updateRoundText(slot0.showingIndex)
	slot0:updateSlider(slot0.showingIndex)
	slot0:updateFuncBtns()
	slot0:showSLResetMsgBox()

	if slot0.contextData.editFleet then
		slot0:doOnFleetPanel()

		slot0.contextData.editFleet = nil
	end

	slot0:tryPlayGuide()
end

slot0_0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.modTipTF))

	if slot0.timer then
		slot0.timer:Stop()
	end

	slot0:destroyCommanderPanel()
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.fleetSelect) then
		slot0:hideFleetEdit()
	else
		triggerButton(slot0.backBtn)
	end
end

slot0_0.setFleet = function(slot0_1, slot1_1)
	local slot2
	slot0_1.fleets = {}

	slot2 = function(slot0)
		slot0_1.fleets[slot0] = {
			slot1_1[slot0 + 1],
			[11] = slot1_1[slot0 + 11]
		}
	end

	slot2(ChallengeProxy.MODE_CASUAL)
	slot2(ChallengeProxy.MODE_INFINITE)
end

slot0_0.findUI = function(slot0_1)
	slot0_1.northTF = slot0_1._tf:Find("ForNorth")
	slot0_1.paintingListTF = slot0_1._tf:Find("PaintingList")
	slot0_1.backBtn = slot0_1.northTF:Find("top/back_button")
	slot0_1.gradeContainer = slot0_1.northTF:Find("GradeContainer")
	slot0_1.seasonBestPointText = slot0_1.gradeContainer:Find("SeasonBestPoint/Text")
	slot0_1.activityBestPointText = slot0_1.gradeContainer:Find("ActivityBestPoint/Text")
	slot0_1.seasonLevelNumText = slot0_1.gradeContainer:Find("SeasonLevelNum/Text")
	slot0_1.activityLevelNumText = slot0_1.gradeContainer:Find("ActivityLevelNum/Text")
	slot0_1.timeTipTF = slot0_1.northTF:Find("TimeTip")
	slot0_1.activityTimeText = slot0_1.timeTipTF:Find("ActivityTimeText")
	slot0_1.seasonDayText = slot0_1.timeTipTF:Find("SeasonTipText/DayText")
	slot0_1.seasonTimeText = slot0_1.timeTipTF:Find("SeasonTimeText")
	slot0_1.switchModTF = slot0_1.northTF:Find("SwitchMod")
	slot0_1.casualModBtn = slot0_1.switchModTF:Find("NormalBtn")
	slot0_1.infiniteModBtn = slot0_1.switchModTF:Find("EndlessBtn")
	slot0_1.casualModBtnBG = slot0_1.casualModBtn:Find("BG")
	slot0_1.infiniteModBtnBG = slot0_1.infiniteModBtn:Find("BG")
	slot0_1.casualModBtnSC = GetComponent(slot0_1.casualModBtn, "Button")
	slot0_1.infiniteModBtnSC = GetComponent(slot0_1.infiniteModBtn, "Button")
	slot0_1.functionBtnsTF = slot0_1.northTF:Find("FunctionBtns")
	slot0_1.rankBtn = slot0_1.functionBtnsTF:Find("RankBtn")
	slot0_1.startBtn = slot0_1.functionBtnsTF:Find("StartBtn")
	slot0_1.resetBtn = slot0_1.functionBtnsTF:Find("ResetBtn")
	slot0_1.startBtnBanned = slot0_1.functionBtnsTF:Find("StartBtnBanned")
	slot0_1.resetBtnBanned = slot0_1.functionBtnsTF:Find("ResetBtnBanned")
	slot0_1.awardTF = slot0_1.northTF:Find("Award")
	slot0_1.helpBtn = slot0_1.awardTF:Find("HelpBtn")
	slot0_1.getBtn = slot0_1.awardTF:Find("GetBtn")
	slot0_1.gotBtn = slot0_1.awardTF:Find("GotBtn")
	slot0_1.getBtnBanned = slot0_1.awardTF:Find("GetBtnBanned")
	slot0_1.itemTF = slot0_1.awardTF:Find("ItemBG/item")
	slot0_1.scoreText = slot0_1.awardTF:Find("Score/ScoreText")
	slot0_1.slider = slot0_1.northTF:Find("Slider")
	slot0_1.squareContainer = slot0_1.slider:Find("SquareList")
	slot0_1.squareTpl = slot0_1.slider:Find("Squre")
	slot0_1.squareList = UIItemList.New(slot0_1.squareContainer, slot0_1.squareTpl)
	slot0_1.sliderSC = GetComponent(slot0_1.slider, "Slider")
	slot0_1.paintingContainer = slot0_1._tf:Find("PaintingList")
	slot0_1.scrollSC = GetComponent(slot0_1.paintingContainer, "Slider")
	slot0_1.material = slot0_1._tf:Find("material"):GetComponent(typeof(Image)).material
	slot0_1.material1 = slot0_1._tf:Find("material1"):GetComponent(typeof(Image)).material
	slot0_1.painting = slot0_1.paintingContainer:Find("Painting")
	slot0_1.paintingShadow1 = slot0_1.painting:Find("PaintingShadow1")
	slot0_1.paintingShadow2 = slot0_1.painting:Find("PaintingShadow2")
	slot0_1.bossInfoImg = slot0_1.painting:Find("InfoImg")
	slot0_1.roundNumText = slot0_1.painting:Find("Round/NumText")
	slot0_1.completeEffectTF = slot0_1.painting:Find("TZ02")

	SetActive(slot0_1.completeEffectTF, false)

	slot0_1.card1TF = slot0_1.paintingContainer:Find("Card1")
	slot0_1.shipPaintImg_1 = slot0_1.card1TF:Find("Mask/ShipPaint")
	slot0_1.tag_1 = slot0_1.card1TF:Find("Tag")
	slot0_1.mask_1 = slot0_1.card1TF:Find("Mask")
	slot0_1.roundTF_1 = slot0_1.card1TF:Find("Round")
	slot0_1.roundText_1 = slot0_1.card1TF:Find("Round/RoundText")
	slot0_1.card2TF = slot0_1.paintingContainer:Find("Card2")
	slot0_1.shipPaintImg_2 = slot0_1.card2TF:Find("Mask/ShipPaint")
	slot0_1.tag_2 = slot0_1.card2TF:Find("Tag")
	slot0_1.mask_2 = slot0_1.card2TF:Find("Mask")
	slot0_1.roundTF_2 = slot0_1.card2TF:Find("Round")
	slot0_1.roundText_2 = slot0_1.card2TF:Find("Round/RoundText")
	slot0_1.modTipBtn = slot0_1.northTF:Find("ModTipBtn")
	slot0_1.modTipTF = slot0_1.northTF:Find("TipText")
	slot0_1.modTipText = slot0_1.modTipTF:Find("Text")

	setActive(slot0_1.modTipTF, false)

	slot0_1.fleetSelect = slot0_1._tf:Find("LevelFleetSelectView")
	slot0_1.fleetEditPanel = ActivityFleetPanel.New(slot0_1.fleetSelect.gameObject)

	slot0_1.fleetEditPanel.onCancel = function()
		slot0_1:hideFleetEdit()
	end

	slot0_1.fleetEditPanel.onCommit = function()
		slot0_1:commitEdit()
	end

	slot0_1.fleetEditPanel.onCombat = function()
		slot0_1:commitEdit()
		slot0_1:emit(ChallengeMainMediator.ON_PRECOMBAT, slot0_1.curMode)
	end

	slot0_1.fleetEditPanel.onLongPressShip = function(slot0, slot1)
		slot0_1:openShipInfo(slot0, slot1)
	end

	slot0_1:buildCommanderPanel()
end

slot0_0.tryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():Play(slot0)
end

slot0_0.initData = function(slot0)
	slot0.challengeProxy = getProxy(ChallengeProxy)
	slot0.challengeInfo = slot0.challengeProxy:getChallengeInfo()
	slot0.userChallengeInfoList = slot0.challengeProxy:getUserChallengeInfoList()
	slot0.timeOverTag = false

	slot0:updateData()

	slot0.openedCommanerSystem = true
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.challenge_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(ChallengeMainMediator.ON_OPEN_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		local slot0, slot2, slot4
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))
			triggerButton(slot0_1.backBtn)

			return
		end

		if slot0_1:isCrossedSeason() == true then
			local slot1_2
			slot1_2 = slot0_1.challengeProxy:getCurMode()

			if not slot0_1.curModeInfo then
				slot2 = pg.MsgboxMgr.GetInstance()

				slot2:ShowMsgBox({
					hideNo = true,
					content = i18n("challenge_season_update"),
					onYes = function ()
						slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot1_2)
					end,
					onNo = function ()
						slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot1_2)
					end
				})

				return
			else
				slot4 = pg.MsgboxMgr.GetInstance()

				slot4:ShowMsgBox({
					hideNo = false,
					content = i18n(slot1_2 == ChallengeProxy.MODE_CASUAL and "challenge_season_update_casual_clear" or "challenge_season_update_infinite_clear", slot1_2 == ChallengeProxy.MODE_CASUAL and slot0_1.curModeInfo:getScore() or slot0_1.curModeInfo:getLevel()),
					onNo = function ()
						slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot1_2)
					end,
					onYes = function ()
						slot0_1:emit(ChallengeMainMediator.ON_PRECOMBAT, slot0_1.curMode)
					end
				})

				return
			end
		end

		if not slot0_1.curModeInfo then
			slot0_1:doOnFleetPanel()

			return
		end

		slot0_1:emit(ChallengeMainMediator.ON_PRECOMBAT, slot0_1.curMode)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = false,
			content = i18n("challenge_normal_reset"),
			onYes = function ()
				slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot0_1.challengeProxy:getCurMode())
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.modTipBtn, function ()
		slot0_1:showTipText()
	end)
	addSlip(SLIP_TYPE_HRZ, slot0_1.paintingContainer, function ()
		if slot0_1.showingIndex % ChallengeConst.BOSS_NUM == 1 then
			return
		end

		slot0_1.showingIndex = slot0_1.showingIndex - 1

		slot0_1:updatePaintingList(slot0_1.nameList, slot0_1.showingIndex)
		slot0_1:updateRoundText(slot0_1.showingIndex)
		slot0_1:updateSlider(slot0_1.showingIndex)
	end, function ()
		if slot0_1.showingIndex % ChallengeConst.BOSS_NUM == 0 then
			return
		end

		slot0_1.showingIndex = slot0_1.showingIndex + 1

		slot0_1:updatePaintingList(slot0_1.nameList, slot0_1.showingIndex)
		slot0_1:updateRoundText(slot0_1.showingIndex)
		slot0_1:updateSlider(slot0_1.showingIndex)
	end)
end

slot0_0.updateData = function(slot0)
	local slot2, slot3
	slot0.curMode = slot0.challengeProxy:getCurMode()
	slot0.curModeInfo = slot0.userChallengeInfoList[slot0.curMode]
	slot0.timeOverTag = false

	if not slot0.curModeInfo then
		slot0.curLevel = 1
		slot0.showingIndex = slot0.curLevel

		if slot0.curMode == ChallengeProxy.MODE_CASUAL then
			slot0.dungeonIDList = slot0.challengeInfo:getDungeonIDList()
		elseif slot0.curMode == ChallengeProxy.MODE_INFINITE then
			slot0.dungeonIDList = pg.activity_event_challenge[slot0.challengeInfo:getActivityIndex()].infinite_stage[slot0.challengeInfo:getSeasonID()][1]
		end
	else
		slot0.curLevel = slot0.curModeInfo:getLevel()
		slot0.showingIndex = slot0.curLevel
		slot0.dungeonIDList = slot0.curModeInfo:getDungeonIDList()

		print("self.dungeonIDList", tostring(slot0.dungeonIDList))
	end

	slot0.nameList = {}
	slot4 = tostring(slot0.dungeonIDList)
	slot5 = tostring

	print("创建nameList", tostring(slot0.nameList), slot4, slot5(#slot0.dungeonIDList))

	slot0.infoNameList = {}

	for slot4, slot5 in ipairs(slot0.dungeonIDList) do
		slot6 = pg.expedition_challenge_template[slot5].char_icon[1]
		slot0.nameList[slot4] = slot6

		print("self.nameList", tostring(slot6))

		slot0.infoNameList[slot4] = pg.expedition_challenge_template[slot5].name_p
	end

	slot0.nextNameList = {}

	if slot0.curMode == ChallengeProxy.MODE_INFINITE then
		slot1 = nil

		if slot0.curModeInfo then
			slot1 = slot0.curModeInfo:getNextInfiniteDungeonIDList()
		else
			slot2 = slot0.challengeInfo:getSeasonID()
			slot3 = slot0.challengeInfo:getActivityIndex()
			slot1 = (not pg.activity_event_challenge[slot3].infinite_stage[slot2][2] or pg.activity_event_challenge[slot3].infinite_stage[slot2][2]) and pg.activity_event_challenge[slot3].infinite_stage[slot2][1]
		end

		for slot5, slot6 in ipairs(slot1) do
			slot0.nextNameList[slot5 + ChallengeConst.BOSS_NUM] = pg.expedition_challenge_template[slot6].char_icon[1]
		end
	end
end

slot0_0.updatePaintingList = function(slot0_1, slot1, slot2)
	local slot3, slot7, slot4_1, slot5_1, slot6_1
	slot3 = slot1 or slot0_1.nameList
	slot4_1 = slot2 or slot0_1.showingIndex
	slot5_1 = slot0_1.curLevel

	if ChallengeConst.BOSS_NUM < slot4_1 then
		slot4_1 = slot4_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot4_1 % ChallengeConst.BOSS_NUM
	end

	if slot0_1.curMode == ChallengeProxy.MODE_INFINITE and ChallengeConst.BOSS_NUM < slot5_1 then
		slot5_1 = slot5_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot5_1 % ChallengeConst.BOSS_NUM
	end

	slot6_1 = function(slot0_2)
		local slot1
		slot1 = slot0_2.material

		slot1:SetFloat("_LineGray", 0.3)

		slot1 = slot0_2.material

		slot1:SetFloat("_TearDistance", 0)
		LeanTween.cancel(slot0_2.gameObject)

		slot1 = LeanTween.value(slot0_2.gameObject, 0, 2, 2)
		slot1 = slot1:setLoopClamp()

		slot1:setOnUpdate(System.Action_float(function (slot0)
			if slot0 >= 1.2 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 1.1 then
				slot0_2.material:SetFloat("_LineGray", 0.45)
			elseif slot0 >= 1.03 then
				slot0_2.material:SetFloat("_TearDistance", 0)
			elseif slot0 >= 1 then
				slot0_2.material:SetFloat("_TearDistance", 0.3)
			elseif slot0 >= 0.35 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.3 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			elseif slot0 >= 0.25 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.2 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			end
		end))
	end

	slot7 = slot0_1._loader

	slot7:GetPaintingPrefab({
		slot0_1.painting,
		slot3[slot4_1],
		"chuanwu"
	}, true, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.painting:Find("fitter"):GetChild(0)

		if slot0 then
			slot1 = GetComponent(slot0, "MeshImage")
			slot2 = slot5_1 - 1 - slot4_1 >= 0

			SetActive(slot0_1.completeEffectTF, slot2)

			if slot2 then
				slot1.material = slot0_1.material1

				slot1.material:SetFloat("_LineDensity", 7)
				slot6_1(slot1)
			else
				slot1.material = slot0_1.material

				slot1.material:SetFloat("_Range", 16)
				slot1.material:SetFloat("_Degree", 7)
			end
		end
	end)

	slot7 = slot0_1._loader

	slot7:GetPaintingPrefab({
		slot0_1.paintingShadow1,
		slot3[slot4_1],
		"chuanwu"
	}, true, function ()
		local slot0
		slot0 = slot0_1.paintingShadow1:Find("fitter"):GetChild(0)

		if slot0 then
			slot0:GetComponent("Image").color = Color.New(0, 0, 0, 0.44)
		end
	end)

	slot7 = slot0_1._loader

	slot7:GetPaintingPrefab({
		slot0_1.paintingShadow2,
		slot3[slot4_1],
		"chuanwu"
	}, true, function ()
		local slot0
		slot0 = slot0_1.paintingShadow2:Find("fitter"):GetChild(0)

		if slot0 then
			slot0:GetComponent("Image").color = Color.New(1, 1, 1, 0.15)
		end
	end)
	LoadSpriteAsync("ChallengeBossInfo/" .. slot0_1.infoNameList[slot4_1], "", function (slot0)
		setImageSprite(slot0_1.bossInfoImg, slot0, true)
	end)

	if slot0_0.BOSS_NUM - slot4_1 >= 2 then
		setActive(slot0_1.roundTF_1, true)
		setActive(slot0_1.roundTF_2, true)
		setActive(slot0_1.mask_1, true)
		setActive(slot0_1.mask_2, true)
		LoadSpriteAsync("shipYardIcon/" .. slot3[slot4_1 + 1], "", function (slot0)
			setImageSprite(slot0_1.shipPaintImg_1, slot0)
		end)
		LoadSpriteAsync("shipYardIcon/" .. slot3[slot4_1 + 2], "", function (slot0)
			setImageSprite(slot0_1.shipPaintImg_2, slot0)
		end)
	elseif slot0_0.BOSS_NUM - slot4_1 == 1 then
		setActive(slot0_1.roundTF_1, true)
		setActive(slot0_1.roundTF_2, false)
		setActive(slot0_1.mask_1, true)
		setActive(slot0_1.mask_2, false)
		LoadSpriteAsync("shipYardIcon/" .. slot3[slot4_1 + 1], "", function (slot0)
			setImageSprite(slot0_1.shipPaintImg_1, slot0)
		end)

		if slot0_1.curMode == ChallengeProxy.MODE_INFINITE then
			LoadSpriteAsync("shipYardIcon/" .. slot0_1.nextNameList[slot4_1 + 2], "", function (slot0)
				setImageSprite(slot0_1.shipPaintImg_2, slot0)
				setActive(slot0_1.mask_2, true)
				setActive(slot0_1.roundTF_2, true)
			end)
		end
	else
		setActive(slot0_1.roundTF_1, false)
		setActive(slot0_1.roundTF_2, false)
		setActive(slot0_1.mask_1, false)
		setActive(slot0_1.mask_2, false)

		if slot0_1.curMode == ChallengeProxy.MODE_INFINITE then
			LoadSpriteAsync("shipYardIcon/" .. slot0_1.nextNameList[slot4_1 + 1], "", function (slot0)
				setImageSprite(slot0_1.shipPaintImg_1, slot0)
				setActive(slot0_1.mask_1, true)
				setActive(slot0_1.roundTF_1, true)
			end)
			LoadSpriteAsync("shipYardIcon/" .. slot0_1.nextNameList[slot4_1 + 2], "", function (slot0)
				setImageSprite(slot0_1.shipPaintImg_2, slot0)
				setActive(slot0_1.mask_2, true)
				setActive(slot0_1.roundTF_2, true)
			end)
		end
	end

	if slot5_1 - 1 - slot4_1 >= 2 then
		setActive(slot0_1.tag_1, true)
		setActive(slot0_1.tag_2, true)
	elseif slot5_1 - 1 - slot4_1 == 1 then
		setActive(slot0_1.tag_1, true)
		setActive(slot0_1.tag_2, false)
	elseif slot5_1 - 1 - slot4_1 <= 0 then
		setActive(slot0_1.tag_1, false)
		setActive(slot0_1.tag_2, false)
	end
end

slot0_0.updateRoundText = function(slot0, slot1)
	local slot2
	slot2 = slot1 or slot0.showingIndex

	if slot0.curMode == ChallengeProxy.MODE_CASUAL and ChallengeConst.BOSS_NUM < slot2 then
		slot2 = slot2 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot2 % ChallengeConst.BOSS_NUM
	end

	setText(slot0.roundNumText, string.format("%02d", slot2))
	setText(slot0.roundText_1, "Round" .. slot2 + 1)
	setText(slot0.roundText_2, "Round" .. slot2 + 2)
end

slot0_0.updateSlider = function(slot0, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot1 or slot0.showingIndex
	slot3_1 = slot0.curLevel

	if ChallengeConst.BOSS_NUM < slot2_1 then
		slot2_1 = slot2_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot2_1 % ChallengeConst.BOSS_NUM
	end

	if slot0.curMode == ChallengeProxy.MODE_INFINITE and ChallengeConst.BOSS_NUM < slot3_1 then
		slot3_1 = slot3_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot3_1 % ChallengeConst.BOSS_NUM
	end

	slot0.sliderSC.value = (slot3_1 - 1) * 1 / (ChallengeConst.BOSS_NUM - 1)

	slot0.squareList:make(function (slot0, slot1, slot2)
		local slot6, slot7, slot8, slot9, slot3_2, slot4_2, slot5_2
		slot3_2 = slot2:Find("UnFinished")
		slot4_2 = slot2:Find("Finished")
		slot5_2 = slot2:Find("Challengeing")
		slot6 = slot2:Find("Arrow")

		slot7 = function()
			setActive(slot4_2, true)
			setActive(slot3_2, false)
			setActive(slot5_2, false)
		end

		slot8 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, true)
			setActive(slot5_2, false)
		end

		slot9 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, false)
			setActive(slot5_2, true)
		end

		if slot0 == UIItemList.EventUpdate then
			if slot1 + 1 < slot3_1 then
				slot7()
			elseif slot1 + 1 == slot3_1 then
				slot9()
			elseif slot3_1 < slot1 + 1 then
				slot8()
			end

			if slot1 + 1 == slot2_1 then
				setActive(slot6, true)
			else
				setActive(slot6, false)
			end
		end
	end)
	slot0.squareList:align(ChallengeConst.BOSS_NUM)
end

slot0_0.updateGrade = function(slot0, slot1)
	setText(slot0.seasonBestPointText, slot1.seasonMaxScore)
	setText(slot0.activityBestPointText, slot1.activityMaxScore)
	setText(slot0.seasonLevelNumText, slot1.seasonMaxLevel)
	setText(slot0.activityLevelNumText, slot1.activityMaxLevel)
end

slot0_0.updateTimePanel = function(slot0_1)
	local slot5, slot7, slot8, slot9, slot10, slot6_1
	setText(slot0_1.activityTimeText, pg.TimeMgr.GetInstance():STimeDescS(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE).stopTime, "%Y.%m.%d"))

	slot5 = pg.TimeMgr.GetInstance()
	slot6_1 = slot5:GetNextWeekTime(1, 0, 0, 0) - slot5:GetServerTime()
	slot7, slot8, slot9, slot10 = slot5:parseTimeFrom(slot6_1)

	setText(slot0_1.seasonDayText, slot7)
	setText(slot0_1.seasonTimeText, string.format("%02d:%02d:%02d", slot8, slot9, slot10))

	if slot0_1.timer then
		slot0_1.timer:Stop()
	end

	slot0_1.timer = Timer.New(function ()
		local slot0, slot1, slot2, slot3
		slot6_1 = slot6_1 - 1
		slot0, slot1, slot2, slot3 = pg.TimeMgr.GetInstance():parseTimeFrom(slot6_1)

		setText(slot0_1.seasonDayText, slot0)
		setText(slot0_1.seasonTimeText, string.format("%02d:%02d:%02d", slot1, slot2, slot3))

		if slot6_1 <= 0 then
			slot0_1.timeOverTag = true

			slot0_1.timer:Stop()
		end
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.updateSwitchModBtn = function(slot0_1)
	if not slot0_1:isFinishedCasualMode() then
		setActive(slot0_1.infiniteModBtn, false)
	else
		setActive(slot0_1.infiniteModBtn, true)
	end

	if slot0_1.curMode == ChallengeProxy.MODE_CASUAL then
		setActive(slot0_1.casualModBtnBG, true)
		setActive(slot0_1.infiniteModBtnBG, false)
	else
		setActive(slot0_1.casualModBtnBG, false)
		setActive(slot0_1.infiniteModBtnBG, true)
	end

	onButton(slot0_1, slot0_1.casualModBtn, function ()
		local slot0, slot1, slot2, slot4
		if slot0_1.curMode == ChallengeProxy.MODE_CASUAL then
			return
		end

		slot0 = slot0_1.curModeInfo and slot0_1.curModeInfo:getLevel()
		slot0 = slot0 or 0

		slot1 = function()
			slot0_1.challengeProxy:setCurMode(ChallengeProxy.MODE_CASUAL)
			setActive(slot0_1.casualModBtnBG, true)
			setActive(slot0_1.infiniteModBtnBG, false)
			slot0_1:updateData()
			slot0_1:updatePaintingList(slot0_1.nameList, slot0_1.showingIndex)
			slot0_1:updateRoundText(slot0_1.showingIndex)
			slot0_1:updateSlider(slot0_1.showingIndex)
			slot0_1:updateSwitchModBtn()
			slot0_1:updateFuncBtns()
			slot0_1:showTipText()
		end

		if slot0_1:isCrossedSeason() then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = false,
				content = i18n("challenge_season_update_infinite_switch", slot0),
				onYes = function ()
					slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, ChallengeProxy.MODE_INFINITE)
				end,
				onNo = slot1
			})

			return
		end

		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			hideNo = false,
			content = i18n("challenge_infinite_click_switch", slot0),
			onYes = slot1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.infiniteModBtn, function ()
		local slot0, slot1, slot2, slot4
		if slot0_1.curMode == ChallengeProxy.MODE_INFINITE then
			return
		end

		slot0 = slot0_1.curModeInfo and slot0_1.curModeInfo:getScore()
		slot0 = slot0 or slot0_1.challengeInfo:getGradeList().seasonMaxScore

		slot1 = function()
			slot0_1.challengeProxy:setCurMode(ChallengeProxy.MODE_INFINITE)
			setActive(slot0_1.casualModBtnBG, false)
			setActive(slot0_1.infiniteModBtnBG, true)
			slot0_1:updateData()
			slot0_1:updatePaintingList(slot0_1.nameList, slot0_1.showingIndex)
			slot0_1:updateRoundText(slot0_1.showingIndex)
			slot0_1:updateSlider(slot0_1.showingIndex)
			slot0_1:updateFuncBtns()
			slot0_1:showTipText()
		end

		if slot0_1:isCrossedSeason() then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = false,
				content = i18n("challenge_season_update_casual_switch", slot0),
				onYes = function ()
					slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, ChallengeProxy.MODE_CASUAL)
				end,
				onNo = slot1
			})

			return
		end

		slot2 = pg.MsgboxMgr.GetInstance()

		slot2:ShowMsgBox({
			hideNo = false,
			content = i18n("challenge_casual_click_switch", slot0),
			onYes = slot1
		})
	end, SFX_PANEL)
end

slot0_0.updateResetBtn = function(slot0)
	if slot0.userChallengeInfoList[slot0.curMode] then
		setActive(slot0.resetBtn, true)
		SetActive(slot0.resetBtnBanned, false)
	else
		setActive(slot0.resetBtn, false)
		SetActive(slot0.resetBtnBanned, true)
	end
end

slot0_0.updateStartBtn = function(slot0)
	local slot1
	slot1 = slot0.userChallengeInfoList[slot0.curMode]

	if slot1 then
		if slot0.curMode == ChallengeProxy.MODE_CASUAL and ChallengeConst.BOSS_NUM < slot1:getLevel() then
			SetActive(slot0.startBtn, false)
			SetActive(slot0.startBtnBanned, true)
		else
			SetActive(slot0.startBtn, true)
			SetActive(slot0.startBtnBanned, false)
		end
	else
		SetActive(slot0.startBtn, true)
		SetActive(slot0.startBtnBanned, false)
	end
end

slot0_0.updateFuncBtns = function(slot0)
	slot0:updateResetBtn()
	slot0:updateStartBtn()
end

slot0_0.updateAwardPanel = function(slot0_1)
	local slot3, slot7, slot8, slot10, slot4_1, slot9_1
	slot3 = pg.activity_template[pg.activity_template[getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE).id].config_data[1]].config_data[1]
	slot4_1 = getProxy(TaskProxy):getTaskById(slot3)
	slot4_1 = slot4_1 or getProxy(TaskProxy):getFinishTaskById(slot3)

	setText(slot0_1.scoreText, slot0_1.challengeInfo:getGradeList().activityMaxScore .. " / " .. slot4_1:getConfig("target_num"))

	slot7 = slot4_1:getTaskStatus()

	if slot7 == 0 then
		setActive(slot0_1.getBtn, false)
		setActive(slot0_1.getBtnBanned, true)
		setActive(slot0_1.gotBtn, false)
	elseif slot7 == 1 then
		setActive(slot0_1.getBtn, true)
		setActive(slot0_1.getBtnBanned, false)
		setActive(slot0_1.gotBtn, false)
	elseif slot7 == 2 then
		setActive(slot0_1.getBtn, false)
		setActive(slot0_1.getBtnBanned, false)
		setActive(slot0_1.gotBtn, true)
	end

	slot8 = slot4_1:getConfig("award_display")[1]
	slot9_1 = {
		type = slot8[1],
		id = slot8[2],
		count = slot8[3]
	}

	updateDrop(slot0_1.itemTF, slot9_1)
	onButton(slot0_1, slot0_1.itemTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ChallengeConst.CLICK_GET_AWARD_BTN, slot4_1.id)
	end, SFX_PANEL)

	slot10 = nil
end

slot0_0.showSLResetMsgBox = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot6, slot3_1
	slot1 = false
	slot2, slot3_1 = nil

	for slot7, slot8 in pairs(slot0_1.userChallengeInfoList) do
		if ChallengeConst.NEED_TO_RESET_SAVELOAD <= slot8:getResetFlag() then
			slot1 = true
			slot2 = slot8
			slot3_1 = slot7

			break
		end
	end

	if slot1 == true then
		slot4, slot5 = nil

		if slot3_1 == ChallengeProxy.MODE_CASUAL then
			slot4 = "challenge_casual_reset"
			slot5 = slot2:getScore()
		elseif slot3_1 == ChallengeProxy.MODE_INFINITE then
			slot4 = "challenge_infinite_reset"
			slot5 = slot2:getLevel() - 1
		end

		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			hideNo = true,
			content = i18n(slot4, slot5),
			onYes = function ()
				slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot3_1)
			end,
			onNo = function ()
				slot0_1:emit(ChallengeConst.RESET_DATA_EVENT, slot3_1)
			end
		})
	end
end

slot0_0.showTipText = function(slot0_1)
	local slot1, slot2
	slot1 = nil

	setText(slot0_1.modTipText, i18n(slot0_1.curMode == ChallengeProxy.MODE_CASUAL and "challenge_normal_tip" or "challenge_unlimited_tip"))

	slot2 = slot0_1.modTipTF:GetComponent(typeof(DftAniEvent))

	if slot2 then
		slot2:SetEndEvent(function (slot0)
			setActive(slot0_1.modTipText, false)
			setActive(slot0_1.modTipTF, false)
		end)
	end

	setActive(slot0_1.modTipTF, true)
	setActive(slot0_1.modTipText, true)
end

slot0_0.doOnFleetPanel = function(slot0)
	slot0.fleetEditPanel:attach(slot0)
	slot0.fleetEditPanel:setFleets(slot0.fleets[slot0.curMode])
	slot0.fleetEditPanel:set(1, 1)
	pg.UIMgr.GetInstance():BlurPanel(slot0.fleetEditPanel._tf)
end

slot0_0.isFinishedCasualMode = function(slot0)
	local slot2, slot3, slot4
	slot1 = false
	slot2 = slot0.userChallengeInfoList[ChallengeProxy.MODE_INFINITE]
	slot3 = slot0.userChallengeInfoList[ChallengeProxy.MODE_CASUAL]

	if slot2 then
		slot1 = true
	elseif not slot2 then
		slot4 = slot0.challengeInfo:getGradeList().seasonMaxLevel

		if slot3 then
			if slot3:getSeasonID() == slot0.challengeInfo:getSeasonID() then
				if ChallengeConst.BOSS_NUM <= slot4 then
					slot1 = true
				else
					slot1 = false
				end
			else
				slot1 = false
			end
		elseif ChallengeConst.BOSS_NUM <= slot4 then
			slot1 = true
		elseif not slot3 then
			slot1 = false
		end
	end

	return slot1
end

slot0_0.isCrossedSeason = function(slot0)
	slot1 = false

	if slot0.timeOverTag == true then
		slot1 = true
	elseif slot0.curModeInfo then
		if slot0.curModeInfo:getSeasonID() ~= slot0.challengeInfo:getSeasonID() then
			slot1 = true
		end
	else
		slot1 = false
	end

	return slot1
end

slot0_0.commitEdit = function(slot0)
	slot0:emit(ChallengeMainMediator.ON_COMMIT_FLEET)
end

slot0_0.openShipInfo = function(slot0, slot1, slot2)
	slot0:emit(ChallengeMainMediator.ON_FLEET_SHIPINFO, {
		shipId = slot1,
		shipVOs = slot2
	})
end

slot0_0.hideFleetEdit = function(slot0)
	setActive(slot0.fleetSelect, false)
	slot0:closeCommanderPanel()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.fleetSelect, slot0._tf)
	setParent(slot0.fleetSelect, slot0._tf, false)
end

slot0_0.updateEditPanel = function(slot0)
	slot0.fleetEditPanel:setFleets(slot0.fleets[slot0.curMode])
	slot0.fleetEditPanel:updateFleets()
end

slot0_0.setCommanderPrefabs = function(slot0, slot1)
	slot0.commanderPrefabs = slot1
end

slot0_0.openCommanderPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE).id

	slot0_1.levelCMDFormationView:setCallback(function (slot0)
		if slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
			slot0_1:emit(ChallengeMainMediator.ON_COMMANDER_SKILL, slot0.skill)
		elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
			slot0_1.contextData.eliteCommanderSelected = {
				fleetIndex = slot2_1,
				cmdPos = slot0.pos,
				mode = slot0_1.curMode
			}

			slot0_1:emit(ChallengeMainMediator.ON_SELECT_ELITE_COMMANDER, slot2_1, slot0.pos)
			slot0_1:closeCommanderPanel()
			slot0_1:hideFleetEdit()
		else
			slot0_1:emit(ChallengeMainMediator.COMMANDER_FORMATION_OP, {
				FleetType = LevelUIConst.FLEET_TYPE_ACTIVITY,
				data = slot0,
				fleetId = slot1_1.id,
				actId = slot3_1
			})
		end
	end)
	slot0_1.levelCMDFormationView:Load()
	slot0_1.levelCMDFormationView:ActionInvoke("update", slot1_1, slot0_1.commanderPrefabs)
	slot0_1.levelCMDFormationView:ActionInvoke("Show")
end

slot0_0.closeCommanderPanel = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("Hide")
	end
end

slot0_0.updateCommanderFleet = function(slot0, slot1)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updateFleet", slot1)
	end
end

slot0_0.updateCommanderPrefab = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updatePrefabs", slot0.commanderPrefabs)
	end
end

slot0_0.buildCommanderPanel = function(slot0)
	slot0.levelCMDFormationView = LevelCMDFormationView.New(slot0.fleetSelect, slot0.event, slot0.contextData)
end

slot0_0.destroyCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:Destroy()

	slot0.levelCMDFormationView = nil
end

return slot0_0
