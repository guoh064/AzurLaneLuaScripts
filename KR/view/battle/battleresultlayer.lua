local slot0_0
slot0_0 = class("BattleResultLayer", import("..base.BaseUI"))
slot0_0.DURATION_MOVE = 0.35
slot0_0.DURATION_WIN_SCALE = 0.4
slot0_0.CONDITIONS_FREQUENCE = 0.15
slot0_0.STATE_RANK_ANIMA = "rankAnima"
slot0_0.STATE_REPORT = "report"
slot0_0.STATE_REPORTED = "reported"
slot0_0.STATE_REWARD = "reward"
slot0_0.STATE_DISPLAY = "display"
slot0_0.STATE_DISPLAYED = "displayed"
slot0_0.STATE_SUB_DISPLAY = "subDisplay"
slot0_0.STATE_SUB_DISPLAYED = "subDisplayed"
slot0_0.ObjectiveList = {
	"battle_result_victory",
	"battle_result_undefeated",
	"battle_result_sink_limit",
	"battle_preCombatLayer_time_hold",
	"battle_result_time_limit",
	"battle_result_boss_destruct",
	"battle_preCombatLayer_damage_before_end",
	"battle_result_defeat_all_enemys"
}

slot0_0.getUIName = function(slot0)
	return "BattleResultUI"
end

slot0_0.getGroupName = function(slot0)
	return "BattleScene"
end

slot0_0.setRivalVO = function(slot0, slot1)
	slot0.rivalVO = slot1
end

slot0_0.setRank = function(slot0, slot1, slot2)
	slot0.player = slot1
	slot0.season = slot2

	setText(slot0._playerName, "<color=#FFFFFF>" .. slot0.player.name .. "</color><size=32> / C O M M A N D E R</size>")

	slot4, slot5 = SeasonInfo.getNextMilitaryRank(slot2.score, slot2.rank)

	setText(slot0._playerLv, SeasonInfo.getMilitaryRank(slot2.score, slot2.rank).name)
	setText(slot0._playerExpLabel, i18n("word_rankScore"))

	slot0._playerExpProgress:GetComponent(typeof(Image)).fillAmount = slot2.score / slot5

	setText(slot0._playerBonusExp, "+0")

	slot0.calcPlayerProgress = slot0.calcPlayerRank
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(slot0._playerName, "<color=#FFFFFF>" .. slot0.player.name .. "</color><size=32> / C O M M A N D E R</size>")
	setText(slot0._playerLv, "Lv." .. slot0.player.level)

	slot0._playerExpProgress:GetComponent(typeof(Image)).fillAmount = slot0.player.exp / getConfigFromLevel1(pg.user_level, slot0.player.level).exp_interval

	if slot0.player.level == pg.user_level[#pg.user_level].level then
		slot0._playerExpProgress:GetComponent(typeof(Image)).fillAmount = 1
	end

	setText(slot0._playerBonusExp, "+0")

	slot0.calcPlayerProgress = slot0.calcPlayerExp

	for slot7, slot8 in ipairs(slot0.contextData.extraBuffList) do
		if pg.benefit_buff_template[slot8].benefit_type == Chapter.OPERATION_BUFF_TYPE_EXP then
			setActive(slot0._playerExpExtra, true)
		end
	end
end

slot0_0.setExpBuff = function(slot0, slot1, slot2)
	slot0.expBuff = slot1
	slot0.shipBuff = slot2
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1._grade = slot1:Find("grade")
	slot1 = slot0_1._grade
	slot0_1._levelText = slot1:Find("chapterName/Text22")
	slot1 = slot0_1._tf
	slot0_1.clearFX = slot1:Find("clear")
	slot1 = slot0_1._tf
	slot0_1._main = slot1:Find("main")
	slot1 = slot0_1._tf
	slot0_1._blurConatiner = slot1:Find("blur_container")
	slot1 = slot0_1._tf
	slot0_1._bg = slot1:Find("main/jiesuanbeijing")
	slot1 = slot0_1._blurConatiner
	slot0_1._painting = slot1:Find("painting")
	slot1 = slot0_1._painting
	slot0_1._failPainting = slot1:Find("fail")
	slot1 = slot0_1._painting
	slot0_1._chat = slot1:Find("chat")
	slot1 = slot0_1._main
	slot0_1._leftPanel = slot1:Find("leftPanel")
	slot1 = slot0_1._leftPanel
	slot0_1._expResult = slot1:Find("expResult")
	slot1 = slot0_1._expResult
	slot0_1._expContainer = slot1:Find("expContainer")
	slot0_1._extpl = slot0_1:getTpl("ShipCardTpl", slot0_1._expContainer)
	slot1 = slot0_1._leftPanel
	slot0_1._playerExp = slot1:Find("playerExp")
	slot1 = slot0_1._playerExp
	slot0_1._playerName = slot1:Find("name_text")
	slot1 = slot0_1._playerExp
	slot0_1._playerLv = slot1:Find("lv_text")
	slot1 = slot0_1._playerExp
	slot0_1._playerExpLabel = slot1:Find("exp_label")
	slot1 = slot0_1._playerExp
	slot0_1._playerExpProgress = slot1:Find("exp_progress")
	slot1 = slot0_1._playerExp
	slot0_1._playerBonusExp = slot1:Find("exp_text")
	slot1 = slot0_1._playerExp
	slot0_1._playerExpExtra = slot1:Find("operation_bonus")
	slot1 = slot0_1._blurConatiner
	slot0_1._atkBG = slot1:Find("atkPanel")
	slot1 = slot0_1._atkBG
	slot0_1._atkPanel = slot1:Find("atkResult")
	slot1 = slot0_1._atkBG
	slot0_1._atkResult = slot1:Find("atkResult/result")
	slot1 = slot0_1._atkResult
	slot0_1._atkContainer = slot1:Find("Grid")
	slot1 = slot0_1._atkResult
	slot0_1._atkContainerNext = slot1:Find("Grid_next")
	slot1 = slot0_1._atkPanel
	slot0_1._atkToggle = slot1:Find("switchAtk")
	slot0_1._atkTpl = slot0_1:getTpl("resulttpl", slot0_1._atkResult)
	slot1 = slot0_1._atkPanel
	slot0_1._mvpFX = slot1:Find("mvpFX")
	slot1 = slot0_1._blurConatiner
	slot0_1._rightBottomPanel = slot1:Find("rightBottomPanel")
	slot1 = slot0_1._rightBottomPanel
	slot0_1._confirmBtn = slot1:Find("confirmBtn")
	slot2 = slot0_1._confirmBtn

	setText(slot2:Find("Text"), i18n("text_confirm"))

	slot1 = slot0_1._rightBottomPanel
	slot0_1._statisticsBtn = slot1:Find("statisticsBtn")
	slot1 = slot0_1._leftPanel
	slot0_1._subExpResult = slot1:Find("subExpResult")
	slot1 = slot0_1._subExpResult
	slot0_1._subExpContainer = slot1:Find("expContainer")
	slot1 = slot0_1._leftPanel
	slot0_1._subToggle = slot1:Find("switchFleet")

	setActive(slot0_1._subToggle, false)

	slot1 = slot0_1._tf
	slot0_1._skipBtn = slot1:Find("skipLayer")
	slot0_1.UIMain = pg.UIMgr.GetInstance().UIMain
	slot0_1.overlay = pg.UIMgr.GetInstance().OverlayMain
	slot1 = slot0_1._tf
	slot0_1._conditions = slot1:Find("main/conditions")
	slot1 = slot0_1._conditions
	slot0_1._conditionContainer = slot1:Find("bg16/list")
	slot1 = slot0_1._conditions
	slot0_1._conditionTpl = slot1:Find("bg16/conditionTpl")
	slot1 = slot0_1._conditions
	slot0_1._conditionSubTpl = slot1:Find("bg16/conditionSubTpl")
	slot1 = slot0_1._conditions
	slot0_1._conditionContributeTpl = slot1:Find("bg16/conditionContributeTpl")
	slot1 = slot0_1._conditions
	slot0_1._conditionBGNormal = slot1:Find("bg16/bg_normal")
	slot1 = slot0_1._conditions
	slot0_1._conditionBGContribute = slot1:Find("bg16/bg_contribute")
	slot1 = slot0_1._leftPanel
	slot0_1._cmdExp = slot1:Find("commanderExp")
	slot1 = slot0_1._cmdExp
	slot0_1._cmdContainer = slot1:Find("commander_container")
	slot1 = slot0_1._cmdExp
	slot0_1._cmdTpl = slot1:Find("commander_tpl")

	slot0_1:setGradeLabel()
	SetActive(slot0_1._levelText, false)

	slot0_1._delayLeanList = {}
	slot0_1._ratioFitter = GetComponent(slot0_1._tf, typeof(AspectRatioFitter))
	slot0_1._ratioFitter.enabled = true
	slot0_1._ratioFitter.aspectRatio = pg.CameraFixMgr.GetInstance().targetRatio
	slot1 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot1:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1._ratioFitter.aspectRatio = slot1
	end)
