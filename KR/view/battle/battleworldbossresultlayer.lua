local slot0_0
slot0_0 = class("BattleWorldBossResultLayer", import("..base.BaseUI"))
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
	slot3 = slot0.contextData.extraBuffList
end

slot0_0.setExpBuff = function(slot0, slot1)
	slot0.expBuff = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot0_1._grade = slot0_1._tf:Find("grade")
	slot0_1._gradeLabel = slot0_1._grade:Find("label")
	slot0_1._gradeLabelImg = slot0_1._gradeLabel:GetComponent(typeof(Image))
	slot0_1.title = slot0_1._tf:Find("main/title")
	slot0_1.subTitleTxt = slot0_1._tf:Find("main/title/Text"):GetComponent(typeof(Text))
	slot0_1._levelText = slot0_1._grade:Find("chapterName/Text22")
	slot0_1.clearFX = slot0_1._tf:Find("clear")

	setParent(slot0_1.title, slot0_1._tf)

	slot0_1._main = slot0_1._tf:Find("main")
	slot0_1._blurConatiner = slot0_1._tf:Find("blur_container")
	slot0_1._bg = slot0_1._tf:Find("main/jiesuanbeijing")
	slot0_1._painting = slot0_1._blurConatiner:Find("painting")
	slot0_1._failPainting = slot0_1._painting:Find("fail")
	slot0_1._chat = slot0_1._painting:Find("chat")
	slot0_1._leftPanel = slot0_1._main:Find("leftPanel")
	slot0_1._expResult = slot0_1._leftPanel:Find("expResult")
	slot0_1._expContainer = slot0_1._expResult:Find("expContainer")
	slot0_1._extpl = slot0_1:getTpl("ShipCardTpl", slot0_1._expContainer)
	slot0_1._playerExp = slot0_1._leftPanel:Find("playerExp")
	slot0_1._playerName = slot0_1._playerExp:Find("name_text")
	slot0_1._playerLv = slot0_1._playerExp:Find("lv_text")
	slot0_1._playerExpLabel = slot0_1._playerExp:Find("exp_label")
	slot0_1._playerExpProgress = slot0_1._playerExp:Find("exp_progress")
	slot0_1._playerBonusExp = slot0_1._playerExp:Find("exp_text")
	slot0_1._playerExpExtra = slot0_1._playerExp:Find("operation_bonus")
	slot0_1._atkBG = slot0_1._blurConatiner:Find("atkPanel")
	slot0_1._atkPanel = slot0_1._atkBG:Find("atkResult")
	slot0_1._atkResult = slot0_1._atkBG:Find("atkResult/result")
	slot0_1._atkContainer = slot0_1._atkResult:Find("Grid")
	slot0_1._atkContainerNext = slot0_1._atkResult:Find("Grid_next")
	slot0_1._atkToggle = slot0_1._atkPanel:Find("switchAtk")
	slot0_1._atkTpl = slot0_1:getTpl("resulttpl", slot0_1._atkResult)
	slot0_1._mvpFX = slot0_1._atkPanel:Find("mvpFX")
	slot0_1._rightBottomPanel = slot0_1._blurConatiner:Find("rightBottomPanel")
	slot0_1._confirmBtn = slot0_1._rightBottomPanel:Find("confirmBtn")

	setText(slot0_1._confirmBtn:Find("Text"), i18n("text_confirm"))

	slot0_1._statisticsBtn = slot0_1._rightBottomPanel:Find("statisticsBtn")
	slot0_1._subExpResult = slot0_1._leftPanel:Find("subExpResult")
	slot0_1._subExpContainer = slot0_1._subExpResult:Find("expContainer")
	slot0_1._subToggle = slot0_1._leftPanel:Find("switchFleet")
	slot0_1._skipBtn = slot0_1._tf:Find("skipLayer")
	slot0_1.UIMain = pg.UIMgr.GetInstance().UIMain
	slot0_1.overlay = pg.UIMgr.GetInstance().OverlayMain
	slot0_1._conditions = slot0_1._tf:Find("main/conditions")
	slot0_1._conditionContainer = slot0_1._conditions:Find("bg16/list")
	slot0_1._conditionTpl = slot0_1._conditions:Find("bg16/conditionTpl")
	slot0_1._conditionSubTpl = slot0_1._conditions:Find("bg16/conditionSubTpl")
	slot0_1._cmdExp = slot0_1._leftPanel:Find("commanderExp")
	slot0_1._cmdContainer = slot0_1._cmdExp:Find("commander_container")
	slot0_1._cmdTpl = slot0_1._cmdExp:Find("commander_tpl")
	slot1 = {
		"d",
		"c",
		"b",
		"a",
		"s"
	}
	slot2 = slot0_1._tf:Find("grade/Xyz/bg13")
	slot3 = slot0_1._tf:Find("grade/Xyz/bg14")
	slot4, slot5, slot6 = nil
	slot7 = slot0_1.contextData.score
	slot8 = nil
	slot9 = slot7 > 0

	setActive(slot0_1._bg:Find("jieuan01/BG/bg_victory"), slot9)
	setActive(slot0_1._bg:Find("jieuan01/BG/bg_fail"), not slot9)

	if slot9 then
		slot6 = slot1[slot7 + 1]
		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. slot6
	else
		if slot0_1.contextData.statistics._scoreMark == ys.Battle.BattleConst.DEAD_FLAG then
			slot6 = slot1[2]
			slot8 = "flag_destroy"
		else
			slot6 = slot1[1]
		end

		slot4 = "battlescore/battle_score_" .. slot6 .. "/letter_" .. slot6
		slot5 = "battlescore/battle_score_" .. slot6 .. "/label_" .. (slot8 or slot6)
	end

	SetActive(slot0_1._levelText, false)
	LoadImageSpriteAsync("battlescore/grade_label_clear", slot0_1._gradeLabel, true)
	setActive(slot0_1._gradeLabel, true)

	slot11 = slot0_1._grade

	setActive(slot11:Find("Xyz"), false)

	slot11 = slot0_1._grade

	setActive(slot11:Find("chapterName"), false)

	slot0_1._gradeLabel.localScale = Vector3(1.2, 1.2, 1)
	slot0_1._delayLeanList = {}
	slot0_1._ratioFitter = GetComponent(slot0_1._tf, typeof(AspectRatioFitter))
	slot0_1._ratioFitter.enabled = true
	slot0_1._ratioFitter.aspectRatio = pg.CameraFixMgr.GetInstance().targetRatio
	slot10 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot10:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1._ratioFitter.aspectRatio = slot1
	end)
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

