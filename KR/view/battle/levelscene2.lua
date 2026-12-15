local slot0_0, slot1_0, slot2_0
slot0_0 = class("LevelScene2", import("..base.BaseUI"))
slot1_0 = 0.5

if Application.isEditor then
	chapter_skip_battle = PlayerPrefs.GetInt("chapter_skip_battle") or 0

	switch_chapter_skip_battle = function()
		chapter_skip_battle = 1 - chapter_skip_battle

		PlayerPrefs.SetInt("chapter_skip_battle", chapter_skip_battle)
		PlayerPrefs.Save()
		pg.TipsMgr:GetInstance():ShowTips(chapter_skip_battle == 1 and "已开启战斗跳略" or "已关闭战斗跳略")
	end
end

slot2_0 = {
	vanguard = 1,
	submarine = 3,
	main = 2
}

slot0_0.getUIName = function(slot0)
	return "LevelUI2"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2, slot4, slot5, slot7
	slot0_1.maps = getProxy(ChapterProxy):getMaps()
	slot2 = slot0_1.maps
	slot4 = slot2[slot0_1:selectMap(slot2)]
	slot5 = slot4:getConfig("bg")

	if slot5 and #slot5 > 0 then
		GetSpriteFromAtlasAsync("levelmap/" .. slot4.getConfig(slot4, "bg"), "", slot1_1)
	elseif slot4.getConfig(slot4, "animtor") == 1 then
		local slot6_1
		slot6_1 = slot4:getConfig("ani_name")
		slot7 = PoolMgr.GetInstance()

		slot7:GetUI(slot6_1, true, function (slot0)
			slot0:SetActive(false)

			slot0_1.tornadoTF = slot0
			slot0_1.aniName = slot6_1

			slot1_1()
		end)
	end
end

slot0_0.init = function(slot0)
	local slot1
	slot0.tweens = {}
	slot0.topPanel = slot0:findTF("top")
	slot0.topChapter = slot0:findTF("top_chapter", slot0.topPanel)
	slot0.leftChapter = slot0:findTF("main/left_chapter")
	slot0.leftCanvasGroup = slot0.leftChapter:GetComponent(typeof(CanvasGroup))
	slot0.rightChapter = slot0:findTF("main/right_chapter")
	slot0.rightCanvasGroup = slot0.rightChapter:GetComponent(typeof(CanvasGroup))
	slot0.topStage = slot0:findTF("top_stage", slot0.topPanel)
	slot0.bottomStage = slot0:findTF("bottom_stage", slot0.topPanel)
	slot0.leftStage = slot0:findTF("left_stage", slot0.topPanel)
	slot0.rightStage = slot0:findTF("right_stage", slot0.topPanel)
	slot0.chapterPanel = slot0:findTF("stage_info", slot0.topPanel)
	slot0.rescueSelect = slot0:findTF("rescue_select", slot0.topPanel)
	slot0.funcBtn = slot0:findTF("func_button", slot0.bottomStage)
	slot0.retreatBtn = slot0:findTF("retreat_button", slot0.bottomStage)
	slot0.resetBtn = slot0:findTF("reset_button", slot0.bottomStage)
	slot0.strategyInfo = slot0:findTF("strategy_info", slot0.topPanel)
	slot0.ambushInfo = slot0:findTF("ambush_info", slot0.topPanel)
	slot0.fleetSelect = slot0:findTF("fleet_select", slot0.topPanel)
	slot0.fleetEdit = slot0:findTF("fleet_select", slot0.topPanel)
	slot0.switchBtn = slot0:findTF("switch_button", slot0.bottomStage)
	slot0.repairWindow = slot0:findTF("repair_window", slot0.topPanel)
	slot0.shamShopBtn = slot0:findTF("btn_sham_shop", slot0.rightStage)
	slot0.damageText = slot0:findTF("damage", slot0.topPanel)
	slot0.mapHelpBtn = slot0:findTF("help_button", slot0.topPanel)
	slot0.avoidText = slot0:findTF("text_avoid", slot0.topPanel)
	slot0.moveDownText = slot0:findTF("text_move_down", slot0.topPanel)
	slot0.commanderTinkle = slot0:findTF("neko_tinkle", slot0.topPanel)
	slot0.remasterWindow = slot0:findTF("remaster_window", slot0.topPanel)
	slot0.panelBarrier = slot0:findTF("panel_barrier", slot0.rightStage)
	slot0.spResult = slot0:findTF("sp_result", slot0.topPanel)
	slot0.chapterName = slot0:findTF("title_chapter/name", slot0.topChapter)
	slot0.chapterNoTitle = slot0:findTF("title_chapter/chapter", slot0.topChapter)

	setActive(slot0.topChapter, true)
	setActive(slot0.leftChapter, true)
	setActive(slot0.rightChapter, true)
	setActive(slot0.topStage, true)
	setActive(slot0.leftStage, true)
	setActive(slot0.bottomStage, true)
	setActive(slot0.rightStage, true)
	setActive(slot0.chapterPanel, false)
	setActive(slot0.rescueSelect, false)
	setActive(slot0.strategyInfo, false)
	setActive(slot0.ambushInfo, false)
	setActive(slot0.fleetSelect, false)
	setActive(slot0.fleetEdit, false)
	setActive(slot0.repairWindow, false)
	setActive(slot0.damageText, false)
	setActive(slot0.mapHelpBtn, false)
	setActive(slot0.commanderTinkle, false)
	setActive(slot0.remasterWindow, false)
	setActive(slot0.panelBarrier, false)
	setActive(slot0.spResult, false)
	setAnchoredPosition(slot0.leftChapter, {
		x = 0
	})
	setAnchoredPosition(slot0.rightChapter, {
		x = 0
	})
	setAnchoredPosition(slot0.topChapter, {
		y = 0
	})
	setAnchoredPosition(slot0.topStage, {
		y = slot0.topStage.rect.height
	})
	setAnchoredPosition(slot0.bottomStage, {
		y = -slot0.bottomStage.rect.height
	})
	setAnchoredPosition(slot0.rightStage, {
		x = slot0.rightStage.rect.width + 200
	})
	setAnchoredPosition(slot0.leftStage, {
		x = -slot0.leftStage.rect.width - 200
	})

	slot0.map = slot0:findTF("map")
	slot0.mapWidth = 1920
	slot0.mapHeight = 1440
	slot0.UIFXList = slot0:findTF("map/UI_FX_list")
	slot1 = slot0.UIFXList:GetComponentsInChildren(typeof(Renderer))

	for slot5 = 0, slot1.Length - 1 do
		slot1[slot5].sortingOrder = -1
	end

	slot0.float = slot0:findTF("float")
	slot0.clouds = slot0:findTF("clouds", slot0.float)
	slot0.chapters = slot0:findTF("levels", slot0.float)
	slot0.chapterTpl = slot0:findTF("level_tpl", slot0.float)
	slot0.escortChapters = slot0:findTF("escort_levels", slot0.float)
	slot0.escortChapterTpl = slot0:findTF("escort_level_tpl", slot0.float)
	slot0.resources = slot0:findTF("resources")
	slot0.shipTpl = slot0:findTF("ship_tpl", slot0.resources)
	slot0.subTpl = slot0:findTF("sub_tpl", slot0.resources)
	slot0.transportTpl = slot0:findTF("transport_tpl", slot0.resources)
	slot0.transportTargetTpl = slot0:findTF("transport_target_tpl", slot0.resources)
	slot0.enemyTpl = slot0:findTF("enemy_tpl", slot0.resources)

	setText(slot0:findTF("fighting/Text", slot0.enemyTpl), i18n("ui_word_levelui2_inevent"))

	slot0.deadTpl = slot0:findTF("dead_tpl", slot0.resources)
	slot0.boxTpl = slot0:findTF("box_tpl", slot0.resources)
	slot0.supplyTpl = slot0:findTF("supply_tpl", slot0.resources)
	slot0.rivalTpl = slot0:findTF("rival_tpl", slot0.resources)
	slot0.championTpl = slot0:findTF("champion_tpl", slot0.resources)
	slot0.oniTpl = slot0:findTF("oni_tpl", slot0.resources)
	slot0.spineTpl = slot0:findTF("spine_tpl", slot0.resources)
	slot0.oniTargetTpl = slot0:findTF("oni_target_tpl", slot0.resources)
	slot0.bombEnemyTpl = slot0:findTF("bomb_enemy_tpl", slot0.resources)
	slot0.arrowTarget = slot0:findTF("arrow_target", slot0.resources)

	setActive(slot0.arrowTarget, false)

	slot0.btnSpecial = slot0:findTF("event_btns/event_container/btn_special", slot0.rightChapter)
	slot0.dailyBtn = slot0:findTF("event_btns/event_container/daily_button", slot0.rightChapter)
	slot0.activityBtn = slot0:findTF("event_btns/activity_btn", slot0.rightChapter)
	slot0.shamBtn = slot0:findTF("event_btns/event_container/sham_button", slot0.rightChapter)
	slot0.ptTotal = slot0:findTF("event_btns/pt_text", slot0.rightChapter)
	slot0.ticketTxt = slot0:findTF("event_btns/tickets/Text", slot0.rightChapter)
	slot0.actExchangeShopBtn = slot0:findTF("event_btns/btn_exchange", slot0.rightChapter)
	slot0.mirrorBtn = slot0:findTF("event_btns/event_container/btn_mirror", slot0.rightChapter)
	slot0.countDown = slot0:findTF("event_btns/count_down", slot0.rightChapter)
	slot0.eventContainer = slot0:findTF("event_btns/event_container", slot0.rightChapter)
	slot0.actExtraRank = slot0:findTF("event_btns/act_extra_rank", slot0.rightChapter)
	slot0.btnPrev = slot0:findTF("btn_prev", slot0.leftChapter)
	slot0.btnPrevCol = slot0:findTF("btn_prev/prev_image", slot0.leftChapter)
	slot0.militaryExerciseBtn = slot0:findTF("event_btns/event_container/btn_pvp", slot0.rightChapter)
	slot0.escortBtn = slot0:findTF("event_btns/event_container/btn_escort", slot0.rightChapter)
	slot0.signalBtn = slot0:findTF("btn_signal", slot0.rightChapter)
	slot0.scenario = slot0:findTF("btn_scenario", slot0.leftChapter)
	slot0.eliteBtn = slot0:findTF("buttons/btn_elite", slot0.leftChapter)
	slot0.normalBtn = slot0:findTF("buttons/btn_normal", slot0.leftChapter)
	slot0.remasterBtn = slot0:findTF("buttons/btn_remaster", slot0.leftChapter)
	slot0.btnNext = slot0:findTF("btn_next", slot0.rightChapter)
	slot0.btnNextCol = slot0:findTF("btn_next/next_image", slot0.rightChapter)
	slot0.escortBar = slot0:findTF("escort_bar", slot0.leftChapter)
	slot0.eliteQuota = slot0:findTF("elite_quota", slot0.leftChapter)
	slot0.remasterTipTF = slot0:findTF("tip", slot0.remasterBtn)
	slot0.actNormalBtn = slot0:findTF("buttons/btn_act_normal/bg", slot0.leftChapter)

	setActive(slot0.actNormalBtn.parent, false)

	slot0.actEliteBtn = slot0:findTF("buttons/btn_act_elite/bg", slot0.leftChapter)

	setActive(slot0.actEliteBtn.parent, false)

	slot0.actExtraBtn = slot0:findTF("buttons/btn_act_extra/bg", slot0.leftChapter)
	slot0.actExtraBtnAnim = slot0:findTF("usm", slot0.actExtraBtn)

	setActive(slot0.chapters, true)
	setActive(slot0.chapterTpl, false)
	setActive(slot0.escortChapters, true)
	setActive(slot0.escortChapterTpl, false)
	setActive(slot0.clouds, true)
	setActive(slot0.resources, false)
	setActive(slot0.btnSpecial, true)
	setActive(slot0.scenario, false)
	setActive(slot0.eliteQuota, false)
	setActive(slot0.signalBtn, false)

	slot0.resChapter = slot0:findTF("resources", slot0.topChapter)
	slot0.resPanel = PlayerResource.New()

	slot0.resPanel:setParent(slot0.resChapter, false)

	slot0.resStage = slot0:findTF("resources", slot0.topStage)
	slot0.resPanel1 = PlayerResource.New()

	slot0.resPanel1:setParent(slot0.resStage, false)

	slot0.levelCamIndices = 1
	slot2 = GameObject.Find("LevelCamera").transform
	slot0.levelCam = slot2:GetComponent(typeof(Camera))
	slot0.uiMain = slot2:Find("Canvas/UIMain")

	setActive(slot0.uiMain, false)

	GetOrAddComponent(slot0.uiMain, typeof(Image)).color = Color.New(0, 0, 0, 0.5)
	slot0.levelGrid = slot0.uiMain:Find("LevelGrid")

	setActive(slot0.levelGrid, true)
	RemoveComponent(slot0.levelGrid, typeof(Image))

	slot0.dragLayer = slot0.levelGrid:Find("DragLayer") or cloneTplTo(slot0.levelGrid, slot0.levelGrid, "DragLayer")
	slot0.dragLayer.localEulerAngles = Vector3.zero
	slot0.uiCam = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
	slot0.frozenCount = 0
	slot0.canvasGroup = slot0.topPanel:GetComponent("CanvasGroup")
	slot0.canvasGroup.blocksRaycasts = not slot0.canvasGroup.blocksRaycasts
	slot0.canvasGroup.blocksRaycasts = not slot0.canvasGroup.blocksRaycasts

	slot0:updateClouds()

	slot0.helpPage = slot0:findTF("help_page", slot0.topPanel)
	slot0.helpImage = slot0:findTF("icon", slot0.helpPage)
	slot0.helpBtn = slot0:findTF("help_button", slot0.bottomStage)

	setActive(slot0.helpPage, false)

	slot0.contextData.huntingRangeVisibility = 2
	slot0.mapItemTimer = {}
	slot0.commanderFormationPanel = CmdLevelFormationPanel.New(slot0:findTF("top/commander_panel"))

	slot0.commanderFormationPanel:attach(slot0)

	slot0.bombPanel = slot0.rightStage:Find("bomb_panel")
end

slot0_0.updateBattleActivitys = function(slot0, slot1)
	slot0.battleActivitys = slot1
end

slot0_0.updateBattleActivity = function(slot0, slot1)
	slot2 = Map.New({
		id = slot1
	})
	slot0.battleActivity = slot0.battleActivitys[1]
	slot3 = slot2:getConfig("on_activity")

	if slot2:getConfig("on_activity") ~= 0 then
		for slot7, slot8 in ipairs(slot0.battleActivitys) do
			if slot8.id == slot3 then
				slot0.battleActivity = slot8

				break
			end
		end
	end
end

slot0_0.updatePtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1

	slot0.updateActivityRes(slot0)
end

slot0_0.updateActivityRes = function(slot0)
	local slot1, slot2
	slot1 = findTF(slot0.ptTotal, "Text")
	slot2 = findTF(slot0.ptTotal, "icon/Image")

	if slot1 and slot2 and slot0.ptActivity then
		setText(slot1, "x" .. slot0.ptActivity.data1)
		GetImageSpriteFromAtlasAsync(pg.item_data_statistics[id2ItemId(tonumber(slot0.ptActivity:getConfig("config_id")))].icon, "", slot2, true)
	end
end