end

slot0_0.customsLang = function(slot0)
	setText(findTF(slot0._confirmBtn, "Text"), i18n("battle_result_confirm"))
	setText(findTF(slot0._bg, "jieuan01/tips/dianjijixu/bg20"), i18n("battle_result_continue"))
	setText(findTF(slot0._atkTpl, "result/dmg_count_label"), i18n("battle_result_dmg"))
	setText(findTF(slot0._atkTpl, "result/kill_count_label"), i18n("battle_result_kill_count"))
	setText(findTF(slot0._subToggle, "on"), i18n("battle_result_toggle_on"))
	setText(findTF(slot0._subToggle, "off"), i18n("battle_result_toggle_off"))
	setText(findTF(slot0._conditions, "bg17"), i18n("battle_result_targets"))
end

slot0_0.setGradeLabel = function(slot0)
	local slot1, slot6, slot7, slot10
	slot1 = {
		"d",
		"c",
		"b",
		"a",
		"s"
	}
	slot2 = slot0._tf:Find("grade/Xyz/bg13")
	slot3 = slot0._tf:Find("grade/Xyz/bg14")
	slot4, slot5, slot6 = nil
	slot7 = slot0.contextData.score
	slot8 = nil
	slot9 = slot7 > 0

	setActive(slot0._bg:Find("jieuan01/BG/bg_victory"), slot9)
	setActive(slot0._bg:Find("jieuan01/BG/bg_fail"), not slot9)

	if slot9 then
		slot6 = slot1[slot7 + 1]
		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. slot6
	else
		if slot0.contextData.statistics._scoreMark == ys.Battle.BattleConst.DEAD_FLAG then
			slot6 = slot1[2]
			slot8 = "flag_destroy"
		else
			slot6 = slot1[1]
		end

		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. (slot8 or slot6)
	end

	LoadImageSpriteAsync(slot4, slot2, false)
	LoadImageSpriteAsync(slot5, slot3, false)

	slot10 = slot0.contextData.system

	if (slot10 == SYSTEM_SCENARIO or slot10 == SYSTEM_ROUTINE or slot10 == SYSTEM_SUB_ROUTINE or slot10 == SYSTEM_DUEL) and (slot6 == slot1[1] or slot6 == slot1[2]) then
		slot0.failTag = true
	end
end

