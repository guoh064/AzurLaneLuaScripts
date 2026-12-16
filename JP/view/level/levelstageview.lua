local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("LevelStageView", import("..base.BaseSubView"))

slot0_0.Ctor = function(slot0_1, ...)
	slot0_0.super.Ctor(slot0_1, ...)

	slot0_1.isFrozen = nil

	slot0_1:bind(LevelUIConst.ON_FROZEN, function ()
		slot0_1.isFrozen = true

		if slot0_1.cgComp then
			slot0_1.cgComp.blocksRaycasts = false
		end
	end)
	slot0_1:bind(LevelUIConst.ON_UNFROZEN, function ()
		slot0_1.isFrozen = nil

		if slot0_1.cgComp then
			slot0_1.cgComp.blocksRaycasts = true
		end
	end)

	slot0_1.toastQueue = {}

	slot0_1:bind(LevelUIConst.ADD_TOAST_QUEUE, function (slot0, slot1)
		table.insert(slot0_1.toastQueue, slot1)

		if #slot0_1.toastQueue > 1 then
			return
		end

		slot0_1:Toast()
	end)
end

slot0_0.getUIName = function(slot0)
	return "LevelStageView"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/levelstageview_atlas",
		"enemycount",
		"passstate",
		"strategyicon/submarine_approach",
		"strategyicon/range_invisible",
		"strategyicon/range_visible",
		"strategyicon/sub_dont_auto_attack",
		"strategyicon/sub_auto_attack",
		"weaponframes",
		"shiptype",
		"ui/iconcolorful"
	}

	table.insertto(slot1, ResList.LevelStageViewResConst.GetResource(slot0.contextData))

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.downloadStageRes = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.contextData.chapterVO

	if slot0_1._state == slot0_0.STATES.DESTROY or not ResList.ChapterResConst.IsActive(slot2_1) then
		return
	end

	SplitPackConst.DownloadByLuaArr(ResList.LevelStageViewResConst.GetResource(slot0_1.contextData), function ()
		local slot0
		slot0 = slot0_1.contextData.chapterVO

		if slot0_1._state == slot0_0.STATES.DESTROY or not ResList.ChapterResConst.IsActive(slot0) or slot0.id ~= slot2_1.id then
			return
		end

		if slot0 ~= slot2_1 then
			slot0_1:downloadStageRes(slot1_1)

			return
		end

		slot1_1()
	end)
end

slot0_0.OnInit = function(slot0)
	slot0:InitUI()
	slot0:AddListener()

	slot0.loader = AutoLoader.New()
	slot0.cgComp = GetOrAddComponent(slot0._go, typeof(CanvasGroup))
	slot0.cgComp.blocksRaycasts = not slot0.isFrozen

	slot0:Show()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.stageTimer then
		slot0.stageTimer:Stop()

		slot0.stageTimer = nil
	end

	slot0:ClearSubViews()
	slot0:DestroyAutoFightPanel()
	slot0:DestroyWinConditionPanel()
	slot0:DestroyToast()
	slot0.loader:Clear()
	slot0:Hide()
end

slot1_0 = -300

slot0_0.InitUI = function(slot0)
	slot0.topStage = slot0._tf:Find("top_stage")

	setActive(slot0.topStage, true)

	slot0.bottomStage = slot0._tf:Find("bottom_stage")
	slot0.normalRole = findTF(slot0.bottomStage, "Normal")
	slot0.funcBtn = slot0.normalRole:Find("func_button")
	slot0.retreatBtn = slot0.normalRole:Find("retreat_button")
	slot0.switchBtn = slot0.normalRole:Find("switch_button")
	slot0.helpBtn = slot0.normalRole:Find("help_button")
	slot0.shengfuBtn = slot0.normalRole:Find("shengfu/shengfu_button")
	slot0.actionRole = findTF(slot0.bottomStage, "Action")
	slot0.missileStrikeRole = findTF(slot0.actionRole, "MissileStrike")
	slot0.airExpelRole = findTF(slot0.actionRole, "AirExpel")

	setActive(slot0.bottomStage, true)
	setAnchoredPosition(slot0.normalRole, {
		x = 0,
		y = 0
	})
	setActive(slot0.normalRole, true)
	setAnchoredPosition(slot0.actionRole, {
		x = 0,
		y = slot1_0
	})
	setActive(slot0.actionRole, false)
	eachChild(slot0.actionRole, function (slot0)
		setActive(slot0, false)
	end)

	slot0.leftStage = slot0._tf:Find("left_stage")

	setActive(slot0.leftStage, true)

	slot0.rightStage = slot0._tf:Find("right_stage")
	slot0.bombPanel = slot0.rightStage:Find("bomb_panel")
	slot0.panelBarrier = slot0.rightStage:Find("panel_barrier")
	slot0.strategyPanelAnimator = slot0.rightStage:Find("event"):GetComponent(typeof(Animator))
	slot0.autoBattleBtn = slot0.rightStage:Find("event/collapse/lock_fleet")
	slot0.showDetailBtn = slot0.rightStage:Find("event/detail/show_detail")

	setActive(slot0.panelBarrier, false)
	setActive(slot0.rightStage, true)

	slot0.airSupremacy = slot0.topStage:Find("msg_panel/air_supremacy")

	setAnchoredPosition(slot0.topStage, {
		y = slot0.topStage.rect.height
	})
	setAnchoredPosition(slot0.leftStage, {
		x = -slot0.leftStage.rect.width - 200
	})
	setAnchoredPosition(slot0.rightStage, {
		x = slot0.rightStage.rect.width + 300
	})
	setAnchoredPosition(slot0.bottomStage, {
		y = -slot0.bottomStage.rect.height
	})

	slot0.attachSubViews = {}
end

slot0_0.AddListener = function(slot0_1)
	local slot3
	slot0_1:bind(LevelUIConst.TRIGGER_ACTION, function ()
		slot0_1:tryAutoTrigger()
	end)
	slot0_1:bind(LevelUIConst.STRATEGY_PANEL_AUTOFIGHT_ACTIVE, function (slot0, slot1)
		slot0_1.strategyPanelAnimator:SetBool("IsActive", slot1)

		slot0_1.bottomStageInactive = slot1

		slot0_1:ShiftBottomStage(not slot1)
	end)
	slot0_1:bind(LevelUIConst.ON_CLICK_GRID_QUAD, function (slot0, slot1)
		slot0_1:ClickGridCellNormal(slot1)
	end)

	slot3 = slot0_1.topStage

	onButton(slot0_1, slot3:Find("option"), function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_CANCEL)

	slot3 = slot0_1.topStage

	onButton(slot0_1, slot3:Find("back_button"), function ()
		slot0_1:emit(LevelUIConst.SWITCH_TO_MAP)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.retreatBtn, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.contextData.chapterVO
		slot1 = slot0_1.contextData.map
		slot2 = "levelScene_whether_to_retreat"

		if slot0:existOni() then
			slot2 = "levelScene_oni_retreat"
		elseif slot0:isPlayingWithBombEnemy() then
			slot2 = "levelScene_bomb_retreat"
		elseif slot0:getPlayType() == ChapterConst.TypeTransport and not slot1:isSkirmish() then
			slot2 = "levelScene_escort_retreat"
		elseif slot1:isRemaster() then
			slot2 = "archives_whether_to_retreat"
		end

		slot0_1:HandleShowMsgBox({
			content = i18n(slot2),
			onYes = ChapterOpCommand.PrepareChapterRetreat
		})
	end, SFX_UI_WEIGHANCHOR_WITHDRAW)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.contextData.chapterVO
		slot1 = slot0:getNextValidIndex()

		if slot1 > 0 then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpSwitch,
				id = slot0.fleets[slot1].id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("formation_switch_failed"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.autoBattleBtn, function ()
		slot0 = getProxy(ChapterProxy)

		slot0:UpdateSkipPrecombat(not slot0:GetSkipPrecombat())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showDetailBtn, function ()
		slot0_1._showStrategyDetail = not slot0_1._showStrategyDetail and true

		slot0_1:updateStageStrategy()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.funcBtn, function ()
		local slot0, slot2, slot4, slot5, slot6, slot9, slot1_2, slot3_2, slot6_2, slot7_2
		slot0 = slot0_1.contextData.chapterVO

		if not slot0:inWartime() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_time_out"))

			return
		end

		slot1_2 = slot0.fleet
		slot2 = slot1_2.line
		slot3_2 = slot0:getChapterCell(slot2.row, slot2.column)
		slot4 = false

		slot5 = function(slot0)
			return pg.expedition_data_template[slot0.attachmentId].dungeon_id > 0
		end

		if slot0:existVisibleChampion(slot2.row, slot2.column) then
			slot4 = true
			slot6_2 = slot0:getChampion(slot2.row, slot2.column)

			if chapter_skip_battle == 1 and pg.SdkMgr.GetInstance():CheckPretest() then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSkipBattle,
					id = slot1_2.id
				})
			elseif not slot5(slot6_2) then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpPreClear,
					id = slot1_2.id
				})
			elseif slot0:IsSkipPrecombat() then
				slot0_1:emit(LevelMediator2.ON_START)
			else
				slot0_1:emit(LevelMediator2.ON_STAGE)
			end
		elseif slot3_2.attachment == ChapterConst.AttachAmbush and slot3_2.flag == ChapterConst.CellFlagAmbush then
			slot6_2 = nil
			slot6_2 = coroutine.wrap(function ()
				slot0_1:emit(LevelUIConst.DO_AMBUSH_WARNING, slot6_2)
				coroutine.yield()
				slot0_1:emit(LevelUIConst.DISPLAY_AMBUSH_INFO, slot6_2)
				coroutine.yield()
			end)

			slot6_2()

			slot4 = true
		elseif ChapterConst.IsEnemyAttach(slot3_2.attachment) then
			if slot3_2.flag == ChapterConst.CellFlagActive then
				slot4 = true

				if chapter_skip_battle == 1 and pg.SdkMgr.GetInstance():CheckPretest() then
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpSkipBattle,
						id = slot1_2.id
					})
				elseif not slot5(slot3_2) then
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpPreClear,
						id = slot1_2.id
					})
				elseif slot0:IsSkipPrecombat() then
					slot0_1:emit(LevelMediator2.ON_START)
				else
					slot0_1:emit(LevelMediator2.ON_STAGE)
				end
			end
		elseif slot3_2.attachment == ChapterConst.AttachBox then
			if slot3_2.flag == ChapterConst.CellFlagActive then
				slot4 = true

				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpBox,
					id = slot1_2.id
				})
			end
		elseif slot3_2.attachment == ChapterConst.AttachSupply and slot3_2.attachmentId > 0 then
			slot4 = true
			slot6, slot7_2 = slot0:getFleetAmmo(slot0.fleet)

			if slot7_2 < slot6 then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSupply,
					id = slot1_2.id
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("level_ammo_enough"))
			end
		elseif slot3_2.attachment == ChapterConst.AttachStory then
			local slot8_2
			slot4 = true
			slot6 = pg.map_event_template[slot3_2.attachmentId].memory
			slot7_2 = pg.map_event_template[slot3_2.attachmentId].gametip

			if slot6 == 0 then
				return
			end

			slot8_2 = pg.NewStoryMgr.GetInstance()
			slot8_2 = slot8_2:StoryId2StoryName(slot6)
			slot9 = pg.ConnectionMgr.GetInstance()

			slot9:Send(11017, {
				story_id = slot6
			}, 11018, function (slot0)
			end)

			slot9 = pg.NewStoryMgr.GetInstance()

			slot9:Play(slot8_2, function (slot0, slot1)
				local slot3, slot4, slot10
				slot3 = slot1 or 1

				if slot3_2.flag == ChapterConst.CellFlagActive then
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStory,
						id = slot1_2.id,
						arg1 = slot3
					})
				end

				if slot7_2 ~= "" then
					slot4 = nil

					for slot8, slot9 in ipairs(pg.memory_template.all) do
						slot10 = pg.memory_template[slot9]

						if table.contains(slot10.unlock_pre, slot8_2) then
							slot4 = slot10.title
						end
					end

					pg.TipsMgr.GetInstance():ShowTips(i18n(slot7_2, slot4))
				end
			end)
		end

		if not slot4 then
			if slot0:getRound() == ChapterConst.RoundEnemy then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpEnemyRound
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("level_click_to_move"))
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.contextData.chapterVO

		if slot0 then
			if slot0:existOni() then
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("levelScene_sphunt_help_tip")
				})
			elseif slot0:isTypeDefence() then
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("help_battle_defense")
				})
			elseif slot0:isPlayingWithBombEnemy() then
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("levelScene_bomb_help_tip")
				})
			elseif pg.map_event_list[slot0.id] and next(noEmptyStr(pg.map_event_list[slot0.id].help_pictures) or {}) then
				slot1 = {
					disableScroll = true,
					pageMode = true,
					defaultpage = 1,
					ImageMode = true,
					windowSize = {
						x = 1263,
						y = 873
					},
					windowPos = {
						y = -70
					},
					helpSize = {
						x = 1176,
						y = 1024
					}
				}

				for slot5, slot6 in pairs(pg.map_event_list[slot0.id].help_pictures) do
					table.insert(slot1, {
						icon = {
							path = "",
							atlas = slot6
						}
					})
				end

				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = slot1
				})
			else
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = pg.gametip.help_level_ui.tip
				})
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.airSupremacy, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_ac")
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.shengfuBtn, function ()
		slot0_1:DisplayWinConditionPanel()
	end)