slot0_0.updateBossBattleAct = function(slot0, slot1)
	slot0.bossBattleActivity = slot1

	if slot0.activityBossBattlePanel then
		slot0.activityBossBattlePanel:update(slot0.bossBattleActivity)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9
	slot0_1.openedCommanerSystem = not LOCK_COMMANDER and pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "CommandRoomMediator")

	onButton(slot0_1, slot0_1:findTF("back_button", slot0_1.topStage), function ()
		local slot0
		slot0 = slot0_1.contextData.chapterVO

		if slot0 and slot0:getDataType() == ChapterConst.TypeGuild then
			slot0_1:emit(slot0_0.ON_BACK)

			return
		end

		slot0_1:switchToMap()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1:findTF("back_button", slot0_1.topChapter), function ()
		local slot0
		slot0 = slot0_1.contextData.map

		if slot0 and (slot0:isActivity() or slot0:isEscort()) then
			slot0_1:emit(LevelMediator2.ON_SWITCH_NORMAL_MAP)

			return
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnSpecial, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_EVENT_SCENE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.contextData.chapterVO

		if slot0 then
			slot1 = slot0:getDataType()

			if slot1 == ChapterConst.TypeSham then
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("sham_battle_help_tip")
				})
			elseif slot1 == ChapterConst.TypeGuild then
				slot0_1:HandleShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = i18n("guild_battle_help_tip")
				})
			elseif slot1 == ChapterConst.TypeNone then
				if slot0:existCoastalGunNoMatterLiveOrDead() then
					slot0_1:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = i18n("levelScene_coastalgun_help_tip")
					})
				elseif slot0:existOni() then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowHelpWindow({
						helps = i18n("levelScene_sphunt_help_tip")
					})
				elseif slot0:isPlayingWithBombEnemy() then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowHelpWindow({
						helps = i18n("levelScene_bomb_help_tip")
					})
				elseif pg.map_event_list[slot0.id] and pg.map_event_list[slot0.id].help_pictures and next(pg.map_event_list[slot0.id].help_pictures) ~= nil then
					slot2 = {
						disableScroll = true,
						pageMode = true,
						defaultpage = 1,
						ImageMode = true,
						windowSize = {
							x = 836,
							y = 740
						},
						windowPos = {
							y = 15
						},
						helpSize = {
							x = 836,
							y = 660
						}
					}

					for slot6, slot7 in pairs(pg.map_event_list[slot0.id].help_pictures) do
						table.insert(slot2, {
							icon = {
								path = "",
								atlas = slot7
							}
						})
					end

					slot0_1:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = slot2
					})
				else
					slot0_1:HandleShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = pg.gametip.help_level_ui.tip
					})
				end
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.scenario, function ()
		local slot0
		slot0 = nil

		for slot4, slot5 in pairs(slot0_1.maps) do
			if slot5:isUnlock() and slot5:getMapType() == Map.SCENARIO then
				slot0 = slot5.id
			end
		end

		slot0_1:setMap(slot0)
	end)
	onButton(slot0_1, slot0_1.dailyBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		DailyLevelProxy.dailyLevelId = nil

		slot0_1:emit(LevelMediator2.ON_DAILY_LEVEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.militaryExerciseBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_MILITARYEXERCISE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shamBtn, function ()
		local slot0, slot1
		if slot0_1:isfrozen() then
			return
		end

		slot0, slot1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "ShamPreCombatMediator")

		if slot0 then
			slot0_1:emit(LevelMediator2.ON_OPEN_SHAM)
		else
			pg.TipsMgr:GetInstance():ShowTips(slot1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.retreatBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.contextData.chapterVO
		slot1 = "levelScene_whether_to_retreat"

		if slot0:existOni() then
			slot1 = "levelScene_oni_retreat"
		elseif slot0:isPlayingWithBombEnemy() then
			slot1 = "levelScene_bomb_retreat"
		elseif slot0:getPlayType() == ChapterConst.TypeTransport then
			slot1 = "levelScene_escort_retreat"
		end

		slot0_1:HandleShowMsgBox({
			content = i18n(slot1),
			onYes = function ()
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end
		})
	end, SFX_UI_WEIGHANCHOR_WITHDRAW)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.contextData.chapterVO
		slot1 = slot0:getDataType()

		if slot1 == ChapterConst.TypeSham then
			slot0_1:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
		elseif slot1 == ChapterConst.TypeNone then
			slot2 = slot0:getNextValidIndex()

			if slot2 > 0 then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSwitch,
					id = slot0.fleets[slot2].id
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("formation_switch_failed"))
			end
		elseif slot1 == ChapterConst.TypeGuild then
			slot0_1:emit(LevelMediator2.ON_OPEN_GUILD_PRE_COMABT)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.funcBtn, function ()
		local slot0, slot1, slot3, slot5, slot6, slot7, slot10, slot2_2, slot4_2
		slot0 = slot0_1.contextData.chapterVO
		slot1 = slot0:getDataType()

		if not slot0:inWartime() then
			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_time_out"))

			return
		end

		slot2_2 = slot0.fleet
		slot3 = slot2_2.line
		slot4_2 = slot0:getChapterCell(slot3.row, slot3.column)
		slot5 = false

		if slot0:existChampion(slot3.row, slot3.column) then
			slot5 = true

			if chapter_skip_battle == 1 then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSkipBattle,
					id = slot2_2.id
				})
			else
				slot0_1:emit(LevelMediator2.ON_STAGE)
			end
		elseif slot4_2.attachment == ChapterConst.AttachAmbush and slot4_2.flag == 2 then
			local slot6_2
			slot6_2 = nil
			slot6_2 = coroutine.wrap(function ()
				slot0_1:doAmbushWarning(slot6_2)
				coroutine.yield()
				slot0_1:displayAmbushInfo(slot6_2)
				coroutine.yield()
			end)

			slot6_2()

			slot5 = true
		elseif Application.isEditor and (slot4_2.attachment == ChapterConst.AttachEnemy or slot4_2.attachment == ChapterConst.AttachElite or slot4_2.attachment == ChapterConst.AttachAmbush or slot4_2.attachment == ChapterConst.AttachRival or slot4_2.attachment == ChapterConst.AttachBoss) and chapter_skip_battle == 1 then
			if slot4_2.flag == 0 then
				slot5 = true

				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSkipBattle,
					id = slot2_2.id
				})
			end
		elseif slot4_2.attachment == ChapterConst.AttachEnemy or slot4_2.attachment == ChapterConst.AttachElite or slot4_2.attachment == ChapterConst.AttachAmbush or slot4_2.attachment == ChapterConst.AttachBoss then
			if slot4_2.flag == 0 then
				slot5 = true

				slot0_1:emit(LevelMediator2.ON_STAGE)
			end
		elseif slot4_2.attachment == ChapterConst.AttachBox then
			if slot4_2.flag == 0 then
				slot5 = true

				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpBox,
					id = slot2_2.id
				})
			end
		elseif slot4_2.attachment == ChapterConst.AttachSupply and slot4_2.attachmentId > 0 then
			slot5 = true
			slot6, slot7 = slot0:getFleetAmmo(slot0.fleet)

			if slot7 < slot6 then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpSupply,
					id = slot2_2.id
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("level_ammo_enough"))
			end
		elseif slot4_2.attachment == ChapterConst.AttachStory then
			local slot8_2, slot9_2
			slot5 = true
			slot6 = pg.StoryMgr:GetInstance():GetStoryByName("index")
			slot7 = pg.map_event_template[slot4_2.attachmentId].memory
			slot8_2 = pg.map_event_template[slot4_2.attachmentId].gametip

			if slot7 == 0 then
				return
			end

			slot9_2 = slot6[slot7]
			slot10 = pg.ConnectionMgr.GetInstance()

			slot10:Send(11017, {
				story_id = slot7
			}, 11018, function (slot0)
			end)
			pg.StoryMgr:GetInstance():Play(slot9_2, function ()
				local slot0, slot1, slot2
				slot0 = pg.StoryMgr:GetInstance():getSelectedOptions()
				slot1 = slot0 and (slot0[1] or 1) or 1

				if slot4_2.flag == 0 then
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpStory,
						id = slot2_2.id,
						arg1 = slot1
					})
				end

				if slot8_2 ~= "" then
					slot2 = nil

					for slot6, slot7 in pairs(pg.memory_template) do
						if slot7.story == slot9_2 then
							slot2 = slot7.title
						end
					end

					pg.TipsMgr:GetInstance():ShowTips(i18n(slot8_2, slot2))
				end
			end)
		elseif slot4_2.attachment == ChapterConst.AttachRival then
			if slot4_2.flag == 0 then
				slot5 = true

				if slot2_2:isValid() then
					slot0_1:emit(LevelMediator2.ON_PVP, slot4_2.rival)
				else
					slot0_1:HandleShowMsgBox({
						modal = true,
						content = i18n("formation_reform_tip"),
						onYes = function ()
							slot0_1:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
						end
					})
				end
			end
		elseif slot4_2.attachment == ChapterConst.AttachAreaBoss and slot4_2.flag == 0 then
			slot5 = true

			slot0_1:emit(LevelMediator2.ON_OPEN_GUILD_PRE_COMABT)
		end

		if not slot5 then
			if slot0:getRound() == ChapterConst.RoundEnemy then
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpEnemyRound
				})
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("level_click_to_move"))
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		local slot0
		slot0 = slot0_1.contextData.chapterVO:getDataType()

		if slot0 == ChapterConst.TypeSham then
			if ChapterConst.ShamResetCountLimit <= slot0_1.contextData.chapterVO.shamResetCount then
				pg.TipsMgr.GetInstance():ShowTips(i18n("sham_reset_err_limit"))

				return
			end

			if slot0_1.contextData.chapterVO.active then
				slot0_1:HandleShowMsgBox({
					modal = true,
					content = i18n("sham_reset_confirm"),
					onYes = function ()
						slot0_1:emit(LevelMediator2.ON_OP, {
							type = ChapterConst.OpRetreat
						})
					end
				})
			else
				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end
		elseif slot0 == ChapterConst.TypeGuild and slot0_1.contextData.chapterVO.active then
			slot0_1:HandleShowMsgBox({
				modal = true,
				content = i18n("sham_reset_confirm"),
				onYes = function ()
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.normalBtn:Find("bg"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:setMap(slot0_1.contextData.map:getBindMap())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.eliteBtn:Find("bg"), function ()
		local slot1
		if slot0_1:isfrozen() then
			return
		end

		if slot0_1.contextData.map:getBindMap() == 0 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unusable"))

			slot1 = getProxy(ChapterProxy):getUseableMaxEliteMap()

			if slot1 then
				slot0_1:setMap(slot1.configId)
				pg.TipsMgr:GetInstance():ShowTips(i18n("elite_warp_to_latest_map"))
			end
		elseif slot0_1.contextData.map:isEliteEnabled() then
			slot0_1:setMap(slot0_1.contextData.map:getBindMap())
		else
			pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unsatisfied"))
		end
	end, SFX_UI_WEIGHANCHOR_HARD)
	onButton(slot0_1, slot0_1.remasterBtn:Find("bg"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:displayRemasterPanel()
		getProxy(ChapterProxy):setRemasterTip(false)
		SetActive(slot0_1.remasterTipTF, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shamShopBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_SHAM_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.escortBtn, function ()
		local slot0, slot1, slot4
		if slot0_1:isfrozen() then
			return
		end

		slot0, slot1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "Escort")

		if not slot0 then
			pg.TipsMgr:GetInstance():ShowTips(slot1)

			return
		end

		if not slot0_1.contextData.map:isEscort() then
			slot4 = getProxy(ChapterProxy).escortMaps

			if #slot4 == 0 or _.any(slot4, function (slot0)
				return slot0:shouldFetch()
			end) then
				slot0_1:emit(LevelMediator2.ON_FETCH_ESCORT)
			else
				slot0_1:setMap(slot4[1].id)
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.signalBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:displaySignalPanel()
	end, SFX_PANEL)

	slot1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "EventMediator")

	setActive(slot0_1:findTF("lock", slot0_1.btnSpecial), not slot1)
	setGray(slot0_1.btnSpecial, not slot1, true)

	slot2 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "DailyLevelMediator")

	setActive(slot0_1:findTF("lock", slot0_1.dailyBtn), not slot2)
	setGray(slot0_1.dailyBtn, not slot2, true)

	slot3 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "MilitaryExerciseMediator")

	setActive(slot0_1:findTF("lock", slot0_1.militaryExerciseBtn), not slot3)
	setGray(slot0_1.militaryExerciseBtn, not slot3, true)

	if OPEN_ESCORT then
		slot4 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "Escort")

		setActive(slot0_1:findTF("lock", slot0_1.escortBtn), not slot4)
		setGray(slot0_1.escortBtn, not slot4, true)
		setActive(slot0_1.escortBtn, true)
	else
		setActive(slot0_1.escortBtn, false)
	end

	slot4 = getProxy(ChapterProxy)
	slot5 = slot4:getShamChapter()
	slot6 = not ChapterConst.ActivateMirror and slot5:isOpen()

	setActive(slot0_1.shamBtn, slot6)

	if slot6 then
		setText(slot0_1.findTF(slot0_1, "day", slot0_1.shamBtn), slot5.getRestDays(slot5))
	end

	slot7 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "ShamPreCombatMediator")

	setActive(slot0_1:findTF("lock", slot0_1.shamBtn), not slot7)
	setGray(slot0_1.shamBtn, not slot7, true)
	slot0_1:emit(LevelMediator2.ON_EVENT_LIST_UPDATE)

	if slot0_1.contextData.editEliteChapter then
		slot0_1.displayFleetEdit(slot0_1, slot0_1.contextData.editEliteChapter)

		slot0_1.contextData.editEliteChapter = nil
	end

	slot9 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

	for slot13, slot14 in ipairs(slot9.children) do
		slot14.onRemoved = function()
			slot0_1:onSubLayerClose()
		end
	end

	if #slot9.children > 0 then
		slot0_1.onSubLayerOpen(slot0_1)
	else
		slot0_1.onSubLayerClose(slot0_1)
	end

	if not LOCK_SUBMARINE and not slot0_1.contextData.isSwitchToChapter then
		slot0_1.tryPlaySubGuide(slot0_1)
	end

	slot0_1.triggerCommanderPanel(slot0_1)

	if slot0_1.contextData.selectedChapterVO then
		slot0_1.displayFleetSelect(slot0_1, slot0_1.contextData.selectedChapterVO)
	end

	if slot4.ifShowRemasterTip(slot4) then
		SetActive(slot0_1.remasterTipTF, true)
	else
		SetActive(slot0_1.remasterTipTF, false)
	end
end

slot0_0.tryPlaySubGuide = function(slot0)
	local slot2, slot9
	slot1 = false

	if slot0.subRefreshCount > 0 and slot0.player.level >= 20 then
		slot2 = getProxy(ChapterProxy)
		slot3 = slot2:getChapterById(304)

		if not pg.StoryMgr:GetInstance():IsPlayed("NG001") and slot3.isClear(slot3) then
			if slot2.getActiveChapter(slot2) then
				slot0.emit(slot0, LevelMediator2.ON_OP, {
					type = ChapterConst.OpRetreat
				})
			end

			if slot0.contextData.map:isActivity() then
				slot0.emit(slot0, LevelMediator2.ON_SWITCH_NORMAL_MAP)
			end

			slot1 = true

			pg.StoryMgr:GetInstance():PlayGuide("NG001")
		end
	end

	if not slot1 and not pg.StoryMgr:GetInstance():IsPlayed("NG002") then
		slot2 = getProxy(TaskProxy):getTaskById(10302)
		slot3 = getProxy(FleetProxy):getFleetById(11)

		if slot2 and slot2.isFinish(slot2) and not slot2.isReceive(slot2) and slot3.isEmpty(slot3) then
			if getProxy(ChapterProxy):getActiveChapter() then
				slot0.switchToMap(slot0)
			end

			slot6 = getProxy(BayProxy)
			slot6 = pg.StoryMgr
			slot6 = slot6:GetInstance()
			slot7 = slot6
			slot6 = slot6.PlayGuide
			slot8 = "NG002"
			slot9 = _.any(slot6:getShips(), function (slot0)
				return slot0 and slot0.configId == 308031
			end) and {
				2
			}

			slot6(slot7, slot8, slot9 or {
				2,
				1
			})

			slot1 = true
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	local slot2
	if slot0.isfrozen(slot0) or isActive(slot0.ambushInfo) then
		return
	end

	playSoundEffect(SFX_CANCEL)

	for slot5, slot6 in pairs({
		strategyPanel = "hideStrategyInfo",
		levelInfoPanel = "hideChapterPanel",
		remasterPanel = "hideRemasterPanel",
		signalPanel = "hideSignalPanel",
		levelFleetPanel = "hideFleetSelect",
		repairPanel = "hideRepairWindow"
	}) do
		if slot0[slot5] and slot0[slot5]._go and isActive(slot0[slot5]._go) then
			slot0[slot6](slot0)

			return
		end
	end

	if isActive(slot0.fleetEdit) then
		slot0.hideFleetEdit(slot0)

		return
	end

	if isActive(slot0.helpPage) then
		setActive(slot0.helpPage, false)

		return
	end

	slot2 = slot0.contextData.chapterVO

	if slot2 and slot2.getDataType(slot2) ~= ChapterConst.TypeGuild then
		slot0.switchToMap(slot0)

		return
	end

	triggerButton(slot0.findTF(slot0, "back_button", slot0.topChapter))
end

slot0_0.selectMap = function(slot0, slot1)
	if not slot0.contextData.mapIdx then
		if Map.lastMap and slot1[Map.lastMap] then
			slot2 = Map.lastMap
		else
			for slot6, slot7 in pairs(slot1) do
				if slot7.isUnlock(slot7) and slot7.getMapType(slot7) == Map.SCENARIO then
					slot2 = slot7.id
				end
			end
		end
	end

	return slot2
end

slot0_0.setMaps = function(slot0, slot1)
	slot0.maps = slot1

	slot0.initMapBtn(slot0, slot0.btnPrev, -1)
	slot0.initMapBtn(slot0, slot0.btnNext, 1)
	slot0.setMap(slot0, slot0.selectMap(slot0, slot1))
end

slot0_0.setShipGroups = function(slot0, slot1)
	slot0.shipGroups = slot1
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.updateRes = function(slot0, slot1)
	slot0.resPanel:setResources(slot1)
	slot0.resPanel1:setResources(slot1)

	slot0.player = slot1
end

slot0_0.setEliteQuota = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot2 - slot1
	slot5 = slot0:findTF("bg/Text", slot0.eliteQuota):GetComponent(typeof(Text))

	if slot1 == slot2 then
		slot5.color = Color.red
	else
		slot5.color = Color.New(0.47, 0.89, 0.27)
	end

	slot5.text = slot3 .. "/" .. slot2
end

slot0_0.updateSubInfo = function(slot0, slot1, slot2)
	slot0.subRefreshCount = slot1
	slot0.subProgress = slot2

	setText(slot0.signalBtn:Find("nums"), slot0.subRefreshCount)
end

slot0_0.updateLastFleet = function(slot0, slot1)
	slot0.lastFleetIndex = slot1
end

slot0_0.updateEvent = function(slot0, slot1)
	setActive(slot0.findTF(slot0, "tip", slot0.btnSpecial), slot1.hasFinishState(slot1))
end

slot0_0.updateFleet = function(slot0, slot1)
	slot0.fleets = slot1
end

slot0_0.updateChapterVO = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1.getDataType(slot1)

	if slot3 == ChapterConst.TypeNone then
		slot4 = slot1:getConfig("map")
		slot5 = slot0.maps[slot4]

		slot5:updateChapter(slot1)
		slot5:updateChapters(slot0.maps[slot4 - 1])

		if not slot0.contextData.chapterVO then
			if slot0.contextData.mapIdx == slot4 then
				slot0.updateMapItems(slot0)
			end

			if slot0.signalPanel and isActive(slot0.signalPanel._tf) then
				slot0.signalPanel:flush()
			end
		end
	end

	if slot0.contextData.chapterVO and slot0.contextData.chapterVO:getDataType() == slot3 and slot0.contextData.chapterVO.id == slot1.id and slot1.active then
		slot0.setChapter(slot0, slot1)

		slot4 = false

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyFleet) > 0 then
			slot0.updateStageFleet(slot0)
			slot0.updateAmbushRate(slot0, slot1.fleet.line, true)
			slot0.updateFleetBuff(slot0)

			if slot0.grid then
				slot0.grid:clearFleets()
				slot0.grid:initFleets()

				slot4 = true
			end
		end

		if (slot2 < 0 or bit.band(slot2, ChapterConst.DirtyChampion) > 0) and slot0.grid then
			slot0.grid:updateFleets()
			slot0.grid:clearChampions()
			slot0.grid:initChampions()

			slot4 = true
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAchieve) > 0 then
			slot0.updateStageAchieve(slot0)
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAttachment) > 0 then
			slot0.updateAmbushRate(slot0, slot1.fleet.line, true)

			if slot3 == ChapterConst.TypeSham then
				slot0.updateShamProgress(slot0)
			end

			if slot0.grid then
				if slot2 >= 0 and bit.band(slot2, ChapterConst.DirtyFleet) <= 0 then
					slot0.grid:updateFleet(slot1.findex)
				end

				slot0.grid:updateAttachments()

				if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAutoAction) > 0 then
					slot0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
				else
					slot4 = true
				end
			end
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyStrategy) > 0 then
			slot0.updateStageStrategy(slot0)
			slot0.updateFleetBuff(slot0)
			slot0.updateStageBarrier(slot0)
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAutoAction) > 0 then
			slot0.tryAutoAction(slot0)
		elseif slot4 then
			slot0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end
end

slot0_0.updateClouds = function(slot0_1)
	local slot9, slot6_1
	slot0_1.cloudRTFs = {}
	slot0_1.cloudRects = {}
	slot0_1.cloudTimer = {}

	for slot4_1 = 1, 6 do
		local slot5_1
		slot5_1 = slot0_1:findTF("cloud_" .. slot4_1, slot0_1.clouds)
		slot6_1 = rtf(slot5_1)

		table.insert(slot0_1.cloudRTFs, slot6_1)
		table.insert(slot0_1.cloudRects, slot6_1.rect.width)
	end

	slot0_1.initCloudsPos(slot0_1)

	for slot4_1, slot5_1 in ipairs(slot0_1.cloudRTFs) do
		local slot7_1, slot8_1, slot10_1
		slot6_1 = slot0_1.cloudRects[slot4_1]
		slot7_1 = slot0_1.initPositions[slot4_1]
		slot7_1 = slot7_1 or Vector2(0, 0)
		slot8_1 = 30 - slot7_1.y / 20
		slot9 = (slot0_1.mapWidth + slot6_1) / slot8_1
		slot10_1 = nil
		slot10_1 = LeanTween.moveX(slot5_1, slot0_1.mapWidth, slot9):setRepeat(-1):setOnCompleteOnRepeat(true):setOnComplete(System.Action(function ()
			slot6_1 = slot0_1.cloudRects[slot4_1]
			slot5_1.anchoredPosition = Vector2(-slot6_1, slot7_1.y)

			slot10_1:setFrom(-slot6_1):setTime((slot0_1.mapWidth + slot6_1) / slot8_1)
		end))
		slot10_1.passed = math.random() * slot9
		slot0_1.cloudTimer[slot4_1] = slot10_1.uniqueId
	end
end

slot0_0.updateCouldAnimator = function(slot0_1)
	local slot3
	if slot0_1.contextData.map:getConfig("animtor") == 1 then
		local slot1_1, slot2_1
		slot1_1 = slot0_1.contextData.map:getConfig("ani_name")

		if slot0_1.tornadoTF and slot0_1.aniName ~= slot1_1 then
			slot0_1.destroyCloudAnimator(slot0_1)
		end

		slot2_1 = function()
			slot0_1.tornadoTF.transform.localScale = Vector3(slot0_1.tornadoTF.transform.parent.rect.width / slot0_1.tornadoTF.transform.rect.width, slot0_1.tornadoTF.transform.parent.rect.height / slot0_1.tornadoTF.transform.rect.height, 1)
		end

		if IsNil(slot0_1.tornadoTF) then
			if slot0_1.animtorLoading then
				return
			end

			slot0_1.animtorLoading = slot1_1
			slot3 = PoolMgr.GetInstance()

			slot3:GetUI(slot1_1, true, function (slot0)
				if not slot0_1.contextData then
					return
				end

				if slot0_1.animtorLoading ~= slot0_1.contextData.map:getConfig("ani_name") then
					slot0_1.animtorLoading = nil

					return
				end

				slot0_1.animtorLoading = nil

				slot0:SetActive(slot0_1.contextData.map:getConfig("animtor") == 1 and not slot0_1.isSubLayerOpen)

				slot0_1.tornadoTF = slot0

				setParent(slot0, slot0_1:findTF("map"))
				tf(slot0_1.tornadoTF):SetSiblingIndex(1)

				slot0_1.aniName = slot1_1

				slot2_1()
			end)
		else
			setParent(slot0_1.tornadoTF, slot0_1:findTF("map"))
			tf(slot0_1.tornadoTF):SetSiblingIndex(1)
			setActive(slot0_1.tornadoTF, true)
			slot2_1()
		end

		return
	end

	if not IsNil(slot0_1.tornadoTF) then
		setActive(slot0_1.tornadoTF, false)
	end
end