slot0_0.displayerCommanders = function(slot0, slot1)
	local slot9, slot10
	slot0.commanderExps = slot0.contextData.commanderExps or {}
	slot2 = getProxy(CommanderProxy)

	removeAllChildren(slot0._cmdContainer)

	slot3 = nil
	slot3 = slot1 and (slot0.commanderExps.submarineCMD or {}) or slot0.commanderExps.surfaceCMD or {}

	setActive(slot0._cmdExp, true)

	for slot7, slot8 in ipairs(slot3) do
		slot9 = slot2:getCommanderById(slot8.commander_id)
		slot10 = cloneTplTo(slot0._cmdTpl, slot0._cmdContainer)

		GetImageSpriteFromAtlasAsync("commandericon/" .. slot9:getPainting(), "", slot10:Find("icon/mask/pic"))
		setText(slot10:Find("exp/name_text"), slot9:getName())
		setText(slot10:Find("exp/lv_text"), "Lv." .. slot9.level)
		setText(slot10:Find("exp/exp_text"), "+" .. slot8.exp)

		slot11 = nil
		slot10:Find("exp/exp_progress"):GetComponent(typeof(Image)).fillAmount = slot9:isMaxLevel() and 1 or slot8.curExp / slot9:getNextLevelExp()
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	slot0_1:setStageName()
	slot0_1:customsLang()

	slot0_1._subShipResultCardList = {}
	slot0_1._shipResultCardList = {}
	slot1 = rtf(slot0_1._grade)
	slot0_1._gradeUpperLeftPos = slot1.localPosition
	slot1.localPosition = Vector3(0, 25, 0)

	slot0_1:BlurPanel(slot0_1._tf, {
		staticBlur = true,
		lockGlobalBlur = true
	})

	if slot0_1.contextData.system ~= SYSTEM_BOSS_RUSH and slot0_1.contextData.system ~= SYSTEM_BOSS_RUSH_EX and slot0_1.contextData.system ~= SYSTEM_BOSS_RUSH_COLLABRATE and slot0_1.contextData.system ~= SYSTEM_ACT_BOSS and slot0_1.contextData.system ~= SYSTEM_BOSS_SINGLE and slot0_1.contextData.system ~= SYSTEM_BOSS_SINGLE_VARIABLE then
		ys.Battle.BattleCameraUtil.GetInstance().ActiveMainCamera(false)
	end

	slot0_1._grade.transform.localScale = Vector3(1.5, 1.5, 0)
	slot2 = LeanTween.scale(slot0_1._grade, Vector3(0.88, 0.88, 1), slot0_0.DURATION_WIN_SCALE)

	slot2:setOnComplete(System.Action(function ()
		SetActive(slot0_1._levelText, true)
		slot0_1:rankAnimaFinish()
	end))

	slot2 = slot0_1._tf
	slot2:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0.5)

	SetActive(slot0_1._atkBG, false)
	onToggle(slot0_1, slot0_1._subToggle, function (slot0)
		SetActive(slot0_1:findTF("switchFleet/off", slot0_1._leftPanel), not slot0)
		SetActive(slot0_1:findTF("switchFleet/on", slot0_1._leftPanel), slot0)
		SetActive(slot0_1._subExpResult, not slot0)
		SetActive(slot0_1._expResult, slot0)
		setActive(slot0_1._subToggle:Find("off"), not slot0)
		slot0_1:displayerCommanders(not slot0)
	end, SFX_PANEL)

	slot0_1._stateFlag = slot0_0.STATE_RANK_ANIMA

	onButton(slot0_1, slot0_1._skipBtn, function ()
		slot0_1:skip()
	end, SFX_CONFIRM)
end

slot0_0.setStageName = function(slot0)
	if slot0.contextData.system and slot0.contextData.system == SYSTEM_DUEL then
		if slot0.rivalVO then
			setText(slot0._levelText, slot0.rivalVO.name)
		else
			setText(slot0._levelText, "")
		end
	else
		setText(slot0._levelText, pg.expedition_data_template[slot0.contextData.stageId].name)
	end
end

slot0_0.rankAnimaFinish = function(slot0_1)
	local slot1, slot3, slot4
	slot1 = slot0_1._tf

	SetActive(slot1:Find("main/conditions"), true)

	slot3 = pg.expedition_data_template[slot0_1.contextData.stageId]

	slot4 = function(slot0)
		if type(slot0) == "table" then
			slot0_1:setCondition(i18n(slot0_0.ObjectiveList[slot0[1]], slot0[2]), slot0_0.objectiveCheck(slot0[1], slot0_1.contextData))
		end
	end

	slot4(slot3.objective_1)
	slot4(slot3.objective_2)
	slot4(slot3.objective_3)
	table.insert(slot0_1._delayLeanList, LeanTween.delayedCall(1, System.Action(function ()
		slot0_1._stateFlag = slot0_0.STATE_REPORTED

		SetActive(slot0_1._bg:Find("jieuan01/tips"), true)

		if slot0_1.skipFlag then
			slot0_1:skip()
		end
	end)).id)

	slot0_1._stateFlag = slot0_0.STATE_REPORT
end

slot0_0.objectiveCheck = function(slot0, slot1)
	if slot0 == 1 or slot0 == 4 or slot0 == 8 then
		return slot1.score > 1
	elseif slot0 == 2 or slot0 == 3 then
		return not slot1.statistics._deadUnit
	elseif slot0 == 6 then
		return slot1.statistics._boss_destruct < 1
	elseif slot0 == 5 then
		return not slot1.statistics._badTime
	elseif slot0 == 7 then
		return true
	end
end