end

slot0_0.SetSeriesOperation = function(slot0, slot1)
	slot0.seriesOperation = slot1
end

slot0_0.SetGrid = function(slot0, slot1)
	slot0.grid = slot1
end

slot0_0.SetPlayer = function(slot0, slot1)
end

slot0_0.SwitchToChapter = function(slot0, slot1)
	local slot3, slot4, slot5, slot6_1
	slot3 = findTF(slot0.rightStage, "target")
	slot4 = findTF(slot0.rightStage, "skip_events")

	setActive(findTF(slot0.topStage, "msg_panel/ambush"), slot1:existAmbush())
	setActive(slot0.airSupremacy, OPEN_AIR_DOMINANCE and slot1:getConfig("air_dominance") > 0)

	slot5 = slot1:isLoop()

	setActive(slot0.autoBattleBtn, slot5)

	if slot5 then
		slot0:UpdateSkipPreCombatMark()
		slot0:UpdateAutoFightPanel()
		slot0:UpdateAutoFightMark()
	end

	slot0.achieveOriginalY = -240

	setText(slot4:Find("Label"), i18n("map_event_skip"))

	slot6_1 = "skip_events_on_" .. slot1.id

	if slot1:getConfig("event_skip") == 1 then
		if slot1.progress > 0 or slot1.defeatCount > 0 or slot1.passCount > 0 then
			setActive(slot4, true)

			slot3.anchoredPosition = Vector2.New(slot3.anchoredPosition.x, slot0.achieveOriginalY - 40)
			GetComponent(slot4, typeof(Toggle)).isOn = PlayerPrefs.GetInt(slot6_1, 1) == 1

			onToggle(slot0, slot4, function (slot0)
				PlayerPrefs.SetInt(slot6_1, slot0 and 1 or 0)
			end)
		else
			setActive(slot4, false)

			if not PlayerPrefs.HasKey(slot6_1) then
				PlayerPrefs.SetInt(slot6_1, 0)
			end
		end
	else
		setActive(slot4, false)

		slot3.anchoredPosition = Vector2.New(slot3.anchoredPosition.x, slot0.achieveOriginalY)
	end

	setActive(slot3, slot1:existAchieve())
	setActive(slot0.retreatBtn, true)
	slot0.seriesOperation()
end

slot0_0.SwitchToMap = function(slot0)
	slot0:DestroyAutoFightPanel()
end

slot0_0.UpdateSkipPreCombatMark = function(slot0)
	slot0.loader:GetOffSpriteRequest(slot0.autoBattleBtn)
	slot0.loader:GetSprite("ui/levelstageview_atlas", getProxy(ChapterProxy):GetSkipPrecombat() and "auto_battle_on" or "auto_battle_off", slot0.autoBattleBtn, true)
end

slot0_0.updateStageInfo = function(slot0)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0.contextData.chapterVO
	slot2_1 = findTF(slot0.topStage, "timer")
	slot3 = findTF(slot0.topStage, "unlimit")

	setWidgetText(slot2_1, "--:--:--")

	if slot0.stageTimer then
		slot0.stageTimer:Stop()
	end

	if slot1_1:getConfig("time") < slot1_1:getRemainTime() or slot1_1:getConfig("time") >= 8640000 then
		setActive(slot2_1, false)
		setActive(slot3, true)
	else
		setActive(slot2_1, true)
		setActive(slot3, false)

		slot0.stageTimer = Timer.New(function ()
			if IsNil(slot2_1) then
				return
			end

			setWidgetText(slot2_1, pg.TimeMgr.GetInstance():DescCDTime(slot1_1:getRemainTime()))
		end, 1, -1)

		slot0.stageTimer:Start()
		slot0.stageTimer.func()
	end
end

slot0_0.updateAmbushRate = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot7, slot8, slot9
	slot3 = slot0.contextData.chapterVO

	if not slot3:existAmbush() then
		return
	end

	slot4 = slot3.fleet
	slot5 = slot4:getInvestSums()
	slot7 = findTF(slot0.topStage, "msg_panel/ambush/label2")
	slot8 = findTF(slot0.topStage, "msg_panel/ambush/value1")
	slot9 = findTF(slot0.topStage, "msg_panel/ambush/value2")

	setText(findTF(slot0.topStage, "msg_panel/ambush/label1"), i18n("level_scene_title_word_1"))
	setText(slot8, math.floor(slot5))
	setText(slot7, i18n("level_scene_title_word_2"))

	if not slot3.activateAmbush then
		setText(slot9, i18n("ambush_display_none"))
		setTextColor(slot9, Color.New(0.4, 0.4, 0.4))
	else
		slot10 = slot3:getAmbushRate(slot4, slot1)
		slot11 = ChapterConst.GetAmbushDisplay
		slot12 = (not slot2 or not slot3:existEnemy(ChapterConst.SubjectPlayer, slot1.row, slot1.column)) and slot10
		slot11, slot12 = slot11(slot12)

		setText(slot9, slot11)
		setTextColor(slot9, slot12)
	end
end