slot0_0.updateActivityBtns = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot10, slot11, slot12, slot13, slot14, slot15, slot17, slot8_1, slot9_1
	slot1 = slot0.contextData.map:isActivity()
	slot2 = slot0.contextData.map:isRemaster()
	slot3 = slot0.contextData.map:getConfig("type")
	slot4 = slot0.battleActivity and not slot0.battleActivity:isEnd()

	setActive(slot0.activityBtn, not slot1 and slot4)

	if slot0.contextData.map:isEscort() then
		setActive(slot0.activityBtn, false)
	end

	slot5 = getProxy(ChapterProxy)
	slot6 = slot5.getChapterById(slot5, 304)

	if LOCK_SOS then
		setActive(slot0.signalBtn, false)
	else
		slot7 = setActive
		slot8_1 = slot0.signalBtn

		if slot6 then
			slot10 = slot6
			slot9_1 = slot6.isClear(slot10) and (slot3 == Map.SCENARIO or slot3 == Map.ELITE)
		end

		slot7(slot8_1, slot9_1)
	end

	slot7 = false
	slot8_1 = ActivityLevelConst.hasExtraMap(slot0.maps)
	slot9_1 = nil

	if slot8_1 then
		slot10 = _.any(slot0.battleActivitys or {}, function (slot0)
			if slot0.id == slot8_1:getConfig("on_activity") then
				slot9_1 = slot0:getConfig("type")
			end

			return slot0.id == slot8_1:getConfig("on_activity")
		end)
		slot7 = slot10
	end

	slot10 = slot7 and slot3 == Map.ACT_EXTRA
	slot11 = slot0.contextData.map:existHardMap()
	slot12 = ActivityLevelConst.getMapsByActivityType(slot0.maps, slot9_1)
	slot13 = ActivityLevelConst.isClearMaps(slot12, Map.ACTIVITY_EASY)
	slot14 = ActivityLevelConst.isClearMaps(slot12, Map.ACTIVITY_HARD)
	slot17 = slot7 and slot1 and not slot10 and not slot2

	setActive(slot0.actExtraBtn.parent, slot17)
	setActive(slot0.actEliteBtn.parent, slot11 and (slot3 == Map.ACTIVITY_EASY and (slot4 or slot2) or slot1 and slot10))

	slot17 = slot3 == Map.ACTIVITY_HARD and (slot4 or slot2) or slot1 and slot10

	setActive(slot0.actNormalBtn.parent, slot17)
	setActive(slot0.actExtraRank, slot1 and slot10)
	setActive(slot0.ticketTxt.parent, slot2)

	if slot2 then
		setText(slot0.ticketTxt, slot5.remasterTickets .. " / " .. pg.gameset.reactivity_ticket_max.key_value)
	end

	if slot1 then
		setActive(slot0.eliteQuota, false)
		slot0.updateActivityRes(slot0)
	end

	setActive(tf(slot0.ptTotalTxt.gameObject).parent, not LOCK_PT_VALUE and slot0.ptActivity and not slot0.ptActivity:isEnd() and isActivityMap)

	if ActivityConst.BATTLE_MAP_TYPE == Map.SINGLE_MAP then
		setActive(slot0.ptTotal, false)
		setActive(slot0.actExchangeShopBtn, false)
		setActive(slot0.mirrorBtn, false)
		setActive(slot0.eventContainer, true)
	elseif ActivityConst.BATTLE_MAP_TYPE == Map.MUTIL_MAP then
		slot17 = not ActivityConst.HIDE_PT_PANELS and slot0.ptActivity and not slot0.ptActivity:isEnd() and slot1 and not slot2

		setActive(slot0.ptTotal, slot17)
		setActive(slot0.actExchangeShopBtn, slot1 and not ActivityConst.HIDE_PT_PANELS and slot4)
		setActive(slot0.mirrorBtn, false)
		setActive(slot0.eventContainer, not slot1)
	end

	if LOCK_PT_VALUE then
		setActive(tf(slot0.ptTotalTxt.gameObject).parent, false)
	end

	slot15 = slot11 and slot14 or not slot11 and slot13

	if slot7 and slot1 and not slot10 and slot15 then
		setActive(slot0.actExtraBtnAnim, true)
	else
		setActive(slot0.actExtraBtnAnim, false)
	end

	slot0.updateCountDown(slot0)
	slot0.registerActBtn(slot0)

	if slot1 and not slot10 then
		Map.lastMapForActivity = slot0.contextData.mapIdx
	end
end

slot0_0.updateBossBattleMsg = function(slot0, slot1)
	if slot0.activityBossBattlePanel then
		slot0.activityBossBattlePanel:updateMsg(slot1)
	end
end

slot0_0.updateCountDown = function(slot0_1)
	local slot2, slot1_1
	if slot0_1.newChapterCDTimer then
		slot0_1.newChapterCDTimer:Stop()

		slot0_1.newChapterCDTimer = nil
	end

	slot1_1 = 0

	if slot0_1.contextData.map:isRemaster() then
		slot2 = getProxy(ChapterProxy)

		if slot0_1.contextData.map.remasterId == slot2.getActiveRemaster(slot2) then
			slot1_1 = math.max(slot2.remasterTime - pg.TimeMgr.GetInstance():GetServerTime(), 0)
		end

		setActive(slot0_1.countDown, true)
		setText(slot0_1.countDown:Find("title"), i18n(slot1_1 > 0 and "levelScene_chapter_open_count_down" or "levelScene_chapter_not_open"))
	elseif slot0_1.contextData.map:isActivity() then
		local slot3_1
		slot2 = getProxy(ActivityProxy)
		slot3_1 = pg.TimeMgr.GetInstance()

		_.each(pg.chapter_template.all, function (slot0)
			local slot1, slot2, slot3, slot4
			slot1 = pg.chapter_template[slot0]
			slot2 = pg.expedition_data_by_map[slot1.map]

			if slot2.type == Map.ACTIVITY_HARD or slot2.type == Map.ACTIVITY_HARD then
				slot3 = pg.activity_template[slot1.act_id]

				if slot3 and slot3.time and #slot3.time == 3 then
					slot4 = slot3_1:parseTimeFromConfig(slot3.time[2]) - slot3_1:GetServerTime()

					if slot4 > 0 then
						if slot1_1 == 0 then
							slot1_1 = slot4
						else
							slot1_1 = math.min(slot1_1, slot4)
						end
					end
				end
			end
		end)
		setActive(slot0_1.countDown, slot1_1 > 0)
		setText(slot0_1.countDown:Find("title"), i18n("levelScene_new_chapter_coming"))
	else
		setActive(slot0_1.countDown, false)
	end

	if slot1_1 > 0 then
		setText(slot0_1.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(slot1_1))

		slot0_1.newChapterCDTimer = Timer.New(function ()
			slot1_1 = slot1_1 - 1

			if slot1_1 <= 0 then
				slot0_1:updateCountDown()

				if not slot0_1.contextData.chapterVO then
					slot0_1:setMaps(getProxy(ChapterProxy):getMaps())
					slot0_1:setMap(slot0_1.contextData.mapIdx)
				end
			else
				setText(slot0_1.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(slot1_1))
			end
		end, 1, -1)

		slot0_1.newChapterCDTimer:Start()
	else
		setText(slot0_1.countDown:Find("time"), "")
	end
end

slot0_0.updateEscortInfo = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot1 = slot0_1.contextData.map

	setActive(slot0_1.escortBar, slot1:isEscort())
	setActive(slot0_1.mapHelpBtn, slot1:isEscort())

	if slot1:isEscort() then
		slot2 = getProxy(ChapterProxy)
		slot3 = slot2:getMaxEscortChallengeTimes()
		slot5 = slot0_1.escortBar

		setText(slot5:Find("times/text"), slot3 - slot2.escortChallengeTimes .. "/" .. slot3)
		onButton(slot0_1, slot0_1.mapHelpBtn, function ()
			slot0_1:HandleShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("levelScene_escort_help_tip")
			})
		end, SFX_PANEL)
	end
end

slot0_0.registerActBtn = function(slot0_1)
	local slot1_1, slot2_1
	if slot0_1.isRegisterBtn then
		return
	end

	slot0_1.isRegisterBtn = true

	onButton(slot0_1, slot0_1.actExtraRank, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.actExtraBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_ENTER_EXTRA_CHAPTER)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.activityBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_ACTIVITY_MAP)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.actExchangeShopBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.GO_ACT_SHOP)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.mirrorBtn, function ()
		local slot0, slot1
		if slot0_1:isfrozen() then
			return
		end

		slot0, slot1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "ShamPreCombatMediator")

		if slot0 then
			slot0_1:emit(LevelMediator2.ON_OPEN_SHAM)
		else
			pg.TipsMgr:GetInstance():ShowTips(slot1)
		end
	end, SFX_UI_CLICK)

	slot1_1 = function()
		local slot0, slot6
		slot0 = nil

		for slot4, slot5 in pairs(slot0_1.maps) do
			slot6 = slot5.getActiveChapter(slot5)

			if slot6 then
				slot0 = slot6.getConfig(slot6, "name")

				break
			end
		end

		if slot0 then
			slot0_1:HandleShowMsgBox({
				modal = true,
				hideNo = true,
				content = i18n("activity_level_inwarime_tip", slot0)
			})

			return true
		end

		return false
	end

	slot2_1 = function(slot0, slot1)
		local slot3, slot4
		slot3 = ActivityLevelConst.getMapsByType(slot0_1.maps, slot0, slot1)[1]

		if slot3 then
			slot4 = slot0_1.maps[slot3.id - 1]

			if slot4 and not slot4.isClearForActivity(slot4) then
				return false
			end
		end

		return true
	end

	onButton(slot0_1, slot0_1.actEliteBtn, function ()
		local slot0, slot2
		if slot0_1:isfrozen() then
			return
		end

		slot0 = slot0_1.contextData.map

		if slot0.isRemaster(slot0) then
			slot2 = slot0_1.maps[slot0.getBindMap(slot0) - 1]

			if slot2 and not slot2.isClearForActivity(slot2) then
				pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

				return
			end

			slot0_1:setMap(slot0:getBindMap())

			return
		end

		if slot1_1() then
			return
		end

		if not slot2_1(Map.ACTIVITY_HARD, slot0_1.battleActivity.id) then
			pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

			return
		end

		slot0_1:emit(LevelMediator2.ON_SWITCH_ACT_MAP, slot0_1.battleActivity.id, Map.ACTIVITY_HARD)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.actNormalBtn, function ()
		local slot0
		if slot0_1:isfrozen() then
			return
		end

		slot0 = slot0_1.contextData.map

		if slot0.isRemaster(slot0) then
			slot0_1:setMap(slot0:getBindMap())

			return
		end

		if slot1_1() then
			return
		end

		if not slot2_1(Map.ACTIVITY_EASY, slot0_1.battleActivity.id) then
			pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock"))

			return
		end

		slot0_1:emit(LevelMediator2.ON_SWITCH_ACT_MAP, slot0_1.battleActivity.id, Map.ACTIVITY_EASY)
	end, SFX_PANEL)
end

slot0_0.destroyCloudAnimator = function(slot0)
	if not IsNil(slot0.tornadoTF) then
		slot0.tornadoTF.transform.localScale = Vector3.one

		PoolMgr.GetInstance():ReturnUI(slot0.aniName, slot0.tornadoTF)

		slot0.tornadoTF = nil
	end
end

slot0_0.initCloudsPos = function(slot0, slot1)
	local slot2, slot9
	slot2 = {}
	slot0.initPositions = slot2
	slot3 = pg.expedition_data_by_map[slot1 or 1].clouds_pos

	for slot7, slot8 in ipairs(slot0.cloudRTFs) do
		slot9 = slot3[slot7]

		if slot9 then
			slot8.anchoredPosition = Vector2(slot9[1], slot9[2])

			table.insert(slot0.initPositions, slot8.anchoredPosition)
		else
			setActive(slot8, false)
		end
	end
end

slot0_0.initMapBtn = function(slot0_1, slot1, slot2_1)
	onButton(slot0_1, slot1, function ()
		local slot0, slot1, slot2, slot3, slot4
		if slot0_1:isfrozen() then
			return
		end

		slot0 = slot0_1.contextData.mapIdx + slot2_1
		slot1 = slot0_1.maps[slot0]

		if slot1 then
			slot2 = slot1.getMapType(slot1)

			if slot2 == Map.ELITE and not slot1.isEliteEnabled(slot1) then
				slot1 = slot0_1.maps[slot1:getBindMap()]
				slot0 = slot1.id

				pg.TipsMgr:GetInstance():ShowTips(i18n("elite_disable_unusable"))
			end

			if slot2 == Map.ACTIVITY_EASY or slot2 == Map.ACTIVITY_HARD then
				slot3 = slot0_1.maps[slot0 - 1]

				if slot3 and not slot3.isClearForActivity(slot3) then
					pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_map_lock"))

					return
				elseif not slot1.isUnlock(slot1) then
					pg.TipsMgr:GetInstance():ShowTips(i18n("battle_levelScene_lock_1"))

					return
				end
			end

			if not slot1.isUnlock(slot1) then
				slot3 = i18n("levelScene_map_lock")
				slot4 = slot0_1.maps[slot0 - 1]

				if slot4 and slot4.isClear(slot4) then
					slot3 = i18n("levelScene_chapter_unlock_tip", slot1.getConfig(slot1, "level_limit"))
				end

				pg.TipsMgr:GetInstance():ShowTips(slot3)

				return
			end

			slot0_1:setMap(slot0)
		end
	end, SFX_PANEL)
end

slot0_0.setMap = function(slot0, slot1)
	slot0.contextData.mapIdx = slot1
	slot0.contextData.map = slot0.maps[slot1]

	assert(slot0.contextData.map, "map cannot be nil" .. slot1)
	slot0.updateBattleActivity(slot0, slot1)
	slot0.updateMap(slot0)
	slot0.tryPlayMapStory(slot0)
end

slot0_0.updateMap = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot1_1
	slot1_1 = slot0_1.contextData.map

	playBGM(slot1_1:getConfig("bgm"))

	slot2 = slot1_1:getConfig("bg")

	if slot2 and #slot2 > 0 then
		GetSpriteFromAtlasAsync("levelmap/" .. slot2, "", function (slot0)
			if not IsNil(slot0_1.map) and slot1_1 == slot0_1.contextData.map then
				setImageSprite(slot0_1.map, slot0, true)

				slot0_1.float.sizeDelta = slot0_1.map.sizeDelta
				slot0_1.float.localPosition = slot0_1.map.localPosition
			end
		end)

		GetComponent(slot0_1.map, "Image").enabled = true
	else
		setImageSprite(slot0_1.map, nil)
		slot0_1.updateCouldAnimator(slot0_1)
	end

	slot3 = slot0_1.maps[slot1_1.id - 1]
	slot4 = slot0_1.maps[slot1_1.id + 1]

	setActive(slot0_1.btnPrev, slot3)
	setActive(slot0_1.btnNext, slot4)

	slot5 = Color.New(0.5, 0.5, 0.5, 1)

	setImageColor(slot0_1.btnPrevCol, slot3 and slot3:isUnlock() and Color.white or slot5)
	setImageColor(slot0_1.btnNextCol, slot4 and slot4:isUnlock() and Color.white or slot5)
	setText(slot0_1.chapterName, string.split(slot1_1:getConfig("name"), "||")[1])

	if slot1_1:isEscort() then
		clearImageSprite(slot0_1.chapterNoTitle, nil)
	else
		setImageSprite(slot0_1.chapterNoTitle, GetSpriteFromAtlas("chapterno", "chapter" .. slot1_1:getMapTitleNumber()), true)
	end

	setActive(slot0_1.topChapter:Find("type_chapter"), not slot1_1:isEscort())
	setActive(slot0_1.topChapter:Find("type_escort"), slot1_1:isEscort())
	slot0_1:updateEscortInfo()

	slot7 = slot0_1.contextData.chapterVO

	if not slot7 or not slot7.active then
		slot0_1.updateMapItems(slot0_1)
		slot0_1.switchDifficulty(slot0_1)
		slot0_1.updateActivityBtns(slot0_1)
		slot0_1.updateCouldAnimator(slot0_1)
	end

	if slot0_1.contextData.openChapterId then
		slot8 = slot0_1.chapterTFsById[slot0_1.contextData.openChapterId]

		if slot8 then
			slot9 = slot8:Find("main")
			slot10 = slot8:Find("sub")

			triggerButton(isActive(slot9) and slot9 or slot10)
		end

		slot0_1.contextData.openChapterId = nil
	end
end