slot0_0.didEnter = function(slot0)
	slot0:setStageName()

	slot0._gradeUpperLeftPos = rtf(slot0._grade).localPosition
	slot0._gradeLabelImg.color = Color.New(1, 1, 1, 1)

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0._tf:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0.5)

	SetActive(slot0._atkBG, false)

	slot0._stateFlag = slot0_0.STATE_REPORTED

	setText(slot0.title, "")
	slot0:skip()
end

slot0_0.setTitle = function(slot0, slot1)
	slot0.name = slot1
end

slot0_0.setStageName = function(slot0)
	if slot0.contextData.system and slot0.contextData.system == SYSTEM_DUEL then
		setText(slot0._levelText, slot0.rivalVO.name)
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

slot0_0.showRewardInfo = function(slot0_1, slot1_1)
	local slot3_1, slot2_1
	slot0_1._stateFlag = slot0_0.STATE_REWARD
	slot3_1 = slot0_1._bg

	SetActive(slot3_1:Find("jieuan01/tips"), false)
	setParent(slot0_1._tf, slot0_1.UIMain)

	slot2_1 = nil

	slot3_1 = function()
		local slot0, slot1
		if slot2_1 and coroutine.status(slot2_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot2_1)

			assert(slot0, slot1)
		end
	end

	slot2_1 = coroutine.create(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot11
		slot0 = slot0_1.contextData.drops
		slot1 = {}

		for slot5, slot6 in ipairs(slot0_1.contextData.drops) do
			table.insert(slot1, slot6)
		end

		for slot5, slot6 in ipairs(slot0_1.contextData.extraDrops) do
			slot6.riraty = true

			table.insert(slot1, slot6)
		end

		slot2 = false
		slot3 = slot0_1.contextData.extraBuffList

		if table.getCount(slot0) > 0 then
			slot4 = slot0_1

			slot4:emit(BaseUI.ON_AWARD, {
				items = slot0,
				removeFunc = slot3_1
			})
			coroutine.yield()

			slot5 = getProxy(BayProxy)
			slot6 = slot5:getNewShip(true)

			for slot10 = math.max(1, #slot6 - #_.filter(slot1, function (slot0)
				return slot0.type == DROP_TYPE_SHIP
			end) + 1), #slot6 do
				slot11 = slot6[slot10]

				if PlayerPrefs.GetInt(DISPLAY_SHIP_GET_EFFECT) == 1 or slot11.virgin or (pg.gameset.skip_duplicate_characters_rarity.key_value or ShipRarity.Gold) <= slot11:getRarity() then
					slot0_1:emit(BattleResultMediator.GET_NEW_SHIP, slot11, slot3_1)
					coroutine.yield()
				end
			end
		end

		setParent(slot0_1._tf, slot0_1.overlay)
		slot1_1()
		setActive(slot0_1._tf:Find("main/jiesuanbeijing"), false)
		setActive(slot0_1._conditions, false)
	end)

	slot3_1()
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
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot19, slot20, slot21, slot22, slot23, slot25, slot29, slot32, slot33, slot34, slot35, slot36, slot46, slot48, slot49
	setActive(slot0_1.title, true)

	slot0_1._expTFs = {}
	slot0_1._initExp = {}
	slot0_1._skipExp = {}
	slot0_1._subSkipExp = {}
	slot0_1._subCardAnimaFuncList = {}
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

	if slot3.mvpShipID and slot3.mvpShipID ~= 0 then
		slot4 = slot3[slot3.mvpShipID]
		slot5 = slot4.output
	else
		slot5 = 0
	end

	slot6 = slot0_1.contextData.oldMainShips
	slot0_1._atkFuncs = {}
	slot0_1._commonAtkTplList = {}
	slot0_1._subAtkTplList = {}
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
	slot11 = 0

	for slot15, slot16_1 in ipairs(slot6) do
		local slot17_1
		slot17_1 = slot1[slot16_1.id]

		if slot3[slot16_1.id] then
			local slot28_1, slot30_1, slot31_1, slot37_1, slot38_1, slot39_1, slot40_1, slot41_1, slot42_1, slot43_1, slot45_1, slot47_1
			slot19 = table.contains(ShipType.SubShipType, ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot16_1.configId).type)
			slot20, slot21 = nil
			slot22 = 0

			if slot15 > 6 then
				slot21 = slot0_1._atkContainerNext
				slot22 = 7
			else
				slot21 = slot0_1._atkContainer
				slot22 = 1
			end

			slot20 = cloneTplTo(slot0_1._atkTpl, slot21)
			slot23 = slot20.localPosition
			slot23.x = slot23.x + (slot15 - slot22) * 74
			slot23.y = slot23.y + (slot15 - slot22) * -124
			slot20.localPosition = slot23
			slot25 = slot20:Find("result/type")
			slot20:Find("result/mask/icon"):GetComponent(typeof(Image)).sprite = LoadSprite("herohrzicon/" .. slot16_1:getPainting())

			setImageSprite(slot25, GetSpriteFromAtlas("shiptype", shipType2print(slot16_1:getShipType())), true)
			slot0_1:setAtkAnima(slot20, slot21, slot3[slot16_1.id].output / slot5, slot5, slot4 and slot16_1.id == slot4.id, slot3[slot16_1.id].output, slot3[slot16_1.id].kill_count)

			slot11 = slot11 + slot3[slot16_1.id].output
			slot28_1, slot29 = nil

			if not slot19 then
				slot28_1 = cloneTplTo(slot0_1._extpl, slot0_1._expContainer)
				slot29 = slot0_1._skipExp

				table.insert(slot9, slot28_1)
			else
				slot28_1 = cloneTplTo(slot0_1._extpl, slot0_1._subExpContainer)
				slot29 = slot0_1._subSkipExp

				table.insert(slot10, slot28_1)
			end

			flushShipCard(slot28_1, slot16_1)

			slot30_1 = findTF(slot28_1, "content")
			slot31_1 = findTF(slot30_1, "exp")
			slot0_1._expTFs[#slot0_1._expTFs + 1] = slot28_1
			slot32 = findTF(slot20, "result/stars")
			slot33 = findTF(slot20, "result/stars/star_tpl")
			slot34 = slot16_1:getStar()
			slot35 = slot16_1:getMaxStar()
			slot36 = slot35 - slot34
			slot37_1 = findTF(slot30_1, "heartsfly")
			slot38_1 = findTF(slot30_1, "heartsbroken")

			while slot35 > 0 do
				slot39_1 = cloneTplTo(slot33, slot32)

				SetActive(slot39_1:Find("empty"), slot34 < slot35)
				SetActive(slot39_1:Find("star"), slot35 <= slot34)

				slot35 = slot35 - 1
			end

			setScrollText(findTF(slot30_1, "info/name_mask/name"), slot16_1:GetColorName())

			if slot4 and slot16_1.id == slot4.id then
				slot0_1.mvpShipVO = slot16_1

				SetActive(findTF(slot30_1, "mvp"), true)

				slot39_1, slot40_1, slot41_1 = nil
				slot39_1, slot41_1, slot40_1 = ShipWordHelper.GetWordAndCV(slot0_1.mvpShipVO.skinId, ShipWordHelper.WORD_TYPE_MVP)

				if slot41_1 then
					slot0_1._currentVoice = slot41_1

					pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_1._currentVoice)
				end
			end

			if slot16_1.id == slot3._flagShipID then
				slot0_1.flagShipVO = slot16_1
			end

			slot39_1 = slot16_1:getConfig("rarity")
			slot40_1 = findTF(slot30_1, "dockyard/lv/Text")
			slot41_1 = findTF(slot30_1, "dockyard/lv_bg/levelUpLabel")
			slot42_1 = findTF(slot30_1, "dockyard/lv_bg/levelup")
			slot43_1 = findTF(slot31_1, "exp_text")
			slot45_1 = findTF(slot31_1, "exp_progress"):GetComponent(typeof(Image))
			slot46 = findTF(slot31_1, "exp_buff_mask/exp_buff")

			setActive(slot46, slot0_1.expBuff)

			if slot0_1.expBuff then
				setText(slot46, slot0_1.expBuff:getConfig("name"))
			end

			slot47_1 = function()
				local slot0, slot2, slot3, slot6, slot7, slot1_2
				SetActive(slot31_1, true)
				SetActive(slot37_1, slot16_1:getIntimacy() < slot17_1:getIntimacy())
				SetActive(slot38_1, slot17_1:getIntimacy() < slot16_1:getIntimacy())

				slot0 = getExpByRarityFromLv1(slot39_1, slot16_1.level)
				slot1_2 = getExpByRarityFromLv1(slot39_1, slot17_1.level)
				slot45_1.fillAmount = slot16_1:getExp() / slot0

				if slot16_1.level < slot17_1.level then
					local slot5_2, slot3_2, slot4_2
					slot2 = 0

					for slot6 = slot16_1.level, slot17_1.level - 1 do
						slot2 = slot2 + getExpByRarityFromLv1(slot39_1, slot6)
					end

					slot5_2 = slot28_1

					slot0_1:PlayAnimation(slot5_2, 0, slot2 + slot17_1:getExp() - slot16_1:getExp(), 1, 0, function (slot0)
						setText(slot43_1, "+" .. math.ceil(slot0))
					end)

					slot3_2 = function(slot0)
						local slot1_3
						SetActive(slot41_1, true)
						SetActive(slot42_1, true)

						slot1_3 = slot41_1.localPosition

						LeanTween.moveY(rtf(slot41_1), slot1_3.y + 30, 0.5):setOnComplete(System.Action(function ()
							SetActive(slot41_1, false)

							slot41_1.localPosition = slot1_3

							pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_BOAT_LEVEL_UP)
						end))

						if slot0 <= slot17_1.level then
							setText(slot40_1, slot0)
						end
					end

					slot4_2 = slot16_1.level

					slot5_2 = function(slot0, slot1, slot2, slot3_3)
						LeanTween.value(go(slot28_1), slot0, slot1, slot2):setOnUpdate(System.Action_float(function (slot0)
							slot45_1.fillAmount = slot0
						end)):setOnComplete(System.Action(function ()
							slot4_2 = slot4_2 + 1

							if slot3_3 then
								slot3_2(slot4_2)
							end

							if slot17_1.level == slot4_2 then
								if slot4_2 == slot17_1:getMaxLevel() then
									slot45_1.fillAmount = 1
								else
									slot5_2(0, slot17_1:getExp() / slot1_2, 1, false)
								end
							elseif slot4_2 < slot17_1.level then
								slot5_2(0, 1, 0.7, true)
							end
						end))
					end

					slot5_2(slot16_1:getExp() / slot0, 1, 0.7, true)

					return
				end

				setText(slot43_1, "+" .. math.ceil(slot17_1:getExp() - slot16_1:getExp()))

				if slot16_1.level == slot16_1:getMaxLevel() then
					slot45_1.fillAmount = 1

					return
				end

				slot3 = slot0_1
				slot6 = slot16_1
				slot7 = slot17_1

				slot3:PlayAnimation(slot28_1, slot6:getExp() / slot0, slot7:getExp() / slot0, 1, 0, function (slot0)
					slot45_1.fillAmount = slot0
				end)
			end

			slot48 = slot28_1:GetComponent(typeof(DftAniEvent))

			slot48:SetTriggerEvent(function (slot0)
				slot47_1()
			end)
			setActive(slot28_1, false)

			if slot19 then
				if not slot8 then
					slot0_1._subFirstExpTF = slot28_1
				else
					slot49 = slot8:GetComponent(typeof(DftAniEvent))

					slot49:SetEndEvent(function (slot0)
						setActive(slot28_1, true)
					end)
				end

				slot8 = slot28_1
			else
				if slot7 then
					slot49 = slot7:GetComponent(typeof(DftAniEvent))

					slot49:SetEndEvent(function (slot0)
						setActive(slot28_1, true)
					end)
				else
					setActive(slot28_1, true)
				end

				slot7 = slot28_1
			end

			slot29[#slot29 + 1] = function ()
				local slot0
				slot28_1:GetComponent(typeof(Animator)).enabled = false

				SetActive(slot28_1, true)
				SetActive(slot30_1, true)
				SetActive(slot31_1, true)

				slot28_1:GetComponent(typeof(CanvasGroup)).alpha = 1

				LeanTween.cancel(go(slot41_1))
				LeanTween.cancel(go(slot28_1))
				SetActive(slot37_1, slot16_1:getIntimacy() < slot17_1:getIntimacy())
				SetActive(slot38_1, slot17_1:getIntimacy() < slot16_1:getIntimacy())

				slot30_1.localPosition = Vector3(0, 0, 0)

				setText(slot40_1, slot17_1.level)

				if slot16_1.level == slot16_1:getMaxLevel() then
					setText(slot43_1, "+" .. math.ceil(slot17_1:getExp() - slot16_1:getExp()))

					slot45_1.fillAmount = 1
				else
					if slot16_1.level < slot17_1.level then
						slot0 = 0

						for slot4 = slot16_1.level, slot17_1.level - 1 do
							slot0 = slot0 + getExpByRarityFromLv1(slot39_1, slot4)
						end

						setText(slot43_1, "+" .. slot0 + slot17_1:getExp() - slot16_1:getExp())
					else
						setText(slot43_1, "+" .. math.ceil(slot17_1:getExp() - slot16_1:getExp()))
					end

					slot45_1.fillAmount = slot17_1:getExp() / getExpByRarityFromLv1(slot39_1, slot17_1.level)
				end

				SetActive(slot41_1, false)
			end
		end
	end

	slot12 = slot9[#slot9]

	if slot12 then
		slot13 = slot12:GetComponent(typeof(DftAniEvent))

		slot13:SetEndEvent(function (slot0)
			slot0_1._stateFlag = slot0_0.STATE_DISPLAYED

			if not slot0_1._subFirstExpTF then
				slot0_1:skip()
			end
		end)
	end

	if #slot10 > 0 then
		slot13 = slot10[#slot10]
		slot14 = slot13:GetComponent(typeof(DftAniEvent))

		slot14:SetEndEvent(function (slot0)
			slot0_1._stateFlag = slot0_0.STATE_SUB_DISPLAYED

			slot0_1:skip()
		end)
	end

	slot0_1.subTitleTxt.text = slot0_1.contextData.statistics.specificDamage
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
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot1, slot2, slot3 = nil

	SetActive(slot0_1._painting, true)

	slot4 = slot0_1.mvpShipVO
	slot4 = slot4 or slot0_1.flagShipVO
	slot0_1.paintingName = slot4:getPainting()

	setPaintingPrefabAsync(slot0_1._painting, slot0_1.paintingName, "jiesuan", function ()
		if findTF(slot0_1._painting, "fitter").childCount > 0 then
			ShipExpressionHelper.SetExpression(findTF(slot0_1._painting, "fitter"):GetChild(0), slot0_1.paintingName, "win_mvp")
		end
	end)

	slot1, slot3, slot7 = ShipWordHelper.GetWordAndCV(slot4.skinId, ShipWordHelper.WORD_TYPE_MVP)

	SetActive(slot0_1._failPainting, false)
	setText(slot0_1._chat:Find("Text"), slot7)

	slot5 = slot0_1._chat:Find("Text"):GetComponent(typeof(Text))

	if CHAT_POP_STR_LEN < #slot5.text then
		slot5.alignment = TextAnchor.MiddleLeft
	else
		slot5.alignment = TextAnchor.MiddleCenter
	end

	SetActive(slot0_1._chat, true)

	slot0_1._chat.transform.localScale = Vector3.New(0, 0, 0)

	LeanTween.cancel(go(slot0_1._painting))

	slot6 = LeanTween.moveX(rtf(slot0_1._painting), 50, 0)

	slot6:setOnComplete(System.Action(function ()
		local slot0
		slot0 = LeanTween.scale(rtf(slot0_1._chat.gameObject), Vector3.New(1, 1, 1), 0)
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

slot0_0.skip = function(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:showRewardInfo(slot0)
		end,
		function (slot0)
			slot0_1:displayShips()
			slot0_1:showRightBottomPanel()
		end
	})
end

slot0_0.playSubExEnter = function(slot0)
	slot0._stateFlag = slot0_0.STATE_SUB_DISPLAY

	if slot0._subFirstExpTF then
		triggerToggle(slot0._subToggle, false)
		setActive(slot0._subFirstExpTF, true)
	else
		slot0:showRightBottomPanel()
	end
end

slot0_0.showRightBottomPanel = function(slot0_1)
	SetActive(slot0_1._skipBtn, false)
	SetActive(slot0_1._rightBottomPanel, true)
	SetActive(slot0_1._subToggle, slot0_1._subFirstExpTF ~= nil)
	setActive(slot0_1._statisticsBtn, false)
	onButton(slot0_1, slot0_1._confirmBtn, function ()
		slot0_1:emit(BattleResultMediator.ON_BACK_TO_LEVEL_SCENE)
	end, SFX_CONFIRM)

	slot0_1._stateFlag = nil
	slot0_1._subFirstExpTF = nil

	slot0_1:showStatistics()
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

slot0_0.onBackPressed = function(slot0)
	if slot0._stateFlag == slot0_0.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_REPORT then
		triggerButton(slot0._bg)
	elseif slot0._stateFlag == slot0_0.STATE_DISPLAY then
		triggerButton(slot0._skipBtn)
	else
		triggerButton(slot0._confirmBtn)
	end
end

slot0_0.willExit = function(slot0)
	setActive(slot0.title, false)

	slot0._atkFuncs = nil

	LeanTween.cancel(go(slot0._tf))

	if slot0._atkBG.gameObject.activeSelf then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._blurConatiner, slot0._tf)
	end

	if slot0.paintingName then
		retPaintingPrefab(slot0._painting, slot0.paintingName)
	end

	if slot0._rightTimer then
		slot0._rightTimer:Stop()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0._currentVoice)
	end

	slot0._currentVoice = nil

	pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)
end

return slot0_0