slot0_0.updateStageAchieve = function(slot0)
	local slot1, slot3, slot5, slot6, slot7, slot9, slot10, slot16, slot17, slot18, slot4_1, slot8_1
	slot1 = slot0.contextData.chapterVO

	if not slot1:existAchieve() then
		return
	end

	slot3 = findTF(slot0.rightStage, "target")

	setActive(slot3, true)

	slot4_1 = findTF(slot3, "detail")
	slot5 = findTF(slot4_1, "achieve")
	slot6 = findTF(slot4_1, "achieves")
	slot7 = findTF(slot4_1, "click")
	slot8_1 = findTF(slot3, "collapse")
	slot9 = findTF(slot8_1, "star")
	slot10 = findTF(slot8_1, "stars")

	setActive(slot5, false)
	setActive(slot9, false)
	removeAllChildren(slot6)
	removeAllChildren(slot10)

	for slot14, slot15 in ipairs(slot1.achieves) do
		slot16 = cloneTplTo(slot5, slot6)
		slot17 = ChapterConst.IsAchieved(slot15)

		setActive(findTF(slot16, "star"), slot17)

		slot18 = findTF(slot16, "desc")

		setText(slot18, ChapterConst.GetAchieveDesc(slot15.type, slot1))
		setTextColor(slot18, slot17 and Color.yellow or Color.white)

		cloneTplTo(slot9, slot10):GetComponent(typeof(Image)).enabled = slot17
	end

	onButton(slot0, slot7, function ()
		shiftPanel(slot4_1, slot4_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot8_1, 0, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
	onButton(slot0, slot8_1, function ()
		shiftPanel(slot4_1, 30, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot8_1, slot8_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)

	if not slot0.isAchieveFirstInit then
		slot0.isAchieveFirstInit = true

		triggerButton(slot7)
	end
end

slot0_0.updateStageBarrier = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.chapterVO

	setActive(slot0_1.panelBarrier, slot1:existOni())

	if not slot1:existOni() then
		return
	end

	slot2 = slot0_1.panelBarrier
	slot2 = slot2:Find("btn_barrier")

	setText(slot2:Find("nums"), slot1.modelCount)
	onButton(slot0_1, slot2, function ()
		if slot0_1.grid.quadState == ChapterConst.QuadStateBarrierSetting then
			slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)

			return
		end

		slot0_1.grid:updateQuadCells(ChapterConst.QuadStateBarrierSetting)
	end, SFX_PANEL)
end

slot0_0.updateBombPanel = function(slot0, slot1)
	local slot2, slot4, slot6
	slot2 = slot0.contextData.chapterVO

	setActive(slot0.bombPanel, slot2:isPlayingWithBombEnemy())

	if slot2:isPlayingWithBombEnemy() then
		local slot3_1, slot5_1
		setText(slot0.bombPanel:Find("tx_step"), slot2:getBombChapterInfo().action_times - math.floor(slot2.roundIndex / 2))

		slot3_1 = slot0.bombPanel:Find("tx_score")
		slot4 = tonumber(getText(slot3_1))
		slot5_1 = slot2.modelCount

		LeanTween.cancel(go(slot3_1))

		if slot1 and slot4 ~= slot5_1 then
			LeanTween.scale(go(slot3_1), Vector3(1.5, 1.5, 1), 0.2)

			slot6 = (slot5_1 - slot4) * 0.1

			LeanTween.value(go(slot3_1), slot4, slot5_1, slot6):setOnUpdate(System.Action_float(function (slot0)
				setText(slot3_1, math.floor(slot0))
			end)):setOnComplete(System.Action(function ()
				setText(slot3_1, slot5_1)
			end)):setEase(LeanTweenType.easeInOutSine):setDelay(0.2)
			LeanTween.scale(go(slot3_1), Vector3.one, 0.3):setDelay(1 + slot6)
		else
			slot3_1.localScale = Vector3.one

			setText(slot3_1, slot5_1)
		end
	end
end

slot0_0.updateFleetBuff = function(slot0_1)
	slot0_1:downloadStageRes(function ()
		slot0_1:updateFleetBuffAfterDownload()
	end)
end

slot0_0.updateFleetBuffAfterDownload = function(slot0_1)
	local slot1, slot6, slot10, slot11, slot2_1, slot3_1, slot5_1, slot7_1, slot8_1, slot9_1
	slot1 = slot0_1.contextData.chapterVO
	slot2_1 = slot1.fleet
	slot3_1 = slot1:GetShowingStrategies()

	if slot1:getChapterSupportFleet() and not slot1:IsSupportSubmarineStage() then
		table.insert(slot3_1, ChapterConst.StrategyAirSupportFriendly)
	end

	slot5_1 = {}
	slot6 = slot1:GetSubmarineFleet()

	if slot6 then
		slot7_1 = _.filter(slot6:getStrategies(), function (slot0)
			return pg.strategy_data_template[slot0.id].type == ChapterConst.StgTypePassive and slot0.count > 0
		end)

		if slot7_1 and #slot7_1 > 0 then
			_.each(slot7_1, function (slot0)
				table.insert(slot5_1, {
					id = slot0.id,
					count = slot0.count
				})
			end)
		end
	end

	slot7_1 = underscore.filter(slot1:GetWeather(), function (slot0)
		return noEmptyStr(pg.weather_data_template[slot0].buff_icon)
	end)
	slot8_1 = 0

	if slot1:ExistDivingChampion() then
		slot8_1 = 1
	end

	slot9_1 = _.map(_.values(slot2_1:getCommanders()), function (slot0)
		return slot0:getSkills()[1]
	end)
	slot10 = findTF(slot0_1.topStage, "icon_list/fleet_buffs")
	slot11 = UIItemList.New(slot10, slot10:GetChild(0))

	slot11:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot7
		setActive(findTF(slot2, "frame"), false)
		setActive(findTF(slot2, "Text"), false)
		setActive(findTF(slot2, "times"), false)

		if slot0 == UIItemList.EventUpdate then
			local slot4_2_2
			slot3 = GetComponent(slot2, typeof(LayoutElement))
			slot3.preferredWidth = 64
			slot3.preferredHeight = 64

			if slot1 + 1 <= #slot3_1 then
				local slot5_2, slot6_2
				slot4 = slot3_1[slot1 + 1]
				slot5_2 = pg.strategy_data_template[slot4]

				GetImageSpriteFromAtlasAsync("strategyicon/" .. slot5_2.icon, "", slot2)

				slot6_2 = nil

				if slot5_2.type == ChapterConst.StgTypeBindFleetPassive then
					slot6_2 = slot2_1:GetStrategyCount(slot4)

					setActive(findTF(slot2, "times"), true)
					setText(findTF(slot2, "times"), slot6_2)
				end

				slot7 = slot5_2.iconSize

				if slot7 ~= "" then
					slot3.preferredWidth = slot7[1]
					slot3.preferredHeight = slot7[2]
				end

				onButton(slot0_1, slot2, function ()
					slot0_1:HandleShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						content = "",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = {
							type = DROP_TYPE_STRATEGY,
							id = slot5_2.id,
							cfg = slot5_2,
							count = slot6_2
						}
					})
				end, SFX_PANEL)

				return
			end

			slot1 = slot1 - #slot3_1

			if slot1 + 1 <= #slot7_1 then
				local slot4_2
				slot4_2 = pg.weather_data_template[slot7_1[slot1 + 1]]

				GetImageSpriteFromAtlasAsync("strategyicon/" .. slot4_2.buff_icon, "", slot2)
				onButton(slot0_1, slot2, function ()
					slot0_1:HandleShowMsgBox({
						hideNo = true,
						type = MSGBOX_TYPE_DROP_ITEM,
						name = slot4_2.name,
						content = slot4_2.buff_desc,
						iconPath = {
							"strategyicon/" .. slot4_2.buff_icon
						},
						yesText = pg.MsgboxMgr.TEXT_CONFIRM
					})
				end, SFX_PANEL)

				return
			end

			slot1 = slot1 - #slot7_1

			if slot1 + 1 <= #slot5_1 then
				local slot4_2_1, slot5_2_1
				slot4_2_1 = slot5_1[slot1 + 1]
				slot5_2_1 = pg.strategy_data_template[slot4_2_1.id]

				GetImageSpriteFromAtlasAsync("strategyicon/" .. slot5_2_1.icon, "", slot2)
				setActive(findTF(slot2, "times"), true)
				setText(findTF(slot2, "times"), slot4_2_1.count)
				onButton(slot0_1, slot2, function ()
					slot0_1:HandleShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						content = "",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = {
							type = DROP_TYPE_STRATEGY,
							id = slot5_2_1.id,
							cfg = slot5_2_1
						},
						extendDesc = string.format(i18n("word_rest_times"), slot4_2_1.count)
					})
				end, SFX_PANEL)

				return
			end

			slot1 = slot1 - #slot5_1

			if slot1 + 1 <= slot8_1 then
				GetImageSpriteFromAtlasAsync("strategyicon/submarine_approach", "", slot2)
				onButton(slot0_1, slot2, function ()
					slot0_1:HandleShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						type = MSGBOX_TYPE_DROP_ITEM,
						name = i18n("submarine_approach"),
						content = i18n("submarine_approach_desc"),
						iconPath = {
							"strategyicon/submarine_approach"
						}
					})
				end, SFX_PANEL)

				return
			end

			slot4_2_2 = slot9_1[slot1 - slot8_1 + 1]

			GetImageSpriteFromAtlasAsync("commanderskillicon/" .. slot4_2_2:getConfig("icon"), "", slot2)
			setText(findTF(slot2, "Text"), "Lv." .. slot4_2_2:getConfig("lv"))
			setActive(findTF(slot2, "Text"), true)
			setActive(findTF(slot2, "frame"), true)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(LevelMediator2.ON_COMMANDER_SKILL, slot4_2_2)
			end, SFX_PANEL)
		end
	end)
	slot11:align(#slot3_1 + #slot5_1 + #slot7_1 + slot8_1 + #slot9_1)

	if OPEN_AIR_DOMINANCE and slot1:getConfig("air_dominance") > 0 then
		slot0_1:updateAirDominance()
	end

	slot0_1:updateEnemyCount()
	slot0_1:updateChapterBuff()
end

slot0_0.updateEnemyCount = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2 = findTF(slot0_1.topStage, "icon_list/enemy_count")
	slot3 = tobool(underscore.detect(slot1_1.achieves, function (slot0)
		return (slot0.type == ChapterConst.AchieveType3 or slot0.type == ChapterConst.AchieveType6) and not ChapterConst.IsAchieved(slot0)
	end))

	setActive(slot2, slot3)

	if slot3 then
		local slot4_1
		slot4_1 = slot1_1:getDisplayEnemyCount()

		setText(slot2:Find("Text"), slot4_1)
		GetImageSpriteFromAtlasAsync("enemycount", slot4_1 > 0 and "danger" or "safe", slot2)
		onButton(slot0_1, slot2, function ()
			if slot4_1 > 0 then
				slot0_1:HandleShowMsgBox({
					hideNo = true,
					type = MSGBOX_TYPE_DROP_ITEM,
					name = i18n("star_require_enemy_title"),
					content = i18n("star_require_enemy_text", slot4_1),
					iconPath = {
						"enemycount",
						"danger"
					},
					yesText = i18n("star_require_enemy_check"),
					onYes = function ()
						local slot0, slot1
						slot0 = slot1_1:getNearestEnemyCell()

						slot0_1.grid:focusOnCell(slot0)

						slot1 = slot0_1.grid:GetEnemyCellView(slot0)

						if slot1 and slot1.TweenShining then
							slot1:TweenShining(2)
						end
					end
				})
			else
				slot0_1:HandleShowMsgBox({
					hideNo = true,
					type = MSGBOX_TYPE_DROP_ITEM,
					name = i18n("star_require_enemy_title"),
					content = i18n("star_require_enemy_text", slot4_1),
					iconPath = {
						"enemycount",
						"safe"
					}
				})
			end
		end, SFX_PANEL)
	end
end

slot0_0.updateChapterBuff = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2 = findTF(slot0_1.topStage, "icon_list/chapter_buff")
	slot3 = slot1_1:hasMitigation()

	SetActive(slot2, slot3)

	if slot3 then
		local slot4_1
		slot4_1 = slot1_1:getRiskLevel()

		GetImageSpriteFromAtlasAsync("passstate", slot4_1 .. "_icon", slot2)
		onButton(slot0_1, slot2, function ()
			local slot3
			if not slot1_1:hasMitigation() then
				return
			end

			slot3 = slot1_1

			slot0_1:HandleShowMsgBox({
				hideNo = true,
				type = MSGBOX_TYPE_DROP_ITEM,
				name = slot3:getChapterState(),
				iconPath = {
					"passstate",
					slot4_1 .. "_icon"
				},
				content = i18n("level_risk_level_mitigation_rate", slot1_1:getRemainPassCount(), slot1_1:getMitigationRate())
			})
		end, SFX_PANEL)
	end
end

slot0_0.updateAirDominance = function(slot0)
	slot1, slot2, slot3 = slot0.contextData.chapterVO:getAirDominanceValue()

	if not slot3 or slot3 ~= slot2 then
		slot0.contextData.chapterVO:setAirDominanceStatus(slot2)
		getProxy(ChapterProxy):updateChapter(slot0.contextData.chapterVO)
	end

	slot0.isChange = slot3 and (slot2 == 0 and 3 or slot2) - (slot3 == 0 and 3 or slot3)

	slot0:updateAirDominanceTitle(slot1, slot2, slot0.isChange or 0)
end

slot0_0.updateAirDominanceTitle = function(slot0, slot1, slot2_1, slot3)
	local slot5, slot6, slot8, slot9, slot10, slot7_1
	slot5 = findTF(slot0.airSupremacy, "label2")
	slot6 = findTF(slot0.airSupremacy, "value1")
	slot7_1 = findTF(slot0.airSupremacy, "value2")
	slot8 = findTF(slot0.airSupremacy, "up")
	slot9 = findTF(slot0.airSupremacy, "down")

	setText(findTF(slot0.airSupremacy, "label1"), i18n("level_scene_title_word_3"))
	setText(slot5, i18n("level_scene_title_word_4"))
	setText(slot6, math.floor(slot1))
	setActive(slot8, false)
	setActive(slot9, false)

	if slot3 ~= 0 then
		if LeanTween.isTweening(go(slot7_1)) then
			LeanTween.cancel(go(slot7_1))
		end

		LeanTween.value(go(slot7_1), 1, 0, 0.5):setOnUpdate(System.Action_float(function (slot0)
			setTextAlpha(slot7_1, slot0)
		end)):setOnComplete(System.Action(function ()
			setText(slot7_1, ChapterConst.AirDominance[slot2_1].name)
			setTextColor(slot7_1, ChapterConst.AirDominance[slot2_1].color)
			LeanTween.value(go(slot7_1), 0, 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
				setTextAlpha(slot7_1, slot0)
			end))
		end))

		slot10 = function(slot0)
			setActive(slot0, false)
		end

		slot8:GetComponent(typeof(DftAniEvent)):SetEndEvent(slot10)
		slot9:GetComponent(typeof(DftAniEvent)):SetEndEvent(slot10)
		setActive(slot8, slot3 > 0)
		setActive(slot9, slot3 < 0)
	else
		setText(slot7_1, ChapterConst.AirDominance[slot2_1].name)
		setTextColor(slot7_1, ChapterConst.AirDominance[slot2_1].color)
	end