slot0_0.updateMapItems = function(slot0_1)
	local slot2, slot5, slot6, slot5_1, slot1_1, slot4_1
	for slot4 = 1, slot0_1.UIFXList.childCount do
		slot5_1 = slot0_1.UIFXList:GetChild(slot4 - 1)

		if slot5_1 then
			setActive(slot5_1, false)
		end
	end

	slot1_1 = slot0_1.contextData.map
	slot2 = slot1_1:getConfig("cloud_suffix")

	if slot2 == "" then
		setActive(slot0_1.clouds, false)
	else
		local slot6_1
		setActive(slot0_1.clouds, true)

		slot6_1 = "clouds_pos"

		for slot6_1, slot7 in ipairs(slot1_1:getConfig(slot6_1)) do
			local slot8_1, slot9_1
			slot8_1 = slot0_1.cloudRTFs[slot6_1]
			slot9_1 = slot8_1:GetComponent(typeof(Image))
			slot9_1.enabled = false

			GetSpriteFromAtlasAsync("clouds/cloud_" .. slot6_1 .. "_" .. slot2, "", function (slot0)
				if not slot0_1.exited and not IsNil(slot9_1) and slot1_1 == slot0_1.contextData.map then
					slot9_1.enabled = true
					slot9_1.sprite = slot0

					slot9_1:SetNativeSize()

					slot0_1.cloudRects[slot6_1] = slot8_1.rect.width
				end
			end)
		end
	end

	setActive(slot0_1.chapters, false)
	setActive(slot0_1.escortChapters, false)

	if slot1_1:isEscort() then
		setActive(slot0_1.escortChapters, true)

		slot5_1 = _.detect(getProxy(ChapterProxy).escortMaps, function (slot0)
			return slot0.id == slot1_1.id
		end).chapters
		slot6 = UIItemList.New(slot0_1.escortChapters, slot0_1.escortChapterTpl)

		slot6:make(function (slot0, slot1, slot2)
			local slot3
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot5_1[slot1 + 1]

				slot0_1:updateEscortItem(slot2, slot3.escortId, slot3.chapter)
			end
		end)
		slot6:align(#slot5_1)

		return
	end

	setActive(slot0_1.chapters, true)

	slot0_1.chapterTFsById = {}
	slot4_1 = {}

	_.each(Chapter.bindConfigTable().all, function (slot0)
		local slot1
		slot1 = slot1_1:getChapter(slot0)

		if slot1 and slot1:getConfig("map") == slot1_1.id and slot1:isValid() then
			table.insert(slot4_1, slot1)
		end
	end)

	slot5 = UIItemList.New(slot0_1.chapters, slot0_1.chapterTpl)

	slot5:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot4_1[slot1 + 1]

			slot0_1:updateMapItem(slot2, slot3)

			slot2.name = "Chapter_" .. slot3.id
			slot0_1.chapterTFsById[slot3.id] = slot2
		elseif slot0 == UIItemList.EventExcess and slot0_1.mapItemTimer[slot2] then
			slot0_1.mapItemTimer[slot2]:Stop()

			slot0_1.mapItemTimer[slot2] = nil
		end
	end)
	slot5:align(#slot4_1)
end

slot0_0.updateEscortItem = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot7, slot8, slot9, slot12, slot13, slot6_1
	slot4 = pg.escort_template[slot2]

	assert(slot4, "escort template not exist: " .. slot2)

	slot6_1 = getProxy(ChapterProxy):getActiveChapter()
	slot1_1.name = "chapter_" .. slot3_1.id
	slot1_1.anchoredPosition = Vector2(slot0_1.escortChapters.rect.width * tonumber(slot4.pos_x), slot0_1.escortChapters.rect.height * tonumber(slot4.pos_y))
	slot8 = slot1_1
	slot7 = slot1_1.Find(slot8, "fighting")
	slot8 = slot6_1 and slot6_1.id == slot3_1.id

	setActive(slot7, slot8)
	slot0_1:DeleteTween("fighting" .. slot3_1.id)

	if slot8 then
		setImageAlpha(slot7, 1)
		slot0_1:RecordTween("fighting" .. slot3_1.id, LeanTween.alpha(slot7, 0, 0.5):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
	end

	GetImageSpriteFromAtlasAsync("levelmap/mapquad/" .. slot4.pic, "", slot1_1, true)

	slot9 = slot1_1:Find("anim")
	slot12 = Color.red
	slot12 = ({
		Color.green,
		Color.yellow,
		slot12
	})[table.indexof(pg.gameset.gardroad_count.description[1], slot2) or 1]
	slot13 = slot9:GetComponentsInChildren(typeof(Image))

	for slot17 = 0, slot13.Length - 1 do
		slot13[slot17].color = slot12
	end

	setImageColor(slot1_1, slot12)
	onButton(slot0_1, slot1_1, function ()
		local slot0
		if slot6_1 then
			if slot6_1.id == slot3_1.id then
				slot0_1:switchToChapter(slot6_1)
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_chapter_strategying", slot6_1:getConfig("chapter_name")))
			end
		else
			slot0 = slot1_1.transform.localPosition

			slot0_1:displayChapterPanel(slot3_1, Vector3(slot0.x, slot0.y))
		end
	end, SFX_PANEL)
end

slot0_0.updateChapterTF = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.chapterTFsById[slot1]
	slot3 = slot0.contextData.map:getChapter(slot1)

	if slot2 and slot3 then
		slot0.updateMapItem(slot0, slot2, slot3)
	end
end

slot0_0.updateMapItem = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot22, slot23, slot24
	slot4 = slot2_1.getConfigTable(slot2_1)

	setAnchoredPosition(slot1_1, {
		x = slot0_1.mapWidth * slot4.pos_x,
		y = slot0_1.mapHeight * slot4.pos_y
	})

	if slot0_1.mapItemTimer[slot1_1] then
		slot0_1.mapItemTimer[slot1_1]:Stop()

		slot0_1.mapItemTimer[slot1_1] = nil
	end

	slot5 = findTF(slot1_1, "main")
	slot6 = findTF(slot1_1, "sub")

	if slot2_1.getPlayType(slot2_1) == ChapterConst.TypeMainSub then
		local slot7_1, slot9_1, slot10_1, slot11_1, slot12_1, slot13_1
		setActive(slot5, false)
		setActive(slot6, true)

		slot7_1 = findTF(slot6, "mask/count_down")

		slot8 = function()
			local slot0, slot1
			if slot7_1 then
				slot0 = pg.TimeMgr.GetInstance()
				slot1 = math.max(slot2_1.expireTime - slot0:GetServerTime(), 0)

				if slot1 > 0 then
					setText(slot7_1, slot0:DescCDTime(slot1))
				elseif not slot2_1.active then
					slot2_1:clearSubChapter()
					getProxy(ChapterProxy):updateChapter(slot2_1)
				end
			end
		end

		slot0_1.mapItemTimer[slot1_1] = Timer.New(slot8, 1, -1)
		slot9_1 = slot0_1.mapItemTimer[slot1_1]

		slot9_1:Start()
		slot8()

		slot9_1 = findTF(slot6, "fighting")
		slot10_1 = GetOrAddComponent(slot9_1, "CanvasGroup")

		setText(findTF(slot9_1, "Text"), i18n("tag_level_fighting"))

		slot11_1 = findTF(slot6, "oni")
		slot12_1 = GetOrAddComponent(slot9_1, "CanvasGroup")

		setText(findTF(slot11_1, "Text"), i18n("tag_level_oni"))
		setActive(slot9_1, false)
		setActive(slot11_1, false)
		slot0_1:DeleteTween("fighting" .. slot2_1.id)

		slot13_1 = slot6:GetComponent("Animator")
		slot13_1.enabled = true
		slot14 = slot6:GetComponent("DftAniEvent")

		slot14:SetEndEvent(function (slot0)
			slot13_1.enabled = false

			if slot2_1.active then
				if slot2_1:existOni() then
					slot9_1 = slot11_1
					slot10_1 = slot12_1
				end

				setActive(slot9_1, true)

				slot10_1.alpha = 1

				slot0_1:RecordTween("fighting" .. slot2_1.id, LeanTween.alphaCanvas(slot10_1, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
			end
		end)
	else
		local slot21_1
		setActive(slot5, true)
		setActive(slot6, false)

		slot7 = findTF(slot5, "circle/clear_flag")
		slot8 = findTF(slot5, "circle/fighting")
		slot9 = GetOrAddComponent(slot8, "CanvasGroup")

		setText(findTF(slot8, "Text"), i18n("tag_level_fighting"))

		slot10 = findTF(slot5, "circle/oni")
		slot11 = GetOrAddComponent(slot10, "CanvasGroup")

		setText(findTF(slot10, "Text"), i18n("tag_level_oni"))

		slot12 = findTF(slot5, "circle/progress")
		slot13 = findTF(slot5, "circle/progress_text")
		slot14 = findTF(slot5, "circle/stars")
		slot15 = string.split(slot4.name, "|")

		setText(findTF(slot5, "info/bk/title_form/title_index"), slot4.chapter_name .. "  ")
		setText(findTF(slot5, "info/bk/title_form/title"), slot15[1])
		setText(findTF(slot5, "info/bk/title_form/title_en"), slot15[2] or "")
		setFillAmount(slot12, slot2_1.progress / 100)
		setText(slot13, string.format("%d%%", slot2_1.progress))
		setActive(slot14, slot2_1:existAchieve())

		if slot2_1:existAchieve() then
			for slot19, slot20 in ipairs(slot2_1.achieves) do
				setActive(slot14.Find(slot14, "star" .. slot19 .. "/light"), ChapterConst.IsAchieved(slot20))
			end
		end

		slot0_1.DeleteTween(slot0_1, "fighting" .. slot2_1.id)
		setActive(slot8, false)
		setActive(slot10, false)
		setActive(slot7, false)
		setActive(slot13, true)

		if not slot2_1.isUnlock(slot2_1) and not slot2_1.activeAlways(slot2_1) then
			setActive(slot5, false)
		else
			setActive(slot5, true)

			if slot2_1.active then
				if slot2_1.existOni(slot2_1) then
					slot8 = slot10
					slot9 = slot11
				end

				setActive(slot8, true)

				slot9.alpha = 1

				slot0_1:RecordTween("fighting" .. slot2_1.id, LeanTween.alphaCanvas(slot9, 0, 0.5):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong().uniqueId)
			elseif slot2_1.isClear(slot2_1) then
				setActive(slot7, true)
				setActive(slot13, false)
			end
		end

		slot16 = slot5:Find("info")
		slot17 = findTF(slot5, "circle")
		slot18 = findTF(slot5, "info/bk")

		LeanTween.cancel(go(slot17))

		slot17.localScale = Vector3.zero

		LeanTween.scale(slot17, Vector3(1, 1, 1), 0.2):setDelay(0.3)
		setAnchoredPosition(slot18, {
			x = -1 * slot16.rect.width
		})
		shiftPanel(slot18, 0, nil, 0.4, 0.4, true, true, nil, slot3)

		slot19 = slot2_1:getConfig("boss_expedition_id")
		slot20 = pg.expedition_data_template[slot19]

		assert(slot20, "expedition_data_template not exist: " .. slot19)

		slot21_1 = findTF(slot5, "mark")

		if not slot0_1.markRawPos then
			slot0_1.markRawPos = slot21_1.anchoredPosition
		end

		slot21_1.anchoredPosition = slot0_1.markRawPos
		slot22 = math.max(slot20.bonus_time - slot2_1.todayDefeatCount, 0)
		slot23 = not slot0_1.contextData.map:isRemaster() and slot20.bonus_time > 0 and slot22 > 0
		slot24 = slot2_1:getOniChapterInfo()

		setActive(slot21_1:Find("bonus"), slot23)
		setActive(slot21_1, slot23)

		if slot23 then
			local slot25_1, slot26_1
			slot25_1 = slot21_1:GetComponent(typeof(CanvasGroup))
			slot26_1 = slot21_1.anchoredPosition.y
			slot25_1.alpha = 0

			LeanTween.cancel(go(slot21_1))
			LeanTween.value(go(slot21_1), 0, 1, 0.2):setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot25_1.alpha = slot0
				slot1 = slot21_1.anchoredPosition
				slot1.y = slot26_1 * slot0
				slot21_1.anchoredPosition = slot1
			end)):setEase(LeanTweenType.easeOutSine):setDelay(0.7)
		end
	end

	onButton(slot0_1, isActive(slot5) and slot5 or slot6, function ()
		local slot0, slot1, slot2
		if slot0_1:isfrozen() then
			return
		end

		if not slot2_1:isUnlock() then
			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_tracking_error_pre", slot2_1:getPrevChapterName()))

			return
		end

		slot0 = slot2_1:getConfig("unlocklevel")

		if slot0_1.player.level < slot0 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_chapter_level_limit", slot0))

			return
		end

		slot1 = nil

		for slot5, slot6 in pairs(slot0_1.maps) do
			slot1 = slot6:getActiveChapter()

			if slot1 then
				break
			end
		end

		if slot1 and slot1 ~= slot2_1 then
			slot0_1:emit(LevelMediator2.ON_STRATEGYING_CHAPTER)

			return
		end

		if slot2_1.active then
			slot0_1:switchToChapter(slot2_1)
		else
			slot2 = slot1_1.localPosition

			slot0_1:displayChapterPanel(slot2_1, Vector3(slot2.x - 10, slot2.y + 150))
			slot0_1:tryPlayChapterInfoGuide(slot2_1)
		end
	end, SFX_UI_WEIGHANCHOR_SELECT)
end

slot0_0.tryPlayChapterInfoGuide = function(slot0, slot1)
	if slot1.existLoop(slot1) then
		pg.GuideMgr:GetInstance():play("NG0013", {})
	end
end

slot0_0.tryPlayMapStory = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.map:getConfig("enter_story")

	if slot1 and slot1 ~= "" and not pg.SystemOpenMgr:GetInstance().active then
		slot2 = pg.StoryMgr.GetInstance()

		slot2:Play(slot1, function (slot0)
			local slot1
			if not slot0 then
				slot1 = slot0_1.contextData.map:getConfig("guide_id")

				if slot1 and slot1 ~= "" then
					pg.StoryMgr.GetInstance():PlayGuide(slot1)
				else
					pg.SystemOpenMgr:GetInstance():notification(slot0_1.player.level)
				end
			else
				pg.SystemOpenMgr:GetInstance():notification(slot0_1.player.level)
			end
		end)
	else
		pg.SystemOpenMgr:GetInstance():notification(slot0_1.player.level)
	end
end

slot0_0.displaySignalPanel = function(slot0_1)
	slot0_1.signalPanel = slot0_1.signalPanel or SignalPanel.New(slot0_1.rescueSelect)

	slot0_1.signalPanel:attach(slot0_1)
	slot0_1.signalPanel:set(slot0_1.maps, slot0_1.subRefreshCount, slot0_1.subProgress)

	slot0_1.signalPanel.onGo = function(slot0)
		slot0_1:hideSignalPanel()

		if slot0.active then
			slot0_1:switchToChapter(slot0)
		elseif slot0_1.contextData.mapIdx ~= slot0:getConfig("map") then
			slot0_1:setMap(slot0:getConfig("map"))
		end
	end

	slot0_1.signalPanel.onSearch = function()
		slot0_1:hideSignalPanel()
		slot0_1:emit(LevelMediator2.ON_REFRESH_SUB_CHAPTER)
	end

	slot0_1.signalPanel.onCancel = function()
		slot0_1:hideSignalPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.signalPanel._tf)
end

slot0_0.hideSignalPanel = function(slot0)
	if slot0.signalPanel then
		slot0.signalPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(slot0.signalPanel._tf, slot0._tf)
		setParent(slot0.signalPanel._tf, slot0.topPanel, false)
	end
end

slot0_0.displaySpResult = function(slot0_1, slot1, slot2_1)
	setActive(slot0_1.spResult, true)
	slot0_1:doPlayAnim(slot1 == 1 and "SpUnitWin" or "SpUnitLose", function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			removeOnButton(slot0_2)
			setActive(slot0_2, false)
			slot0_1:hideSpResult()
			slot2_1()
		end, SFX_PANEL)
	end)
end

slot0_0.hideSpResult = function(slot0)
	setActive(slot0.spResult, false)
end

slot0_0.displayBombResult = function(slot0_1, slot1_1)
	setActive(slot0_1.spResult, true)
	slot0_1.doPlayAnim(slot0_1, "SpBombRet", function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			removeOnButton(slot0_2)
			setActive(slot0_2, false)
			slot0_1:hideBombResult()
			slot1_1()
		end, SFX_PANEL)
	end, function (slot0)
		setText(slot0.transform:Find("right/name_bg/en"), slot0_1.contextData.chapterVO.modelCount)
	end)
end

slot0_0.hideBombResult = function(slot0)
	setActive(slot0.spResult, false)
end

slot0_0.displayChapterPanel = function(slot0_1, slot1_1, slot2)
	slot0_1.levelInfoPanel = slot0_1.levelInfoPanel or LevelInfoPanel.New(slot0_1.chapterPanel)

	slot0_1.levelInfoPanel:attach(slot0_1)
	slot0_1.levelInfoPanel:set(slot1_1, slot2)

	slot0_1.levelInfoPanel.onConfirm = function(slot0)
		local slot3
		if slot0_1.player.ship_bag_max <= getProxy(BayProxy):getShipCount() then
			NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)

			return
		end

		slot0_1:hideChapterPanel()

		slot3 = slot1_1:clone()
		slot3.loopFlag = slot0

		if slot3:getConfig("type") == Chapter.CustomFleet then
			slot0_1:displayFleetEdit(slot3)
		else
			slot0_1:displayFleetSelect(slot3)
		end
	end

	slot0_1.levelInfoPanel.onCancel = function()
		slot0_1:hideChapterPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.levelInfoPanel._tf)
end

slot0_0.hideChapterPanel = function(slot0)
	if slot0.levelInfoPanel then
		slot0.levelInfoPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(slot0.levelInfoPanel._tf, slot0._tf)
		setParent(slot0.levelInfoPanel._tf, slot0.topPanel, false)
	end
end

slot0_0.displayFleetSelect = function(slot0_1, slot1_1)
	local slot2
	slot2 = nil
	slot0_1.levelFleetPanel = slot0_1.levelFleetPanel or LevelFleetPanel.New(slot0_1.fleetSelect.gameObject)

	slot0_1.levelFleetPanel:attach(slot0_1)
	slot0_1.levelFleetPanel:set(slot1_1, slot0_1.fleets, (not slot0_1.contextData.selectedFleetIDs or slot0_1.contextData.selectedFleetIDs) and slot1_1:selectFleets(slot0_1.lastFleetIndex, slot0_1.fleets))

	slot0_1.levelFleetPanel.onConfirm = function(slot0_2)
		local slot1, slot2, slot3, slot4, slot5, slot9
		slot1 = slot1_1:getConfig("npc_data")

		if slot1 then
			slot3 = slot1[3]
			slot4 = getProxy(TaskProxy):getTaskById(slot3)

			if slot3 == 0 or slot4 and not slot4:isFinish() then
				slot5 = pg.ship_data_statistics[slot1[1]]

				if #slot0_1.fleets[slot0_2[1]]:getTeamByName(pg.ship_data_by_type[slot5.type].team_type == TeamType.Vanguard and Fleet.VANGUARD or Fleet.MAIN) == 3 then
					slot0_1:HandleShowMsgBox({
						modal = true,
						hideNo = true,
						content = i18n("chapter_tip_with_npc", slot5.name)
					})

					return
				end
			end
		end

		slot2 = false
		slot3 = ""

		for slot7, slot8 in ipairs(slot0_2) do
			slot9, slot3 = slot0_1.fleets[slot8]:GetEnergyStatus()

			if slot9 then
				break
			end
		end

		slot4 = function()
			slot0_1:hideFleetSelect()

			if not slot1_1:isValid() then
				return
			end

			slot0_1:trackChapter(slot1_1, function ()
				slot0_1:emit(LevelMediator2.ON_TRACKING, slot1_1.id, slot0_2, slot1_1.loopFlag)
			end)
		end

		if slot2 then
			slot0_1:HandleShowMsgBox({
				content = slot3,
				onYes = slot4
			})
		else
			slot4()
		end

		slot0_1.contextData.selectedChapterVO = nil
		slot0_1.contextData.selectedFleetIDs = nil
	end

	slot0_1.levelFleetPanel.onCancel = function()
		slot0_1.contextData.selectedChapterVO = nil
		slot0_1.contextData.selectedFleetIDs = nil

		slot0_1:hideFleetSelect()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.levelFleetPanel._tf)
end

slot0_0.hideFleetSelect = function(slot0)
	if slot0.levelFleetPanel then
		slot0.levelFleetPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(slot0.levelFleetPanel._tf, slot0._tf)
		setParent(slot0.levelFleetPanel._tf, slot0.topPanel, false)
	end
end

slot0_0.isCrossStoryLimit = function(slot0, slot1)
	slot2 = true

	if slot1 ~= "" and #slot1 > 0 then
		slot2 = _.all(slot1, function (slot0)
			local slot2, slot3
			if slot0[1] == 1 then
				slot1 = getProxy(TaskProxy)
				slot3 = slot1
				slot2 = slot1.getTaskById(slot3, slot0[2])

				return slot2 and not slot2:isFinish()
			end

			return false
		end)
	end

	return slot2
end

slot0_0.switchDifficulty = function(slot0)
	local slot1, slot2, slot3, slot5, slot8, slot9
	slot1 = slot0.contextData.map
	slot2 = slot1.getConfig(slot1, "type")
	slot3 = slot1.getConfig(slot1, "uifx")

	if slot3 ~= "" then
		setActive(slot0.findTF(slot0, slot3, slot0.UIFXList), true)
	end

	setActive(slot0.scenario, false)

	if Map.EVENT == slot2 then
		setActive(slot0.normalBtn, false)
		setActive(slot0.eliteBtn, false)
	else
		setActive(slot0.normalBtn, slot2 == Map.ELITE)
		setActive(slot0.eliteQuota, slot2 == Map.ELITE)
		setActive(slot0.eliteBtn, slot2 == Map.SCENARIO)

		slot5 = getProxy(ActivityProxy):getActivityById(ActivityConst.ELITE_AWARD_ACTIVITY_ID)
		slot7 = slot0.eliteBtn
		slot8 = slot7

		setActive(slot7.Find(slot8, "bg/pic_activity"), slot5 and not slot5:isEnd())
	end

	slot4 = pairs
	slot5 = slot0.chapterTFsById or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = slot1.getChapter(slot1, slot7)

		if slot9 and (slot9.isUnlock(slot9) or slot9.activeAlways(slot9)) then
			setActive(slot8, true)
		else
			setActive(slot8, false)
		end
	end
end