slot0_0.setCondition = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = cloneTplTo(slot0._conditionTpl, slot0._conditionContainer)

	setActive(slot3_1, false)

	slot4 = nil
	slot5 = slot3_1:Find("text"):GetComponent(typeof(Text))

	if slot2 == nil then
		slot4 = "resources/condition_check"
		slot5.text = setColorStr(slot1, "#FFFFFFFF")
	elseif slot2 == true then
		slot4 = "resources/condition_done"
		slot5.text = setColorStr(slot1, "#FFFFFFFF")
	else
		slot4 = "resources/condition_fail"
		slot5.text = setColorStr(slot1, "#FFFFFF80")
	end

	slot0:setSpriteTo(slot4, slot3_1:Find("checkBox"), true)

	slot6 = slot0._conditionContainer.childCount - 1

	if slot6 > 0 then
		table.insert(slot0._delayLeanList, LeanTween.delayedCall(slot0_0.CONDITIONS_FREQUENCE * slot6, System.Action(function ()
			setActive(slot3_1, true)
		end)).id)
	else
		setActive(slot3_1, true)
	end
end

slot0_0.showRewardInfo = function(slot0_1)
	local slot2_1, slot1_1
	slot0_1._stateFlag = slot0_0.STATE_REWARD

	if slot0_1.contextData.system == SYSTEM_BOSS_RUSH or slot0_1.contextData.system == SYSTEM_BOSS_RUSH_EX or slot0_1.contextData.system == SYSTEM_BOSS_RUSH_COLLABRATE then
		slot0_1:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE)

		return
	end

	slot2_1 = slot0_1._bg

	SetActive(slot2_1:Find("jieuan01/tips"), false)
	setParent(slot0_1._tf, slot0_1.UIMain)

	slot1_1 = nil

	slot2_1 = function()
		local slot0, slot1
		if slot1_1 and coroutine.status(slot1_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot1_1)

			assert(slot0, slot1)
		end
	end

	slot1_1 = coroutine.create(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot15
		slot0 = slot0_1.contextData.drops
		slot1 = getProxy(ActivityProxy)
		slot2 = slot1:getActivityById(ActivityConst.UTAWARERU_ACTIVITY_PT_ID)

		if slot2 and not slot2:isEnd() then
			local slot3_2
			slot3_2 = slot2:getConfig("config_client").pt_id
			slot4 = _.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_PT_RANK), function (slot0)
				local slot1
				slot1 = slot0:GetPTDrop()

				return slot1.type == DROP_TYPE_RESOURCE and slot1.id == slot3_2
			end):getData1()

			if slot4 >= 1500 then
				slot4 = slot4 - 1500
				slot5 = _.detect(slot0, function (slot0)
					return slot0.type == DROP_TYPE_RESOURCE and slot0.id == slot3_2
				end)
				slot0 = _.filter(slot0, function (slot0)
					return slot0.type ~= DROP_TYPE_RESOURCE or slot0.id ~= slot3_2
				end)

				if slot5 and slot4 < slot5.count then
					slot5.count = slot5.count - slot4

					table.insert(slot0, slot5)
				end
			end
		end

		slot3 = {}

		for slot7, slot8 in ipairs(slot0_1.contextData.drops) do
			table.insert(slot3, slot8)
		end

		for slot7, slot8 in ipairs(slot0_1.contextData.extraDrops) do
			slot8.riraty = true

			table.insert(slot3, slot8)
		end

		slot4 = false

		for slot9, slot10 in ipairs(slot0_1.contextData.extraBuffList) do
			if pg.benefit_buff_template[slot10].benefit_type == Chapter.OPERATION_BUFF_TYPE_REWARD then
				slot4 = true

				break
			end
		end

		if table.getCount(slot0) > 0 then
			slot6 = slot0_1.skipFlag
			slot7 = false

			if slot0_1.contextData.system == SYSTEM_SCENARIO then
				slot8 = getProxy(ChapterProxy):getActiveChapter(true)

				if slot8 then
					if slot8:isLoop() then
						getProxy(ChapterProxy):AddExtendChapterDataArray(slot8.id, "TotalDrops", slot3)

						slot7 = getProxy(ChapterProxy):GetChapterAutoFlag(slot8.id) == 1
					end

					slot8:writeDrops(slot3)
				end
			elseif slot0_1.contextData.system == SYSTEM_ACT_BOSS then
				if getProxy(ContextProxy):getCurrentContext():getContextByMediator(ContinuousOperationMediator) then
					getProxy(ChapterProxy):AddActBossRewards(slot3)
				end
			elseif slot0_1.contextData.system == SYSTEM_BOSS_SINGLE then
				if getProxy(ContextProxy):getCurrentContext():getContextByMediator(BossSingleContinuousOperationMediator) then
					getProxy(ChapterProxy):AddBossSingleRewards(slot3)
				end
			elseif slot0_1.contextData.system == SYSTEM_BOSS_SINGLE_VARIABLE then
				-- Nothing
			end

			slot8 = slot0_1

			slot8:emit(BaseUI.ON_AWARD, {
				items = slot3,
				extraBonus = slot4,
				removeFunc = slot2_1,
				closeOnCompleted = slot6
			})
			coroutine.yield()

			slot9 = getProxy(BayProxy)
			slot10 = slot9:getNewShip(true)

			for slot14 = math.max(1, #slot10 - #_.filter(slot3, function (slot0)
				return slot0.type == DROP_TYPE_SHIP
			end) + 1), #slot10 do
				slot15 = slot10[slot14]

				if PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1 or slot15.virgin or ShipRarity.Purple <= slot15:getRarity() then
					slot0_1:emit(BattleResultMediator.GET_NEW_SHIP, slot15, slot2_1, slot7 and not slot15.virgin and 3 or nil)
					coroutine.yield()
				end
			end
		end

		setParent(slot0_1._tf, slot0_1.overlay)
		slot0_1:displayBG()
	end)

	slot2_1()
end