end

slot0_0.UpdateDefenseStatus = function(slot0)
	local slot1, slot3
	slot1 = slot0.contextData.chapterVO
	slot2 = slot1:getPlayType() == ChapterConst.TypeDefence
	slot3 = findTF(slot0.bottomStage, "Normal/shengfu")

	setActive(slot3, slot2)

	if not slot2 then
		return
	end

	findTF(slot3, "hp"):GetComponent(typeof(Text)).text = i18n("desc_base_hp", "<color=#92FC63>" .. tostring(slot1.BaseHP) .. "</color>", pg.chapter_defense[slot1.id].port_hp)
end

slot0_0.DisplayWinConditionPanel = function(slot0)
	if not slot0.winCondPanel then
		slot0.winCondPanel = WinConditionDisplayPanel.New(slot0._tf.parent, slot0.event, slot0.contextData)

		slot0.winCondPanel:Load()
	end

	slot0.winCondPanel:ActionInvoke("Enter", slot0.contextData.chapterVO)
end

slot0_0.DestroyWinConditionPanel = function(slot0)
	if not slot0.winCondPanel then
		return
	end

	slot0.winCondPanel:Destroy()

	slot0.winCondPanel = nil
end

slot0_0.UpdateComboPanel = function(slot0)
	local slot1, slot2
	slot1 = slot0.contextData.chapterVO
	slot2 = pg.chapter_pop_template[slot1.id]

	if slot2 and slot2.combo_on then
		slot3, slot4 = slot0:GetSubView("LevelStageComboPanel")

		if slot4 then
			slot3:Load()
			slot3.buffer:SetParent(slot0.leftStage, false)
		end

		slot3.buffer:UpdateView(getProxy(ChapterProxy):GetComboHistory(slot1.id) or slot1)
		slot3.buffer:UpdateViewAnimated(slot1)
	end
end

slot0_0.UpdateDOALinkFeverPanel = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0.contextData.chapterVO
	slot3 = slot2:GetBindActID()
	slot4 = slot2:getConfig("levelstage_bar")

	if not slot4 or slot4 == "" then
		existCall(slot1)

		return
	end

	slot5, slot6 = slot0:GetSubView(slot4)

	if slot6 then
		slot5:Load()
		slot5.buffer:SetParent(slot0._tf, false)
	end

	slot5.buffer:UpdateView(slot2, slot1)
end

slot2_0 = Vector2(396, 128)
slot3_0 = Vector2(128, 128)

slot0_0.updateStageStrategy = function(slot0_1)
	slot0_1:downloadStageRes(function ()
		slot0_1:updateStageStrategyAfterDownload()
	end)
end