slot0_0.flushFleetEditButton = function(slot0_1, slot1_1)
	local slot2, slot3, slot7, slot8, slot9, slot11, slot12, slot13, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot27, slot29, slot4_1, slot5_1, slot10_1
	slot2 = findTF(slot0_1.fleetEdit, "panel/fleet")
	slot3 = findTF(slot0_1.fleetEdit, "panel/sub")
	slot4_1 = findTF(slot0_1.fleetEdit, "panel/shiptpl")
	slot5_1 = findTF(slot0_1.fleetEdit, "panel/emptytpl")

	setActive(findTF(slot0_1.fleetEdit, "mask"), false)
	setActive(findTF(slot0_1.fleetEdit, "panel/limit"), false)

	slot7 = findTF(slot0_1.fleetEdit, "panel/limit_elite")
	slot8 = slot1_1:getConfig("property_limitation")
	slot9 = findTF(slot0_1.fleetEdit, "panel/limit_elite/limit_list")

	setActive(findTF(slot0_1.fleetEdit, "panel/limit_tip"), #slot8 == 0)
	setActive(slot7, #slot8 ~= 0)
	removeAllChildren(slot9)

	if slot8 ~= 0 then
		local slot17_1
		slot10_1, slot11 = slot1_1.IsPropertyLimitationSatisfy(slot1_1)
		slot12 = findTF(slot0_1.fleetEdit, "panel/limit_elite/condition")

		setActive(slot12, false)

		for slot16, slot17_1 in ipairs(slot8) do
			slot18 = slot17_1[1]
			slot21 = cloneTplTo(slot12, slot9)

			setActive(slot21, true)

			slot22 = AttributeType.EliteCondition2Name(slot18) .. AttributeType.eliteConditionCompare[slot17_1[2]] .. slot17_1[3] .. "（" .. slot11[slot18] .. "）"

			setText(slot0_1:findTF("Text", slot21), (slot10_1[slot16] ~= 1 or setColorStr(slot22, COLOR_YELLOW)) and setColorStr(slot22, COLOR_RED))
		end

		slot17_1 = "submarine_num"

		setActive(slot7:Find("sub"), slot1_1:getConfig(slot17_1) > 0)
	end

	slot10_1 = slot1_1.getEliteFleetList(slot1_1)

	slot11 = function(slot0, slot1_2, slot2, slot3_2)
		local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot17, slot20, slot21, slot23, slot25, slot4_2, slot5_2
		slot4_2 = slot10_1[slot3_2]
		slot5_2 = {}
		slot6 = {}

		for slot10, slot11 in ipairs(slot4_2) do
			slot5_2[slot0_1.shipVOs[slot11]] = true

			if slot1_2 == slot0_1.shipVOs[slot11]:getTeamType() then
				table.insert(slot6, slot11)
			end
		end

		slot7 = findTF(slot0, slot1_2)

		removeAllChildren(slot7)

		slot8 = 0
		slot9 = false
		slot10 = 0
		slot2 = Clone(slot2)

		table.sort(slot2, function (slot0, slot1)
			local slot2, slot3
			slot2 = type(slot0)
			slot3 = type(slot1)

			if slot2 == slot3 then
				return slot3 < slot2
			elseif slot1 == 0 or slot3 == "string" and slot0 ~= 0 then
				return true
			else
				return false
			end
		end)

		slot11 = {}
		slot12 = {}

		for slot16 = 1, 3 do
			local slot18_2, slot19_2, slot22_2, slot24_2
			slot17, slot18_2, slot19_2 = nil
			slot20 = slot6[slot16] and slot0_1.shipVOs[slot6[slot16]]
			slot20 = slot20 or nil

			if slot20 then
				for slot24_2, slot25 in ipairs(slot2) do
					if type(slot25) == "number" then
						if slot25 == 0 or slot20.getShipType(slot20) == slot25 then
							slot18_2 = slot20
							slot19_2 = slot25

							table.remove(slot2, slot24_2)
							table.insert(slot11, slot24_2)

							slot9 = slot9 or slot20:getShipType() == slot25

							break
						end
					elseif type(slot25) == "string" and table.contains(Clone(ShipType.BundleList[slot25]), slot20.getShipType(slot20)) then
						slot18_2 = slot20
						slot19_2 = slot25

						table.remove(slot2, slot24_2)
						table.insert(slot11, slot24_2)

						slot9 = true

						break
					end
				end
			else
				slot19_2 = slot2[1]

				table.remove(slot2, 1)
				table.insert(slot11, 1)
			end

			if slot19_2 == 0 then
				slot10 = slot10 + 1
			end

			slot21 = slot18_2 and cloneTplTo(slot4_1, slot7)
			slot21 = slot21 or cloneTplTo(slot5_1, slot7)

			table.insert(slot12, slot21)
			setActive(slot21, true)

			if slot18_2 then
				updateShip(slot21, slot18_2)
				setActive(slot0_1:findTF("event_block", slot21), slot18_2.inEvent)

				slot5_2[slot18_2] = true
			else
				slot8 = slot8 + 1
			end

			slot17 = findTF(slot21, "icon_bg")

			setActive(slot0_1:findTF("ship_type", slot21), true)

			if type(slot19_2) == "number" then
				if slot19_2 ~= 0 then
					setImageSprite(slot0_1:findTF("ship_type", slot21), GetSpriteFromAtlas("shiptype", ShipType.Type2CNLabel(slot19_2)), true)
				else
					setActive(slot0_1:findTF("ship_type", slot21), false)
				end
			elseif type(slot19_2) == "string" then
				setImageSprite(slot0_1:findTF("ship_type", slot21), GetSpriteFromAtlas("shiptype", ShipType.BundleType2CNLabel(slot19_2)), true)
			end

			slot22_2 = _.map(slot4_2, function (slot0)
				return slot0_1.shipVOs[slot0]
			end)

			table.sort(slot22_2, function (slot0, slot1)
				return slot2_0[slot0:getTeamType()] < slot2_0[slot1:getTeamType()] or slot2_0[slot0:getTeamType()] == slot2_0[slot1:getTeamType()] and table.indexof(slot4_2, slot0.id) < table.indexof(slot4_2, slot1.id)
			end)

			slot23 = GetOrAddComponent(slot17, typeof(UILongPressTrigger))

			slot24_2 = function()
				slot0_1:hideFleetEdit()
				slot0_1:emit(LevelMediator2.ON_ELITE_OEPN_DECK, {
					shipType = slot19_2,
					fleet = slot5_2,
					chapter = slot1_1,
					shipVO = slot18_2,
					fleetIndex = slot3_2,
					teamType = slot1_2
				})
			end

			slot25 = slot23.onReleased

			slot25:RemoveAllListeners()

			slot25 = slot23.onLongPressed

			slot25:RemoveAllListeners()

			slot25 = slot23.onReleased

			slot25:AddListener(function ()
				slot24_2()
			end)

			slot25 = slot23.onLongPressed

			slot25:AddListener(function ()
				if not slot18_2 then
					slot24_2()
				else
					slot0_1:hideFleetEdit()
					slot0_1:emit(LevelMediator2.ON_FLEET_SHIPINFO, {
						shipId = slot18_2.id,
						shipVOs = slot22_2,
						chapter = slot1_1
					})
				end
			end)
		end

		if (slot9 == true or slot10 == 3) and slot8 ~= 3 then
			return true
		else
			return false
		end
	end

	slot12 = function(slot0_2, slot1, slot2_2)
		local slot4, slot9, slot10, slot11, slot12, slot13
		slot4 = slot2_2.getEliteFleetCommanders(slot2_2)[slot0_2]

		for slot8 = 1, 2 do
			local slot14_2
			slot9 = slot4[slot8]
			slot10 = nil

			if slot9 then
				slot10 = getProxy(CommanderProxy):getCommanderById(slot9)
			end

			slot11 = slot1:Find("pos" .. slot8)
			slot12 = slot11:Find("add")
			slot13 = slot11:Find("info")

			setActive(slot12, not slot10)
			setActive(slot13, slot10)

			if slot10 then
				setImageSprite(slot13.Find(slot13, "frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot10.getRarity(slot10))))
				GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot10.getPainting(slot10), "", slot13.Find(slot13, "mask/icon"))
			end

			slot14_2 = slot2_2.wrapEliteFleet(slot2_2, slot0_2)

			onButton(slot0_1, slot12, function ()
				slot0_1:openCommanderPanel(slot14_2, slot2_2.id, slot0_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot13, function ()
				slot0_1:openCommanderPanel(slot14_2, slot2_2.id, slot0_2)
			end, SFX_PANEL)
		end
	end

	slot13 = slot1_1.getConfig(slot1_1, "limitation")

	for slot17_1 = 1, 2 do
		slot18 = slot2:GetChild(slot17_1 - 1)
		slot19 = slot0_1:findTF("btn_clear", slot18)
		slot20 = slot0_1:findTF("btn_recom", slot18)
		slot22 = slot0_1:findTF("blank", slot18)
		slot23 = slot0_1:findTF("commander", slot18)

		setActive(slot0_1:findTF("btn_select", slot18), false)
		setActive(findTF(slot18, "selected"), false)

		slot24 = slot17_1 <= slot1_1:getConfig("group_num")

		setActive(findTF(slot18, TeamType.Main), slot24)

		slot27 = slot24

		setActive(findTF(slot18, TeamType.Vanguard), slot27)

		slot27 = slot24 and not slot0_1.contextData.EditingCommander

		setActive(slot19, slot27)
		setActive(slot20, slot24 and not slot0_1.contextData.EditingCommander)
		setActive(slot22, not slot24)
		setActive(slot23, slot0_1.contextData.EditingCommander and slot24)
		setText(slot0_1:findTF("bg/name", slot18), slot24 and Fleet.DEFAULT_NAME[slot17_1] or "")

		if slot24 then
			slot25 = slot13[slot17_1]
			slot29 = slot11(slot18, TeamType.Vanguard, slot25[2], slot17_1)

			slot12(slot17_1, slot23, slot1_1)

			if slot11(slot18, TeamType.Main, slot25[1], slot17_1) and slot29 then
				setActive(slot0_1.findTF(slot0_1, "selected", slot18), true)
			end

			onButton(slot0_1, slot19, function ()
				if #slot10_1[slot17_1] ~= 0 then
					slot0_1:HandleShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function ()
							slot0_1:emit(LevelMediator2.ON_ELITE_CLEAR, {
								index = slot17_1,
								chapterVO = slot1_1
							})
						end
					})
				end
			end)
			onButton(slot0_1, slot20, function ()
				local slot0
				slot0 = #slot10_1[slot17_1]

				if slot0 ~= 6 then
					if slot0 ~= 0 then
						slot0_1:HandleShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function ()
								slot0_1:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
									index = slot17_1,
									chapterVO = slot1_1
								})
							end
						})
					else
						slot0_1:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
							index = slot17_1,
							chapterVO = slot1_1
						})
					end
				end
			end)
		end
	end

	for slot17 = 1, 1 do
		local slot18_1
		slot18_1 = slot17 + 2
		slot19 = slot3:GetChild(slot17 - 1)
		slot20 = slot0_1:findTF("btn_clear", slot19)
		slot21 = slot0_1:findTF("btn_recom", slot19)
		slot23 = slot0_1:findTF("blank", slot19)
		slot24 = slot0_1:findTF("commander", slot19)

		setActive(slot0_1:findTF("btn_select", slot19), false)
		setActive(findTF(slot19, "selected"), false)
		setActive(findTF(slot19, TeamType.Submarine), slot17 <= slot1_1:getConfig("submarine_num"))
		setActive(slot20, slot17 <= slot1_1:getConfig("submarine_num") and not slot0_1.contextData.EditingCommander)
		setActive(slot21, slot17 <= slot1_1:getConfig("submarine_num") and not slot0_1.contextData.EditingCommander)
		setActive(slot23, slot1_1:getConfig("submarine_num") < slot17)
		setActive(slot24, slot17 <= slot1_1:getConfig("submarine_num") and slot0_1.contextData.EditingCommander)
		setText(slot0_1:findTF("bg/name", slot19), slot17 <= slot1_1:getConfig("submarine_num") and Fleet.DEFAULT_NAME[Fleet.SUBMARINE_FLEET_ID + slot17 - 1] or "")
		slot12(slot18_1, slot24, slot1_1)

		if slot17 <= slot1_1:getConfig("submarine_num") then
			if slot11(slot19, TeamType.Submarine, {
				0,
				0,
				0
			}, slot18_1) then
				setActive(slot0_1.findTF(slot0_1, "selected", slot19), true)
			end

			onButton(slot0_1, slot20, function ()
				if #slot10_1[slot18_1] ~= 0 then
					slot0_1:HandleShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function ()
							slot0_1:emit(LevelMediator2.ON_ELITE_CLEAR, {
								index = slot18_1,
								chapterVO = slot1_1
							})
						end
					})
				end
			end)
			onButton(slot0_1, slot21, function ()
				local slot0
				slot0 = #slot10_1[slot18_1]

				if slot0 ~= 3 then
					if slot0 ~= 0 then
						slot0_1:HandleShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function ()
								slot0_1:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
									index = slot18_1,
									chapterVO = slot1_1
								})
							end
						})
					else
						slot0_1:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
							index = slot18_1,
							chapterVO = slot1_1
						})
					end
				end
			end)
		end
	end
end

slot0_0.displayFleetEdit = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7_1
	setActive(slot0_1.fleetEdit, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.fleetEdit)

	slot2 = findTF(slot0_1.fleetEdit, "panel/btnBack")
	slot3 = findTF(slot0_1.fleetEdit, "panel/start_button")
	slot4 = findTF(slot0_1.fleetEdit, "panel/commander_btn")
	slot5 = findTF(slot0_1.fleetEdit, "panel/formation_btn")
	slot6 = findTF(slot0_1.fleetEdit, "panel/sp")
	slot7_1 = findTF(slot0_1.fleetEdit, "mask_sp")

	setActive(slot6, false)
	slot0_1:flushFleetEditButton(slot1_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:hideFleetEdit(slot1_1)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.fleetEdit, function ()
		slot0_1:hideFleetEdit(slot1_1)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot4, function (slot0)
		if slot0 then
			slot0_1.contextData.EditingCommander = slot0

			slot0_1:flushFleetEditButton(slot1_1)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot5, function (slot0)
		if slot0 then
			slot0_1.contextData.EditingCommander = not slot0

			slot0_1:flushFleetEditButton(slot1_1)
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.contextData.EditingCommander and slot4 or slot5, true)
	setActive(slot4, slot0_1.openedCommanerSystem)
	onButton(slot0_1, slot3, function ()
		local slot0, slot1, slot2
		slot0, slot1 = slot1_1:IsEliteFleetLegal()

		if slot0 then
			slot2 = function()
				slot0_1:hideFleetEdit()
				slot0_1:trackChapter(slot1_1, function ()
					slot0_1:emit(LevelMediator2.ON_ELITE_TRACKING, slot1_1.id, slot1_1.loopFlag)
				end)
				playSoundEffect(SFX_UI_WEIGHANCHOR_BATTLE)
			end

			if slot1 then
				slot0_1:HandleShowMsgBox({
					modal = true,
					content = i18n("elite_fleet_confirm", Fleet.DEFAULT_NAME[slot1]),
					onYes = slot2
				})
			else
				slot2()
			end
		else
			pg.TipsMgr:GetInstance():ShowTips(slot1)
		end
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot6, function ()
		setActive(slot7_1, true)
		onButton(slot0_1, slot7_1, function ()
			setActive(slot7_1, false)
		end, SFX_CANCEL)
	end, SFX_PANEL)
end

slot0_0.hideFleetEdit = function(slot0, slot1, slot2)
	if slot1 then
		slot0.emit(slot0, LevelMediator2.ON_UPDATE_CUSTOM_FLEET, slot1.id, slot2)
	end

	setActive(slot0.fleetEdit, false)
	pg.UIMgr.GetInstance():UnblurPanel(slot0.fleetEdit, slot0._tf)
	setParent(slot0.fleetEdit, slot0.topPanel, false)
end

slot0_0.trackChapter = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = nil
	slot3_1 = coroutine.wrap(function ()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot0_1.contextData.map
		slot1 = getProxy(ChapterProxy)

		if slot0:isRemaster() and slot0.remasterId ~= slot1:getActiveRemaster() then
			slot0_1:HandleShowMsgBox({
				content = i18n("levelScene_activate_remaster"),
				onYes = function ()
					onNextTick(slot3_1)
				end
			})
			coroutine.yield()

			if slot1.remasterTickets <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_tickets_not_enough"))

				return
			end

			slot2 = slot0_1

			slot2:emit(LevelMediator2.ON_ACTIVATE_REMASTER, slot0.remasterId, function ()
				onNextTick(slot3_1)
			end)
			coroutine.yield()
		end

		slot2 = slot1_1:getConfig("enter_story")
		slot3 = slot1_1:getConfig("enter_story_limit")

		if slot2 and slot2 ~= "" and slot0_1:isCrossStoryLimit(slot3) then
			slot4 = pg.StoryMgr.GetInstance()

			slot4:Play(slot2, function ()
				onNextTick(slot3_1)
			end)
			coroutine.yield()
		end

		if slot2_1 then
			slot2_1()
		end
	end)

	slot3_1()
end

slot0_0.setChapter = function(slot0, slot1)
	slot2 = nil

	if slot1 then
		slot2 = slot1.id

		if slot1.getDataType(slot1) == ChapterConst.TypeNone then
			slot1 = slot0.maps[slot0.contextData.mapIdx]:getChapter(slot2)
		end
	end

	slot0.contextData.chapterId = slot2
	slot0.contextData.chapterVO = slot1
end

slot0_0.updateStageBarrier = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.chapterVO

	setActive(slot0_1.panelBarrier, slot1.existOni(slot1))

	if slot1.existOni(slot1) then
		slot2 = slot0_1.panelBarrier
		slot2 = slot2:Find("btn_barrier")

		setText(slot2:Find("nums"), slot1.modelCount)
		onButton(slot0_1, slot2, function ()
			local slot1, slot0_2
			if slot0_1:isfrozen() then
				return
			end

			if slot0_1.grid.quadState == ChapterConst.QuadStateStrategy then
				slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)

				return
			end

			slot0_2 = slot0_1.contextData.chapterVO
			slot1 = slot0_1

			slot1:selectSquareBarrieredCell(1, function (slot0, slot1)
				if not slot0_2:existBarrier(slot0, slot1) and slot0_2.modelCount <= 0 then
					return
				end

				slot0_1:emit(LevelMediator2.ON_OP, {
					type = ChapterConst.OpBarrier,
					id = slot0_2.fleet.id,
					arg1 = slot0,
					arg2 = slot1
				})
			end)
		end, SFX_PANEL)
	end
end