slot0_0.displayBG = function(slot0_1)
	local slot2, slot4, slot1_1
	slot1_1 = function()
		slot0_1:displayShips()
		slot0_1:displayPlayerInfo()
		slot0_1:displayerCommanders()
		slot0_1:initMetaBtn()

		slot0_1._stateFlag = slot0_0.STATE_DISPLAY

		if slot0_1.skipFlag then
			slot0_1:skip()
		end
	end

	slot2 = rtf(slot0_1._grade)

	LeanTween.moveX(rtf(slot0_1._conditions), 1300, slot0_0.DURATION_MOVE)
	LeanTween.scale(slot0_1._grade, Vector3(0.6, 0.6, 0), slot0_0.DURATION_MOVE)
	LeanTween.moveLocal(go(slot2), slot0_1._gradeUpperLeftPos, slot0_0.DURATION_MOVE)

	slot4 = slot0_1._bg

	setActive(slot4:Find("jieuan01/Bomb"), false)
	onDelayTick(function ()
		setLocalScale(slot0_1._grade, Vector3(0.6, 0.6, 0))
		setAnchoredPosition(slot0_1._grade, slot0_1._gradeUpperLeftPos)
		slot1_1()
	end, slot0_0.DURATION_MOVE)
end

slot0_0.displayPlayerInfo = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1:calcPlayerProgress()

	SetActive(slot0_1._leftPanel, true)
	SetActive(slot0_1._playerExp, true)

	slot2 = slot0_1._main
	slot2:GetComponent("Animator").enabled = true
	slot2 = LeanTween.moveX(rtf(slot0_1._leftPanel), 0, 0.5)

	table.insert(slot0_1._delayLeanList, slot2:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.value(go(slot0_1._tf), 0, slot1_1, 1)

		table.insert(slot0_1._delayLeanList, slot0:setOnUpdate(System.Action_float(function (slot0)
			setText(slot0_1._playerBonusExp, "+" .. math.floor(slot0))
		end)).id)
	end)).id)
end