slot0_0.updateStageStrategyAfterDownload = function(slot0_1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot1_1, slot4_1, slot9_1, slot10_1, slot11_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2 = slot1_1 and slot1_1.fleet

	if slot2 and slot2.pendingSpecialFormOffTipName then
		slot3 = slot2.pendingSpecialFormOffTipName
		slot2.pendingSpecialFormOffTipName = nil

		pg.TipsMgr.GetInstance():ShowTips(i18n("chapter_tip_change_special_off", slot3))
	end

	slot3 = findTF(slot0_1.rightStage, "event")
	slot4_1 = findTF(slot3, "detail")
	slot5 = findTF(slot4_1, "click")
	slot6 = findTF(slot4_1, "items")
	slot7 = slot6:GetComponent(typeof(GridLayoutGroup))
	slot8 = slot0_1._showStrategyDetail and slot2_0
	slot7.cellSize = slot8 or slot3_0
	slot8 = findTF(slot6, "item")
	slot9_1 = findTF(slot3, "collapse")

	setActive(slot8, false)

	slot10_1 = slot1_1:GetInteractableStrategies()
	slot11_1 = nil

	slot11_1 = function(slot0_2, slot1_2, slot2_2)
		local slot3, slot4, slot7, slot8, slot5_2, slot6_2
		if slot0_2 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot2_2:Find("detail")

		setActive(slot3, slot0_1._showStrategyDetail)

		slot4 = slot2_2:Find("icon")
		slot5_2 = slot10_1[slot1_2 + 1]
		slot6_2, slot7 = nil

		if slot5_2.id == ChapterConst.StrategyHuntingRange then
			slot6_2 = ChapterConst.StgTypeConst
			slot7 = slot0_1.contextData.huntingRangeVisibility % 2 == 1 and "range_invisible" or "range_visible"

			setText(slot3, i18n("help_sub_limits"))
		elseif slot5_2.id == ChapterConst.StrategySubAutoAttack then
			slot6_2 = ChapterConst.StgTypeConst
			slot7 = slot1_1.subAutoAttack == 0 and "sub_dont_auto_attack" or "sub_auto_attack"

			setText(slot3, i18n("help_sub_display"))
		else
			slot8 = pg.strategy_data_template[slot5_2.id]
			slot6_2 = slot8.type
			slot7 = slot8.icon

			setText(slot3, slot8.desc)
		end

		GetImageSpriteFromAtlasAsync("strategyicon/" .. slot7, "", slot4:Find("icon"))
		onButton(slot0_1, slot4, function ()
			local slot2
			if slot5_2.id == ChapterConst.StrategyHuntingRange then
				slot0_1.grid:toggleHuntingRange()
				slot11_1(slot0_2, slot1_2, slot2_2)
			elseif slot5_2.id == ChapterConst.StrategySubAutoAttack then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ai_change_" .. 1 - slot1_1.subAutoAttack + 1))
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSubState,
					arg1 = 1 - slot1_1.subAutoAttack
				})
			else
				local slot0_3
				if slot5_2.id == ChapterConst.StrategyExchange then
					slot0_3 = slot1_1:getNextValidIndex()

					if slot0_3 > 0 and slot5_2.count > 0 then
						local slot1_3
						slot1_3 = slot1_1.fleet

						slot0_1:HandleShowMsgBox({
							content = i18n("levelScene_who_to_exchange"),
							onYes = function ()
								slot0_1:emit(LevelMediator2.ON_OP, {
									type = ChapterConst.OpStrategy,
									id = slot1_3.id,
									arg1 = ChapterConst.StrategyExchange,
									arg2 = slot1_1.fleets[slot0_3].id
								})
							end
						})
					end

					return
				end

				if slot5_2.id == ChapterConst.StrategySubTeleport then
					slot0_1:SwitchSubTeleportBottomStage()
					slot0_1:SwitchBottomStagePanel(true)
					slot0_1.grid:ShowStaticHuntingRange()
					slot0_1.grid:PrepareSubTeleport()
					slot0_1.grid:updateQuadCells(ChapterConst.QuadStateTeleportSub)
				elseif slot5_2.id == ChapterConst.StrategyMissileStrike then
					if not slot1_1.fleet:canUseStrategy(slot5_2) then
						return
					end

					slot0_1:SwitchMissileBottomStagePanel()
					slot0_1:SwitchBottomStagePanel(true)
					slot0_1.grid:updateQuadCells(ChapterConst.QuadStateMissileStrike)
				elseif slot5_2.id == ChapterConst.StrategyAirSupport then
					if not slot1_1:getChapterSupportFleet():canUseStrategy(slot5_2) then
						return
					end

					slot0_1:SwitchAirSupportBottomStagePanel()
					slot0_1:SwitchBottomStagePanel(true)
					slot0_1.grid:updateQuadCells(ChapterConst.QuadStateAirSuport)
				elseif slot5_2.id == ChapterConst.StrategyExpel then
					if not slot1_1:getChapterSupportFleet():canUseStrategy(slot5_2) then
						return
					end

					slot0_1:SwitchAirExpelBottomStagePanel()
					slot0_1:SwitchBottomStagePanel(true)
					slot0_1.grid:updateQuadCells(ChapterConst.QuadStateExpel)
				elseif slot6_2 == ChapterConst.StgTypeForm then
					slot0_3 = slot1_1.fleet
					slot2 = nil

					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStrategy,
						id = slot0_3.id,
						arg1 = (not (slot5_2.id == slot0_3:getActiveFormationStg()) or ChapterConst.StrategyForms[table.indexof(ChapterConst.StrategyForms, slot5_2.id) % #ChapterConst.StrategyForms + 1]) and slot5_2.id
					})
				elseif slot6_2 == ChapterConst.StgTypeSpecialForm then
					slot0_3 = slot1_1.fleet
					slot2 = slot0_3:getSpecialFormClickTarget(slot5_2.id, slot5_2.id == slot0_3:getActiveFormationStg())

					if slot2 == 0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("chapter_tip_change_special_ban"))

						return
					end

					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStrategy,
						id = slot0_3.id,
						arg1 = slot2
					})
				else
					slot0_1:emit(LevelUIConst.DISPLAY_STRATEGY_INFO, slot5_2)
				end
			end
		end, SFX_PANEL)

		if slot6_2 == ChapterConst.StgTypeForm or slot6_2 == ChapterConst.StgTypeSpecialForm then
			setText(slot4:Find("nums"), "")

			slot8 = slot1_1.fleet

			setActive(slot4:Find("selected"), slot5_2.id == slot8:getActiveFormationStg())

			if slot6_2 == ChapterConst.StgTypeSpecialForm then
				setActive(slot4:Find("mask"), not slot8:canActivateSpecialForm(slot5_2.id))
			else
				setActive(slot4:Find("mask"), false)
			end
		else
			setText(slot4:Find("nums"), slot5_2.count or "")
			setActive(slot4:Find("mask"), slot5_2.count == 0)
			setActive(slot4:Find("selected"), false)
		end
	end

	UIItemList.StaticAlign(slot6, slot8, #slot10_1, slot11_1)
	onButton(slot0_1, slot5, function ()
		shiftPanel(slot4_1, slot4_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot9_1, -30, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
	onButton(slot0_1, slot9_1, function ()
		shiftPanel(slot4_1, 35, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot9_1, slot9_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
end

slot0_0.GetSubView = function(slot0, slot1)
	local slot2
	if slot0.attachSubViews[slot1] then
		return slot0.attachSubViews[slot1]
	end

	slot2 = _G[slot1].New(slot0)

	assert(slot2, "cant't find subview " .. (slot1 or "nil"))

	slot0.attachSubViews[slot1] = slot2

	return slot2, true
end

slot0_0.RemoveSubView = function(slot0, slot1)
	if not slot0.attachSubViews[slot1] then
		return false
	end

	slot0.attachSubViews[slot1]:Destroy()

	slot0.attachSubViews[slot1] = nil

	return true
end

slot0_0.ClearSubViews = function(slot0)
	for slot4, slot5 in pairs(slot0.attachSubViews) do
		slot5:Destroy()
	end

	table.clear(slot0.attachSubViews)
end

slot0_0.updateStageFleet = function(slot0_1)
	local slot1, slot2, slot4, slot6, slot3_1, slot5_1
	slot1 = slot0_1.contextData.chapterVO
	slot2 = findTF(slot0_1.leftStage, "fleet")
	slot3_1 = findTF(slot2, "shiptpl")
	slot4 = slot0_1.topStage:Find("msg_panel/fleet_info/number")

	setActive(slot3_1, false)
	setText(slot4, slot1.fleet.id)

	slot5_1 = slot1.fleet:getShips(true)

	slot6 = function(slot0, slot1_2)
		local slot2
		slot2 = UIItemList.New(slot0, slot3_1)

		slot2:make(function (slot0, slot1, slot2_3)
			local slot4, slot9, slot10, slot11, slot12, slot14, slot15
			if slot0 == UIItemList.EventUpdate then
				local slot3_3, slot6_3, slot7_3, slot8_3
				slot3_3 = slot1_2[slot1 + 1]

				updateShip(slot2_3, slot3_3)

				slot4 = slot3_3.hpRant
				slot6_3 = math.floor((slot3_3.hpChange or 0) / 10000 * slot3_3:getShipProperties()[AttributeType.Durability])
				slot7_3 = findTF(slot2_3, "HP_POP")

				setActive(slot7_3, true)
				setActive(findTF(slot7_3, "heal"), false)
				setActive(findTF(slot7_3, "normal"), false)

				slot8_3 = function(slot0_4, slot1)
					setActive(slot0_4, true)
					setText(findTF(slot0_4, "text"), slot1)
					setTextAlpha(findTF(slot0_4, "text"), 0)
					LeanTween.moveY(slot0_4, 60, 1)
					LeanTween.textAlpha(findTF(slot0_4, "text"), 1, 0.3)
					LeanTween.textAlpha(findTF(slot0_4, "text"), 0, 0.5):setDelay(0.7):setOnComplete(System.Action(function ()
						slot0_4.localPosition = Vector3(0, 0, 0)
					end))
				end

				if slot6_3 > 0 then
					slot8_3(findTF(slot7_3, "heal"), slot6_3)
				elseif slot6_3 < 0 then
					LeanTween.delayedCall(0.6, System.Action(function ()
						LeanTween.moveX(slot2_3, slot2_3.transform.localPosition.x, 0.05):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(4)
						LeanTween.alpha(findTF(slot2_3, "red"), 0.5, 0.4)
						LeanTween.alpha(findTF(slot2_3, "red"), 0, 0.4):setDelay(0.4)
						slot8_3(findTF(slot7_3, "normal"), slot6_3)
					end))
				end

				slot9 = findTF(slot2_3, "blood")
				slot10 = findTF(slot2_3, "blood/fillarea/green")
				slot11 = findTF(slot2_3, "blood/fillarea/red")
				slot12 = slot4 < ChapterConst.HpGreen

				setActive(slot10, not slot12)
				setActive(slot11, slot12)

				slot15 = slot9
				slot9.GetComponent(slot15, typeof(Slider)).fillRect = slot12 and slot11 or slot10

				setSlider(slot9, 0, 10000, slot4)
				setActive(findTF(slot2_3, "repairmask"), slot12)
				setActive(findTF(slot2_3, "repairmask/broken"), slot4 == 0)
				onButton(slot0_1, slot2_3:Find("repairmask"), function ()
					slot0_1:emit(LevelUIConst.DISPLAY_REPAIR_WINDOW, slot3_3)
				end, SFX_PANEL)

				slot14 = findTF(slot2_3, "repairmask/icon").gameObject

				if not slot12 then
					LeanTween.cancel(slot14)
					setImageAlpha(slot14, 1)
				end

				if slot12 and not LeanTween.isTweening(slot14) then
					LeanTween.alpha(rtf(slot14), 0, 2):setLoopPingPong()
				end

				slot15 = GetOrAddComponent(slot2_3, "UILongPressTrigger").onLongPressed

				pg.DelegateInfo.Add(slot0_1, slot15)
				slot15:RemoveAllListeners()
				slot15:AddListener(function ()
					slot0_1:emit(LevelMediator2.ON_STAGE_SHIPINFO, {
						shipId = slot3_3.id,
						shipVOs = slot5_1
					})
				end)
			end
		end)
		slot2:align(#slot1_2)
	end

	slot6(slot2:Find("main"), slot1.fleet:getShipsByTeam(TeamType.Main, true))
	slot6(slot2:Find("vanguard"), slot1.fleet:getShipsByTeam(TeamType.Vanguard, true))
	slot1.fleet:clearShipHpChange()
end

slot0_0.updateSupportFleet = function(slot0)
	local slot1, slot2, slot3, slot4, slot11
	slot1 = slot0.contextData.chapterVO:getChapterSupportFleet()
	slot2 = findTF(slot0.leftStage, "support_fleet")

	setActive(slot2, tobool(slot1))

	if slot1 then
		local slot6_1, slot7_1, slot8_1
		slot3 = findTF(slot2, "show/ship_container")

		removeAllChildren(slot3)

		slot4 = findTF(slot2, "show/shiptpl")

		for slot9, slot10 in pairs(slot1:getShips()) do
			slot11 = cloneTplTo(slot4, slot3)

			setActive(slot11, true)
			updateShip(slot11, slot10)
		end

		slot6_1 = slot2:Find("hide")
		slot7_1 = slot2:Find("show")

		slot8_1 = function(slot0_2)
			setActive(slot6_1, true)
			setActive(slot7_1, true)
			shiftPanel(slot7_1, nil, slot0_2 and -325.1 or -855, 0.3, 0, true, nil, LeanTweenType.easeOutSine, function ()
				setActive(slot6_1, not slot0_2)
				setActive(slot7_1, slot0_2)
			end)
			shiftPanel(slot6_1, nil, slot0_2 and -1017 or -563.97, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		end

		onButton(slot0, slot6_1, function ()
			slot8_1(true)
		end, SFX_PANEL)
		onButton(slot0, slot7_1, function ()
			slot8_1(false)
		end)
	end
end

slot0_0.ShiftStagePanelIn = function(slot0, slot1)
	shiftPanel(slot0.topStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine, slot1)
	slot0:ShiftBottomStage(true)
	shiftPanel(slot0.leftStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0.rightStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
end

slot0_0.ShiftStagePanelOut = function(slot0, slot1)
	shiftPanel(slot0.topStage, 0, slot0.topStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine, slot1)
	slot0:ShiftBottomStage(false)
	shiftPanel(slot0.leftStage, -slot0.leftStage.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0.rightStage, slot0.rightStage.rect.width + 300, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
end

slot0_0.ShiftBottomStage = function(slot0, slot1)
	shiftPanel(slot0.bottomStage, 0, not slot0.bottomStageInactive and slot1 and 0 or -slot0.bottomStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
end

slot0_0.SwitchSubTeleportBottomStage = function(slot0_1)
	local slot3
	setActive(slot0_1.missileStrikeRole, true)
	setText(findTF(slot0_1.missileStrikeRole, "confirm_button/Text"), i18n("levelscene_deploy_submarine"))
	setText(findTF(slot0_1.missileStrikeRole, "cancel_button/Text"), i18n("levelscene_deploy_submarine_cancel"))

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("confirm_button"), function ()
		local slot0, slot2, slot4, slot8, slot1_2, slot3_2
		slot0 = slot0_1.contextData.chapterVO
		slot1_2 = slot0:GetSubmarineFleet()
		slot2 = slot1_2.startPos
		slot3_2 = slot0_1.grid.subTeleportTargetLine

		if not slot3_2 then
			return
		end

		slot4 = slot0:findPath(nil, slot2, slot3_2)
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			content = i18n("tips_confirm_teleport_sub", slot0_1.grid:TransformLine2PlanePos(slot2), slot0_1.grid:TransformLine2PlanePos(slot3_2), slot4, math.ceil(pg.strategy_data_template[ChapterConst.StrategySubTeleport].arg[2] * #slot1_2:getShips(false) * slot4 - 1e-05)),
			onYes = function ()
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSubTeleport,
					id = slot1_2.id,
					arg1 = slot3_2.row,
					arg2 = slot3_2.column
				})
			end
		})
	end, SFX_UI_CLICK)

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("cancel_button"), function ()
		slot0_1:SwitchBottomStagePanel(false)
		slot0_1.grid:TurnOffSubTeleport()
		slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
	end, SFX_UI_CLICK)
end

slot0_0.SwitchMissileBottomStagePanel = function(slot0_1)
	local slot3
	setActive(slot0_1.missileStrikeRole, true)
	setText(findTF(slot0_1.missileStrikeRole, "confirm_button/Text"), i18n("missile_attack_area_confirm"))
	setText(findTF(slot0_1.missileStrikeRole, "cancel_button/Text"), i18n("missile_attack_area_cancel"))

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("confirm_button"), function ()
		local slot0_2, slot2_2
		slot0_2 = slot0_1.grid.missileStrikeTargetLine

		if not slot0_2 then
			return
		end

		slot2_2 = slot0_1.contextData.chapterVO.fleet;

		(function ()
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot2_2.id,
				arg1 = ChapterConst.StrategyMissileStrike,
				arg2 = slot0_2.row,
				arg3 = slot0_2.column
			})
		end)()
	end, SFX_UI_CLICK)

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("cancel_button"), function ()
		slot0_1:SwitchBottomStagePanel(false)
		slot0_1.grid:HideMissileAimingMark()
		slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
	end, SFX_UI_CLICK)
end

slot0_0.SwitchAirSupportBottomStagePanel = function(slot0_1)
	local slot3
	setActive(slot0_1.missileStrikeRole, true)
	setText(findTF(slot0_1.missileStrikeRole, "confirm_button/Text"), i18n("missile_attack_area_confirm"))
	setText(findTF(slot0_1.missileStrikeRole, "cancel_button/Text"), i18n("missile_attack_area_cancel"))

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("confirm_button"), function ()
		local slot1, slot0_2, slot2_2
		slot0_2 = slot0_1.grid.missileStrikeTargetLine

		if not slot0_2 then
			return
		end

		slot1 = slot0_1.contextData.chapterVO
		slot2_2 = slot1:getChapterSupportFleet();

		(function ()
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot2_2.id,
				arg1 = ChapterConst.StrategyAirSupport,
				arg2 = slot0_2.row,
				arg3 = slot0_2.column
			})
		end)()
	end, SFX_UI_CLICK)

	slot3 = slot0_1.missileStrikeRole

	onButton(slot0_1, slot3:Find("cancel_button"), function ()
		slot0_1:SwitchBottomStagePanel(false)
		slot0_1.grid:HideAirSupportAimingMark()
		slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
	end, SFX_UI_CLICK)