slot0_0.switchToChapter = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot6, slot7, slot8, slot9, slot3_1
	slot0_1:frozen(function ()
		slot0_1:tryAutoAction()
	end)

	slot3_1 = slot1_1:getDataType()
	slot4 = slot0_1.contextData.map:getConfig("type")

	if slot3_1 == ChapterConst.TypeSham and slot4 ~= Map.SHAM or slot3_1 == ChapterConst.TypeGuild and slot4 ~= Map.GUILD_BOSS then
		slot0_1.contextData.chapterMapIdx = slot0_1.contextData.mapIdx
	end

	if slot0_1.contextData.mapIdx ~= slot1_1.getConfig(slot1_1, "map") then
		slot0_1.setMap(slot0_1, slot1_1.getConfig(slot1_1, "map"))
	end

	slot0_1:setChapter(slot1_1)
	slot0_1:hideFleetSelect()
	setActive(slot0_1.clouds, false)
	setActive(slot0_1.chapters, false)
	setActive(slot0_1.escortChapters, false)
	setActive(slot0_1.topStage, true)
	setActive(slot0_1.bottomStage, true)
	setActive(slot0_1.leftStage, true)
	setActive(slot0_1.rightStage, true)

	slot0_1.leftCanvasGroup.blocksRaycasts = false
	slot0_1.rightCanvasGroup.blocksRaycasts = false
	slot6 = findTF(slot0_1.topStage, "sham_progress")
	slot7 = findTF(slot0_1.rightStage, "target")
	slot8 = findTF(slot0_1.rightStage, "skip_events")
	slot9 = findTF(slot0_1.rightStage, "btn_sham_shop")

	setActive(findTF(slot0_1.topStage, "ambush"), slot1_1:existAmbush())
	setActive(slot6, slot3_1 == ChapterConst.TypeSham)
	setActive(slot9, slot3_1 == ChapterConst.TypeSham)

	if slot3_1 == ChapterConst.TypeSham then
		setActive(slot9, getProxy(ChapterProxy):getShamShop() ~= nil)
	end

	setActive(slot0_1.resetBtn, slot3_1 == ChapterConst.TypeSham or slot3_1 == ChapterConst.TypeGuild)
	setImageColor(slot0_1.resetBtn, slot3_1 == ChapterConst.TypeSham and ChapterConst.ShamResetCountLimit <= slot1_1.shamResetCount and Color(1, 1, 10, 0.5882352941176471) or Color(1, 1, 1, 1))

	slot0_1.achieveOriginalY = -240

	setText(slot8:Find("Label"), i18n("map_event_skip"))

	if slot1_1:getConfig("event_skip") == 1 then
		if slot1_1.progress > 0 or slot1_1.defeatCount > 0 or slot1_1.passCount > 0 then
			local slot10_1
			setActive(slot8, true)

			slot7.anchoredPosition = Vector2.New(slot7.anchoredPosition.x, slot0_1.achieveOriginalY - 40)
			slot10_1 = "skip_events_on_" .. slot1_1.id
			GetComponent(slot8, typeof(Toggle)).isOn = PlayerPrefs.GetInt(slot10_1, 1) == 1

			onToggle(slot0_1, slot8, function (slot0)
				PlayerPrefs.SetInt(slot10_1, slot0 and 1 or 0)
			end)
		else
			setActive(slot8, false)

			if not PlayerPrefs.HasKey(key) then
				PlayerPrefs.SetInt(key, 0)
			end
		end
	else
		setActive(slot8, false)

		slot7.anchoredPosition = Vector2.New(slot7.anchoredPosition.x, slot0_1.achieveOriginalY)
	end

	setActive(slot7, slot1_1:existAchieve())
	setActive(slot0_1.retreatBtn, slot3_1 == ChapterConst.TypeNone)
	slot0_1:onSubLayerContextChange()
	seriesAsync({
		function (slot0)
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.topPanel, false)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:updateStageInfo()
			slot0_1:updateAmbushRate(slot1_1.fleet.line, true)
			slot0_1:updateStageAchieve()
			slot0_1:updateStageBarrier()
			slot0_1:updateBombPanel()

			if slot3_1 == ChapterConst.TypeSham then
				slot0_1:updateShamProgress()
			end

			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:updateStageStrategy()
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:updateStageFleet()
			slot0_1:updateFleetBuff()
			onNextTick(slot0)
		end,
		function (slot0)
			local slot1, slot3
			slot1 = slot1_1:getConfig("scale")

			slot0_1:RecordTween("mapScale", LeanTween.value(go(slot0_1.map), slot0_1.map.localScale, Vector3.New(slot1[3], slot1[3], 1), slot1_0):setOnUpdateVector3(function (slot0)
				slot0_1.map.localScale = slot0
				slot0_1.float.localScale = slot0
			end):setOnComplete(System.Action(slot0)):setEase(LeanTweenType.easeOutSine).uniqueId)

			slot3 = LeanTween.value(go(slot0_1.map), slot0_1.map.pivot, Vector2.New(math.clamp(slot1[1] - 0.5, 0, 1), math.clamp(slot1[2] - 0.5, 0, 1)), slot1_0)

			slot3:setOnUpdateVector2(function (slot0)
				slot0_1.map.pivot = slot0
				slot0_1.float.pivot = slot0
			end):setEase(LeanTweenType.easeOutSine)
			slot0_1:RecordTween("mapPivot", slot3.uniqueId)
			shiftPanel(slot0_1.leftChapter, -slot0_1.leftChapter.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.rightChapter, slot0_1.rightChapter.rect.width + 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.bottomStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.topChapter, 0, slot0_1.topChapter.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.topStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.rightStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
			shiftPanel(slot0_1.leftStage, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		end
	}, function ()
		setActive(slot0_1.topChapter, false)
		setActive(slot0_1.leftChapter, false)
		setActive(slot0_1.rightChapter, false)

		slot0_1.leftCanvasGroup.blocksRaycasts = true
		slot0_1.rightCanvasGroup.blocksRaycasts = true

		slot0_1:initGrid()

		slot0_1.contextData.huntingRangeVisibility = slot0_1.contextData.huntingRangeVisibility - 1

		slot0_1.grid:toggleHuntingRange()
		slot0_1:unfrozen()

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.switchToMap = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.contextData.chapterVO
	slot2 = ChapterConst.TypeNone

	if slot1 then
		slot2 = slot1.getDataType(slot1)
	end

	slot3 = getProxy(ChapterProxy)

	if not LOCK_SOS then
		if slot1.getMapType(slot1) == Map.ESCORT then
			slot4 = slot3.escortMaps

			if #slot4 == 0 or _.any(slot4, function (slot0)
				return slot0.shouldFetch(slot0)
			end) then
				slot0_1.emit(slot0_1, LevelMediator2.ON_FETCH_ESCORT)

				return
			end
		end

		if slot3.subNextReqTime < pg.TimeMgr.GetInstance():GetServerTime() then
			slot0_1.emit(slot0_1, LevelMediator2.ON_FETCH_SUB_CHAPTER)

			return
		end
	end

	slot0_1:frozen()
	slot0_1:destroyGrid()
	slot0_1:RecordTween("mapScale", LeanTween.value(go(slot0_1.map), slot0_1.map.localScale, Vector3.New(1, 1, 1), slot1_0):setOnUpdateVector3(function (slot0)
		slot0_1.map.localScale = slot0
		slot0_1.float.localScale = slot0
	end):setOnComplete(System.Action(function ()
		if not slot0_1.contextData.chapterVO then
			setActive(slot0_1.topStage, false)
			setActive(slot0_1.bottomStage, false)
			setActive(slot0_1.leftStage, false)
			setActive(slot0_1.rightStage, false)
		end

		slot0_1:unfrozen()
	end)):setEase(LeanTweenType.easeOutSine).uniqueId)

	slot5 = LeanTween.value(go(slot0_1.map), slot0_1.map.pivot, Vector2.zero, slot1_0)

	slot5:setOnUpdateVector2(function (slot0)
		slot0_1.map.pivot = slot0
		slot0_1.float.pivot = slot0
	end):setEase(LeanTweenType.easeOutSine)
	slot0_1:RecordTween("mapPivot", slot5.uniqueId)
	setActive(slot0_1.topChapter, true)
	setActive(slot0_1.leftChapter, true)
	setActive(slot0_1.rightChapter, true)
	shiftPanel(slot0_1.leftChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.rightChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.bottomStage, 0, -slot0_1.bottomStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.topChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.topStage, 0, slot0_1.topStage.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.leftStage, -slot0_1.leftStage.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	shiftPanel(slot0_1.rightStage, slot0_1.rightStage.rect.width + 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)

	if slot0_1.stageTimer then
		slot0_1.stageTimer:Stop()

		slot0_1.stageTimer = nil
	end

	pg.UIMgr.GetInstance():UnblurPanel(slot0_1.topPanel, slot0_1._tf)
	slot0_1:hideAmbushInfo()
	setActive(slot0_1.strategyInfo, false)

	if slot0_1.ambushWarning and slot0_1.ambushWarning.activeSelf then
		slot0_1.ambushWarning:SetActive(false)
		slot0_1:unfrozen()
	end

	slot0_1.onSubLayerContextChange(slot0_1)
	slot0_1.setChapter(slot0_1, nil)
	slot0_1.updateEscortInfo(slot0_1)

	if slot2 == ChapterConst.TypeSham then
		slot0_1.contextData.mapIdx = slot0_1.contextData.chapterMapIdx
		slot0_1.contextData.chapterMapIdx = nil

		slot0_1.setMap(slot0_1, slot0_1.selectMap(slot0_1, slot0_1.maps))
	elseif slot2 == ChapterConst.TypeNone then
		slot0_1.updateMapItems(slot0_1)
		slot0_1.switchDifficulty(slot0_1)
		slot0_1.updateActivityBtns(slot0_1)
		slot0_1.updateCouldAnimator(slot0_1)
	end
end

slot0_0.updateStageInfo = function(slot0)
	local slot2, slot4, slot1_1, slot3_1
	slot1_1 = slot0.contextData.chapterVO
	slot2 = slot1_1:getDataType()
	slot3_1 = findTF(slot0.topStage, "timer")
	slot4 = findTF(slot0.topStage, "unlimit")

	setWidgetText(slot3_1, "--:--:--")

	if slot0.stageTimer then
		slot0.stageTimer:Stop()
	end

	if slot1_1:getConfig("time") < slot1_1:getRemainTime() or slot1_1:getConfig("time") >= 8640000 then
		setActive(slot3_1, false)
		setActive(slot4, true)
	else
		setActive(slot3_1, true)
		setActive(slot4, false)

		slot0.stageTimer = Timer.New(function ()
			setWidgetText(slot3_1, pg.TimeMgr:GetInstance():DescCDTime(slot1_1:getRemainTime()))
		end, 1, -1)

		slot0.stageTimer:Start()
		slot0.stageTimer.func()
	end
end

slot0_0.updateFleetBuff = function(slot0_1)
	local slot1, slot2, slot5, slot6, slot7, slot3_1, slot4_1
	slot1 = slot0_1.contextData.chapterVO
	slot2 = slot1.fleet
	slot3_1 = slot1:getFleetStgIds(slot2)
	slot4_1 = _.map(_.values(slot2:getCommanders()), function (slot0)
		return slot0:getSkills()[1]
	end)
	slot5 = findTF(slot0_1.topStage, "fleet_buffs")
	slot6 = findTF(slot0_1.topStage, "buff_tpl")

	setActive(slot6, false)

	slot7 = UIItemList.New(slot5, slot6)

	slot7:make(function (slot0, slot1, slot2)
		setActive(findTF(slot2, "frame"), false)
		setActive(findTF(slot2, "Text"), false)

		if slot0 == UIItemList.EventUpdate then
			local slot3_2_1
			if slot1 + 1 <= #slot3_1 then
				local slot3_2
				slot3_2 = pg.strategy_data_template[slot3_1[slot1 + 1]]

				GetImageSpriteFromAtlasAsync("strategyicon/" .. slot3_2.icon, "", slot2)
				onButton(slot0_1, slot2, function ()
					slot0_1:HandleShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						content = "",
						type = MSGBOX_TYPE_SINGLE_ITEM,
						drop = {
							type = DROP_TYPE_STRATEGY,
							id = slot3_2.id,
							cfg = slot3_2
						}
					})
				end, SFX_PANEL)

				return
			end

			slot3_2_1 = slot4_1[slot1 + 1 - #slot3_1]

			GetImageSpriteFromAtlasAsync("commanderskillicon/" .. slot3_2_1:getConfig("icon"), "", slot2)
			setText(findTF(slot2, "Text"), "Lv." .. slot3_2_1:getConfig("lv"))
			setActive(findTF(slot2, "Text"), true)
			setActive(findTF(slot2, "frame"), true)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(LevelMediator2.ON_COMMANDER_SKILL, slot3_2_1)
			end, SFX_PANEL)
		end
	end)
	slot7:align(#slot3_1 + #slot4_1)
	slot0_1:updateChapterBuff()
end

slot0_0.updateChapterBuff = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2 = findTF(slot0_1.topStage, "chapter_buff")
	slot3 = slot1_1:hasMitigation()

	SetActive(slot2, slot3)

	if slot3 then
		local slot5_1
		slot5_1 = GetSpriteFromAtlas("passstate", slot1_1:getRiskLevel() .. "_icon")

		setImageSprite(slot2, slot5_1, false)
		onButton(slot0_1, slot2, function ()
			if not slot1_1:hasMitigation() then
				return
			end

			slot0_1:HandleShowMsgBox({
				hideNo = true,
				type = MSGBOX_TYPE_DROP_ITEM,
				name = slot1_1:getChapterState(),
				sprite = slot5_1,
				content = i18n("level_risk_level_mitigation_rate", slot1_1:getRemainPassCount(), slot1_1:getMitigationRate())
			})
		end, SFX_PANEL)
	end
end

slot0_0.updateShamProgress = function(slot0)
	setText(findTF(slot0.topStage, "sham_progress/value"), slot0.contextData.chapterVO.progress .. " / " .. ChapterConst.ShamEnemyLimit)
end

slot0_0.updateAmbushRate = function(slot0, slot1, slot2)
	local slot3, slot10
	slot3 = slot0.contextData.chapterVO

	if not slot3.existAmbush(slot3) then
		return
	end

	slot4 = slot3.fleet
	slot7, slot8 = ChapterConst.GetAmbushDisplay(slot3:getAmbushRate(slot4, slot1))
	slot10 = findTF(slot0.topStage, "ambush/value2")

	setText(findTF(slot0.topStage, "ambush/value1"), math.floor(slot4:getInvestSums()))

	if slot2 and slot3.existEnemy(slot3, ChapterConst.SubjectPlayer, slot1.row, slot1.column) then
		setText(slot10, ChapterConst.EnemyAttackDisplay)
		setTextColor(slot10, Color.New(0.9607843137254902, 0.3764705882352941, 0.2823529411764706))
	else
		setText(slot10, slot7)
		setTextColor(slot10, slot8)
	end
end

slot0_0.displayAmbushInfo = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot7, slot9, slot10, slot11, slot3_1
	slot2 = slot0_1.contextData.chapterVO
	slot3_1 = slot2.fleet
	slot5 = pg.expedition_data_template[slot2:getChapterCell(slot3_1.line.row, slot3_1.line.column).attachmentId]
	slot6 = findTF(slot0_1.ambushInfo, "window")
	slot7 = findTF(slot0_1.ambushInfo, "window/ship/lv/Text")
	slot9 = findTF(slot0_1.ambushInfo, "window/evade/rate")
	slot10 = findTF(slot0_1.ambushInfo, "window/fight_button")
	slot11 = findTF(slot0_1.ambushInfo, "window/dodge_button")

	GetImageSpriteFromAtlasAsync("enemies/" .. slot5.icon, "", findTF(slot0_1.ambushInfo, "window/ship/icon"))
	setText(slot7, slot5.level)
	setText(slot9, math.floor(slot2:getAmbushDodge(slot3_1) * 100) .. "%")
	onButton(slot0_1, slot10, function ()
		slot0_1:emit(LevelMediator2.ON_OP, {
			arg1 = 0,
			type = ChapterConst.OpAmbush,
			id = slot3_1.id
		})
		slot0_1:hideAmbushInfo()
	end, SFX_UI_WEIGHANCHOR_ATTACK)
	onButton(slot0_1, slot11, function ()
		slot0_1:emit(LevelMediator2.ON_OP, {
			arg1 = 1,
			type = ChapterConst.OpAmbush,
			id = slot3_1.id
		})
		slot0_1:hideAmbushInfo()
	end, SFX_UI_WEIGHANCHOR_AVOID)
	setActive(slot0_1.ambushInfo, true)

	slot6.localScale = Vector3(1, 0, 1)

	LeanTween.scaleY(slot6.gameObject, 1, 0.3):setOnComplete(System.Action(slot1))
end

slot0_0.hideAmbushInfo = function(slot0)
	if slot0.ambushInfo and isActive(slot0.ambushInfo) then
		setActive(slot0.ambushInfo, false)
	end
end

slot0_0.updateStageAchieve = function(slot0)
	local slot1, slot3, slot5, slot6, slot7, slot9, slot10, slot16, slot17, slot18, slot4_1, slot8_1
	slot1 = slot0.contextData.chapterVO

	if not slot1.existAchieve(slot1) then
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

slot0_0.updateStageStrategy = function(slot0_1)
	local slot3, slot5, slot6, slot7, slot1_1, slot2_1, slot4_1, slot8_1, slot10_1, slot11_1, slot12_1, slot13_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2_1 = slot1_1.fleet
	slot3 = findTF(slot0_1.rightStage, "event")
	slot4_1 = findTF(slot3, "detail")
	slot5 = findTF(slot4_1, "click")
	slot6 = findTF(slot4_1, "items")
	slot7 = findTF(slot6, "item")
	slot8_1 = findTF(slot3, "collapse")

	setActive(slot7, false)

	slot10_1 = {}
	slot11_1 = {}

	_.each(slot1_1:getFleetStgs(slot2_1), function (slot0)
		if pg.strategy_data_template[slot0.id].type == ChapterConst.StgTypeForm then
			table.insert(slot10_1, slot0.id)
		else
			table.insert(slot11_1, slot0)
		end
	end)

	if _.any(slot1_1.fleets, function (slot0)
		return slot0:getFleetType() == FleetType.Submarine
	end) then
		table.insert(slot11_1, 2, {
			id = ChapterConst.StrategySubAutoAttack
		})
		table.insert(slot11_1, 2, {
			id = ChapterConst.StrategyHuntingRange
		})
	end

	slot12_1 = slot2_1:getFormationStg()

	table.insert(slot11_1, 1, {
		id = slot12_1
	})

	slot13_1 = UIItemList.New(slot6, slot7)

	slot13_1:make(function (slot0_2, slot1_2, slot2_2)
		local slot5, slot6
		if slot0_2 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot11_1[slot1_2 + 1]
			slot4_2, slot5 = nil

			if slot3_2.id == ChapterConst.StrategyHuntingRange then
				slot4_2 = 1
				slot5 = slot0_1.contextData.huntingRangeVisibility % 2 == 1 and "range_invisible" or "range_visible"
			elseif slot3_2.id == ChapterConst.StrategySubAutoAttack then
				slot4_2 = 1
				slot5 = slot1_1.subAutoAttack == 0 and "sub_dont_auto_attack" or "sub_auto_attack"
			else
				slot6 = pg.strategy_data_template[slot3_2.id]
				slot4_2 = slot6.type
				slot5 = slot6.icon
			end

			GetImageSpriteFromAtlasAsync("strategyicon/" .. slot5, "", slot2_2:Find("icon"))
			onButton(slot0_1, slot2_2, function ()
				local slot1
				if slot0_1.grid.quadState == ChapterConst.QuadStateStrategy and slot0_1.grid.quadClickProxy then
					slot0_1.grid.quadClickProxy()

					return
				end

				if slot3_2.id == ChapterConst.StrategyHuntingRange then
					slot0_1.grid:toggleHuntingRange()
					slot13_1.callback(slot0_2, slot1_2, slot2_2)
				elseif slot3_2.id == ChapterConst.StrategySubAutoAttack then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ai_change_" .. 1 - slot1_1.subAutoAttack + 1))
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpSubState,
						arg1 = 1 - slot1_1.subAutoAttack
					})
				else
					local slot0_3
					if slot3_2.id == ChapterConst.StrategyExchange then
						slot0_3 = slot1_1:getNextValidIndex(slot1_1.findex)

						if slot0_3 > 0 and slot3_2.count > 0 then
							slot0_1:HandleShowMsgBox({
								content = i18n("levelScene_who_to_exchange"),
								onYes = function ()
									slot0_1:emit(LevelMediator2.ON_OP, {
										type = ChapterConst.OpStrategy,
										id = slot2_1.id,
										arg1 = ChapterConst.StrategyExchange,
										arg2 = slot1_1.fleets[slot0_3].id
									})
								end
							})
						end

						return
					end

					if slot4_2 == ChapterConst.StgTypeForm then
						slot0_3 = slot2_1:getNextStgUser(slot3_2.id)
						slot1 = table.indexof(slot10_1, slot3_2.id)

						slot0_1:emit(LevelMediator2.ON_OP, {
							type = ChapterConst.OpStrategy,
							id = slot0_3,
							arg1 = slot10_1[slot1 % #slot10_1 + 1]
						})
					else
						slot0_1:displayStrategyInfo(slot3_2)
					end
				end
			end, SFX_PANEL)

			if slot4_2 == 1 then
				setText(slot2_2:Find("nums"), "")
				setActive(slot2_2:Find("mask"), false)
				setActive(slot2_2:Find("selected"), slot12_1 == slot3_2.id)
			else
				setText(slot2_2:Find("nums"), slot3_2.count)
				setActive(slot2_2:Find("mask"), slot3_2.count == 0)
				setActive(slot2_2:Find("selected"), false)
			end
		end
	end)
	slot13_1:align(#slot11_1)
	onButton(slot0_1, slot5, function ()
		shiftPanel(slot4_1, slot4_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot8_1, 0, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
	onButton(slot0_1, slot8_1, function ()
		shiftPanel(slot4_1, 30, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
		shiftPanel(slot8_1, slot8_1.rect.width + 200, nil, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	end, SFX_PANEL)
end

slot0_0.displayStrategyInfo = function(slot0_1, slot1_1)
	slot0_1.strategyPanel = slot0_1.strategyPanel or StrategyPanel.New(slot0_1.strategyInfo)

	slot0_1.strategyPanel:attach(slot0_1)
	slot0_1.strategyPanel:set(slot1_1)

	slot0_1.strategyPanel.onConfirm = function()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot0_1.contextData.chapterVO
		slot1 = slot0:getDataType()
		slot2 = slot0.fleet
		slot3 = pg.strategy_data_template[slot1_1.id]

		if not slot2:canUseStrategy(slot1_1) then
			return
		end

		slot4 = slot2:getNextStgUser(slot1_1.id)

		if slot3.type == ChapterConst.StgTypeForm then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot4,
				arg1 = slot1_1.id
			})
		elseif slot3.type == ChapterConst.StgTypeConsume then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot4,
				arg1 = slot1_1.id
			})
		end

		slot0_1:hideStrategyInfo()
	end

	slot0_1.strategyPanel.onCancel = function()
		slot0_1:hideStrategyInfo()
	end
end

slot0_0.selectStrategyTarget = function(slot0_1, slot1, slot2_1)
	local slot5, slot7, slot3_1, slot6_1
	slot3_1 = slot0_1.contextData.chapterVO
	slot5 = slot3_1.fleet.line
	slot6_1 = {}

	if slot1.id == ChapterConst.StrategyAirStrike then
		slot6_1 = slot3_1:calcAreaCells(slot5.row, slot5.column, slot1.arg[2], slot1.arg[3])
	elseif slot1.id == ChapterConst.StrategyCannon then
		slot6_1 = slot3_1:calcAreaCells(slot5.row, slot5.column, 0, slot1.arg[2])
	end

	slot6_1 = _.filter(slot6_1, function (slot0)
		return not slot3_1:existFleet(nil, slot0.row, slot0.column)
	end)

	_.each(slot6_1, function (slot0)
		slot0_1.grid:shiningTarget(slot0.row, slot0.column, true)
	end)

	slot7 = slot0_1.grid

	slot7:updateQuadCells(ChapterConst.QuadStateStrategy, slot6_1, function (slot0_2)
		_.each(slot6_1, function (slot0)
			slot0_1.grid:shiningTarget(slot0.row, slot0.column, false)
		end)

		if slot0_2 and _.any(slot6_1, function (slot0)
			return slot0.row == slot0_2.row and slot0.column == slot0_2.column
		end) and slot3_1:existEnemy(ChapterConst.SubjectPlayer, slot0_2.row, slot0_2.column) then
			slot2_1(slot0_2.row, slot0_2.column)
		else
			slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)
end

slot0_0.selectSquareBarrieredCell = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot7, slot6_1
	slot3 = slot0_1.contextData.chapterVO
	slot5 = slot3.fleet.line
	slot6_1 = slot3:calcSquareBarrierCells(slot5.row, slot5.column, slot1)
	slot7 = slot0_1.grid

	slot7:updateQuadCells(ChapterConst.QuadStateStrategy, slot6_1, function (slot0_2)
		if slot0_2 and _.any(slot6_1, function (slot0)
			return slot0.row == slot0_2.row and slot0.column == slot0_2.column
		end) then
			slot2_1(slot0_2.row, slot0_2.column)
		else
			slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)
end

slot0_0.hideStrategyInfo = function(slot0)
	if slot0.strategyPanel then
		slot0.strategyPanel:detach()
	end
end

slot0_0.updateStageFleet = function(slot0_1)
	local slot1, slot2, slot4, slot5, slot3_1
	slot1 = slot0_1.contextData.chapterVO
	slot2 = findTF(slot0_1.leftStage, "fleet")
	slot3_1 = findTF(slot2, "shiptpl")
	slot4 = slot0_1:findTF("fleet_info/number", slot0_1.topStage)

	setActive(slot3_1, false)
	setText(slot4, slot1.fleet.id)

	slot5 = function(slot0, slot1_2)
		local slot2
		slot2 = UIItemList.New(slot0, slot3_1)

		slot2:make(function (slot0, slot1, slot2_3)
			local slot4, slot9, slot10, slot11, slot13, slot14
			if slot0 == UIItemList.EventUpdate then
				local slot3_3, slot6_3, slot7_3, slot8_3, slot12_3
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
				slot12_3 = slot4 < ChapterConst.HpGreen

				setActive(slot10, not slot12_3)
				setActive(slot11, slot12_3)

				slot14 = slot9
				slot9.GetComponent(slot14, typeof(Slider)).fillRect = slot12_3 and slot11 or slot10

				setSlider(slot9, 0, 10000, slot4)
				setActive(findTF(slot2_3, "repairmask"), slot12_3)

				slot13 = findTF(slot2_3, "repairmask/icon").gameObject

				if not slot12_3 then
					LeanTween.cancel(slot13)
					setImageAlpha(slot13, 1)
				end

				if slot12_3 and not LeanTween.isTweening(slot13) then
					LeanTween.alpha(rtf(slot13), 0, 2):setLoopPingPong()
				end

				onButton(slot0_1, slot2_3, function ()
					if slot12_3 then
						slot0_1:displayRepairWindow(slot3_3)
					end
				end, SFX_PANEL)
			end
		end)
		slot2:align(#slot1_2)
	end

	slot5(slot2:Find("main"), slot1.fleet:getShipsByTeam(TeamType.Main, true))
	slot5(slot2:Find("vanguard"), slot1.fleet:getShipsByTeam(TeamType.Vanguard, true))
	slot1.fleet:clearShipHpChange()
end

slot0_0.displayRepairWindow = function(slot0_1, slot1_1)
	local slot3, slot4, slot7, slot2_1, slot5_1, slot6_1, slot8_1
	slot2_1 = slot0_1.contextData.chapterVO
	slot3 = slot2_1:getDataType()
	slot4 = getProxy(ChapterProxy)
	slot5_1, slot6_1, slot7, slot8_1 = nil

	if slot3 == ChapterConst.TypeSham then
		slot5_1 = slot2_1.repairTimes
		slot6_1, slot7, slot8_1 = ChapterConst.GetShamRepairParams()
	elseif slot3 == ChapterConst.TypeNone then
		slot5_1 = slot4.repairTimes
		slot6_1, slot7, slot8_1 = ChapterConst.GetRepairParams()
	end

	slot0_1.repairPanel = slot0_1.repairPanel or RepairPanel.New(slot0_1.repairWindow)

	slot0_1.repairPanel:attach(slot0_1)
	slot0_1.repairPanel:set(slot5_1, slot6_1, slot7, slot8_1)

	slot0_1.repairPanel.onConfirm = function()
		if slot6_1 - math.min(slot5_1, slot6_1) == 0 and slot0_1.player:getTotalGem() < slot8_1 then
			pg.TipsMgr:GetInstance():ShowTips(i18n("common_no_rmb"))

			return
		end

		slot0_1:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpRepair,
			id = slot2_1.fleet.id,
			arg1 = slot1_1.id
		})
		slot0_1:hideRepairWindow()
	end

	slot0_1.repairPanel.onCancel = function()
		slot0_1:hideRepairWindow()
	end