slot0_0.calcPlayerExp = function(slot0)
	local slot2, slot4
	slot1 = slot0.contextData.oldPlayer
	slot2 = slot1.level
	slot3 = slot0.player.level
	slot4 = slot0.player.exp - slot1.exp

	while slot2 < slot3 do
		slot4 = slot4 + pg.user_level[slot2].exp
		slot2 = slot2 + 1
	end

	if slot2 == pg.user_level[#pg.user_level].level then
		slot4 = 0
	end

	return slot4
end

slot0_0.calcPlayerRank = function(slot0)
	slot1 = slot0.contextData.oldRank
	slot2 = slot1.score

	return slot0.season.score - slot1.score
end

slot0_0.displayShips = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot16, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot31, slot32, slot33, slot34, slot35
	slot1 = {}
	slot2 = slot0_1.shipVOs

	for slot6, slot7 in ipairs(slot2) do
		slot1[slot7.id] = slot7
	end

	slot3 = slot0_1.contextData.statistics

	for slot7, slot8 in ipairs(slot2) do
		if slot3[slot8.id] then
			slot3[slot8.id].vo = slot8
		end
	end

	slot4, slot5 = nil

	if slot3.mvpShipID == -1 then
		slot5 = 0

		for slot9, slot10 in ipairs(slot0_1.contextData.oldMainShips) do
			slot5 = math.max(slot3[slot10.id].output, slot5)
		end
	elseif slot3.mvpShipID and slot3.mvpShipID ~= 0 then
		slot4 = slot3[slot3.mvpShipID]
		slot5 = slot4.output
	else
		slot5 = 0
	end

	slot6 = slot0_1.contextData.oldMainShips
	slot0_1._atkFuncs = {}
	slot7, slot8 = nil

	SetActive(slot0_1._atkToggle, #slot6 > 6)

	if #slot6 > 6 then
		onToggle(slot0_1, slot0_1._atkToggle, function (slot0)
			SetActive(slot0_1._atkContainer, slot0)
			SetActive(slot0_1._atkContainerNext, not slot0)

			if slot0 then
				slot0_1:skipAtkAnima(slot0_1._atkContainerNext)
			else
				slot0_1:skipAtkAnima(slot0_1._atkContainer)
			end
		end, SFX_PANEL)
	end

	slot9 = {}
	slot10 = {}

	for slot14, slot15 in ipairs(slot6) do
		slot16 = slot1[slot15.id]

		if slot3[slot15.id] then
			local slot36_1
			slot18 = table.contains(ShipType.SubShipType, ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot15.configId).type)
			slot19, slot20 = nil
			slot21 = 0

			if slot14 > 6 then
				slot20 = slot0_1._atkContainerNext
				slot21 = 7
			else
				slot20 = slot0_1._atkContainer
				slot21 = 1
			end

			slot19 = cloneTplTo(slot0_1._atkTpl, slot20)
			slot22 = slot19.localPosition
			slot22.x = slot22.x + (slot14 - slot21) * 74
			slot22.y = slot22.y + (slot14 - slot21) * -124
			slot19.localPosition = slot22
			slot23 = findTF(slot19, "result/stars")
			slot24 = findTF(slot19, "result/stars/star_tpl")
			slot25 = slot15:getStar()
			slot26 = slot15:getMaxStar()

			while slot26 > 0 do
				slot27 = cloneTplTo(slot24, slot23)

				SetActive(slot27:Find("empty"), slot25 < slot26)
				SetActive(slot27:Find("star"), slot26 <= slot25)

				slot26 = slot26 - 1
			end

			slot28 = slot19:Find("result/type")
			slot19:Find("result/mask/icon"):GetComponent(typeof(Image)).sprite = LoadSprite("herohrzicon/" .. slot15:getPainting())

			setImageSprite(slot28, GetSpriteFromAtlas("shiptype", shipType2print(slot15:getShipType())), true)
			slot0_1:setAtkAnima(slot19, slot20, slot3[slot15.id].output / slot5, slot5, slot4 and slot15.id == slot4.id, slot3[slot15.id].output, slot3[slot15.id].kill_count)

			slot31 = nil
			slot32 = false

			if slot4 and slot15.id == slot4.id then
				slot32 = true
				slot0_1.mvpShipVO = slot15
				slot33, slot34, slot35 = nil

				if slot0_1.contextData.score > 1 then
					slot33, slot35, slot34 = ShipWordHelper.GetWordAndCV(slot0_1.mvpShipVO.skinId, ShipWordHelper.WORD_TYPE_MVP, nil, nil, slot0_1.mvpShipVO:getCVIntimacy())
				else
					slot33, slot35, slot34 = ShipWordHelper.GetWordAndCV(slot0_1.mvpShipVO.skinId, ShipWordHelper.WORD_TYPE_LOSE)
				end

				if slot35 then
					slot0_1:stopVoice()

					slot36_1 = pg.CriMgr.GetInstance()

					slot36_1:PlaySoundEffect_V3(slot35, function (slot0)
						slot0_1._currentVoice = slot0
					end)
				end
			end

			if slot15.id == slot3._flagShipID then
				slot0_1.flagShipVO = slot15
			end

			slot33 = nil
			slot34 = slot0_1.shipBuff and slot0_1.shipBuff[slot15:getGroupId()]

			if slot0_1.expBuff or slot34 then
				slot33 = slot0_1.expBuff and slot0_1.expBuff:getConfig("name") or slot34 and i18n("Word_Ship_Exp_Buff")
			end

			slot36_1 = nil

			if not slot18 then
				slot36_1 = BattleResultShipCard.New(cloneTplTo(slot0_1._extpl, slot0_1._expContainer))

				table.insert(slot0_1._shipResultCardList, slot36_1)

				if slot8 then
					slot8:ConfigCallback(function ()
						slot36_1:Play()
					end)
				else
					slot36_1:Play()
				end

				slot8 = slot36_1
			else
				slot36_1 = BattleResultShipCard.New(cloneTplTo(slot0_1._extpl, slot0_1._subExpContainer))

				table.insert(slot0_1._subShipResultCardList, slot36_1)

				if not slot7 then
					slot0_1._subFirstExpCard = slot36_1
				else
					slot7:ConfigCallback(function ()
						slot36_1:Play()
					end)
				end

				slot7 = slot36_1
			end

			slot36_1:SetShipVO(slot15, slot16, slot32, slot33)
		end
	end

	if slot8 then
		slot8:ConfigCallback(function ()
			slot0_1._stateFlag = slot0_0.STATE_DISPLAYED

			if not slot0_1._subFirstExpCard then
				slot0_1:skip()
			end
		end)
	end

	if slot7 then
		slot7:ConfigCallback(function ()
			slot0_1._stateFlag = slot0_0.STATE_SUB_DISPLAYED

			slot0_1:skip()
		end)
	end
end

slot0_0.stopVoice = function(slot0)
	if slot0._currentVoice then
		slot0._currentVoice:PlaybackStop()

		slot0._currentVoice = nil
	end
end

slot0_0.setAtkAnima = function(slot0_1, slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot12, slot13, slot14, slot8_1, slot9_1, slot10_1, slot11_1
	slot8_1 = slot1:Find("result")
	slot9_1 = slot1:Find("result/atk")
	slot10_1 = slot1:Find("result/dmg_progress/progress_bar")
	slot11_1 = slot1:Find("result/killCount")
	slot12 = slot8_1:GetComponent(typeof(DftAniEvent))

	setText(slot9_1, 0)
	setText(slot11_1, 0)

	slot10_1:GetComponent(typeof(Image)).fillAmount = 0

	if slot5_1 then
		slot13 = slot1:Find("result/mvpBG")

		setParent(slot0_1._mvpFX, slot13)

		slot0_1._mvpFX.localPosition = Vector3(-368.5, 0, 0)

		setActive(slot13, true)
		setActive(slot1:Find("result/bg"), false)
	end

	slot12:SetEndEvent(function (slot0)
		local slot1
		if slot5_1 then
			setActive(slot0_1._mvpFX, true)
		end

		slot1 = LeanTween.value(go(slot8_1), 0, slot3_1, slot3_1)

		slot1:setOnUpdate(System.Action_float(function (slot0)
			slot10_1:GetComponent(typeof(Image)).fillAmount = slot0
		end))

		if slot4_1 ~= 0 then
			slot1 = LeanTween.value(go(slot8_1), 0, slot6_1, slot3_1)

			slot1:setOnUpdate(System.Action_float(function (slot0)
				setText(slot9_1, math.floor(slot0))
			end))

			slot1 = LeanTween.value(go(slot8_1), 0, slot7_1, slot3_1)

			slot1:setOnUpdate(System.Action_float(function (slot0)
				setText(slot11_1, math.floor(slot0))
			end))
		end
	end)

	if slot2.childCount > 1 then
		slot13 = slot2:GetChild(slot2.childCount - 2)
		slot13 = slot13:Find("result")
		slot14 = slot13:GetComponent(typeof(DftAniEvent))

		slot14:SetTriggerEvent(function (slot0)
			setActive(slot8_1, true)
		end)
	else
		setActive(slot8_1, true)
	end

	slot13 = function()
		slot10_1:GetComponent(typeof(Image)).fillAmount = slot3_1

		setText(slot9_1, slot6_1)
		setText(slot11_1, slot7_1)

		slot8_1.localPosition = Vector3(280, 46, 0)
		slot8_1:GetComponent(typeof(Animator)).enabled = false

		setActive(slot8_1, true)
		setActive(slot0_1._mvpFX, true)
	end

	if slot0_1._atkFuncs[slot2] == nil then
		slot0_1._atkFuncs[slot2] = {}
	end

	table.insert(slot0_1._atkFuncs[slot2], slot13)
end

slot0_0.skipAtkAnima = function(slot0, slot1)
	if slot0._atkFuncs[slot1] then
		for slot5, slot6 in ipairs(slot0._atkFuncs[slot1]) do
			slot6()
		end

		slot0._atkFuncs[slot1] = nil
	end
end

slot0_0.showPainting = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1, slot2, slot3 = nil

	SetActive(slot0_1._painting, true)

	if slot0_1.contextData.score > 1 then
		local slot5_1
		slot4 = slot0_1.mvpShipVO
		slot4 = slot4 or slot0_1.flagShipVO
		slot0_1.paintingName = slot4:getPainting()
		slot5_1 = slot4:getCVIntimacy()

		setPaintingPrefabAsync(slot0_1._painting, slot0_1.paintingName, "jiesuan", function ()
			if findTF(slot0_1._painting, "fitter").childCount > 0 then
				ShipExpressionHelper.SetExpression(findTF(slot0_1._painting, "fitter"):GetChild(0), slot0_1.paintingName, "win_mvp", slot5_1)
			end
		end)

		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(slot4.skinId, ShipWordHelper.WORD_TYPE_MVP, nil, nil, slot5_1)

		SetActive(slot0_1._failPainting, false)
	else
		slot4 = slot0_1.contextData.oldMainShips
		slot1, slot3, slot2 = ShipWordHelper.GetWordAndCV(slot4[math.random(#slot4)].skinId, ShipWordHelper.WORD_TYPE_LOSE)
	end

	setText(slot0_1._chat:Find("Text"), slot2)

	slot4 = slot0_1._chat:Find("Text"):GetComponent(typeof(Text))

	if CHAT_POP_STR_LEN < #slot4.text then
		slot4.alignment = TextAnchor.MiddleLeft
	else
		slot4.alignment = TextAnchor.MiddleCenter
	end

	SetActive(slot0_1._chat, true)

	slot0_1._chat.transform.localScale = Vector3.New(0, 0, 0)

	LeanTween.cancel(go(slot0_1._painting))

	slot5 = LeanTween.moveX(rtf(slot0_1._painting), 50, 0.25)

	slot5:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(1, 1, 1), 0.3)
		slot0 = slot0:setEase(LeanTweenType.easeOutBack)

		slot0:setOnComplete(System.Action(function ()
			slot0_1._statisticsBtn:GetComponent("Button").enabled = true
			slot0_1._confirmBtn:GetComponent("Button").enabled = true
			slot0_1._atkBG:GetComponent("Button").enabled = true
		end))
	end))
end

slot0_0.hidePainting = function(slot0_1)
	local slot1
	SetActive(slot0_1._chat, false)

	slot0_1._chat.transform.localScale = Vector3.New(0, 0, 0)

	LeanTween.cancel(go(slot0_1._painting))

	slot1 = LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(0, 0, 0), 0.1)

	slot1:setEase(LeanTweenType.easeOutBack)

	slot1 = LeanTween.moveX(rtf(slot0_1._painting), 720, 0.2)

	slot1:setOnComplete(System.Action(function ()
		SetActive(slot0_1._painting, false)
	end))
end

slot0_0.skip = function(slot0)
	local slot1
	for slot4, slot5 in ipairs(slot0._delayLeanList) do
		LeanTween.cancel(slot5)
	end

	if slot0._stateFlag == slot0_0.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_REPORT then
		slot1 = slot0._conditionContainer.childCount

		while slot1 > 0 do
			SetActive(slot0._conditionContainer:GetChild(slot1 - 1), true)

			slot1 = slot1 - 1
		end

		SetActive(slot0._bg:Find("jieuan01/tips"), true)

		slot0._stateFlag = slot0_0.STATE_REPORTED

		slot0:skip()
	elseif slot0._stateFlag == slot0_0.STATE_REPORTED then
		slot0:showRewardInfo()
	elseif slot0._stateFlag == slot0_0.STATE_REWARD then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_DISPLAY then
		for slot4, slot5 in ipairs(slot0._shipResultCardList) do
			slot5:SkipAnimation()
		end

		slot0._stateFlag = slot0_0.STATE_DISPLAYED

		setText(slot0._playerBonusExp, "+" .. slot0:calcPlayerProgress())

		if not slot0._subFirstExpCard then
			slot0:playSubExEnter()
		elseif slot0.skipFlag then
			slot0:skip()
		end
	elseif slot0._stateFlag == slot0_0.STATE_DISPLAYED then
		setText(slot0._playerBonusExp, "+" .. slot0:calcPlayerProgress())
		slot0:playSubExEnter()
	elseif slot0._stateFlag == slot0_0.STATE_SUB_DISPLAY then
		for slot4, slot5 in ipairs(slot0._subShipResultCardList) do
			slot5:SkipAnimation()
		end

		slot0._stateFlag = slot0_0.STATE_SUB_DISPLAYED

		if slot0.skipFlag then
			slot0:skip()
		end
	elseif slot0._stateFlag == slot0_0.STATE_SUB_DISPLAYED then
		slot0:showRightBottomPanel()
	end
end

slot0_0.playSubExEnter = function(slot0)
	slot0._stateFlag = slot0_0.STATE_SUB_DISPLAY

	if slot0._subFirstExpCard then
		triggerToggle(slot0._subToggle, false)
		slot0._subFirstExpCard:Play()
	else
		slot0:showRightBottomPanel()
	end

	if slot0.skipFlag then
		slot0:skip()
	end
end

slot0_0.showRightBottomPanel = function(slot0_1)
	SetActive(slot0_1._skipBtn, false)
	SetActive(slot0_1._rightBottomPanel, true)
	SetActive(slot0_1._subToggle, slot0_1._subFirstExpCard ~= nil)
	onButton(slot0_1, slot0_1._statisticsBtn, function ()
		if slot0_1._atkBG.gameObject.activeSelf then
			slot0_1:closeStatistics()
		else
			slot0_1:showStatistics()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._confirmBtn, function ()
		if slot0_1.failTag == true then
			slot0_1:emit(BattleResultMediator.PRE_BATTLE_FAIL_EXIT)
			slot0_1:emit(BattleResultMediator.OPEN_FAIL_TIP_LAYER)
		else
			slot0_1:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._atkBG, function ()
		slot0_1:closeStatistics()
	end, SFX_CANCEL)

	slot0_1._stateFlag = nil
	slot0_1._subFirstExpCard = nil

	if slot0_1.skipFlag then
		triggerButton(slot0_1._confirmBtn)
	end
end

slot0_0.showStatistics = function(slot0_1)
	local slot1
	setActive(slot0_1._leftPanel, false)
	slot0_1:enabledStatisticsGizmos(false)
	SetActive(slot0_1._atkBG, true)

	slot1 = slot0_1._atkBG
	slot1:GetComponent("Button").enabled = false
	slot1 = slot0_1._confirmBtn
	slot1:GetComponent("Button").enabled = false
	slot1 = slot0_1._statisticsBtn
	slot1:GetComponent("Button").enabled = false

	slot0_1:showPainting()

	slot1 = LeanTween.moveX(rtf(slot0_1._atkPanel), 0, 0.25)

	slot1:setOnComplete(System.Action(function ()
		SetActive(slot0_1._atkContainer, true)
	end))
end

slot0_0.closeStatistics = function(slot0_1)
	local slot1
	setActive(slot0_1._leftPanel, true)
	slot0_1:skipAtkAnima(slot0_1._atkContainerNext)
	slot0_1:skipAtkAnima(slot0_1._atkContainer)
	slot0_1:enabledStatisticsGizmos(true)
	slot0_1:hidePainting()

	slot1 = slot0_1._atkBG
	slot1:GetComponent("Button").enabled = false

	LeanTween.cancel(slot0_1._atkPanel.gameObject)

	slot1 = LeanTween.moveX(rtf(slot0_1._atkPanel), -700, 0.2)

	slot1:setOnComplete(System.Action(function ()
		SetActive(slot0_1._atkBG, false)
	end))
end

slot0_0.enabledStatisticsGizmos = function(slot0, slot1)
	setActive(slot0._main:Find("gizmos/xuxian_down"), slot1)
	setActive(slot0._main:Find("gizmos/xuxian_middle"), slot1)
end

slot0_0.PlayAnimation = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6_1)
	local slot7
	slot7 = LeanTween.value(slot1.gameObject, slot2, slot3, slot4)
	slot7 = slot7:setDelay(slot5)

	slot7:setOnUpdate(System.Action_float(function (slot0)
		slot6_1(slot0)
	end))