end

slot0_0.SwitchAirExpelBottomStagePanel = function(slot0_1)
	local slot3
	setActive(slot0_1.airExpelRole, true)
	setText(findTF(slot0_1.airExpelRole, "cancel_button/Text"), i18n("levelscene_airexpel_cancel"))

	slot3 = slot0_1.airExpelRole

	onButton(slot0_1, slot3:Find("cancel_button"), function ()
		slot0_1:SwitchBottomStagePanel(false)
		slot0_1.grid:HideAirExpelAimingMark()
		slot0_1.grid:CleanAirSupport()
		slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
	end, SFX_UI_CLICK)
end

slot0_0.SwitchBottomStagePanel = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	setActive(slot0_1.actionRole, true)
	setActive(slot0_1.normalRole, true)
	shiftPanel(slot0_1.actionRole, 0, slot1_1 and 0 or slot1_0, 0.3, 0, true, true, nil, function ()
		setActive(slot0_1.actionRole, slot1_1)
	end)

	slot2 = shiftPanel
	slot3 = slot0_1.normalRole
	slot4 = 0
	slot5 = slot1_1 and slot1_0

	slot2(slot3, slot4, slot5 or 0, 0.3, 0, true, true, nil, function ()
		setActive(slot0_1.normalRole, not slot1_1)

		if not slot1_1 then
			eachChild(slot0_1.actionRole, function (slot0)
				setActive(slot0, false)
			end)
		end
	end)

	slot2 = shiftPanel
	slot3 = slot0_1.leftStage
	slot4 = slot1_1 and -slot0_1.leftStage.rect.width - 200

	slot2(slot3, slot4 or 0, 0, 0.3, 0, true)

	slot2 = shiftPanel
	slot3 = slot0_1.rightStage
	slot4 = slot1_1 and slot0_1.rightStage.rect.width + 300

	slot2(slot3, slot4 or 0, 0, 0.3, 0, true)
end

slot0_0.ClickGridCellNormal = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot6, slot7
	slot2 = slot0.contextData.chapterVO
	slot3 = slot2.fleet
	slot4 = _.detect(slot2.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Normal and slot0.line.row == slot1_1.row and slot0.line.column == slot1_1.column
	end)

	if slot4 and slot4:isValid() and slot4.id ~= slot3.id then
		slot0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpSwitch,
			id = slot4.id
		})

		return
	end

	if slot0:tryAutoTrigger(nil, true) then
		return
	end

	if slot1_1.row == slot3.line.row and slot1_1.column == slot3.line.column then
		return
	end

	slot6 = slot2:getChapterCell(slot1_1.row, slot1_1.column)

	if slot6.attachment == ChapterConst.AttachStory and slot6.data == ChapterConst.StoryObstacle and slot6.flag == ChapterConst.CellFlagTriggerActive then
		slot7 = pg.map_event_template[slot6.attachmentId]

		if slot7 and slot7.gametip and #slot7.gametip > 0 and slot2:getPlayType() ~= ChapterConst.TypeDefence then
			pg.TipsMgr.GetInstance():ShowTips(i18n(slot7.gametip))
		end

		return
	elseif not slot2:considerAsStayPoint(ChapterConst.SubjectPlayer, slot1_1.row, slot1_1.column) then
		return
	elseif slot2:existMoveLimit() and not _.any(slot2:calcWalkableCells(ChapterConst.SubjectPlayer, slot3.line.row, slot3.line.column, slot3:getSpeed()), function (slot0)
		return slot0.row == slot1_1.row and slot0.column == slot1_1.column
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("destination_not_in_range"))

		return
	end

	slot7 = slot2:findPath(ChapterConst.SubjectPlayer, slot3.line, {
		row = slot1_1.row,
		column = slot1_1.column
	})

	if slot7 < PathFinding.PrioObstacle then
		slot0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpMove,
			id = slot3.id,
			arg1 = slot1_1.row,
			arg2 = slot1_1.column
		})
	elseif slot7 < PathFinding.PrioForbidden then
		pg.TipsMgr.GetInstance():ShowTips(i18n("destination_can_not_reach"))
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("destination_can_not_reach"))
	end
end

slot0_0.tryAutoAction = function(slot0_1, slot1_1)
	local slot2_1, slot4_1, slot5_1
	if slot0_1.doingAutoAction then
		return
	end

	slot0_1.doingAutoAction = true
	slot2_1 = slot0_1.contextData.chapterVO

	if not slot2_1 then
		existCall(slot1_1)

		return
	end

	if slot0_1:SafeCheck() then
		existCall(slot1_1)

		return
	end

	slot4_1 = {}
	slot5_1 = false

	for slot9, slot10 in pairs(slot2_1.cells) do
		if slot10.trait == ChapterConst.TraitLurk then
			slot5_1 = true

			break
		end
	end

	if not slot5_1 then
		for slot9, slot10 in ipairs(slot2_1.champions) do
			if slot10.trait == ChapterConst.TraitLurk then
				slot5_1 = true

				break
			end
		end
	end

	if slot5_1 then
		local slot6_1, slot7_1
		slot6_1 = slot2_1:existOni()
		slot7_1 = slot2_1:isPlayingWithBombEnemy()

		if not slot6_1 and not slot7_1 then
			table.insert(slot4_1, function (slot0)
				slot0_1:emit(LevelUIConst.DO_TRACKING, slot0)
			end)
		else
			table.insertto(slot4_1, {
				function (slot0_2)
					local slot1
					slot1 = nil

					if slot6_1 then
						slot1 = "SpUnit"
					elseif slot7_1 then
						slot1 = "SpBomb"
					end

					assert(slot1)
					slot0_1:emit(LevelUIConst.DO_PLAY_ANIM, {
						name = slot1,
						callback = function (slot0)
							setActive(slot0, false)
							slot0_2()
						end
					})
				end,
				function (slot0)
					local slot1
					slot1 = slot2_1:getSpAppearStory()

					if slot1 and #slot1 > 0 then
						pg.NewStoryMgr.GetInstance():Play(slot1, slot0)

						return
					end

					slot0()
				end,
				function (slot0)
					local slot1
					slot1 = slot2_1:getSpAppearGuide()

					if slot1 and #slot1 > 0 then
						pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot1, nil, slot0)

						return
					end

					slot0()
				end
			})
		end

		table.insertto(slot4_1, {
			function (slot0)
				parallelAsync({
					function (slot0)
						slot0_1:tryPlayChapterStory(slot0)
					end,
					function (slot0)
						local slot1
						slot1 = slot2_1:GetBossCell()

						if slot1 and slot1.trait == ChapterConst.TraitLurk then
							slot0_1.grid:focusOnCell(slot1, slot0)

							return
						end

						slot0()
					end
				}, slot0)
			end,
			function (slot0)
				slot0_1:updateTrait(ChapterConst.TraitVirgin)
				slot0_1.grid:updateAttachments()
				slot0_1.grid:updateChampions()
				slot0_1:updateTrait(ChapterConst.TraitNone)
				slot0_1:emit(LevelMediator2.ON_OVERRIDE_CHAPTER)
				Timer.New(slot0, 0.5, 1):Start()
			end
		})
	end

	seriesAsync({
		function (slot0)
			local slot1
			slot0_1:emit(LevelUIConst.FROZEN)

			slot1 = getProxy(ChapterProxy):GetLastDefeatedEnemy(slot2_1.id)

			if slot1 and (slot1.attachment ~= ChapterConst.AttachAmbush or ChapterConst.IsBossCell(slot1)) then
				slot0_1.grid:PlayAttachmentEffect(slot1.line.row, slot1.line.column, ChapterConst.GetDestroyFX(slot1), Vector2.zero)
			end

			slot0_1:PopBar()
			slot0_1:UpdateComboPanel()
			slot0()
		end,
		function (slot0_2)
			if not (function ()
				local slot0, slot1, slot2
				slot0 = getProxy(ChapterProxy):GetLastDefeatedEnemy(slot2_1.id)

				if not slot0 then
					return
				end

				slot2 = slot0.attachmentId
				slot1 = pg.expedition_data_template[slot2]

				return slot1 and slot1.type == ChapterConst.ExpeditionTypeMulBoss
			end)() then
				return slot0_2()
			end

			slot0_1:emit(LevelUIConst.DO_PLAY_ANIM, {
				name = "BossRetreatBar",
				callback = function (slot0)
					setActive(slot0, false)
					slot0_2()
				end
			})
		end,
		function (slot0)
			slot0_1:UpdateDOALinkFeverPanel(slot0)
		end,
		function (slot0)
			seriesAsync(slot4_1, slot0)
		end,
		function (slot0)
			local slot1, slot2_2
			slot1, slot2_2 = slot2_1:GetAttachmentStories()

			if slot1 then
				table.SerialIpairsAsync(slot1, function (slot0, slot1, slot2)
					if slot0 <= slot2_2 and slot1 and type(slot1) == "number" and slot1 > 0 then
						ChapterOpCommand.PlayChapterStory(pg.NewStoryMgr:StoryId2StoryName(slot1), slot2, slot2_1:IsAutoFight())

						return
					end

					slot2()
				end, slot0)

				return
			end

			slot0()
		end,
		function (slot0)
			local slot2, slot8, slot9
			slot2 = getProxy(ChapterProxy):getUpdatedExtraFlags(slot0_1.contextData.chapterVO.id)

			if not slot2 or #slot2 < 1 then
				slot0()

				return
			end

			for slot6, slot7 in ipairs(slot2) do
				slot8 = pg.chapter_status_effect[slot7]
				slot9 = slot8 and slot8.camera_focus
				slot9 = slot9 or ""

				if type(slot9) == "table" then
					slot0_1.grid:focusOnCell({
						row = slot9[1],
						column = slot9[2]
					}, slot0)

					return
				end
			end

			slot0()
		end,
		function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot1 = slot0_1

			slot1:emit(LevelUIConst.UN_FROZEN);
			(function ()
				local slot0, slot1
				slot0 = getProxy(ChapterProxy)
				slot1 = slot0:getActiveChapter(true)

				if not slot1 then
					return
				end

				slot2 = slot1.id

				slot0:RecordComboHistory(slot2, nil)
				slot0:RecordLastDefeatedEnemy(slot2, nil)
				slot0:extraFlagUpdated(slot2)
				slot0:RemoveExtendChapterData(slot2, "FleetMoveDistance")
			end)()
			slot0()
		end
	}, function ()
		if slot0_1.exited then
			return
		end

		slot0_1.doingAutoAction = nil

		if not slot5_1 or not slot0_1:TryEnterChapterStoryStage() then
			existCall(slot1_1)
		end
	end)