end

slot0_0.hideRepairWindow = function(slot0)
	if slot0.repairPanel then
		slot0.repairPanel:detach()
	end
end

slot0_0.displayRemasterPanel = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = getProxy(ChapterProxy)
	slot0_1.remasterPanel = slot0_1.remasterPanel or RemasterPanel.New(slot0_1.remasterWindow)

	slot0_1.remasterPanel:attach(slot0_1)

	slot2 = {}
	slot3 = pg.TimeMgr.GetInstance()

	for slot7, slot8 in ipairs(pg.re_map_template.all) do
		table.insert(slot2, pg.re_map_template[slot8])
	end

	slot0_1.remasterPanel:set(slot2, slot1.remasterTickets)

	slot0_1.remasterPanel.onItem = function(slot0)
		slot0_1:setMap(pg.chapter_template[slot0.config_data[1]].map)
		slot0_1:hideRemasterPanel()
	end

	slot0_1.remasterPanel.onCancel = function()
		slot0_1:hideRemasterPanel()
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.remasterPanel._tf)
end

slot0_0.hideRemasterPanel = function(slot0)
	if slot0.remasterPanel then
		slot0.remasterPanel:detach()
		pg.UIMgr.GetInstance():UnblurPanel(slot0.remasterPanel._tf, slot0._tf)
		setParent(slot0.remasterPanel._tf, slot0.topPanel, false)
	end
end

slot0_0.initGrid = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.contextData.chapterVO

	setActive(slot0_1.uiMain, true)

	slot0_1.levelGrid.localEulerAngles = Vector3(slot1.theme.angle, 0, 0)
	slot0_1.grid = LevelGrid.New(slot0_1.dragLayer)
	slot3 = slot0_1.grid

	slot3:attach(slot0_1)

	slot3 = slot0_1.grid

	slot3:setItems(slot0_1.shipTpl, slot0_1.subTpl, slot0_1.transportTpl, slot0_1.transportTargetTpl, slot0_1.enemyTpl, slot0_1.deadTpl, slot0_1.boxTpl, slot0_1.supplyTpl, slot0_1.rivalTpl, slot0_1.championTpl, slot0_1.spineTpl, slot0_1.oniTpl, slot0_1.oniTargetTpl, slot0_1.bombEnemyTpl, slot0_1.arrowTarget)

	slot0_1.grid.onCellClick = function(slot0)
		slot0_1:clickGridCell(slot0)
	end

	if slot1:getDataType() == ChapterConst.TypeNone then
		slot0_1.grid.onShipStepChange = function(slot0)
			slot0_1:updateAmbushRate(slot0)
		end
	end

	slot0_1.grid.onShipArrived = function()
		slot0_1:overrideChapter()
		slot0_1:updateAmbushRate(slot0_1.contextData.chapterVO.fleet.line, true)
		slot0_1:updateStageStrategy()
	end

	slot0_1.grid:initAll()
	slot0_1:enableLevelCamera()
end

slot0_0.destroyGrid = function(slot0)
	if slot0.grid then
		slot0.grid:detach()

		slot0.grid = nil

		slot0:disableLevelCamera()
		setActive(slot0.dragLayer, true)
		setActive(slot0.uiMain, false)
	end
end

slot0_0.clickGridCell = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9
	if not slot0.isfrozen(slot0) then
		slot2 = slot0.contextData.chapterVO
		slot3 = slot2.getDataType(slot2)
		slot4 = slot2.fleet
		slot5 = slot2.getChapterCell(slot2, slot4.line.row, slot4.line.column)
		slot6 = _.detect(slot2.fleets, function (slot0)
			return slot0:getFleetType() == FleetType.Normal and slot0.line.row == slot1_1.row and slot0.line.column == slot1_1.column
		end)

		if slot6 and slot3 == ChapterConst.TypeNone and slot6.isValid(slot6) and slot6.id ~= slot4.id then
			slot0.emit(slot0, LevelMediator2.ON_OP, {
				type = ChapterConst.OpSwitch,
				id = slot6.id
			})

			return
		end

		if slot2.checkAnyInteractive(slot2) then
			triggerButton(slot0.funcBtn)
		elseif slot2.getRound(slot2) == ChapterConst.RoundEnemy then
			slot0.emit(slot0, LevelMediator2.ON_OP, {
				type = ChapterConst.OpEnemyRound
			})
		elseif slot6 and slot3 == ChapterConst.TypeSham then
			slot0.emit(slot0, LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
		elseif slot1_1.row ~= slot4.line.row or slot1_1.column ~= slot4.line.column then
			slot8 = slot2.getChapterCell(slot2, slot1_1.row, slot1_1.column)

			if slot8.attachment == ChapterConst.AttachStory and slot8.data == ChapterConst.StoryObstacle and slot8.flag == 3 then
				pg.TipsMgr:GetInstance():ShowTips(i18n("map_event_stop_tip"))

				return
			elseif not slot2.considerAsStayPoint(slot2, ChapterConst.SubjectPlayer, slot1_1.row, slot1_1.column) then
				return
			elseif slot2.existMoveLimit(slot2) and not _.any(slot2.calcWalkableCells(slot2, ChapterConst.SubjectPlayer, slot4.line.row, slot4.line.column, slot4.getSpeed(slot4)), function (slot0)
				return slot0.row == slot1_1.row and slot0.column == slot1_1.column
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("destination_not_in_range"))

				return
			end

			slot9 = slot2.findPath(slot2, ChapterConst.SubjectPlayer, slot4.line, {
				row = slot1_1.row,
				column = slot1_1.column
			})

			if slot9 < PathFinding.PrioObstacle then
				slot0.emit(slot0, LevelMediator2.ON_OP, {
					type = ChapterConst.OpMove,
					id = slot4.id,
					arg1 = slot1_1.row,
					arg2 = slot1_1.column
				})
			elseif slot9 < PathFinding.PrioForbidden then
				pg.TipsMgr:GetInstance():ShowTips(i18n("destination_can_not_reach"))
			else
				pg.TipsMgr:GetInstance():ShowTips(i18n("destination_can_not_reach"))
			end
		end
	end
end

slot0_0.tryAutoTrigger = function(slot0)
	local slot2
	if not slot0.doSafeCheck(slot0) then
		slot2 = slot0.contextData.chapterVO

		if slot2.checkAnyInteractive(slot2) then
			triggerButton(slot0.funcBtn)
		elseif slot2.getRound(slot2) == ChapterConst.RoundEnemy then
			slot0.emit(slot0, LevelMediator2.ON_OP, {
				type = ChapterConst.OpEnemyRound
			})
		elseif slot2.existMoveLimit(slot2) and slot2.getRound(slot2) == ChapterConst.RoundPlayer then
			slot0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end
end

slot0_0.tryAutoAction = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.contextData.chapterVO
	slot2_1 = nil
	slot2_1 = coroutine.wrap(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6
		slot0 = false
		slot1 = false

		for slot5, slot6 in pairs(slot1_1.cells) do
			if slot6.trait == ChapterConst.TraitLurk then
				slot0 = true

				break
			end
		end

		for slot5, slot6 in ipairs(slot1_1.champions) do
			if slot6.trait == ChapterConst.TraitLurk then
				slot0 = true

				if slot6.attachment == ChapterConst.AttachOni then
					slot1 = slot6

					break
				end
			end
		end

		slot2 = slot1_1:isPlayingWithBombEnemy()
		slot3 = slot1_1:findChapterCell(ChapterConst.AttachBoss)

		if slot3 and slot3.flag == 1 or slot1_1:existOni() then
			slot5 = slot1_1:getDefeatStory(slot1_1.defeatCount)

			if slot5 and type(slot5) == "number" and not pg.StoryMgr.GetInstance():IsPlayed(slot5) then
				pg.m02:sendNotification(GAME.STORY_UPDATE, {
					storyId = slot5
				})
				slot0_1:emit(LevelMediator2.ON_PERFORM_COMBAT, slot5)
			end

			if slot5 and type(slot5) == "string" then
				pg.StoryMgr.GetInstance():Play(slot5)
			end
		end

		if slot0 then
			slot0_1:frozen()

			if slot1 or slot2 then
				slot4 = nil

				if slot1 then
					slot4 = "SpUnit"
				end

				if slot2 then
					slot4 = "SpBomb"
				end

				if slot4 then
					slot5 = slot0_1

					slot5:doPlayAnim(slot4, function (slot0)
						setActive(slot0, false)
						slot2_1()
					end)
					coroutine.yield()
				end

				slot5 = slot1_1:getSpAppearStory()

				if slot5 and #slot5 > 0 then
					slot6 = pg.StoryMgr.GetInstance()

					slot6:Play(slot5, function ()
						local slot0
						slot0 = slot1_1:getSpAppearGuide()

						if slot0 and #slot0 > 0 then
							pg.SystemGuideMgr:GetInstance():PlayByGuideId(slot0, {}, onNextTick(slot2_1))
						else
							onNextTick(slot2_1)
						end
					end)
					coroutine.yield()
				end
			else
				slot0_1:doTracking(slot2_1)
				coroutine.yield()
			end

			if not slot0_1.contextData.chapterVO then
				return
			end

			slot0_1:tryPlayChapterStory()

			slot4 = slot1_1:findChapterCell(ChapterConst.AttachBoss)

			if slot4 and slot4.trait == ChapterConst.TraitLurk then
				slot0_1.grid:focusOnCell(slot4, slot2_1)
				coroutine.yield()
			end

			slot0_1:updateTrait(ChapterConst.TraitVirgin)
			slot0_1.grid:updateAttachments()
			slot0_1.grid:updateChampions()
			slot0_1:updateTrait(ChapterConst.TraitNone)
			slot0_1:overrideChapter()
			Timer.New(slot2_1, 0.5, 1):Start()
			coroutine.yield()
			slot0_1:unfrozen()
		end

		if not slot0_1:doSafeCheck() then
			slot0_1.grid:updateQuadCells(ChapterConst.QuadStateNormal)
		end
	end)

	slot2_1()
end

slot0_0.doSafeCheck = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot6_1
	slot1 = slot0_1.contextData.chapterVO
	slot2 = slot1.getDataType(slot1)
	slot3 = slot1.fleet
	slot4 = slot3.line

	_.each(slot1.fleets, function (slot0)
		if slot0.getFleetType(slot0) == FleetType.Submarine and not slot0.isValid(slot0) then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat,
				id = slot0.id
			})
		end
	end)

	if slot1.getPlayType(slot1) == ChapterConst.TypeTransport then
		slot5 = _.detect(slot1.fleets, function (slot0)
			return slot0:getFleetType() == FleetType.Transport
		end)
		slot6_1 = slot1.findChapterCell(slot1, ChapterConst.AttachTransport_Target)

		assert(slot5, "transport fleet not exist.")
		assert(slot6_1, "transport target not exist.")

		if not slot5.isValid(slot5) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_escort_lose"))
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		elseif slot5.line.row == slot6_1.row and slot5.line.column == slot6_1.column and not slot1.existEnemy(slot1, ChapterConst.SubjectPlayer, slot6_1.row, slot6_1.column) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_escort_win"))
			slot0_1:emit(LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			return true
		end
	end

	if slot1.existOni(slot1) then
		slot5 = slot1.checkOniState(slot1)

		if slot5 == 1 then
			slot0_1.emit(slot0_1, LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			return true
		elseif slot5 == 2 then
			slot0_1.emit(slot0_1, LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	elseif slot1.isPlayingWithBombEnemy(slot1) then
		if slot1.getBombChapterInfo(slot1).action_times * 2 <= slot1.roundIndex then
			slot0_1.emit(slot0_1, LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	else
		slot5 = slot1.findChapterCell(slot1, ChapterConst.AttachBoss)

		if slot5 and slot5.flag == 1 then
			slot0_1.emit(slot0_1, LevelMediator2.ON_OP, {
				win = true,
				type = ChapterConst.OpRetreat
			})

			slot6_1 = pg.TimeMgr.GetInstance()

			if slot1.getConfig(slot1, "type") == Chapter.CustomFleet and not slot1.isActivity(slot1) and slot6_1.IsSameDay(slot6_1, slot1.getStartTime(slot1), slot6_1.GetServerTime(slot6_1)) then
				getProxy(DailyLevelProxy):EliteCountPlus()
			end

			pg.TipsMgr:GetInstance():ShowTips(i18n("levelScene_chapter_win"))

			slot7 = getProxy(PlayerProxy):getData()

			if slot1.id == 103 and not slot7.GetCommonFlag(slot7, BATTLE_AUTO_ENABLED) then
				slot0_1.HandleShowMsgBox(slot0_1, {
					modal = true,
					hideNo = true,
					content = i18n("battle_autobot_unlock")
				})
				slot0_1.emit(slot0_1, LevelMediator2.NOTICE_AUTOBOT_ENABLED, {})
			end

			return true
		end
	end

	if slot2 == ChapterConst.TypeSham and ChapterConst.ShamEnemyLimit <= slot1.progress then
		if slot1.shamResetCount < ChapterConst.ShamResetCountLimit then
			slot0_1.HandleShowMsgBox(slot0_1, {
				modal = true,
				content = i18n("sham_count_reset"),
				onYes = function ()
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end,
				onNo = function ()
					slot0_1:switchToMap()
				end
			})
		else
			slot0_1.HandleShowMsgBox(slot0_1, {
				modal = true,
				hideNo = true,
				content = i18n("sham_count_limit"),
				onYes = function ()
					slot0_1:switchToMap()
				end,
				onNo = function ()
					slot0_1:switchToMap()
				end
			})
		end

		return true
	end

	if not slot1.inWartime(slot1) then
		slot0_1.emit(slot0_1, LevelMediator2.ON_TIME_UP)

		return true
	end

	if not slot3.isValid(slot3) then
		if slot2 == ChapterConst.TypeSham then
			slot6_1 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if not (slot6_1 and slot6_1:getContextByMediator(ShamPreCombatMediator)) then
				slot0_1.HandleShowMsgBox(slot0_1, {
					modal = true,
					content = i18n("formation_reform_tip"),
					onYes = function ()
						slot0_1:emit(LevelMediator2.ON_OPEN_SHAM_PRE_COMABT)
					end
				})
			end

			return true
		elseif slot2 == ChapterConst.TypeNone then
			slot5 = slot1.getNextValidIndex(slot1)

			if slot5 > 0 then
				slot6_1 = slot1.fleets[slot5]

				slot7 = function()
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpSwitch,
						id = slot6_1.id
					})
				end

				slot0_1:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("formation_switch_tip", slot6_1.name),
					onYes = slot7,
					onNo = slot7
				})
			else
				slot6 = function()
					slot0_1:emit(LevelMediator2.ON_OP, {
						type = ChapterConst.OpRetreat
					})
				end

				slot0_1:HandleShowMsgBox({
					modal = true,
					hideNo = true,
					content = i18n("formation_invalide"),
					onYes = slot6,
					onNo = slot6
				})
			end

			return true
		end
	end

	slot5 = slot1:getConfig("act_id")

	if not slot0_1.contextData.map:isRemaster() and slot5 ~= 0 then
		slot7 = getProxy(ActivityProxy):getActivityById(slot5)

		if not slot7 or slot7.isEnd(slot7) then
			slot0_1.emit(slot0_1, LevelMediator2.ON_OP, {
				type = ChapterConst.OpRetreat
			})

			return true
		end
	end

	slot6 = slot1.getChapterCell(slot1, slot4.row, slot4.column)

	if slot6.attachment == ChapterConst.AttachBox and slot6.flag ~= 1 then
		triggerButton(slot0_1.funcBtn)

		return true
	end

	return false
end

slot0_0.tryPlayChapterStory = function(slot0)
	local slot3, slot4, slot5, slot1_1
	slot1_1 = slot0.contextData.chapterVO

	if slot1_1:getDataType() == ChapterConst.TypeNone then
		slot3 = slot1_1:getConfig("story_refresh")
		slot4 = slot1_1:getWaveCount()

		if slot3 and slot3[slot4] and slot3[slot4] ~= "" then
			if slot4 == 1 and pg.map_event_list[slot1_1.id] and pg.map_event_list[slot1_1.id].help_open == 1 then
				slot5 = pg.StoryMgr.GetInstance()

				slot5:Play(slot3[slot4], function ()
					if PlayerPrefs.GetInt("help_displayed_on_" .. slot1_1.id, 0) == 0 then
						triggerButton(GameObject.Find("OverlayCamera/Overlay/UIMain/top/bottom_stage/help_button"))
						PlayerPrefs.SetInt("help_displayed_on_" .. slot1_1.id, 1)
					end
				end)
			else
				pg.StoryMgr.GetInstance():Play(slot3[slot4])
			end
		elseif slot4 == 1 and pg.map_event_list[slot1_1.id] and pg.map_event_list[slot1_1.id].help_open == 1 and PlayerPrefs.GetInt("help_displayed_on_" .. slot1_1.id, 0) == 0 then
			triggerButton(GameObject.Find("OverlayCamera/Overlay/UIMain/top/bottom_stage/help_button"))
			PlayerPrefs.SetInt("help_displayed_on_" .. slot1_1.id, 1)
		end

		slot5 = slot1_1:getConfig("story_refresh_boss")

		if slot5 and slot5 ~= "" and slot1_1:bossRefreshed() then
			pg.StoryMgr.GetInstance():Play(slot5)
		end
	end

	if slot1_1:getPlayType() == ChapterConst.TypeMainSub then
		pg.StoryMgr:GetInstance():PlayGuide("NG003")
	elseif slot1_1.id == 1160002 then
		pg.StoryMgr:GetInstance():PlayGuide("NG0011")
	elseif slot1_1.id == 1200001 then
		pg.GuideMgr:GetInstance():play("NG0014")
	end
end