end

slot0_0.SetSkipFlag = function(slot0, slot1)
	slot0.skipFlag = slot1
end

slot0_0.initMetaBtn = function(slot0_1)
	local slot1_1
	slot0_1.metaBtn = slot0_1._main:Find("MetaBtn")
	slot1_1 = getProxy(MetaCharacterProxy):getLastMetaSkillExpInfoList()

	setActive(slot0_1.metaBtn, slot1_1 and #slot1_1 > 0 or false)
	onButton(slot0_1, slot0_1.metaBtn, function ()
		setActive(slot0_1.metaBtn, false)

		if not slot0_1.metaExpView then
			slot0_1.metaExpView = BattleResultMetaExpView.New(slot0_1._blurConatiner, slot0_1.event, slot0_1.contextData)

			slot0_1.metaExpView:setData(slot1_1, function ()
				if slot0_1.metaBtn then
					setActive(slot0_1.metaBtn, true)
				end

				slot0_1.metaExpView = nil
			end)
			slot0_1.metaExpView:Reset()
			slot0_1.metaExpView:Load()
			slot0_1.metaExpView:ActionInvoke("Show")
			slot0_1.metaExpView:ActionInvoke("openPanel")
		end
	end, SFX_PANEL)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.metaExpView then
		slot0.metaExpView:closePanel()

		slot0.metaExpView = nil

		return
	end

	if slot0._stateFlag == slot0_0.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_REPORT then
		triggerButton(slot0._bg)
	elseif slot0._stateFlag == slot0_0.STATE_REPORTED then
		triggerButton(slot0._skipBtn)
	elseif slot0._stateFlag == slot0_0.STATE_DISPLAY then
		triggerButton(slot0._skipBtn)
	else
		triggerButton(slot0._confirmBtn)
	end
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0._shipResultCardList) do
		slot5:Dispose()
	end

	for slot4, slot5 in ipairs(slot0._subShipResultCardList) do
		slot5:Dispose()
	end

	slot0._atkFuncs = nil

	LeanTween.cancel(go(slot0._tf))

	if slot0.paintingName then
		retPaintingPrefab(slot0._painting, slot0.paintingName)
	end

	if slot0._rightTimer then
		slot0._rightTimer:Stop()
	end

	slot0:UnOverlayPanel(slot0._tf)
	slot0:stopVoice()
	getProxy(MetaCharacterProxy):clearLastMetaSkillExpInfoList()

	if slot0.metaExpView then
		slot0.metaExpView:Destroy()

		slot0.metaExpView = nil
	end

	pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)
end

return slot0_0