end

slot0_0.tryPlayChapterStory = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.contextData.chapterVO
	slot3_1 = slot2_1:getWaveCount()

	seriesAsync({
		function (slot0)
			pg.SystemGuideMgr.GetInstance():PlayChapter(slot2_1, slot0)
		end,
		function (slot0)
			local slot1, slot2
			slot1 = slot2_1
			slot2 = slot1
			slot1 = slot1.getConfig(slot2, "story_refresh")
			slot2 = slot1 and slot1[slot3_1]

			if slot2 and type(slot2) == "string" and slot2 ~= "" and not slot2_1:IsRemaster() then
				ChapterOpCommand.PlayChapterStory(slot2, slot0, slot2_1:IsAutoFight())

				return
			end

			slot0()
		end,
		function (slot0)
			local slot1
			slot1 = slot2_1:getConfig("story_refresh_boss")

			if slot1 and type(slot1) == "string" and slot1 ~= "" and not slot2_1:IsRemaster() and slot2_1:IsFinalBossRefreshed() then
				ChapterOpCommand.PlayChapterStory(slot1, slot0, slot2_1:IsAutoFight())

				return
			end

			slot0()
		end,
		function (slot0)
			if slot3_1 == 1 and pg.map_event_list[slot2_1.id] and pg.map_event_list[slot2_1.id].help_open == 1 and PlayerPrefs.GetInt("help_displayed_on_" .. slot2_1.id, 0) == 0 then
				triggerButton(slot0_1.helpBtn)
				PlayerPrefs.SetInt("help_displayed_on_" .. slot2_1.id, 1)
			end

			slot0()
		end,
		function ()
			existCall(slot1_1)
		end
	})
end

slot0_0.TryEnterChapterStoryStage = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.contextData.chapterVO
	slot3 = slot2:getWaveCount()
	slot5 = slot2
	slot4 = slot2.getConfig(slot5, "story_refresh")
	slot5 = slot4 and slot4[slot3]

	if slot5 and type(slot5) == "number" and not slot2:IsRemaster() and not pg.NewStoryMgr.GetInstance():IsPlayed(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot5)) then
		slot0:emit(LevelMediator2.ON_PERFORM_COMBAT, slot5)

		return true
	end

	slot6 = slot2:getConfig("story_refresh_boss")

	if slot6 and type(slot6) == "number" and not slot2:IsRemaster() and slot2:IsFinalBossRefreshed() and not pg.NewStoryMgr.GetInstance():IsPlayed(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot6)) then
		slot0:emit(LevelMediator2.ON_PERFORM_COMBAT, slot6)

		return true
	end
end

slot0_0.TryEnterChapterSupportSubmarineStage = function(slot0, slot1)
	slot2 = slot0.contextData.chapterVO
	slot3 = slot2:getChapterSupportFleet()
	slot4 = {}

	if slot2:getChapterSupportFleet() then
		slot0:emit(LevelMediator2.ON_SUPPORT_SUBMARINE)
	else
		slot0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OPSubStrike,
			arg1 = ys.Battle.BattleConst.BattleScore.C,
			callback = slot1
		})
	end
end

slot4_0 = {
	[ChapterConst.KizunaJammingDodge] = "kizunaOperationSafe",
	[ChapterConst.KizunaJammingEngage] = "kizunaOperationDanger",
	[ChapterConst.StatusDay] = "HololiveDayBar",
	[ChapterConst.StatusNight] = "HololiveNightBar",
	[ChapterConst.StatusAirportUnderControl] = "AirportCaptureBar",
	[ChapterConst.StatusSunset] = "SunsetBar",
	[ChapterConst.StatusMaze1] = "MazeBar",
	[ChapterConst.StatusMaze2] = "MazeBar",
	[ChapterConst.StatusMaze3] = "MazeBar",
	[ChapterConst.StatusMissile1] = "MissileBar",
	[ChapterConst.StatusMissileInit] = "MissileWarningBar",
	[ChapterConst.StatusMissile1B] = "MissileBar",
	[ChapterConst.StatusMissileInitB] = "MissileWarningBar",
	[ChapterConst.StatusMusashiGame1] = "MusashiGameBar_1",
	[ChapterConst.StatusMusashiGame2] = "MusashiGameBar_2",
	[ChapterConst.StatusMusashiGame3] = "MusashiGameBar_3",
	[ChapterConst.StatusMusashiGame4] = "MusashiGameBar_4",
	[ChapterConst.StatusMusashiGame5] = "MusashiGameBar_5",
	[ChapterConst.StatusMusashiGame6] = "MusashiGameBar_6",
	[ChapterConst.StatusMusashiGame7] = "MusashiGameBar_7",
	[ChapterConst.StatusMusashiGame8] = "MusashiGameBar_8"
}

slot0_0.PopBar = function(slot0)
	local slot2, slot4, slot5, slot6
	slot2 = getProxy(ChapterProxy):getUpdatedExtraFlags(slot0.contextData.chapterVO.id)

	if not slot2 or #slot2 < 1 then
		return
	end

	slot4 = slot4_0[slot2[1]]

	if not slot4 then
		return
	end

	slot5, slot6 = slot0:GetSubView(slot4)

	if slot6 then
		slot5:Load()
	end

	slot5.buffer:PlayAnim()
end

slot0_0.updateTrait = function(slot0, slot1)
	local slot2
	slot2 = slot0.contextData.chapterVO

	for slot6, slot7 in pairs(slot2.cells) do
		if slot7.trait ~= ChapterConst.TraitNone then
			slot7.trait = slot1
		end
	end

	for slot6, slot7 in ipairs(slot2.champions) do
		if slot7.trait ~= ChapterConst.TraitNone then
			slot7.trait = slot1
		end
	end
end

slot0_0.CheckFleetChange = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6
	slot1 = slot0_1.contextData.chapterVO
	slot2 = slot1:GetActiveFleet()
	slot3 = _.detect(slot1.fleets, function (slot0)
		return not slot0:isValid()
	end)

	if slot3 then
		slot0_1:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpRetreat,
			id = slot3.id
		})

		if slot3:getFleetType() == TeamType.Normal then
			getProxy(ChapterProxy):StopAutoFight(ChapterConst.AUTOFIGHT_STOP_REASON.BATTLE_FAILED)
		end
	end

	if not slot2:isValid() then
		slot4 = slot1:getNextValidIndex()

		if slot4 > 0 then
			local slot5_1
			slot5_1 = slot1.fleets[slot4]

			slot6 = function()
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSwitch,
					id = slot5_1.id
				})
			end

			slot0_1:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("formation_switch_tip", slot5_1.name),
				onYes = slot6,
				onNo = slot6
			})
		end

		return true
	end

	return false
end

slot0_0.tryAutoTrigger = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1.contextData.chapterVO

	if slot0_1:DoBreakAction() then
		return
	end

	if slot0_1:CheckFleetChange() then
		return
	end

	return (function ()
		if slot3_1:checkAnyInteractive() then
			if not slot1_1 or slot3_1:IsAutoFight() then
				triggerButton(slot0_1.funcBtn)

				return true
			end
		elseif slot3_1:getRound() == ChapterConst.RoundEnemy then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpEnemyRound
			})

			return true
		elseif slot3_1:getRound() == ChapterConst.RoundPlayer then
			if not slot2_1 then
				slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
			end

			if slot3_1:IsAutoFight() then
				slot0_1:TryAutoFight()

				return true
			end
		end
	end)()