slot0_0.doTracking = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1.frozen(slot0_1)

	slot2_1 = function()
		local slot0, slot1
		slot0 = slot0_1.radar

		slot0:SetActive(true)

		slot0 = tf(slot0_1.radar)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetSiblingIndex(1)

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetEndEvent(function (slot0)
			slot0_1.radar:SetActive(false)
			slot0_1:unfrozen()
			slot1_1()
		end)
		playSoundEffect(SFX_UI_WEIGHANCHOR_SEARCH)
	end

	if not slot0_1.radar then
		slot3 = PoolMgr.GetInstance()

		slot3:GetUI("RadarEffectUI", true, function (slot0)
			slot0:SetActive(true)

			slot0_1.radar = slot0

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.destroyTracking = function(slot0)
	if slot0.radar then
		PoolMgr.GetInstance():ReturnUI("RadarEffectUI", slot0.radar)

		slot0.radar = nil
	end
end

slot0_0.doAmbushWarning = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1.frozen(slot0_1)

	slot2_1 = function()
		local slot0, slot1
		slot0_1.ambushWarning:SetActive(true)

		slot0 = tf(slot0_1.ambushWarning)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetSiblingIndex(1)

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetTriggerEvent(function (slot0)
			slot1_1()
		end)
		slot1:SetEndEvent(function (slot0)
			slot0_1.ambushWarning:SetActive(false)
			slot0_1:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
		Timer.New(function ()
			playSoundEffect(SFX_UI_WARNING)
		end, 1, 1):Start()
	end

	if not slot0_1.ambushWarning then
		slot3 = PoolMgr.GetInstance()

		slot3:GetUI("ambushwarnui", true, function (slot0)
			slot0:SetActive(true)

			slot0_1.ambushWarning = slot0

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.destroyAmbushWarn = function(slot0)
	if slot0.ambushWarning then
		PoolMgr.GetInstance():ReturnUI("ambushwarnui", slot0.ambushWarning)

		slot0.ambushWarning = nil
	end
end

slot0_0.doPlayAirStrike = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5, slot4_1
	slot4_1 = function()
		local slot0, slot1
		slot0_1.playing = true

		slot0_1:frozen()
		slot0_1.airStrike:SetActive(true)

		slot0 = tf(slot0_1.airStrike)

		slot0:SetParent(pg.UIMgr:GetInstance().OverlayMain.transform, false)
		slot0:SetAsLastSibling()
		setActive(slot0:Find("words/be_striked"), slot1_1 == ChapterConst.SubjectChampion)
		setActive(slot0:Find("words/strike_enemy"), slot1_1 == ChapterConst.SubjectPlayer)

		slot1 = function()
			slot0_1.playing = false

			SetActive(slot0_1.airStrike, false)

			if slot3_1 then
				slot3_1()
			end

			slot0_1:unfrozen()
		end

		slot0:GetComponent("DftAniEvent"):SetEndEvent(slot1)

		if slot2_1 then
			onButton(slot0_1, slot0, slot1, SFX_PANEL)
		else
			removeOnButton(slot0)
		end

		playSoundEffect(SFX_UI_WARNING)
	end

	if not slot0_1.airStrike then
		slot5 = PoolMgr.GetInstance()

		slot5:GetUI("AirStrike", true, function (slot0)
			slot0:SetActive(true)

			slot0_1.airStrike = slot0

			slot4_1()
		end)
	else
		slot4_1()
	end
end

slot0_0.destroyAirStrike = function(slot0)
	if slot0.airStrike then
		slot0.airStrike:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("AirStrike", slot0.airStrike)

		slot0.airStrike = nil
	end
end

slot0_0.doPlayAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot6, slot4_1, slot5_1
	slot0_1:frozen()

	slot0_1.uiAnims = slot0_1.uiAnims or {}
	slot4_1 = slot0_1.uiAnims[slot1_1]

	slot5_1 = function()
		local slot0
		slot0_1.playing = true

		slot4_1:SetActive(true)

		if slot3_1 then
			slot3_1(slot4_1)
		end

		slot0 = tf(slot4_1)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetAsLastSibling()
		slot0:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1.playing = false

			slot2_1(slot4_1)
			slot0_1:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not slot4_1 then
		slot6 = PoolMgr.GetInstance()

		slot6:GetUI(slot1_1, true, function (slot0)
			slot0:SetActive(true)

			slot0_1.uiAnims[slot1_1] = slot0
			slot4_1 = slot0_1.uiAnims[slot1_1]

			slot5_1()
		end)
	else
		slot5_1()
	end
end

slot0_0.destroyUIAnims = function(slot0)
	if slot0.uiAnims then
		for slot4, slot5 in pairs(slot0.uiAnims) do
			slot5:GetComponent("DftAniEvent"):SetEndEvent(nil)
			PoolMgr.GetInstance():ReturnUI(slot4, slot5)
		end

		slot0.uiAnims = nil
	end
end

slot0_0.doPlayTorpedo = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = function()
		local slot0, slot1
		slot0_1.playing = true
		slot0 = slot0_1

		slot0:frozen()

		slot0 = slot0_1.torpetoAni

		slot0:SetActive(true)

		slot0 = tf(slot0_1.torpetoAni)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetAsLastSibling()

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetEndEvent(function (slot0)
			slot0_1.playing = false

			SetActive(slot0_1.torpetoAni, false)

			if slot1_1 then
				slot1_1()
			end

			slot0_1:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not slot0_1.torpetoAni then
		slot3 = PoolMgr.GetInstance()

		slot3:GetUI("Torpeto", true, function (slot0)
			slot0:SetActive(true)

			slot0_1.torpetoAni = slot0

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.destroyTorpedo = function(slot0)
	if slot0.torpetoAni then
		slot0.torpetoAni:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("Torpeto", slot0.torpetoAni)

		slot0.torpetoAni = nil
	end
end

slot0_0.doPlayStrikeAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot9, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot0_1.strikeAnims = slot0_1.strikeAnims or {}
	slot4_1, slot5_1, slot6_1 = nil

	slot7_1 = function()
		local slot0, slot1
		if coroutine.status(slot6_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot6_1)

			assert(slot0, slot1)
		end
	end

	slot6_1 = coroutine.create(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6_2, slot7_2
		slot0_1.playing = true

		slot0_1:frozen()

		slot0 = slot0_1.strikeAnims[slot2_1]

		setActive(slot0, true)

		slot1 = tf(slot0)
		slot2 = findTF(slot1, "torpedo")
		slot3 = findTF(slot1, "mask/painting")
		slot4 = findTF(slot1, "ship")

		setParent(slot4_1, slot3:Find("fitter"), false)
		setParent(slot5_1, slot4, false)
		setActive(slot4, false)
		setActive(slot2, false)
		slot1:SetParent(pg.UIMgr:GetInstance().OverlayMain.transform, false)
		slot1:SetAsLastSibling()

		slot5 = slot1:GetComponent("DftAniEvent")
		slot6_2 = slot5_1:GetComponent("SpineAnimUI")
		slot7_2 = slot6_2:GetComponent("SkeletonGraphic")

		slot5:SetStartEvent(function (slot0)
			slot6_2:SetAction("attack", 0)

			slot7_2.freeze = true
		end)
		slot5:SetTriggerEvent(function (slot0)
			slot7_2.freeze = false

			slot6_2:SetActionCallBack(function (slot0)
				if slot0 == "action" then
					-- Nothing
				elseif slot0 == "finish" then
					slot7_2.freeze = true
				end
			end)
		end)
		slot5:SetEndEvent(function (slot0)
			slot7_2.freeze = false

			slot7_1()
		end)
		onButton(slot0_1, slot1, slot7_1, SFX_CANCEL)
		coroutine.yield()

		slot7_2.freeze = false

		retPaintingPrefab(slot3, slot1_1:getPainting())
		PoolMgr.GetInstance():ReturnSpineChar(slot1_1:getPrefab(), slot5_1)
		setActive(slot0, false)

		slot0_1.playing = false

		slot0_1:unfrozen()

		if slot3_1 then
			slot3_1()
		end
	end)

	slot8_1 = function()
		if slot0_1.strikeAnims[slot2_1] and slot4_1 and slot5_1 then
			slot7_1()
		end
	end

	PoolMgr.GetInstance():GetPainting(slot1_1:getPainting(), true, function (slot0)
		slot4_1 = slot0

		slot8_1()
	end)
	PoolMgr.GetInstance():GetSpineChar(slot1_1:getPrefab(), true, function (slot0)
		slot5_1 = slot0
		slot5_1.transform.localScale = Vector3.one

		slot8_1()
	end)

	if not slot0_1.strikeAnims[slot2_1] then
		slot9 = PoolMgr.GetInstance()

		slot9:GetUI(slot2_1, true, function (slot0)
			slot0_1.strikeAnims[slot2_1] = slot0

			slot8_1()
		end)
	end
end

slot0_0.destroyStrikeAnim = function(slot0)
	if slot0.strikeAnims then
		for slot4, slot5 in pairs(slot0.strikeAnims) do
			slot5:GetComponent("DftAniEvent"):SetEndEvent(nil)
			PoolMgr.GetInstance():ReturnUI(slot4, slot5)
		end

		slot0.strikeAnims = nil
	end
end

slot0_0.doSignalSearch = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1.frozen(slot0_1)

	slot2_1 = function()
		local slot0, slot1
		slot0_1.playing = true
		slot0 = slot0_1.signalAni

		slot0:SetActive(true)

		slot0 = tf(slot0_1.signalAni)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetAsLastSibling()

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetEndEvent(function (slot0)
			slot0_1.playing = false

			SetActive(slot0_1.signalAni, false)

			if slot1_1 then
				slot1_1()
			end

			slot0_1:unfrozen()
		end)
		playSoundEffect(SFX_UI_WARNING)
	end

	if not slot0_1.signalAni then
		slot3 = PoolMgr.GetInstance()

		slot3:GetUI("SignalUI", true, function (slot0)
			slot0:SetActive(true)

			slot0_1.signalAni = slot0

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.destroySignalSearch = function(slot0)
	if slot0.signalAni then
		slot0.signalAni:GetComponent("DftAniEvent"):SetEndEvent(nil)
		PoolMgr.GetInstance():ReturnUI("SignalUI", slot0.signalAni)

		slot0.signalAni = nil
	end
end

slot0_0.doPlayCommander = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1
	slot0_1:frozen()
	setActive(slot0_1.commanderTinkle, true)

	slot3 = slot1:getSkills()

	setText(slot0_1.commanderTinkle:Find("name"), #slot3 > 0 and slot3[1]:getConfig("name") or "")
	setImageSprite(slot0_1.commanderTinkle:Find("icon"), GetSpriteFromAtlas("commanderhrz/" .. slot1:getConfig("painting"), ""))

	slot4_1 = slot0_1.commanderTinkle:GetComponent(typeof(CanvasGroup))
	slot4_1.alpha = 0
	slot5_1 = Vector2(248, 237)

	LeanTween.value(go(slot0_1.commanderTinkle), 0, 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot0_1.commanderTinkle.localPosition
		slot1.x = slot5_1.x + -100 * (1 - slot0)
		slot0_1.commanderTinkle.localPosition = slot1
		slot4_1.alpha = slot0
	end)):setEase(LeanTweenType.easeOutSine)
	LeanTween.value(go(slot0_1.commanderTinkle), 0, 1, 0.3):setDelay(0.7):setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot0_1.commanderTinkle.localPosition
		slot1.x = slot5_1.x + 100 * slot0
		slot0_1.commanderTinkle.localPosition = slot1
		slot4_1.alpha = 1 - slot0
	end)):setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1:unfrozen()
	end))
end

slot0_0.strikeEnemy = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7
	slot0_1:frozen()

	slot4 = slot0_1.grid
	slot5 = slot0_1.levelCam
	slot7 = slot0_1.uiCam
	slot0_1.damageText.position = slot7:ScreenToWorldPoint(slot5:WorldToScreenPoint(slot4:shakeCell(slot1).position))
	slot6 = slot0_1.damageText.localPosition
	slot6.y = slot6.y + 40
	slot6.z = 0

	slot0_1:easeDamage(slot6, slot2, function ()
		slot0_1:unfrozen()
		slot3_1()
	end)
end

slot0_0.easeDamage = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4
	slot0_1:frozen()
	setText(slot0_1.damageText, slot2)
	setActive(slot0_1.damageText, true)

	slot0_1.damageText.localPosition = slot1_1
	slot4 = LeanTween.value(go(slot0_1.damageText), 0, 1, 1)
	slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot0_1.damageText.localPosition
		slot1.y = slot1_1.y + 60 * slot0
		slot0_1.damageText.localPosition = slot1

		setTextAlpha(slot0_1.damageText, 1 - slot0)
	end))

	slot4:setOnComplete(System.Action(function ()
		setActive(slot0_1.damageText, false)
		slot0_1:unfrozen()

		if slot3_1 then
			slot3_1()
		end
	end))
end

slot0_0.easeAvoid = function(slot0_1, slot1, slot2_1)
	local slot3, slot6, slot5_1, slot4_1
	slot0_1:frozen()

	slot3 = slot0_1.levelCam
	slot5_1 = slot0_1.uiCam
	slot0_1.avoidText.position = slot5_1:ScreenToWorldPoint(slot3:WorldToScreenPoint(slot1))
	slot4_1 = slot0_1.avoidText.localPosition
	slot4_1.z = 0
	slot0_1.avoidText.localPosition = slot4_1

	setActive(slot0_1.avoidText, true)

	slot5_1 = slot0_1.avoidText
	slot5_1 = slot5_1:Find("avoid")
	slot6 = LeanTween.value(go(slot0_1.avoidText), 0, 1, 1)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot0_1.avoidText.localPosition
		slot1.y = slot4_1.y + 100 * slot0
		slot0_1.avoidText.localPosition = slot1

		setImageAlpha(slot0_1.avoidText, 1 - slot0)
		setImageAlpha(slot5_1, 1 - slot0)
	end))

	slot6:setOnComplete(System.Action(function ()
		setActive(slot0_1.avoidText, false)
		slot0_1:unfrozen()

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0_0.easeMoveDown = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot4_1
	slot0_1:frozen()

	slot3 = slot0_1.levelCam
	slot5 = slot0_1.uiCam
	slot0_1.moveDownText.position = slot5:ScreenToWorldPoint(slot3:WorldToScreenPoint(slot1))
	slot4_1 = slot0_1.moveDownText.localPosition
	slot4_1.y = slot4_1.y + 100
	slot4_1.z = 0
	slot0_1.moveDownText.localPosition = slot4_1

	setActive(slot0_1.moveDownText, true)

	slot5 = LeanTween.value(go(slot0_1.moveDownText), 0, 1, 1)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot0_1.moveDownText.localPosition
		slot1.y = slot4_1.y - 100 * slot0
		slot0_1.moveDownText.localPosition = slot1

		setImageAlpha(slot0_1.moveDownText, 1 - slot0)
	end))

	slot5:setOnComplete(System.Action(function ()
		setActive(slot0_1.moveDownText, false)
		slot0_1:unfrozen()

		if slot2_1 then
			slot2_1()
		end
	end))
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

slot0_0.overrideChapter = function(slot0)
	slot0.emit(slot0, LevelMediator2.ON_OVERRIDE_CHAPTER)
end

slot0_0.onSubLayerOpen = function(slot0)
	local slot2
	setActive(slot0.topPanel, false)
	slot0.disableLevelCamera(slot0)

	slot0.visibilityForPreCombat = {
		leftChapter = isActive(slot0.leftChapter),
		rightChapter = isActive(slot0.rightChapter),
		clouds = isActive(slot0.clouds),
		chapters = isActive(slot0.chapters)
	}

	for slot4, slot5 in pairs(slot0.visibilityForPreCombat) do
		setActive(slot0[slot4], false)
	end

	slot2 = slot0.contextData.map:getConfig("bg")

	if slot0.tornadoTF and slot2 and #slot2 > 0 then
		setActive(slot0.tornadoTF, false)
	end

	slot0.isSubLayerOpen = true
end

slot0_0.onSubLayerClose = function(slot0)
	if not slot0.exited then
		slot0:enableLevelCamera()

		if #getProxy(ContextProxy):getContextByMediator(LevelMediator2).children == 0 then
			setActive(slot0.topPanel, true)

			if slot0.visibilityForPreCombat then
				for slot6, slot7 in pairs(slot0.visibilityForPreCombat) do
					setActive(slot0[slot6], slot7)
				end

				slot0.visibilityForPreCombat = nil
			end
		end
	end

	if slot0.tornadoTF and slot0.contextData.map:getConfig("animtor") == 1 then
		setActive(slot0.tornadoTF, true)
	end

	slot0.isSubLayerOpen = nil
end

slot0_0.onSubLayerContextChange = function(slot0)
	slot0.visibilityForPreCombat = nil
end

slot0_0.popStageStrategy = function(slot0)
	local slot1
	slot1 = slot0.findTF(slot0, "event/collapse", slot0.rightStage)

	if slot1.anchoredPosition.x <= 1 then
		triggerButton(slot1)
	end
end

slot0_0.resetLevelGrid = function(slot0)
	slot0.dragLayer.localPosition = Vector3.zero
end

slot0_0.frozen = function(slot0, slot1)
	if slot1 then
		slot0.fcall = slot1
	end

	slot0.frozenCount = slot0.frozenCount + 1
	slot0.canvasGroup.blocksRaycasts = slot0.frozenCount == 0
end

slot0_0.unfrozen = function(slot0)
	local slot1
	if slot0.exited then
		return
	end

	slot0.frozenCount = slot0.frozenCount - 1
	slot0.canvasGroup.blocksRaycasts = slot0.frozenCount == 0

	if slot0.frozenCount == 0 and slot0.fcall then
		slot1 = slot0.fcall
		slot0.fcall = nil

		slot1()
	end
end

slot0_0.isfrozen = function(slot0)
	return slot0.frozenCount > 0
end

slot0_0.enableLevelCamera = function(slot0)
	slot0.levelCamIndices = math.max(slot0.levelCamIndices - 1, 0)

	if slot0.levelCamIndices == 0 then
		slot0.levelCam.enabled = true
	end
end

slot0_0.disableLevelCamera = function(slot0)
	slot0.levelCamIndices = slot0.levelCamIndices + 1

	if slot0.levelCamIndices > 0 then
		slot0.levelCam.enabled = false
	end
end

slot0_0.RecordTween = function(slot0, slot1, slot2)
	slot0.tweens[slot1] = slot2
end

slot0_0.DeleteTween = function(slot0, slot1)
	local slot2
	slot2 = slot0.tweens[slot1]

	if slot2 then
		LeanTween.cancel(slot2)

		slot0.tweens[slot1] = nil
	end
end

slot0_0.triggerCommanderPanel = function(slot0)
	if slot0.contextData.commanderSelected then
		slot2 = slot0.contextData.commanderSelected.chapterId

		slot0:displayFleetSelect(slot0.contextData.map:getChapter(slot2))
		slot0:openCommanderPanel(slot0.fleets[slot0.contextData.commanderSelected.fleetId], slot2)

		slot0.contextData.commanderSelected = nil
	elseif slot0.contextData.eliteCommanderSelected then
		slot1 = slot0.contextData.eliteCommanderSelected.index
		slot2 = slot0.contextData.eliteCommanderSelected.chapterId

		slot0:openCommanderPanel(slot0.contextData.map:getChapter(slot2):wrapEliteFleet(slot1), slot2, slot1)

		slot0.contextData.eliteCommanderSelected = nil
	end
end

slot0_0.openCommanderPanel = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = nil

	slot0_1.commanderFormationPanel:update(slot1_1, (slot3_1 or function (slot0)
		slot0_1.contextData.commanderSelected = {
			chapterId = slot2_1,
			fleetId = slot1_1.id
		}

		slot0_1:emit(LevelMediator2.ON_SELECT_COMMANDER, slot0, slot1_1.id)
	end) and function (slot0)
		slot0_1.contextData.eliteCommanderSelected = {
			index = slot3_1,
			pos = slot0,
			chapterId = slot2_1
		}

		slot0_1:emit(LevelMediator2.ON_SELECT_ELITE_COMMANDER, slot3_1, slot0, slot2_1)
	end)
	slot0_1.commanderFormationPanel:open()
end

slot0_0.closeCommanderPanel = function(slot0)
	slot0.commanderFormationPanel:close()
end

slot0_0.updateBombPanel = function(slot0, slot1)
	local slot2, slot4, slot6
	slot2 = slot0.contextData.chapterVO

	setActive(slot0.bombPanel, slot2.isPlayingWithBombEnemy(slot2))

	if slot2.isPlayingWithBombEnemy(slot2) then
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

slot0_0.HandleShowMsgBox = function(slot0, slot1)
	slot1.blurLevelCamera = true

	pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1)
end

slot0_0.willExit = function(slot0)
	local slot1, slot2
	if slot0.contextData.chapterVO then
		pg.UIMgr.GetInstance():UnblurPanel(slot0.topPanel, slot0._tf)
	end

	if slot0.commanderFormationPanel then
		slot0.commanderFormationPanel:detach()
	end

	if slot0.levelFleetPanel then
		slot0.contextData.selectedFleetIDs = {}

		for slot4, slot5 in pairs(slot0.levelFleetPanel.selectIds) do
			for slot9, slot10 in pairs(slot5) do
				slot0.contextData.selectedFleetIDs[#slot0.contextData.selectedFleetIDs + 1] = slot10
			end
		end
	end

	slot0.hideChapterPanel(slot0)
	slot0.hideFleetSelect(slot0)
	slot0.hideFleetEdit(slot0)
	slot0.hideRepairWindow(slot0)
	slot0.hideStrategyInfo(slot0)
	slot0.hideSignalPanel(slot0)
	slot0.hideRemasterPanel(slot0)
	slot0.hideSpResult(slot0)
	slot0.hideBombResult(slot0)
	slot0.destroyGrid(slot0)
	slot0.destroyAmbushWarn(slot0)
	slot0.destroyAirStrike(slot0)
	slot0.destroyTorpedo(slot0)
	slot0.destroyStrikeAnim(slot0)
	slot0.destroyTracking(slot0)
	slot0.destroyCloudAnimator(slot0)
	slot0.destroyUIAnims(slot0)

	for slot4, slot5 in pairs(slot0.mapItemTimer) do
		if slot5 then
			slot5.Stop(slot5)
		end
	end

	slot0.mapItemTimer = nil

	for slot4, slot5 in pairs(slot0.tweens) do
		LeanTween.cancel(slot5)
	end

	slot0.tweens = nil

	if slot0.stageTimer then
		slot0.stageTimer:Stop()

		slot0.stageTimer = nil
	end

	if slot0.cloudTimer then
		_.each(slot0.cloudTimer, function (slot0)
			LeanTween.cancel(slot0)
		end)

		slot0.cloudTimer = nil
	end

	if slot0.newChapterCDTimer then
		slot0.newChapterCDTimer:Stop()

		slot0.newChapterCDTimer = nil
	end

	if slot0.resPanel then
		slot0.resPanel:exit()

		slot0.resPanel = nil
	end

	if slot0.resPanel1 then
		slot0.resPanel1:exit()

		slot0.resPanel1 = nil
	end

	if slot0.activityBossBattlePanel then
		slot0.activityBossBattlePanel:clear()
	end

	LeanTween.cancel(go(slot0.damageText))

	slot0.map.localScale = Vector3.one
	slot0.map.pivot = Vector2.zero
	slot0.float.localScale = Vector3.one
	slot0.float.pivot = Vector2.zero

	clearImageSprite(slot0.map)
	_.each(slot0.cloudRTFs, function (slot0)
		clearImageSprite(slot0)
	end)

	slot1 = getProxy(ChapterProxy)
	slot2 = slot0.contextData.map

	if not slot2.isActivity(slot2) and not slot2.isSham(slot2) and not slot2.isGuildBoss(slot2) and not slot2.isEscort(slot2) then
		slot1.recordLastMap(slot1, ChapterProxy.LAST_MAP, slot2.id)
	end

	if Map.lastMapForActivity then
		slot1.recordLastMap(slot1, ChapterProxy.LAST_MAP_FOR_ACTIVITY, Map.lastMapForActivity)
	end
end

return slot0_0