end

slot0_0.DoBreakAction = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2, slot3 = slot0_1:SafeCheck()

	if slot2 then
		local slot4_1
		slot4_1 = function(slot0_2)
			local slot1_2
			slot1_2 = nil

			seriesAsync({
				function (slot0)
					slot0_1:emit(LevelUIConst.ADD_MSG_QUEUE, slot0)
				end,
				function (slot0, slot1)
					slot1_2 = slot1

					ChapterOpCommand.PrepareChapterRetreat(slot0)
				end,
				function (slot0)
					existCall(slot0_2)
					existCall(slot1_2)
				end
			})
		end

		if slot3 == ChapterConst.ReasonVictory then
			seriesAsync({
				function (slot0)
					slot4_1(slot0)
				end,
				function (slot0)
					local slot1
					slot1 = slot1_1:getConfig("win_condition_display")
					slot1 = slot1 and #slot1 > 0 and slot1 .. "_tip"

					if slot1 and pg.gametip[slot1] then
						pg.TipsMgr.GetInstance():ShowTips(i18n(slot1))
					else
						pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_chapter_win"))
					end

					slot0()
				end
			})
		elseif slot3 == ChapterConst.ReasonDefeat then
			if slot1_1:getPlayType() == ChapterConst.TypeTransport then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_escort_lose"))
				slot4_1()
			else
				slot0_1:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("formation_invalide"),
					onYes = slot4_1,
					onClose = slot4_1
				})
			end
		elseif slot3 == ChapterConst.ReasonDefeatDefense then
			slot0_1:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("harbour_bomb_tip"),
				onYes = slot4_1,
				onClose = slot4_1
			})
		elseif slot3 == ChapterConst.ReasonVictoryOni then
			slot4_1()
		elseif slot3 == ChapterConst.ReasonDefeatOni then
			slot4_1()
		elseif slot3 == ChapterConst.ReasonDefeatBomb then
			slot4_1()
		elseif slot3 == ChapterConst.ReasonOutTime then
			slot0_1:emit(LevelMediator2.ON_TIME_UP)
		elseif slot3 == ChapterConst.ReasonActivityOutTime then
			slot0_1:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("battle_preCombatMediator_activity_timeout"),
				onYes = slot4_1,
				onClose = slot4_1
			})
		end

		return true
	end

	return slot2
end

slot0_0.SafeCheck = function(slot0)
	local slot1, slot2, slot6, slot8
	slot1 = slot0.contextData.chapterVO

	if slot1:existOni() then
		slot2 = slot1:checkOniState()

		if slot2 == 1 then
			return true, ChapterConst.ReasonVictoryOni
		elseif slot2 == 2 then
			return true, ChapterConst.ReasonDefeatOni
		else
			return false
		end
	elseif slot1:isPlayingWithBombEnemy() then
		if slot1:getBombChapterInfo().action_times * 2 <= slot1.roundIndex then
			return true, ChapterConst.ReasonDefeatBomb
		else
			return false
		end
	end

	slot2, slot3 = slot1:CheckChapterWin()

	if slot2 then
		return true, slot3
	end

	slot4, slot5 = slot1:CheckChapterLose()

	if slot4 then
		return true, slot5
	end

	if not slot1:inWartime() then
		return true, ChapterConst.ReasonOutTime
	end

	slot6 = slot1:GetBindActID()

	if not slot0.contextData.map:isRemaster() and slot6 ~= 0 then
		slot8 = getProxy(ActivityProxy):getActivityById(slot6)

		if not slot8 or slot8:isEnd() then
			return true, ChapterConst.ReasonActivityOutTime
		end
	end

	return false
end

slot0_0.TryAutoFight = function(slot0)
	local slot2, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot16, slot17, slot18, slot19, slot1_1, slot5_1
	slot1_1 = slot0.contextData.chapterVO
	slot2 = slot0.contextData.map

	if not slot1_1:IsAutoFight() then
		return
	end

	slot3 = slot1_1:GetAllEnemies()
	slot4 = _.detect(slot3, function (slot0)
		return ChapterConst.IsBossCell(slot0)
	end)
	slot5_1 = slot1_1:GetFleetOfDuty(tobool(slot4))

	if slot5_1 and slot5_1.id ~= slot1_1.fleet.id then
		slot0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpSwitch,
			id = slot5_1.id
		})
		slot0:tryAutoTrigger()

		return
	end

	if slot1_1:checkAnyInteractive() then
		slot0:tryAutoTrigger()

		return
	end

	slot6 = nil
	slot10 = "box_auto_pick"

	for slot10, slot11_1 in ipairs(slot1_1:getConfig(slot10)) do
		slot16 = ChapterConst.AttachSupply

		slot17 = function()
			local slot0, slot1, slot3
			slot0, slot1 = slot1_1:getFleetAmmo(slot5_1)

			if slot0 - slot1 < 3 then
				return {}
			else
				slot3 = slot1_1

				return underscore.filter(slot3:findChapterCells(slot11_1), function (slot0)
					return slot0.attachmentId > 0
				end)
			end
		end

		for slot16, slot17 in ipairs(underscore.filter(switch(slot11_1, {
			[ChapterConst.AttachBox] = function ()
				return slot1_1:findChapterCells(slot11_1)
			end,
			[slot16] = slot17
		}), function (slot0)
			return slot0.flag ~= ChapterConst.CellFlagDisabled
		end)) do
			slot18, slot19 = slot1_1:findPath(ChapterConst.SubjectPlayer, slot5_1.line, slot17)

			if slot18 < PathFinding.PrioObstacle then
				slot6 = slot6 or {}

				table.insert(slot6, {
					target = slot17,
					priority = slot18,
					path = slot19
				})
			end
		end

		if slot6 then
			table.sort(slot6, CompareFuncs({
				function (slot0)
					return slot0.priority
				end
			}))

			break
		end
	end

	if not slot6 then
		local slot7_1
		if slot4 then
			slot7_1, slot8 = slot1_1:FindBossPath(slot5_1.line, slot4)
			slot9 = {}
			slot10 = nil

			for slot14, slot15 in ipairs(slot8) do
				table.insert(slot9, slot15)

				if slot1_1:existEnemy(ChapterConst.SubjectPlayer, slot15.row, slot15.column) then
					slot7_1 = slot14
					slot10 = slot15

					break
				end
			end

			slot12 = {}
			slot13 = slot10 or slot4
			slot12.target = slot13
			slot12.priority = slot7_1 or 0
			slot12.path = slot9
			slot6 = {
				slot12
			}
		else
			slot6 = underscore.map(slot3, function (slot0)
				local slot1, slot2
				slot1, slot2 = slot1_1:findPath(ChapterConst.SubjectPlayer, slot5_1.line, slot0)

				return {
					target = slot0,
					priority = slot1,
					path = slot2
				}
			end)

			slot7_1 = function(slot0)
				local slot2
				slot1 = slot0.target
				slot2 = pg.expedition_data_template[slot1.attachmentId]

				assert(slot2, "expedition_data_template not exist: " .. slot1.attachmentId)

				if slot1.flag == ChapterConst.CellFlagDisabled then
					return 0
				end

				return ChapterConst.EnemyPreference[slot2.type]
			end

			if slot1_1.id == 1604 then
				table.sort(slot6, CompareFuncs({
					function (slot0)
						return slot0.priority < PathFinding.PrioObstacle and 0 or 1
					end,
					function (slot0)
						return -slot7_1(slot0)
					end,
					function (slot0)
						return slot0.priority
					end,
					function (slot0)
						return slot0.target.row
					end,
					function (slot0)
						return -slot0.target.column
					end
				}))
			else
				table.sort(slot6, CompareFuncs({
					function (slot0)
						return slot0.priority < PathFinding.PrioObstacle and 0 or 1
					end,
					function (slot0)
						return -slot7_1(slot0)
					end,
					function (slot0)
						return slot0.priority
					end
				}))
			end
		end
	end

	if slot6 and #slot6 > 0 and slot6[1].priority < PathFinding.PrioObstacle then
		slot7 = slot6[1].target

		slot0:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpMove,
			id = slot5_1.id,
			arg1 = slot7.row,
			arg2 = slot7.column
		})
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_errors_tip"))
		getProxy(ChapterProxy):SetChapterAutoFlag(slot1_1.id, false)
	end
end

slot0_0.popStageStrategy = function(slot0)
	local slot1
	slot1 = slot0.rightStage:Find("event/collapse")

	if slot1.anchoredPosition.x <= 1 then
		triggerButton(slot1)
	end
end

slot0_0.UpdateAutoFightPanel = function(slot0)
	if slot0.contextData.chapterVO:CanActivateAutoFight() then
		if not slot0.autoFightPanel then
			slot0.autoFightPanel = LevelStageAutoFightPanel.New(slot0.rightStage:Find("event/collapse"), slot0.event, slot0.contextData)

			slot0.autoFightPanel:Load()

			slot0.autoFightPanel.isFrozen = slot0.isFrozen
		end

		slot0.autoFightPanel.buffer:Show()
	elseif slot0.autoFightPanel then
		slot0.autoFightPanel.buffer:Hide()
	end
end

slot0_0.UpdateAutoFightMark = function(slot0)
	if not slot0.autoFightPanel then
		return
	end

	slot0.autoFightPanel.buffer:UpdateAutoFightMark()
end

slot0_0.DestroyAutoFightPanel = function(slot0)
	if not slot0.autoFightPanel then
		return
	end

	slot0.autoFightPanel:Destroy()

	slot0.autoFightPanel = nil
end

slot0_0.DestroyToast = function(slot0)
	if not slot0.toastPanel then
		return
	end

	slot0.toastPanel:Destroy()

	slot0.toastPanel = nil
end

slot0_0.Toast = function(slot0_1)
	local slot1, slot2
	slot0_1:DestroyToast()

	slot1 = table.remove(slot0_1.toastQueue, 1)

	if not slot1 then
		return
	end

	slot0_1.toastPanel = slot1.Class.New(slot0_1)
	slot2 = slot0_1.toastPanel

	slot2:Load()

	slot0_1.toastPanel.contextData.settings = slot1
	slot2 = slot0_1.toastPanel.buffer

	slot2:Play(function ()
		slot0_1:Toast()
	end)
end

slot0_0.HandleShowMsgBox = function(slot0, slot1)
	pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1)
end

return slot0_0
