local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("LevelScene", import("..base.BaseUI"))
slot1_0 = 0.5
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3

slot0_0.getUIName = function(slot0)
	return "LevelMainScene"
end

slot0_0.loaderInfo = function(slot0)
	return "level", AutoLoader
end

slot0_0.getResource = function(slot0)
	return table.insertto(ResList.LevelSceneResConst.GetResource(slot0), slot0_0.super.getResource(slot0))
end

slot0_0.downloadChapterRes = function(slot0_1, slot1_1, slot2_1)
	if slot0_1.exited or not ResList.ChapterResConst.IsActive(slot1_1) then
		return
	end

	SplitPackConst.DownloadByLuaArr(ResList.ChapterResConst.GetResList(slot1_1), function ()
		local slot0
		slot0 = slot0_1.contextData.chapterVO

		if slot0_1.exited or not ResList.ChapterResConst.IsActive(slot0) or slot0.id ~= slot1_1.id then
			return
		end

		if slot0 ~= slot1_1 then
			slot0_1:downloadChapterRes(slot0, slot2_1)

			return
		end

		slot2_1()
	end, {
		showMask = true
	})
end

slot0_0.ResUISettings = function(slot0)
	return {
		groupDelta = 1,
		showType = PlayerResUI.TYPE_ALL
	}
end

slot0_0.getBGM = function(slot0_1)
	for slot6, slot7 in ipairs({
		(function ()
			return checkExist(slot0_1.contextData.chapterVO, {
				"getConfig",
				{
					"bgm"
				}
			}) or ""
		end)(),
		(function ()
			local slot1, slot2, slot15, slot21
			if not slot0_1.contextData.map then
				return
			end

			slot1 = slot0_1.contextData.map:getConfig("ani_controller")
			slot2 = getProxy(ChapterProxy)

			if slot1 and #slot1 > 0 then
				for slot6, slot7 in ipairs(slot1) do
					for slot12, slot13 in ipairs(_.rest(slot7[2], 2)) do
						if string.find(slot13, "^bgm_") and slot7[1] == slot3_0 then
							slot15 = false

							for slot19, slot20 in ipairs(slot7[2][1]) do
								slot21 = slot2:GetChapterItemById(slot20)

								if slot21 and slot21:isClear() then
									slot15 = true

									break
								end
							end

							if not slot15 then
								return string.sub(slot13, 5)
							end
						end
					end
				end
			end

			return checkExist(slot0_1.contextData.map, {
				"getConfig",
				{
					"bgm"
				}
			}) or ""
		end)()
	}) do
		if slot7 ~= "" then
			return slot7
		end
	end

	return slot0_0.super.getBGM(slot0_1)
end

slot0_0.optionsPath = {
	"top/top_chapter/option"
}

slot0_0.preload = function(slot0, slot1)
	local slot3
	slot2 = getProxy(ChapterProxy)

	if slot0.contextData.mapIdx and slot0.contextData.chapterId then
		slot3 = slot2:getChapterById(slot0.contextData.chapterId)

		if slot3:getConfig("map") == slot0.contextData.mapIdx then
			slot0.contextData.chapterVO = slot3

			if slot3.active then
				assert(not slot0.contextData.openChapterId or slot0.contextData.openChapterId == slot0.contextData.chapterId)

				slot0.contextData.openChapterId = nil
			end
		end
	end

	slot3, slot4 = slot0:GetInitializeMap()

	if slot0.contextData.entranceStatus == nil then
		slot0.contextData.entranceStatus = not slot4
	end

	slot1()
end

slot0_0.GetInitializeMap = function(slot0_1)
	local slot2, slot3, slot4, slot5
	slot2 = (function ()
		local slot0, slot1, slot2, slot3
		slot0 = slot0_1.contextData.chapterVO

		if slot0 and slot0.active then
			return slot0:getConfig("map")
		end

		slot1 = slot0_1.contextData.mapIdx

		if slot1 then
			return slot1
		end

		slot2 = nil

		if slot0_1.contextData.targetChapter and slot0_1.contextData.targetMap then
			slot0_1.contextData.openChapterId = slot0_1.contextData.targetChapter
			slot2 = slot0_1.contextData.targetMap.id
			slot0_1.contextData.targetChapter = nil
			slot0_1.contextData.targetMap = nil
		elseif slot0_1.contextData.eliteDefault then
			slot3 = getProxy(ChapterProxy):getUseableMaxEliteMap()
			slot2 = slot3 and slot3.id or nil
			slot0_1.contextData.eliteDefault = nil
		end

		return slot2
	end)()

	if slot2 then
		slot3 = getProxy(ChapterProxy)
		slot4 = slot3
		slot3 = slot3.getMapById(slot4, slot2)
	end

	if slot3 then
		slot4, slot5 = slot3:isUnlock()

		if not slot4 then
			pg.TipsMgr.GetInstance():ShowTips(slot5)

			slot2 = getProxy(ChapterProxy):getLastUnlockMap().id
			slot0_1.contextData.mapIdx = slot2
		end
	else
		slot2 = nil
	end

	return slot2 or getProxy(ChapterProxy):GetLastNormalMap(), tobool(slot2)
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:initEvents()
	slot0:updateClouds()
end

slot0_0.initData = function(slot0)
	slot0.tweens = {}
	slot1 = slot0._tf.rect.size
	slot0.mapHeight = slot1.y
	slot0.mapWidth = slot1.x
	slot0.levelCamIndices = 1
	slot0.frozenCount = 0
	slot0.currentBG = nil
	slot0.mbDict = {}
	slot0.mapGroup = {}
	slot0.requestDic = {}

	if not slot0.contextData.huntingRangeVisibility then
		slot0.contextData.huntingRangeVisibility = 2
	end
end

slot0_0.initUI = function(slot0)
	slot0.topPanel = slot0._tf:Find("top")
	slot0.canvasGroup = slot0.topPanel:GetComponent("CanvasGroup")
	slot0.canvasGroup.blocksRaycasts = not slot0.canvasGroup.blocksRaycasts
	slot0.canvasGroup.blocksRaycasts = not slot0.canvasGroup.blocksRaycasts
	slot0.entranceLayer = slot0._tf:Find("entrance")
	slot0.ptBonus = EventPtBonus.New(slot0.entranceLayer:Find("btns/btn_task/bonusPt"))
	slot0.entranceBg = slot0._tf:Find("entrance_bg")
	slot0.topChapter = slot0.topPanel:Find("top_chapter")

	setActive(slot0.topChapter:Find("title_chapter"), false)
	setActive(slot0.topChapter:Find("type_chapter"), false)
	setActive(slot0.topChapter:Find("type_escort"), false)
	setActive(slot0.topChapter:Find("type_skirmish"), false)

	slot0.chapterName = slot0.topChapter:Find("title_chapter/name")
	slot0.chapterNoTitle = slot0.topChapter:Find("title_chapter/chapter")
	slot0.resChapter = slot0.topChapter:Find("resources")

	setActive(slot0.topChapter, true)

	slot0._voteBookBtn = slot0.topChapter:Find("vote_book")
	slot0.leftChapter = slot0._tf:Find("main/left_chapter")

	setActive(slot0.leftChapter, true)

	slot0.leftCanvasGroup = slot0.leftChapter:GetComponent(typeof(CanvasGroup))
	slot0.btnPrev = slot0.leftChapter:Find("btn_prev")
	slot0.btnPrevCol = slot0.leftChapter:Find("btn_prev/prev_image")
	slot0.eliteBtn = slot0.leftChapter:Find("buttons/btn_elite")
	slot0.normalBtn = slot0.leftChapter:Find("buttons/btn_normal")
	slot0.actNormalBtn = slot0.leftChapter:Find("buttons/btn_act_normal")
	slot0.actEliteBtn = slot0.leftChapter:Find("buttons/btn_act_elite")
	slot0.actExtraBtn = slot0.leftChapter:Find("buttons/btn_act_extra")
	slot0.actExtraBtnAnim = slot0.actExtraBtn:Find("usm")
	slot0.remasterBtn = slot0.leftChapter:Find("buttons/btn_remaster")
	slot0.escortBar = slot0.leftChapter:Find("escort_bar")
	slot0.eliteQuota = slot0.leftChapter:Find("elite_quota")
	slot0.skirmishBar = slot0.leftChapter:Find("left_times")
	slot0.suggestionBtn = slot0.leftChapter:Find("suggestionBtn")

	setText(slot0.leftChapter:Find("suggestionBtn/Text"), i18n("formation_suggestion"))

	slot0.mainLayer = slot0._tf:Find("main")

	setActive(slot0.mainLayer:Find("title_chapter_lines"), false)

	slot0.rightChapter = slot0._tf:Find("main/right_chapter")
	slot0.rightCanvasGroup = slot0.rightChapter:GetComponent(typeof(CanvasGroup))
	slot0.eventContainer = slot0.rightChapter:Find("event_btns/event_container")
	slot0.btnSpecial = slot0.eventContainer:Find("btn_task")
	slot0.challengeBtn = slot0.eventContainer:Find("btn_challenge")
	slot0.dailyBtn = slot0.eventContainer:Find("btn_daily")
	slot0.militaryExerciseBtn = slot0.eventContainer:Find("btn_pvp")
	slot0.activityBtn = slot0.rightChapter:Find("event_btns/activity_btn")
	slot0.ptTotal = slot0.rightChapter:Find("event_btns/pt_text")
	slot0.ticketTxt = slot0.rightChapter:Find("event_btns/tickets/Text")
	slot0.remasterAwardBtn = slot0.rightChapter:Find("btn_remaster_award")
	slot0.btnNext = slot0.rightChapter:Find("btn_next")
	slot0.btnNextCol = slot0.rightChapter:Find("btn_next/next_image")
	slot0.countDown = slot0.rightChapter:Find("event_btns/count_down")

	setActive(slot0.rightChapter:Find("event_btns/BottomList"), true)

	slot0.actExchangeShopBtn = slot0.rightChapter:Find("event_btns/BottomList/btn_exchange")
	slot0.actAtelierBuffBtn = slot0.rightChapter:Find("event_btns/BottomList/btn_control_center")
	slot0.actAtelierYumiaBuffBtn = slot0.rightChapter:Find("event_btns/BottomList/btn_yumia_buff")
	slot1 = slot0.rightChapter
	slot0.actExtraRank = slot1:Find("event_btns/BottomList/act_extra_rank")

	setActive(slot0.rightChapter, true)

	slot0.damageTextTemplate = go(slot0.topPanel:Find("damage"))

	setActive(slot0.damageTextTemplate, false)

	slot0.damageTextPool = {
		slot0.damageTextTemplate
	}
	slot0.damageTextActive = {}
	slot0.mapHelpBtn = slot0.topPanel:Find("help_button")
	slot0.avoidText = slot0.topPanel:Find("text_avoid")
	slot0.commanderTinkle = slot0.topPanel:Find("neko_tinkle")

	setActive(slot0.commanderTinkle, false)

	slot0.spResult = slot0.topPanel:Find("sp_result")

	setActive(slot0.spResult, false)

	slot0.helpPage = slot0.topPanel:Find("help_page")
	slot0.helpImage = slot0.helpPage:Find("icon")

	setActive(slot0.helpPage, false)

	slot0.curtain = slot0.topPanel:Find("curtain")

	setActive(slot0.curtain, false)

	slot1 = slot0._tf
	slot0.map = slot1:Find("maps")
	slot4 = "maps/map2"
	slot0.mapTFs = {
		slot0._tf:Find("maps/map1"),
		slot0._tf:Find(slot4)
	}

	for slot4, slot5 in ipairs(slot0.mapTFs) do
		slot5:GetComponent(typeof(Image)).enabled = false
	end

	slot0.UIFXList = slot0._tf:Find("maps/UI_FX_list")

	for slot5, slot6 in ipairs(slot0.UIFXList:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
		slot6.sortingOrder = -1
	end

	slot0.rtRightPanel = slot0._tf:Find("entrance/enters/right_panel")
	slot0.actBtnTpl = slot0.rtRightPanel:Find("content/tpl")
	slot0.expiredTF = slot0.rtRightPanel:Find("expired")
	slot0.expireText = slot0.expiredTF:Find("count/Text"):GetComponent(typeof(Text))
	slot2 = pg.UIMgr.GetInstance()
	slot0.levelCam = slot2.levelCamera:GetComponent(typeof(Camera))
	slot0.uiMain = slot2.LevelMain

	setActive(slot0.uiMain, false)

	slot0.uiCam = slot2.uiCamera:GetComponent(typeof(Camera))
	slot0.levelGrid = slot0.uiMain:Find("LevelGrid")

	setActive(slot0.levelGrid, true)

	slot0.dragLayer = slot0.levelGrid:Find("DragLayer")
	slot0.float = slot0._tf:Find("float")
	slot0.clouds = slot0.float:Find("clouds")

	setActive(slot0.clouds, true)
	setActive(slot0.float:Find("levels"), false)

	slot0.resources = slot0._tf:Find("resources")
	slot0.arrowTarget = slot0.resources:Find("Tpl_Arrow_Target")
	slot0.destinationMarkTpl = slot0.resources:Find("Tpl_Destination_Mark")
	slot0.championTpl = slot0.resources:Find("Tpl_Champion")
	slot0.deadTpl = slot0.resources:Find("Tpl_Dead")
	slot0.enemyTpl = slot0.resources:Find("Tpl_Enemy")
	slot0.oniTpl = slot0.resources:Find("Tpl_Oni")
	slot0.shipTpl = slot0.resources:Find("Tpl_Ship")
	slot0.subTpl = slot0.resources:Find("Tpl_Sub")
	slot0.transportTpl = slot0.resources:Find("Tpl_Transport")

	setText(tf(slot0.enemyTpl):Find("fighting/Text"), i18n("ui_word_levelui2_inevent"))
	slot0:HideBtns()
	setAnchoredPosition(slot0.topChapter, {
		y = 0
	})
	setAnchoredPosition(slot0.leftChapter, {
		x = 0
	})
	setAnchoredPosition(slot0.rightChapter, {
		x = 0
	})

	slot0.bubbleMsgBoxes = {}
	slot0.levelFleetView = LevelFleetView.New(slot0.topPanel, slot0.event, slot0.contextData)
	slot0.levelInfoView = LevelInfoView.New(slot0.topPanel, slot0.event, slot0.contextData)

	slot0.levelInfoView:RegisterView(slot0)
	slot0.levelFleetView:RegisterView(slot0)
	slot0:buildCommanderPanel()

	slot0.levelRemasterView = LevelRemasterView.New(slot0.topPanel, slot0.event, slot0.contextData)
	slot0.chapterAutoDetailPanel = ChapterAutoDetailPanel.New(slot0.topPanel, slot0.event, slot0.contextData)

	slot0.chapterAutoDetailPanel:RegisterView(slot0)
	slot0:SwitchMapBuilder(MapBuilder.TYPENORMAL)
end

slot0_0.LoadEntranceActivityBg = function(slot0_1)
	local slot1, slot2, slot4, slot7, slot3_1
	slot1 = slot0_1.entranceActivity:getConfig("config_client").entrance_bg

	if not slot1 then
		return
	end

	slot2 = "activitybanner"

	if string.sub(slot1, 1, #slot2) == slot2 then
		slot1 = "MainUIBanner" .. string.sub(slot1, #slot2 + 1)
	end

	if HXSet.isHx() and checkABExist(slot1 .. "_hx") then
		slot1 = slot1 .. "_hx"
	end

	slot0_1.entranceActivityBgPath = slot1
	slot3_1 = slot0_1.entranceLayer
	slot3_1 = slot3_1:Find("enters/enter_ready/activity")
	slot4 = slot0_1._loader

	slot4:RemoveInst(slot3_1)

	slot4 = slot0_1._loader
	slot7 = slot0_1._loader

	slot4:RegisterInst(slot3_1, slot7:GetPrefab(slot1, "", true, function (slot0)
		slot0_1.entranceActivityBg = slot0

		setParent(slot0.transform, slot3_1)
		setText(slot0.transform:Find("Text"), slot0_1.entranceActivity:GetActivityTimeStr(true))

		slot0.transform.anchorMin = Vector2.zero
		slot0.transform.anchorMax = Vector2.one
		slot0.transform.offsetMin = Vector2.zero
		slot0.transform.offsetMax = Vector2.zero
	end))
end

slot0_0.initEvents = function(slot0_1)
	slot0_1:bind(LevelUIConst.OPEN_COMMANDER_PANEL, function (slot0, slot1, slot2, slot3)
		slot0_1:openCommanderPanel(slot1, slot2, slot3)
	end)
	slot0_1:bind(LevelUIConst.HANDLE_SHOW_MSG_BOX, function (slot0, slot1)
		slot0_1:HandleShowMsgBox(slot1)
	end)
	slot0_1:bind(LevelUIConst.DO_AMBUSH_WARNING, function (slot0, slot1)
		slot0_1:doAmbushWarning(slot1)
	end)
	slot0_1:bind(LevelUIConst.DISPLAY_AMBUSH_INFO, function (slot0, slot1)
		slot0_1:displayAmbushInfo(slot1)
	end)
	slot0_1:bind(LevelUIConst.DISPLAY_STRATEGY_INFO, function (slot0, slot1)
		slot0_1:displayStrategyInfo(slot1)
	end)
	slot0_1:bind(LevelUIConst.FROZEN, function (slot0)
		slot0_1:frozen()
	end)
	slot0_1:bind(LevelUIConst.UN_FROZEN, function (slot0)
		slot0_1:unfrozen()
	end)
	slot0_1:bind(LevelUIConst.DO_TRACKING, function (slot0, slot1)
		slot0_1:doTracking(slot1)
	end)
	slot0_1:bind(LevelUIConst.SWITCH_TO_MAP, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:switchToMap()
	end)
	slot0_1:bind(LevelUIConst.DISPLAY_REPAIR_WINDOW, function (slot0, slot1)
		slot0_1:displayRepairWindow(slot1)
	end)
	slot0_1:bind(LevelUIConst.DO_PLAY_ANIM, function (slot0, slot1)
		slot0_1:doPlayAnim(slot1.name, slot1.callback, slot1.onStart)
	end)
	slot0_1:bind(LevelUIConst.HIDE_FLEET_SELECT, function ()
		slot0_1:hideFleetSelect()
	end)
	slot0_1:bind(LevelUIConst.HIDE_FLEET_EDIT, function (slot0)
		slot0_1:hideFleetEdit()
	end)
	slot0_1:bind(LevelUIConst.ADD_MSG_QUEUE, function (slot0, slot1)
		slot0_1:addbubbleMsgBox(slot1)
	end)
	slot0_1:bind(LevelUIConst.SET_MAP, function (slot0, slot1)
		slot0_1:setMap(slot1)
	end)
end

slot0_0.onZeroHourRefresh = function(slot0)
	if slot0.levelInfoView:isShowing() then
		slot0.levelInfoView:RefreshChapterAutoPanel()
	end

	if slot0.levelInfoSPView and slot0.levelInfoSPView:isShowing() then
		slot0.levelInfoView:RefreshChapterAutoPanel()
	end
end

slot0_0.addbubbleMsgBox = function(slot0_1, slot1)
	local slot2_1
	table.insert(slot0_1.bubbleMsgBoxes, slot1)

	if #slot0_1.bubbleMsgBoxes > 1 then
		return
	end

	slot2_1 = nil

	slot2_1 = function()
		local slot0
		slot0 = slot0_1.bubbleMsgBoxes[1]

		if slot0 then
			slot0(function ()
				table.remove(slot0_1.bubbleMsgBoxes, 1)
				slot2_1()
			end)
		end
	end

	slot2_1()
end

slot0_0.CleanBubbleMsgbox = function(slot0)
	table.clean(slot0.bubbleMsgBoxes)
end

slot0_0.updatePtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1

	if not slot0.ptActivity then
		return
	end

	slot0:updateActivityRes()
end

slot0_0.updateActivityRes = function(slot0)
	local slot1, slot2
	slot1 = findTF(slot0.ptTotal, "Text")
	slot2 = findTF(slot0.ptTotal, "icon/Image")

	if slot1 and slot2 and slot0.ptActivity then
		setText(slot1, "x" .. slot0.ptActivity:GetTotalPtCount())

		slot3 = slot0.ptActivity:GetPTDrop():getIcon()

		GetImageSpriteFromAtlasAsync(slot3, "", slot2, true)
		GetImageSpriteFromAtlasAsync(slot3, "", slot0.actExchangeShopBtn:Find("icon"), true)
	end
end

slot0_0.setCommanderPrefabs = function(slot0, slot1)
	slot0.commanderPrefabs = slot1
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot8
	slot0_1.openedCommanerSystem = not LOCK_COMMANDER and pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "CommanderCatMediator")

	onButton(slot0_1, slot0_1.topChapter:Find("back_button"), function ()
		local slot0
		if slot0_1:isfrozen() then
			return
		end

		slot0 = slot0_1.contextData.map

		if slot0 and (slot0:isActivity() or slot0:isEscort()) then
			slot0_1:emit(LevelMediator2.ON_SWITCH_NORMAL_MAP)

			return
		elseif slot0 and slot0:isSkirmish() then
			slot0_1:emit(slot0_0.ON_BACK)
		elseif not slot0_1.contextData.entranceStatus then
			slot0_1:ShowEntranceUI(true)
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
	onButton(slot0_1, slot0_1.dailyBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		DailyLevelProxy.dailyLevelId = nil

		slot0_1:updatDailyBtnTip()
		slot0_1:emit(LevelMediator2.ON_DAILY_LEVEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.challengeBtn, function ()
		local slot0, slot1
		if slot0_1:isfrozen() then
			return
		end

		slot0, slot1 = slot0_1:checkChallengeOpen()

		if slot0 == false then
			pg.TipsMgr.GetInstance():ShowTips(slot1)
		else
			slot0_1:emit(LevelMediator2.CLICK_CHALLENGE_BTN)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.militaryExerciseBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_MILITARYEXERCISE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.normalBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:setMap(slot0_1.contextData.map:getBindMapId())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.eliteBtn, function ()
		local slot1
		if slot0_1:isfrozen() then
			return
		end

		if slot0_1.contextData.map:getBindMapId() == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_unusable"))

			slot1 = getProxy(ChapterProxy):getUseableMaxEliteMap()

			if slot1 then
				slot0_1:setMap(slot1.configId)
				pg.TipsMgr.GetInstance():ShowTips(i18n("elite_warp_to_latest_map"))
			end
		elseif slot0_1.contextData.map:isEliteEnabled() then
			slot0_1:setMap(slot0_1.contextData.map:getBindMapId())
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_unsatisfied"))
		end
	end, SFX_UI_WEIGHANCHOR_HARD)
	onButton(slot0_1, slot0_1.remasterBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:displayRemasterPanel()
		getProxy(ChapterProxy):setRemasterTip(false)
		slot0_1:updateRemasterBtnTip()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("enters/enter_main"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:ShowSelectedMap(slot0_1:GetInitializeMap())
	end, SFX_PANEL)
	setText(slot0_1.entranceLayer:Find("enters/enter_main/Text"), getProxy(ChapterProxy):getLastUnlockMap():getLastUnlockChapterName())
	setActive(slot0_1.entranceLayer:Find("enters/enter_main/LevelDropUpTag"), LevelDropUpActUtil.EixstLevelDropUpAct())
	onButton(slot0_1, slot0_1.entranceLayer:Find("enters/enter_world/enter"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ENTER_WORLD)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("enters/enter_ready/activity"), function ()
		local slot1
		if slot0_1:isfrozen() then
			return
		end

		slot1 = slot0_1.entranceActivity:getConfig("type")

		switch(slot1, {
			[ActivityConst.ACTIVITY_TYPE_ZPROJECT] = function ()
				slot0_1:emit(LevelMediator2.ON_ACTIVITY_MAP, slot0_1.entranceActivity.id)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function ()
				slot0_1:emit(LevelMediator2.ON_OPEN_ACT_BOSS_BATTLE)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = function ()
				slot0_1:emit(LevelMediator2.ON_BOSSRUSH_MAP)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function ()
				slot0_1:emit(LevelMediator2.ON_BOSSSINGLE_MAP, {
					mode = OtherworldMapScene.MODE_BATTLE
				})
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = function ()
				slot0_1:emit(LevelMediator2.ON_CLUE_MAP)
			end,
			[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = function ()
				slot0_1:emit(LevelMediator2.ON_COLLAB_BOSSRUSH_MAP)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("btns/btn_remaster"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:displayRemasterPanel()
		getProxy(ChapterProxy):setRemasterTip(false)
		slot0_1:updateRemasterBtnTip()
	end, SFX_PANEL)
	setActive(slot0_1.entranceLayer:Find("btns/btn_remaster"), OPEN_REMASTER)
	onButton(slot0_1, slot0_1.entranceLayer:Find("btns/btn_challenge"), function ()
		local slot0, slot1
		if slot0_1:isfrozen() then
			return
		end

		slot0, slot1 = slot0_1:checkChallengeOpen()

		if slot0 == false then
			pg.TipsMgr.GetInstance():ShowTips(slot1)
		else
			slot0_1:emit(LevelMediator2.CLICK_CHALLENGE_BTN)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("btns/btn_pvp"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_MILITARYEXERCISE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("btns/btn_daily"), function ()
		if slot0_1:isfrozen() then
			return
		end

		DailyLevelProxy.dailyLevelId = nil

		slot0_1:updatDailyBtnTip()
		slot0_1:emit(LevelMediator2.ON_DAILY_LEVEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.entranceLayer:Find("btns/btn_task"), function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_OPEN_EVENT_SCENE)
	end, SFX_PANEL)
	setActive(slot0_1.entranceLayer:Find("enters/enter_world/enter"), not WORLD_ENTER_LOCK)
	setActive(slot0_1.entranceLayer:Find("enters/enter_world/nothing"), WORLD_ENTER_LOCK)
	setActive(slot0_1.entranceLayer:Find("enters/enter_world/enter/tip"), getProxy(ChapterAutoProxy):IsAllCommissionFinish(ChapterAutoProxy.TYPE.WORLD))

	slot0_1.entranceActivity = getProxy(ActivityProxy):getEnterReadyActivity()[1]

	setActive(slot0_1.entranceLayer:Find("enters/enter_ready/nothing"), not tobool(slot0_1.entranceActivity))
	setActive(slot0_1.entranceLayer:Find("enters/enter_ready/activity"), tobool(slot0_1.entranceActivity))

	if tobool(slot0_1.entranceActivity) then
		slot0_1:LoadEntranceActivityBg()
	end

	slot0_1:updateRightPanel()

	slot1 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "EventMediator")

	setActive(slot0_1.btnSpecial:Find("lock"), not slot1)
	setActive(slot0_1.entranceLayer:Find("btns/btn_task/lock"), not slot1)

	slot2 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "DailyLevelMediator")

	setActive(slot0_1.dailyBtn:Find("lock"), not slot2)
	setActive(slot0_1.entranceLayer:Find("btns/btn_daily/lock"), not slot2)

	slot3 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "MilitaryExerciseMediator")

	setActive(slot0_1.militaryExerciseBtn:Find("lock"), not slot3)
	setActive(slot0_1.entranceLayer:Find("btns/btn_pvp/lock"), not slot3)
	setActive(slot0_1.entranceLayer:Find("enters/enter_world/enter/lock"), not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "WorldMediator"))

	slot5 = LimitChallengeConst.IsOpen()

	setActive(slot0_1.challengeBtn:Find("lock"), not slot5)
	setActive(slot0_1.entranceLayer:Find("btns/btn_challenge/lock"), not slot5)

	slot6 = LimitChallengeConst.IsInAct()

	setActive(slot0_1.challengeBtn, slot6)
	setActive(slot0_1.entranceLayer:Find("btns/btn_challenge"), slot6)
	setActive(slot0_1.entranceLayer:Find("btns/btn_challenge/tip"), LimitChallengeConst.IsShowRedPoint())
	slot0_1:initMapBtn(slot0_1.btnPrev, -1)
	slot0_1:initMapBtn(slot0_1.btnNext, 1)
	onButton(slot0_1, slot0_1.suggestionBtn, function ()
		local slot0
		slot0 = slot0_1.contextData.mapIdx

		slot0_1:emit(BaseUI.ON_GO_SCENE, SCENE.FORMATION_SUGGESTION, {
			selectedIndex = table.keyof(LevelTools.GetSuggestionMapIDList(slot0), slot0),
			mapID = slot0
		})
	end)
	slot0_1:registerActBtn()

	if slot0_1.contextData.editEliteChapter then
		slot0_1:displayFleetEdit(getProxy(ChapterProxy):getChapterById(slot0_1.contextData.editEliteChapter))

		slot0_1.contextData.editEliteChapter = nil
	elseif slot0_1.contextData.selectedChapterVO then
		slot0_1:displayFleetSelect(slot0_1.contextData.selectedChapterVO)

		slot0_1.contextData.selectedChapterVO = nil
	end

	slot8 = slot0_1.contextData.chapterVO

	if not slot8 or not slot8.active then
		slot0_1:tryPlaySubGuide()
	end

	slot0_1:updateRemasterBtnTip()
	slot0_1:updatDailyBtnTip()

	if slot0_1.contextData.open_remaster then
		slot0_1:displayRemasterPanel(slot0_1.contextData.isSP)

		slot0_1.contextData.open_remaster = nil
	end

	slot0_1:InitEasterEgg()
	slot0_1:ShowEntranceUI(slot0_1.contextData.entranceStatus)

	if not slot0_1.contextData.entranceStatus then
		slot0_1:emit(LevelMediator2.ON_ENTER_MAINLEVEL, slot0_1:GetInitializeMap())
	end

	slot0_1:emit(LevelMediator2.ON_DIDENTER)
end

slot0_0.updateRightPanel = function(slot0)
	local slot1, slot2
	slot6 = slot0.event
	slot7 = false
	slot0.rightActivityBtns = defaultValue(slot0.rightActivityBtns, {
		LevelSecondMapBtn.New(slot0.actBtnTpl, slot6, slot7)
	})
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.rightActivityBtns) do
		if slot7:InShowTime() then
			table.insert(slot1, slot7)
		else
			table.insert(slot2, slot7)
		end
	end

	slot6 = {}

	slot7 = function(slot0)
		return slot0.config.group_id
	end

	slot6[1] = slot7

	table.sort(slot1, CompareFuncs(slot6))

	for slot6, slot7 in ipairs(slot1) do
		slot7:Init(slot6)
	end

	for slot6, slot7 in ipairs(slot2) do
		slot7:Clear()
	end

	slot3 = getProxy(ChapterAutoProxy):GetWillExpireTicketCnt()
	slot0.expireText.text = "x" .. slot3

	setActive(slot0.expiredTF, slot3 > 0)
end

slot0_0.checkChallengeOpen = function(slot0)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "ChallengeMainMediator")
end

slot0_0.tryPlaySubGuide = function(slot0)
	if slot0.contextData.map and slot0.contextData.map:isSkirmish() then
		return
	end

	pg.SystemGuideMgr.GetInstance():Play(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0:isfrozen() then
		return
	end

	if slot0.levelAmbushView then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.chapterAutoDetailPanel:isShowing() then
		slot0:HideChapterAutoDetailPanel()
	end

	if slot0.levelInfoView:isShowing() then
		slot0:hideChapterPanel()

		return
	end

	if slot0.levelInfoSPView and slot0.levelInfoSPView:isShowing() then
		slot0:HideLevelInfoSPPanel()

		return
	end

	if slot0.levelFleetView:isShowing() then
		slot0:hideFleetEdit()

		return
	end

	if slot0.levelStrategyView then
		slot0:hideStrategyInfo()

		return
	end

	if slot0.levelRepairView then
		slot0:hideRepairWindow()

		return
	end

	if slot0.levelRemasterView:isShowing() then
		slot0:hideRemasterPanel()

		return
	end

	if slot0.contextData.map and slot0.contextData.map:getConfig("ui_type") == MapBuilder.TYPEEXSP and slot0.mapBuilder.personalPage:IsActive() then
		slot0.mapBuilder.personalPage:Hide()

		return
	end

	if isActive(slot0.helpPage) then
		setActive(slot0.helpPage, false)

		return
	end

	slot2 = getProxy(ChapterProxy):getActiveChapter()

	if slot0.contextData.chapterVO and slot2 then
		slot0:switchToMap()

		return
	end

	triggerButton(slot0.topChapter:Find("back_button"))
end

slot0_0.ShowEntranceUI = function(slot0, slot1)
	setActive(slot0.entranceLayer, slot1)
	setActive(slot0.entranceBg, slot1)
	setActive(slot0.map, not slot1)
	setActive(slot0.float, not slot1)
	setActive(slot0.mainLayer, not slot1)
	setActive(slot0.topChapter:Find("type_entrance"), slot1)

	slot0.contextData.entranceStatus = tobool(slot1)

	if slot1 then
		setActive(slot0.topChapter:Find("title_chapter"), false)
		setActive(slot0.topChapter:Find("type_chapter"), false)
		setActive(slot0.topChapter:Find("type_escort"), false)
		setActive(slot0.topChapter:Find("type_skirmish"), false)

		if slot0.newChapterCDTimer then
			slot0.newChapterCDTimer:Stop()

			slot0.newChapterCDTimer = nil
		end

		slot0:RecordLastMapOnExit()

		slot0.contextData.mapIdx = nil
		slot0.contextData.map = nil

		slot0:ShowEasterEgg()
	else
		slot0:HideEasterEgg()
	end

	slot0:PlayBGM()
end

slot0_0.PreloadLevelMainUI = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	if slot0_1.preloadLevelDone then
		existCall(slot2_1)

		return
	end

	slot3 = nil
	slot4 = getProxy(ChapterProxy)

	table.ParallelIpairsAsync(slot0_1:GetMapBG(slot4:getMapById(slot1)), function (slot0, slot1, slot2)
		LoadSpriteAsync("levelmap/" .. slot1.BG, "", slot2)
	end, function ()
		if not slot0_1.exited then
			slot0_1.preloadLevelDone = true

			existCall(slot2_1)
		end
	end)
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.updateRes = function(slot0, slot1)
	if slot0.levelStageView then
		slot0.levelStageView:ActionInvoke("SetPlayer", slot1)
	end

	slot0.player = slot1
end

slot0_0.setEliteQuota = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot2 - slot1
	slot5 = slot0.eliteQuota:Find("bg/Text"):GetComponent(typeof(Text))

	if slot1 == slot2 then
		slot5.color = Color.red
	else
		slot5.color = Color.New(0.47, 0.89, 0.27)
	end

	slot5.text = slot3 .. "/" .. slot2
end

slot0_0.updateEvent = function(slot0, slot1)
	slot2 = slot1:hasFinishState()

	setActive(slot0.btnSpecial:Find("tip"), slot2)
	setActive(slot0.entranceLayer:Find("btns/btn_task/tip"), slot2)
end

slot0_0.updateFleet = function(slot0, slot1)
	slot0.fleets = slot1
end

slot0_0.updateChapterVO = function(slot0, slot1, slot2)
	if slot0.contextData.chapterVO and slot0.contextData.chapterVO.id == slot1.id and slot1.active then
		slot0:setChapter(slot1)
	end

	if slot0.contextData.chapterVO and slot0.contextData.chapterVO.id == slot1.id and slot1.active and slot0.levelStageView and slot0.grid then
		slot3 = false
		slot4 = false
		slot5 = false

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyFleet) > 0 then
			slot0.levelStageView:updateStageFleet()
			slot0.levelStageView:updateAmbushRate(slot1.fleet.line, true)

			slot5 = true

			if slot0.grid then
				slot0.grid:RefreshFleetCells()
				slot0.grid:UpdateFloor()
				slot0.grid:UpdateWeatherCells()

				slot3 = true
			end
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyChampion) > 0 then
			slot5 = true

			if slot0.grid then
				slot0.grid:UpdateFleets()
				slot0.grid:clearChampions()
				slot0.grid:initChampions()

				slot4 = true
			end
		elseif bit.band(slot2, ChapterConst.DirtyChampionPosition) > 0 then
			slot5 = true

			if slot0.grid then
				slot0.grid:UpdateFleets()
				slot0.grid:updateChampions()

				slot4 = true
			end
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAchieve) > 0 then
			slot0.levelStageView:updateStageAchieve()
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAttachment) > 0 then
			slot0.levelStageView:updateAmbushRate(slot1.fleet.line, true)

			if slot0.grid then
				if slot2 >= 0 and bit.band(slot2, ChapterConst.DirtyFleet) <= 0 then
					slot0.grid:updateFleet(slot1.fleets[slot1.findex].id)
				end

				slot0.grid:updateAttachments()

				if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyAutoAction) > 0 then
					slot0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
				else
					slot3 = true
				end
			end
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyStrategy) > 0 then
			slot0.levelStageView:updateStageStrategy()

			slot5 = true

			slot0.levelStageView:updateStageBarrier()
			slot0.levelStageView:UpdateAutoFightPanel()
		end

		if slot2 >= 0 then
			if bit.band(slot2, ChapterConst.DirtyAutoAction) > 0 then
				-- Nothing
			elseif slot3 then
				slot0.grid:updateQuadCells(ChapterConst.QuadStateNormal)
			elseif slot4 then
				slot0.grid:updateQuadCells(ChapterConst.QuadStateFrozen)
			end
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyCellFlag) > 0 then
			slot0.grid:UpdateFloor()
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyBase) > 0 then
			slot0.levelStageView:UpdateDefenseStatus()
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyFloatItems) > 0 then
			slot0.grid:UpdateItemCells()
		end

		if slot2 < 0 or bit.band(slot2, ChapterConst.DirtyWeather) > 0 then
			slot0.grid:UpdateWeatherCells()
		end

		if slot5 then
			slot0.levelStageView:updateFleetBuff()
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
		slot5_1 = slot0_1.clouds:Find("cloud_" .. slot4_1)
		slot6_1 = rtf(slot5_1)

		table.insert(slot0_1.cloudRTFs, slot6_1)
		table.insert(slot0_1.cloudRects, slot6_1.rect.width)
	end

	slot0_1:initCloudsPos()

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

slot0_0.RefreshMapBG = function(slot0)
	slot0:PlayBGM()
	slot0:SwitchMapBG(slot0.contextData.map, nil, true)
end

slot0_0.updateCouldAnimator = function(slot0_1, slot1, slot2_1)
	local slot3, slot6, slot4_1, slot5_1
	if not slot1 then
		return
	end

	slot3 = slot0_1.contextData.map
	slot4_1 = slot3:getConfig("ani_controller")

	slot5_1 = function(slot0_2)
		local slot1
		slot0_2 = tf(slot0_2)
		slot1 = Vector3.one

		if slot0_2.rect.width > 0 and slot0_2.rect.height > 0 then
			slot1.x = slot0_2.parent.rect.width / slot0_2.rect.width
			slot1.y = slot0_2.parent.rect.height / slot0_2.rect.height
		end

		slot0_2.localScale = slot1

		if slot4_1 and #slot4_1 > 0 then
			local slot2_2
			slot2_2 = getProxy(ChapterProxy);

			(function ()
				local slot5, slot12, slot13
				for slot3, slot4 in ipairs(slot4_1) do
					slot5 = false

					for slot10, slot11 in ipairs(slot4[2][1]) do
						slot12 = slot2_2:GetChapterItemById(slot11)

						if slot12 and slot12:isClear() then
							slot5 = true

							break
						end
					end

					if slot4[1] == slot2_0 then
						for slot11, slot12 in ipairs(_.rest(slot4[2], 2)) do
							slot13 = slot0_2:Find(slot12)

							if not IsNil(slot13) and not slot5 then
								setActive(slot13, false)
							end
						end
					elseif slot4[1] == slot3_0 then
						for slot11, slot12 in ipairs(_.rest(slot4[2], 2)) do
							slot13 = slot0_2:Find(slot12)

							if not IsNil(slot13) and not slot5 then
								setActive(slot13, true)

								return
							end
						end
					elseif slot4[1] == slot4_0 then
						for slot11, slot12 in ipairs(_.rest(slot4[2], 2)) do
							slot13 = slot0_2:Find(slot12)

							if not IsNil(slot13) and not slot5 then
								setActive(slot13, true)
							end
						end
					end
				end
			end)()
		end
	end

	slot6 = slot0_1._loader

	table.insert(slot0_1.mapGroup, slot6:GetPrefab("ui/" .. slot1, slot1, true, function (slot0)
		slot0:SetActive(true)
		setParent(slot0, slot0_1.mapTFs[slot2_1])
		pg.ViewUtils.SetSortingOrder(slot0, ChapterConst.LayerWeightMap + slot2_1 * 2 - 1)
		slot5_1(slot0)
	end))
end

slot0_0.HideBtns = function(slot0)
	setActive(slot0.btnPrev, false)
	setActive(slot0.eliteQuota, false)
	setActive(slot0.escortBar, false)
	setActive(slot0.skirmishBar, false)
	setActive(slot0.normalBtn, false)
	setActive(slot0.actNormalBtn, false)
	setActive(slot0.eliteBtn, false)
	setActive(slot0.actEliteBtn, false)
	setActive(slot0.actExtraBtn, false)
	setActive(slot0.remasterBtn, false)
	setActive(slot0.btnNext, false)
	setActive(slot0.remasterAwardBtn, false)
	setActive(slot0.eventContainer, false)
	setActive(slot0.activityBtn, false)
	setActive(slot0.ptTotal, false)
	setActive(slot0.ticketTxt.parent, false)
	setActive(slot0.countDown, false)
	setActive(slot0.actAtelierBuffBtn, false)
	setActive(slot0.actAtelierYumiaBuffBtn, false)
	setActive(slot0.actExtraRank, false)
	setActive(slot0.actExchangeShopBtn, false)
	setActive(slot0.mapHelpBtn, false)
end

slot0_0.updateDifficultyBtns = function(slot0)
	local slot2, slot4, slot7
	slot2 = slot0.contextData.map:getConfig("type")

	setActive(slot0.normalBtn, slot2 == Map.ELITE)
	setActive(slot0.eliteQuota, slot2 == Map.ELITE)
	setActive(slot0.eliteBtn, slot2 == Map.SCENARIO)

	slot4 = getProxy(ActivityProxy):getActivityById(ActivityConst.ELITE_AWARD_ACTIVITY_ID)
	slot6 = slot0.eliteBtn
	slot7 = slot6

	setActive(slot6.Find(slot7, "pic_activity"), slot4 and not slot4:isEnd())
end

slot0_0.updateActivityBtns = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot13, slot14, slot15, slot16, slot1_1
	slot1_1 = slot0.contextData.map
	slot2, slot3 = slot1_1:isActivity()
	slot4 = slot1_1:isRemaster()
	slot5 = slot1_1:isSkirmish()
	slot6 = slot1_1:isEscort()
	slot7 = slot1_1:getConfig("type")
	slot8 = setmetatable({}, MainActMapBtn)
	slot9 = slot8:InShowTime() and not slot2 and not slot5 and not slot6
	slot0.activityBtnLinkAct = slot8:GetActivity()

	if slot9 then
		slot8.image = slot0.activityBtn:Find("Image"):GetComponent(typeof(Image))
		slot8.subImage = slot0.activityBtn:Find("sub_Image"):GetComponent(typeof(Image))
		slot8.tipTr = slot0.activityBtn:Find("Tip"):GetComponent(typeof(Image))
		slot8.tipTxt = slot0.activityBtn:Find("Tip/Text"):GetComponent(typeof(Text))
		slot9 = slot8:InShowTime()

		if slot9 then
			slot8:InitTipImage()
			slot8:InitSubImage()
			slot8:InitImage(function ()
			end)
			slot8:OnInit()
		end
	end

	setActive(slot0.activityBtn, slot9)
	slot0:updateRemasterInfo()

	if slot2 and slot3 then
		slot10 = nil

		if slot1_1:isRemaster() then
			slot10 = getProxy(ChapterProxy):getRemasterMaps(slot1_1.remasterId)
		else
			slot14 = slot1_1
			slot10 = getProxy(ChapterProxy):getMapsByActivities(slot1_1.getConfig(slot14, "on_activity"))
		end

		setActive(slot0.actExtraBtn, underscore.any(slot10, function (slot0)
			return slot0:isActExtra()
		end) and slot7 ~= Map.ACT_EXTRA)

		if isActive(slot0.actExtraBtn) then
			if underscore.all(underscore.filter(slot10, function (slot0)
				local slot1
				slot1 = slot0:getMapType()

				return slot1 == Map.ACTIVITY_EASY or slot1 == Map.ACTIVITY_HARD
			end), function (slot0)
				return slot0:isAllChaptersClear()
			end) then
				setActive(slot0.actExtraBtnAnim, true)
			else
				setActive(slot0.actExtraBtnAnim, false)
			end

			slot14 = getProxy(ChapterProxy)
			slot15 = slot14

			setActive(slot0.actExtraBtn:Find("Tip"), slot14.IsActivitySPChapterActive(slot15, slot1_1:getConfig("on_activity")) and SettingsProxy.IsShowActivityMapSPTip())
		end

		setActive(slot0.actEliteBtn, checkExist(slot1_1:getBindMap(), {
			"isHardMap"
		}) and slot7 ~= Map.ACTIVITY_HARD)
		setActive(slot0.actNormalBtn, slot7 ~= Map.ACTIVITY_EASY)

		slot13 = setActive
		slot14 = slot0.actExtraRank

		if slot7 == Map.ACT_EXTRA then
			slot16 = getProxy(ActivityProxy)
			slot15 = _.any(slot16:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_EXTRA_CHAPTER_RANK), function (slot0)
				local slot3, slot1_2
				if not slot0 or slot0:isEnd() then
					return
				end

				slot1_2 = slot0:getConfig("config_data")[1]
				slot3 = slot1_1

				return _.any(slot3:getChapters(), function (slot0)
					if not slot0:IsEXChapter() then
						return false
					end

					return table.contains(slot0:getConfig("boss_expedition_id"), slot1_2)
				end)
			end)
		else
			slot15 = false
		end

		slot13(slot14, slot15)
		setActive(slot0.actExchangeShopBtn, not ActivityConst.HIDE_PT_PANELS and not slot4 and slot3 and slot0:IsActShopActive())

		slot13 = slot0.contextData.map and getProxy(ActivityProxy):getActivityById(slot0.contextData.map:getConfig("on_activity"))
		slot13 = slot13 or nil
		slot14 = nil

		if slot13 and not slot13:isEnd() then
			slot14 = slot13:GetConfigClientPTActivity()
		end

		slot0:updatePtActivity(slot14)
		setActive(slot0.ptTotal, not ActivityConst.HIDE_PT_PANELS and not slot4 and slot3 and slot0.ptActivity and not slot0.ptActivity:isEnd())
	else
		setActive(slot0.actExtraBtn, false)
		setActive(slot0.actEliteBtn, false)
		setActive(slot0.actNormalBtn, false)
		setActive(slot0.actExtraRank, false)
		setActive(slot0.actExchangeShopBtn, false)
		setActive(slot0.actAtelierBuffBtn, false)
		setActive(slot0.actAtelierYumiaBuffBtn, false)
		setActive(slot0.ptTotal, false)
	end

	setActive(slot0.eventContainer, (not slot2 or not slot3) and not slot6)
	setActive(slot0.remasterBtn, OPEN_REMASTER and (slot4 or not slot2 and not slot6 and not slot5))
	setActive(slot0.ticketTxt.parent, slot4)
	slot0:updateRemasterTicket()
	slot0:updateCountDown()
end

slot0_0.updateRemasterTicket = function(slot0)
	setText(slot0.ticketTxt, getProxy(ChapterProxy).remasterTickets .. " / " .. pg.gameset.reactivity_ticket_max.key_value)
	slot0:emit(LevelUIConst.FLUSH_REMASTER_TICKET)
end

slot0_0.updateRemasterBtnTip = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterProxy)
	slot2 = slot1:ifShowRemasterTip()
	slot2 = slot2 or slot1:anyRemasterAwardCanReceive()

	SetActive(slot0.remasterBtn:Find("tip"), slot2)
	SetActive(slot0.entranceLayer:Find("btns/btn_remaster/tip"), slot2)
end

slot0_0.updatDailyBtnTip = function(slot0)
	slot2 = getProxy(DailyLevelProxy):ifShowDailyTip()

	SetActive(slot0.dailyBtn:Find("tip"), slot2)
	SetActive(slot0.entranceLayer:Find("btns/btn_daily/tip"), slot2)
end

slot0_0.updateRemasterInfo = function(slot0_1)
	local slot3, slot12, slot1_1
	slot0_1:emit(LevelUIConst.FLUSH_REMASTER_INFO)

	if not slot0_1.contextData.map then
		return
	end

	slot1_1 = getProxy(ChapterProxy)
	slot3 = BossRushChapterRemasterHelper.ChapterAwardInfo(slot0_1.contextData.map:getRemaster())

	setActive(slot0_1.remasterAwardBtn, slot3)

	if slot3 then
		local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
		slot4_1 = slot3[1]
		slot5_1, slot6_1, slot7_1, slot8_1, slot9_1 = unpack(slot3[2])
		slot9_1 = slot3[3]
		slot10_1 = slot1_1:getRemasterInfo(slot9_1, slot5_1, slot4_1)

		setText(slot0_1.remasterAwardBtn:Find("Text"), slot10_1.count .. "/" .. slot8_1)

		slot12 = slot0_1.remasterAwardBtn:Find("IconTpl")

		updateDrop(slot12, {
			type = slot6_1,
			id = slot7_1
		})
		setActive(slot0_1.remasterAwardBtn:Find("tip"), slot8_1 <= slot10_1.count)
		onButton(slot0_1, slot0_1.remasterAwardBtn, function ()
			local slot0, slot1
			slot0 = BossRushChapterRemasterHelper.GetAwardName(slot9_1, slot5_1)
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				hideYes = true,
				hideNo = true,
				type = MSGBOX_TYPE_SINGLE_ITEM,
				drop = {
					type = slot6_1,
					id = slot7_1
				},
				remaster = {
					word = i18n("level_remaster_tip4", slot0),
					number = slot10_1.count .. "/" .. slot8_1,
					btn_text = i18n(slot10_1.count < slot8_1 and "level_remaster_tip2" or "level_remaster_tip3"),
					btn_call = function ()
						local slot0, slot1, slot2
						if slot10_1.count < slot8_1 then
							if slot9_1 and slot9_1 > 0 then
								slot0_1:emit(LevelMediator2.ON_BOSSRUSH_REMASTER_ACTIVITY, slot9_1)

								return
							end

							slot0 = pg.chapter_template[slot5_1].map
							slot1, slot2 = slot1_1:getMapById(slot0):isUnlock()

							if not slot1 then
								pg.TipsMgr.GetInstance():ShowTips(slot2)
							else
								slot0_1:ShowSelectedMap(slot0)
							end
						else
							slot0_1:emit(LevelMediator2.ON_CHAPTER_REMASTER_AWARD, slot5_1, slot4_1, slot9_1)
						end
					end
				}
			})
		end, SFX_PANEL)
	end
end

slot0_0.updateCountDown = function(slot0_1)
	local slot1, slot2_1
	slot1 = getProxy(ChapterProxy)

	if slot0_1.newChapterCDTimer then
		slot0_1.newChapterCDTimer:Stop()

		slot0_1.newChapterCDTimer = nil
	end

	slot2_1 = 0

	if slot0_1.contextData.map:isActivity() and not slot0_1.contextData.map:isRemaster() then
		_.each(slot1:getMapsByActivities(slot0_1.contextData.map:getConfig("on_activity")), function (slot0)
			local slot1
			slot1 = slot0:getChapterTimeLimit()

			if slot2_1 == 0 then
				slot2_1 = slot1
			else
				slot2_1 = math.min(slot2_1, slot1)
			end
		end)
		setActive(slot0_1.countDown, slot2_1 > 0)
		setText(slot0_1.countDown:Find("title"), i18n("levelScene_new_chapter_coming"))
	else
		setActive(slot0_1.countDown, false)
	end

	if slot2_1 > 0 then
		setText(slot0_1.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(slot2_1))

		slot0_1.newChapterCDTimer = Timer.New(function ()
			slot2_1 = slot2_1 - 1

			if slot2_1 <= 0 then
				slot0_1:updateCountDown()

				if not slot0_1.contextData.chapterVO then
					slot0_1:setMap(slot0_1.contextData.mapIdx)
				end
			else
				setText(slot0_1.countDown:Find("time"), pg.TimeMgr.GetInstance():DescCDTime(slot2_1))
			end
		end, 1, -1)

		slot0_1.newChapterCDTimer:Start()
	else
		setText(slot0_1.countDown:Find("time"), "")
	end
end

slot0_0.registerActBtn = function(slot0_1)
	local slot1_1, slot2_1
	onButton(slot0_1, slot0_1.actExtraRank, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.activityBtn, function ()
		local slot0, slot1
		if slot0_1:isfrozen() then
			return
		end

		if slot0_1.activityBtnLinkAct then
			slot0 = slot0_1.activityBtnLinkAct:getConfig("type")
			slot1 = slot0_1.activityBtnLinkAct.id

			if slot0 == ActivityConst.ACTIVITY_TYPE_BOSSRUSH then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)

				return
			elseif slot0 == ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_DAL_COLLAB)

				return
			elseif slot1 == ActivityConst.OTHER_WORLD_TERMINAL_BATTLE_ID then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.OTHERWORLD_MAP)

				return
			elseif slot0 == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ZHANG_WU_BOSS)

				return
			end
		end

		slot0_1:emit(LevelMediator2.ON_ACTIVITY_MAP)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.actExchangeShopBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.GO_ACT_SHOP)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.actAtelierBuffBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.SHOW_ATELIER_BUFF)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.actAtelierYumiaBuffBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelMediator2.SHOW_ATELIER_BUFF, true)
	end, SFX_UI_CLICK)

	slot1_1 = getProxy(ChapterProxy)

	slot2_1 = function(slot0, slot1_2, slot2)
		local slot3, slot4
		slot3 = nil
		slot3 = _.select((not slot0:isRemaster() or slot1_1:getRemasterMaps(slot0.remasterId)) and slot1_1:getMapsByActivities(slot0:getConfig("on_activity")), function (slot0)
			return slot0:getMapType() == slot1_2
		end)

		table.sort(slot3, function (slot0, slot1)
			return slot0.id < slot1.id
		end)

		slot4 = table.indexof(underscore.map(slot3, function (slot0)
			return slot0.id
		end), slot2)
		slot4 = slot4 or #slot3

		while not slot3[slot4]:isUnlock() do
			if slot4 > 1 then
				slot4 = slot4 - 1
			else
				break
			end
		end

		return slot3[slot4]
	end

	slot0_1:bind(LevelUIConst.SWITCH_ACT_MAP, function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		slot3 = slot2_1(slot0_1.contextData.map, slot1, slot2 or switch(slot1, {
			[Map.ACTIVITY_EASY] = function ()
				return slot0_1.contextData.map:getBindMapId()
			end,
			[Map.ACTIVITY_HARD] = function ()
				return slot0_1.contextData.map:getBindMapId()
			end,
			[Map.ACT_EXTRA] = function ()
				return PlayerPrefs.GetInt("ex_mapId", 0)
			end
		}))
		slot4, slot5 = slot3:isUnlock()

		if slot4 then
			slot0_1:setMap(slot3.id)
		else
			pg.TipsMgr.GetInstance():ShowTips(slot5)
		end
	end)
	onButton(slot0_1, slot0_1.actNormalBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelUIConst.SWITCH_ACT_MAP, Map.ACTIVITY_EASY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.actEliteBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelUIConst.SWITCH_ACT_MAP, Map.ACTIVITY_HARD)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.actExtraBtn, function ()
		if slot0_1:isfrozen() then
			return
		end

		slot0_1:emit(LevelUIConst.SWITCH_ACT_MAP, Map.ACT_EXTRA)
	end, SFX_PANEL)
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
		local slot0, slot1, slot3, slot4
		if slot0_1:isfrozen() then
			return
		end

		slot0 = slot0_1.contextData.mapIdx + slot2_1
		slot1 = getProxy(ChapterProxy):getMapById(slot0)

		if not slot1 then
			return
		end

		if slot1:getMapType() == Map.ELITE and not slot1:isEliteEnabled() then
			slot1 = slot1:getBindMap()
			slot0 = slot1.id

			pg.TipsMgr.GetInstance():ShowTips(i18n("elite_disable_unusable"))
		end

		slot3, slot4 = slot1:isUnlock()

		if slot2_1 > 0 and not slot3 then
			pg.TipsMgr.GetInstance():ShowTips(slot4)

			return
		end

		slot0_1:setMap(slot0)
	end, SFX_PANEL)
end

slot0_0.ShowSelectedMap = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0_2)
			local slot1
			if slot0_1.contextData.entranceStatus then
				slot1 = slot0_1

				slot1:frozen()

				slot0_1.nextPreloadMap = slot1_1
				slot1 = slot0_1

				slot1:PreloadLevelMainUI(slot1_1, function ()
					slot0_1:unfrozen()

					if slot0_1.nextPreloadMap ~= slot1_1 then
						return
					end

					slot0_1:ShowEntranceUI(false)
					slot0_1:emit(LevelMediator2.ON_ENTER_MAINLEVEL, slot1_1)
					slot0_2()
				end)
			else
				slot0_1:setMap(slot1_1)
				slot0_2()
			end
		end
	}, slot2)
end

slot0_0.setMap = function(slot0, slot1)
	slot2 = slot0.contextData.mapIdx
	slot0.contextData.mapIdx = slot1
	slot0.contextData.map = getProxy(ChapterProxy):getMapById(slot1)

	assert(slot0.contextData.map, "map cannot be nil " .. slot1)

	if slot0.contextData.map:getMapType() == Map.ACT_EXTRA then
		PlayerPrefs.SetInt("ex_mapId", slot0.contextData.map.id)
		PlayerPrefs.Save()
	elseif slot0.contextData.map:isRemaster() then
		PlayerPrefs.SetInt("remaster_lastmap_" .. slot0.contextData.map.remasterId, slot1)
		PlayerPrefs.Save()
	end

	slot0:RecordLastMapOnExit()
	slot0:updateMap(slot2)
	slot0:tryPlayMapStory()
end

slot5 = import("view.level.MapBuilder.MapBuilder")
slot6_0 = {
	[slot5.TYPENORMAL] = "MapBuilderNormal",
	[slot5.TYPEESCORT] = "MapBuilderEscort",
	[slot5.TYPESHINANO] = "MapBuilderShinano",
	[slot5.TYPESKIRMISH] = "MapBuilderSkirmish",
	[slot5.TYPEBISMARCK] = "MapBuilderBismarck",
	[slot5.TYPESSSS] = "MapBuilderSSSS",
	[slot5.TYPEATELIER] = "MapBuilderAtelier",
	[slot5.TYPESENRANKAGURA] = "MapBuilderSenrankagura",
	[slot5.TYPESP] = "MapBuilderSP",
	[slot5.TYPESPFULL] = "MapBuilderSPFull",
	[slot5.TYPESPSERIES] = "MapBuilderSPSeries",
	[slot5.TYPESPSERIESFULL] = "MapBuilderSPSeriesFull",
	[slot5.TYPEATELIERYUMIA] = "MapBuilderAtelierYumia",
	[slot5.TYPEEXSP] = "MapBuilderEXSP",
	[slot5.TYPESPSERIESRECREW] = "MapBuilderSPSeriesRecrew"
}

slot0_0.SwitchMapBuilder = function(slot0, slot1)
	if slot0.mapBuilder and slot0.mapBuilder:GetType() ~= slot1 then
		slot0.mapBuilder.buffer:Hide()
	end

	slot2 = slot0:GetMapBuilderInBuffer(slot1)
	slot0.mapBuilder = slot2

	slot2.buffer:Show()
end

slot0_0.GetMapBuilderInBuffer = function(slot0, slot1)
	local slot2
	if not slot0.mbDict[slot1] then
		slot2 = _G[slot6_0[slot1]]

		assert(slot2, "Missing MapBuilder of type " .. (slot1 or "NIL"))

		slot0.mbDict[slot1] = slot2.New(slot0._tf, slot0)
		slot0.mbDict[slot1].isFrozen = slot0:isfrozen()

		slot0.mbDict[slot1]:Load()
	end

	return slot0.mbDict[slot1]
end

slot0_0.updateMap = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot10, slot2_1
	slot2_1 = slot0_1.contextData.map
	slot3 = slot2_1:getConfig("anchor")
	slot4 = nil
	slot0_1.map.pivot = (slot3 ~= "" or Vector2(0.5, 0.5)) and Vector2(unpack(slot3))
	slot5 = slot2_1:getConfig("uifx")

	for slot9 = 1, slot0_1.UIFXList.childCount do
		slot10 = slot0_1.UIFXList:GetChild(slot9 - 1)

		setActive(slot10, slot10.name == slot5)
	end

	slot0_1:SwitchMapBG(slot2_1, slot1)
	slot0_1:PlayBGM()
	slot0_1:SwitchMapBuilder(slot0_1.contextData.map:getConfig("ui_type"))
	seriesAsync({
		function (slot0)
			slot0_1.mapBuilder:CallbackInvoke(slot0)
		end,
		function (slot0)
			slot0_1.mapBuilder:UpdateMapVO(slot2_1)
			slot0_1.mapBuilder:UpdateView()
			slot0_1.mapBuilder:UpdateMapItems()
			slot0_1.mapBuilder:PlayEnterAnim()
		end
	})
	setActive(slot0_1.suggestionBtn, table.keyof(LevelTools.GetSuggestionMapIDList(slot2_1.id), slot2_1.id) ~= nil)
end

slot0_0.UpdateSwitchMapButton = function(slot0)
	local slot4, slot5
	slot1 = slot0.contextData.map
	slot2 = getProxy(ChapterProxy)
	slot3 = slot2:getMapById(slot1.id - 1)
	slot4 = slot2:getMapById(slot1.id + 1)

	setActive(slot0.btnPrev, tobool(slot3))
	setActive(slot0.btnNext, tobool(slot4))

	slot5 = Color.New(0.5, 0.5, 0.5, 1)

	setImageColor(slot0.btnPrevCol, slot3 and Color.white or slot5)
	setImageColor(slot0.btnNextCol, slot4 and slot4:isUnlock() and Color.white or slot5)
end

slot0_0.tryPlayMapStory = function(slot0_1)
	if IsUnityEditor and not ENABLE_GUIDE then
		return
	end

	seriesAsync({
		function (slot0)
			local slot1, slot2
			slot1 = slot0_1.contextData.map:getConfig("enter_story")

			if slot1 and slot1 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) and not slot0_1.contextData.map:isRemaster() and not pg.SystemOpenMgr.GetInstance().active then
				slot2 = tonumber(slot1)

				if slot2 and slot2 > 0 then
					slot0_1:emit(LevelMediator2.ON_PERFORM_COMBAT, slot2)
				else
					pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
				end

				return
			end

			slot0()
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.contextData.map:getConfig("guide_id")

			if slot1 and slot1 ~= "" then
				pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot1, nil, slot0)

				return
			end

			slot0()
		end,
		function (slot0)
			local slot2
			if slot0_1.actAtelierBuffBtn ~= nil and isActive(slot0_1.actAtelierBuffBtn) and getProxy(ActivityProxy):AtelierActivityAllSlotIsEmpty() and getProxy(ActivityProxy):OwnAtelierActivityItemCnt(34, 1) then
				slot2 = nil

				pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0034", (not (PlayerPrefs.GetInt("first_enter_ryza_buff_" .. getProxy(PlayerProxy):getRawData().id, 0) == 0) or {
					1,
					2
				}) and {
					1
				})
			else
				slot0()
			end
		end,
		function (slot0)
			if slot0_1.exited then
				return
			end

			pg.SystemOpenMgr.GetInstance():notification(slot0_1.player.level)

			if pg.SystemOpenMgr.GetInstance().active then
				getProxy(ChapterProxy):StopAutoFight()
			end
		end
	})
end

slot0_0.DisplaySPAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5, slot4_1
	slot0_1.uiAnims = slot0_1.uiAnims or {}
	slot4_1 = slot0_1.uiAnims[slot1_1]
	slot5 = {}

	if not slot4_1 then
		table.insert(slot5, function (slot0_2)
			local slot3
			if slot0_1.requestDic["anims_" .. slot1_1] then
				slot0_1._loader:CancelRequest(slot0_1.requestDic["anims_" .. slot1_1])

				slot0_1.requestDic["anims_" .. slot1_1] = nil
			end

			slot3 = slot0_1._loader
			slot0_1.requestDic["anims_" .. slot1_1] = slot3:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.uiAnims[slot1_1] = slot0
				slot4_1 = slot0_1.uiAnims[slot1_1]

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot5, function ()
		local slot0
		slot0_1.playing = true

		slot0_1:frozen()
		slot4_1:SetActive(true)

		slot0 = tf(slot4_1)

		pg.UIMgr.GetInstance():OverlayPanel(slot0)

		if slot3_1 then
			slot3_1(slot4_1)
		end

		slot0:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1.playing = false

			if slot2_1 then
				slot2_1(slot4_1)
			end

			slot0_1:unfrozen()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
	end)
end

slot0_0.displaySpResult = function(slot0_1, slot1, slot2_1)
	setActive(slot0_1.spResult, true)
	slot0_1:DisplaySPAnim(slot1 == 1 and "SpUnitWin" or "SpUnitLose", function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			removeOnButton(slot0_2)
			setActive(slot0_2, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1._tf)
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
	slot0_1:DisplaySPAnim("SpBombRet", function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			removeOnButton(slot0_2)
			setActive(slot0_2, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1._tf)
			slot0_1:hideSpResult()
			slot1_1()
		end, SFX_PANEL)
	end, function (slot0)
		setText(slot0.transform:Find("right/name_bg/en"), slot0_1.contextData.chapterVO.modelCount)
	end)
end

slot0_0.OnLevelInfoPanelConfirm = function(slot0, slot1, slot2)
	local slot3
	slot0.contextData.chapterLoopFlag = slot2
	slot3 = getProxy(ChapterProxy):getChapterById(slot1, true)

	if slot3:getConfig("type") == Chapter.CustomFleet then
		slot0:displayFleetEdit(slot3)

		return
	end

	if #slot3:getNpcShipByType(1) > 0 then
		slot0:emit(LevelMediator2.ON_TRACKING, slot1)

		return
	end

	slot0:displayFleetSelect(slot3)
end

slot0_0.DisplayLevelInfoPanel = function(slot0_1, slot1_1, slot2_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot0_1.levelInfoView:GetLoaded() then
				slot1 = slot0_1

				slot1:frozen()

				slot1 = slot0_1.levelInfoView

				slot1:Load()

				slot1 = slot0_1.levelInfoView

				slot1:CallbackInvoke(function ()
					slot0_1:unfrozen()
					slot0_2()
				end)

				return
			end

			slot0_2()
		end,
		function (slot0)
			local slot1, slot2, slot3
			slot1 = function(slot0, slot1)
				slot0_1:hideChapterPanel()
				slot0_1:OnLevelInfoPanelConfirm(slot0, slot1)
			end

			slot2 = function()
				slot0_1:hideChapterPanel()
			end

			slot3 = getProxy(ChapterProxy):getChapterById(slot1_1, true)

			if getProxy(ChapterProxy):getMapById(slot3:getConfig("map")):isSkirmish() and #slot3:getNpcShipByType(1) > 0 then
				slot1(false)

				return
			end

			slot0_1.levelInfoView:set(slot1_1, slot2_1)
			slot0_1.levelInfoView:setCBFunc(slot1, slot2)
			slot0_1.levelInfoView:Show()
		end
	})
end

slot0_0.hideChapterPanel = function(slot0)
	if slot0.levelInfoView:isShowing() then
		slot0.levelInfoView:Hide()
	end
end

slot0_0.destroyChapterPanel = function(slot0)
	slot0.levelInfoView:Destroy()

	slot0.levelInfoView = nil
end

slot0_0.DisplayLevelInfoSPPanel = function(slot0_1, slot1_1, slot2_1, slot3_1)
	seriesAsync({
		function (slot0_2)
			local slot1
			if not slot0_1.levelInfoSPView then
				slot0_1.levelInfoSPView = LevelInfoSPView.New(slot0_1.topPanel, slot0_1.event, slot0_1.contextData)
				slot1 = slot0_1.levelInfoSPView

				slot1:RegisterView(slot0_1)

				slot1 = slot0_1

				slot1:frozen()

				slot1 = slot0_1.levelInfoSPView

				slot1:Load()

				slot1 = slot0_1.levelInfoSPView

				slot1:CallbackInvoke(function ()
					slot0_1:unfrozen()
					slot0_2()
				end)

				return
			end

			slot0_2()
		end,
		function (slot0)
			slot0_1.levelInfoSPView:SetChapterGroupInfo(slot2_1)
			slot0_1.levelInfoSPView:set(slot1_1, slot3_1)
			slot0_1.levelInfoSPView:setCBFunc(function (slot0, slot1)
				slot0_1:HideLevelInfoSPPanel()
				slot0_1:OnLevelInfoPanelConfirm(slot0, slot1)
			end, function ()
				slot0_1:HideLevelInfoSPPanel()
			end)
			slot0_1.levelInfoSPView:Show()
		end
	})
end

slot0_0.HideLevelInfoSPPanel = function(slot0)
	if slot0.levelInfoSPView and slot0.levelInfoSPView:isShowing() then
		slot0.levelInfoSPView:Hide()
	end
end

slot0_0.DestroyLevelInfoSPPanel = function(slot0)
	if not slot0.levelInfoSPView then
		return
	end

	slot0.levelInfoSPView:Destroy()

	slot0.levelInfoSPView = nil
end

slot0_0.displayFleetSelect = function(slot0, slot1)
	slot1 = Clone(slot1)
	slot1.loopFlag = slot0.contextData.chapterLoopFlag

	slot0.levelFleetView:updateSpecialOperationTickets(slot0.spTickets)
	slot0.levelFleetView:Load()
	slot0.levelFleetView:ActionInvoke("setHardShipVOs", slot0.shipVOs)
	slot0.levelFleetView:ActionInvoke("setOpenCommanderTag", slot0.openedCommanerSystem)
	slot0.levelFleetView:ActionInvoke("set", slot1, slot0.fleets, slot0.contextData.selectedFleetIDs or slot1:GetDefaultFleetIndex())
	slot0.levelFleetView:ActionInvoke("Show")
end

slot0_0.hideFleetSelect = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:Hide()
	end

	if slot0.levelFleetView then
		slot0.levelFleetView:Hide()
	end
end

slot0_0.buildCommanderPanel = function(slot0)
	slot0.levelCMDFormationView = LevelCMDFormationView.New(slot0.topPanel, slot0.event, slot0.contextData)
end

slot0_0.destroyFleetSelect = function(slot0)
	if not slot0.levelFleetView then
		return
	end

	slot0.levelFleetView:Destroy()

	slot0.levelFleetView = nil
end

slot0_0.displayFleetEdit = function(slot0, slot1)
	slot1 = Clone(slot1)
	slot1.loopFlag = slot0.contextData.chapterLoopFlag

	slot0.levelFleetView:updateSpecialOperationTickets(slot0.spTickets)
	slot0.levelFleetView:Load()
	slot0.levelFleetView:ActionInvoke("setOpenCommanderTag", slot0.openedCommanerSystem)
	slot0.levelFleetView:ActionInvoke("setHardShipVOs", slot0.shipVOs)
	slot0.levelFleetView:ActionInvoke("setOnHard", slot1)
	slot0.levelFleetView:ActionInvoke("Show")
end

slot0_0.hideFleetEdit = function(slot0)
	slot0:hideFleetSelect()
end

slot0_0.destroyFleetEdit = function(slot0)
	slot0:destroyFleetSelect()
end

slot0_0.RefreshFleetSelectView = function(slot0, slot1)
	local slot3
	if not slot0.levelFleetView then
		return
	end

	assert(slot0.levelFleetView:GetLoaded())

	slot3 = nil

	if slot0.levelFleetView:IsSelectMode() then
		slot0.levelFleetView:ActionInvoke("set", slot1 or slot0.levelFleetView.chapter, slot0.fleets, slot0.levelFleetView:getSelectIds())

		if slot0.levelCMDFormationView:isShowing() then
			slot3 = slot0.fleets[slot0.levelCMDFormationView.fleet.id]
		end
	else
		slot0.levelFleetView:ActionInvoke("setOnHard", slot1 or slot0.levelFleetView.chapter)

		if slot0.levelCMDFormationView:isShowing() then
			slot3 = slot1:wrapEliteFleet(slot0.levelCMDFormationView.fleet.id)
		end
	end

	if slot3 then
		slot0.levelCMDFormationView:ActionInvoke("updateFleet", slot3)
	end
end

slot0_0.setChapter = function(slot0, slot1)
	slot2 = nil

	if slot1 then
		slot2 = slot1.id
	end

	slot0.contextData.chapterId = slot2
	slot0.contextData.chapterVO = slot1
end

slot0_0.switchToChapter = function(slot0_1, slot1_1)
	if not ResList.ChapterResConst.IsActive(slot1_1) then
		return
	end

	if slot0_1.contextData.mapIdx ~= slot1_1:getConfig("map") then
		slot0_1:setMap(slot1_1:getConfig("map"))
	end

	slot0_1:setChapter(slot1_1)

	slot0_1.leftCanvasGroup.blocksRaycasts = false
	slot0_1.rightCanvasGroup.blocksRaycasts = false

	assert(not slot0_1.levelStageView, "LevelStageView Exists On SwitchToChapter")
	slot0_1:DestroyLevelStageView()

	if not slot0_1.levelStageView then
		slot0_1.levelStageView = LevelStageView.New(slot0_1.topPanel, slot0_1.event, slot0_1.contextData)

		slot0_1.levelStageView:Load()

		slot0_1.levelStageView.isFrozen = slot0_1:isfrozen()
	end

	slot0_1:frozen()
	slot0_1.levelStageView:ActionInvoke("SetSeriesOperation", function ()
		seriesAsync({
			function (slot0)
				slot0_1:downloadChapterRes(slot1_1, slot0)
			end,
			function (slot0)
				slot0_1.mapBuilder:CallbackInvoke(slot0)
			end,
			function (slot0)
				setActive(slot0_1.clouds, false)
				slot0_1.mapBuilder:HideFloat()
				slot0_1:BlurPanel(slot0_1.topPanel, {
					blurCamList = {
						pg.UIMgr.CameraUI
					}
				})
				slot0_1.levelStageView:updateStageInfo()
				slot0_1.levelStageView:updateAmbushRate(slot1_1.fleet.line, true)
				slot0_1.levelStageView:updateStageAchieve()
				slot0_1.levelStageView:updateStageBarrier()
				slot0_1.levelStageView:updateBombPanel()
				slot0_1.levelStageView:UpdateDefenseStatus()
				onNextTick(slot0)
			end,
			function (slot0)
				if slot0_1.exited then
					return
				end

				slot0_1.levelStageView:updateStageStrategy()

				slot0_1.canvasGroup.blocksRaycasts = slot0_1.frozenCount == 0

				onNextTick(slot0)
			end,
			function (slot0)
				if slot0_1.exited then
					return
				end

				slot0_1.levelStageView:updateStageFleet()
				slot0_1.levelStageView:updateSupportFleet()
				slot0_1.levelStageView:updateFleetBuff()
				onNextTick(slot0)
			end,
			function (slot0_3)
				if slot0_1.exited then
					return
				end

				parallelAsync({
					function (slot0_4)
						local slot1, slot3
						slot1 = slot1_1:getConfig("scale")

						slot0_1:RecordTween("mapScale", LeanTween.value(go(slot0_1.map), slot0_1.map.localScale, Vector3.New(slot1[3], slot1[3], 1), slot1_0):setOnUpdateVector3(function (slot0)
							slot0_1.map.localScale = slot0
							slot0_1.float.localScale = slot0
						end):setOnComplete(System.Action(function ()
							slot0_1.mapBuilder:ShowFloat()
							slot0_1.mapBuilder:Hide()
							slot0_4()
						end)):setEase(LeanTweenType.easeOutSine).uniqueId)

						slot3 = LeanTween.value(go(slot0_1.map), slot0_1.map.pivot, Vector2.New(math.clamp(slot1[1] - 0.5, 0, 1), math.clamp(slot1[2] - 0.5, 0, 1)), slot1_0)

						slot3:setOnUpdateVector2(function (slot0)
							slot0_1.map.pivot = slot0
							slot0_1.float.pivot = slot0
						end):setEase(LeanTweenType.easeOutSine)
						slot0_1:RecordTween("mapPivot", slot3.uniqueId)
						shiftPanel(slot0_1.leftChapter, -slot0_1.leftChapter.rect.width - 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
						shiftPanel(slot0_1.rightChapter, slot0_1.rightChapter.rect.width + 200, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
						shiftPanel(slot0_1.topChapter, 0, slot0_1.topChapter.rect.height, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
						slot0_1.levelStageView:ShiftStagePanelIn()
					end,
					function (slot0)
						local slot1, slot2
						slot0_1:PlayBGM()

						slot1 = {}
						slot2 = slot1_1:getConfig("bg")

						if slot2 and #slot2 > 0 then
							slot1[1] = {
								BG = slot2
							}
						end

						slot0_1:SwitchBG(slot1, slot0)
					end
				}, function ()
					onNextTick(slot0_3)
				end)
			end,
			function (slot0)
				if slot0_1.exited then
					return
				end

				setActive(slot0_1.topChapter, false)
				setActive(slot0_1.leftChapter, false)
				setActive(slot0_1.rightChapter, false)

				slot0_1.leftCanvasGroup.blocksRaycasts = true
				slot0_1.rightCanvasGroup.blocksRaycasts = true

				slot0_1:initGrid(slot0)
			end,
			function (slot0_3)
				local slot1
				if slot0_1.exited then
					return
				end

				slot0_1.levelStageView:SetGrid(slot0_1.grid)

				slot0_1.contextData.huntingRangeVisibility = slot0_1.contextData.huntingRangeVisibility - 1

				slot0_1.grid:toggleHuntingRange()

				slot1 = slot1_1:getConfig("pop_pic")

				if slot1 and #slot1 > 0 and slot0_1.FirstEnterChapter == slot1_1.id then
					slot0_1:doPlayAnim(slot1, function (slot0)
						setActive(slot0, false)

						if slot0_1.exited then
							return
						end

						slot0_3()
					end)
				else
					slot0_3()
				end
			end,
			function (slot0)
				slot0_1.levelStageView:tryAutoAction(slot0)
			end,
			function (slot0)
				if slot0_1.exited then
					return
				end

				slot0_1:unfrozen()

				if slot0_1.FirstEnterChapter then
					slot0_1:emit(LevelMediator2.ON_RESUME_SUBSTATE, slot1_1.subAutoAttack)
				end

				slot0_1.FirstEnterChapter = nil

				slot0()
			end,
			function (slot0)
				if slot1_1:NeedSupportSubmarineStage() then
					slot0_1.levelStageView:TryEnterChapterSupportSubmarineStage(slot0)
				else
					slot0()
				end
			end
		}, function ()
			slot0_1.levelStageView:tryAutoTrigger(true)
		end)
	end)
	slot0_1.levelStageView:ActionInvoke("SetPlayer", slot0_1.player)
	slot0_1.levelStageView:ActionInvoke("SwitchToChapter", slot1_1)
end

slot0_0.switchToMap = function(slot0_1, slot1_1)
	local slot3, slot4, slot5
	slot0_1:frozen()
	slot0_1:destroyGrid()
	slot0_1:setChapter(nil)
	LeanTween.cancel(go(slot0_1.map))
	slot0_1:RecordTween("mapScale", LeanTween.value(go(slot0_1.map), slot0_1.map.localScale, Vector3.one, slot1_0):setOnUpdateVector3(function (slot0)
		slot0_1.map.localScale = slot0
		slot0_1.float.localScale = slot0
	end):setOnComplete(System.Action(function ()
		slot0_1:unfrozen()
		slot0_1.mapBuilder:PlayEnterAnim()
		existCall(slot1_1)
	end)):setEase(LeanTweenType.easeOutSine).uniqueId)

	slot3 = slot0_1.contextData.map:getConfig("anchor")
	slot4 = nil
	slot5 = LeanTween.value(go(slot0_1.map), slot0_1.map.pivot, (slot3 ~= "" or Vector2(0.5, 0.5)) and Vector2(unpack(slot3)), slot1_0)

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
	shiftPanel(slot0_1.topChapter, 0, 0, 0.3, 0, true, nil, LeanTweenType.easeOutSine)
	assert(slot0_1.levelStageView, "LevelStageView Doesnt Exist On SwitchToMap")

	if slot0_1.levelStageView then
		slot0_1.levelStageView:ActionInvoke("ShiftStagePanelOut", function ()
			slot0_1:DestroyLevelStageView()
		end)
		slot0_1.levelStageView:ActionInvoke("SwitchToMap")
	end

	slot0_1:SwitchMapBG(slot0_1.contextData.map)
	slot0_1:PlayBGM()
	seriesAsync({
		function (slot0)
			slot0_1.mapBuilder:CallbackInvoke(slot0)
		end,
		function (slot0)
			slot0_1.mapBuilder:Show()
			slot0_1.mapBuilder:UpdateView()
			slot0_1.mapBuilder:UpdateMapItems()
		end
	})
	slot0_1:UnOverlayPanel(slot0_1.topPanel, slot0_1._tf)

	slot0_1.canvasGroup.blocksRaycasts = slot0_1.frozenCount == 0
	slot0_1.canvasGroup.interactable = true

	if slot0_1.ambushWarning and slot0_1.ambushWarning.activeSelf then
		slot0_1.ambushWarning:SetActive(false)
		slot0_1:unfrozen()
	end
end

slot0_0.SwitchBG = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4_1
	if not slot1_1 or #slot1_1 <= 0 then
		existCall(slot2_1)

		return
	elseif slot3 then
		-- Nothing
	elseif table.equal(slot0_1.currentBG, slot1_1) then
		return
	end

	slot0_1.currentBG = slot1_1

	for slot7, slot8 in ipairs(slot0_1.mapGroup) do
		slot0_1._loader:CancelRequest(slot8)
	end

	table.clear(slot0_1.mapGroup)

	slot4_1 = {}

	table.ParallelIpairsAsync(slot1_1, function (slot0_2, slot1, slot2_2)
		local slot3, slot5
		slot3 = slot0_1.mapTFs[slot0_2]

		slot0_1._loader:RemoveInst(slot3)

		slot5 = slot0_1._loader:GetAsset((slot1.bgPrefix and slot1.bgPrefix .. "/" or "levelmap/") .. slot1.BG, "", typeof(Sprite), true, function (slot0)
			slot4_1[slot0_2] = slot0

			slot2_2()
		end)

		slot0_1._loader:RegisterInst(slot3, slot5)
		table.insert(slot0_1.mapGroup, slot5)
		slot0_1:updateCouldAnimator(slot1.Animator, slot0_2)
	end, function ()
		for slot3, slot4 in ipairs(slot0_1.mapTFs) do
			setImageSprite(slot4, slot4_1[slot3])
			setActive(slot4, slot1_1[slot3])
			SetCompomentEnabled(slot4, typeof(Image), true)
		end

		existCall(slot2_1)
	end)
end

slot7_0 = {
	1520001,
	1520002,
	1520011,
	1520012
}
slot8_0 = {
	{
		1420008,
		"map_1420008",
		1420021,
		"map_1420001"
	},
	{
		1420018,
		"map_1420018",
		1420031,
		"map_1420011"
	}
}
slot9_0 = {
	1420001,
	1420011
}

slot0_0.ClearMapTransitions = function(slot0)
	if not slot0.mapTransitions then
		return
	end

	for slot4, slot5 in pairs(slot0.mapTransitions) do
		slot0._loader:CancelRequest(slot5)
	end

	slot0.mapTransitions = nil
end

slot0_0.SwitchMapBG = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot7, slot4_1, slot5_1, slot6_1
	slot4_1, slot5_1, slot6_1 = slot0_1:GetMapBG(slot1_1, slot2)
	slot7 = {}

	if slot5_1 then
		table.insert(slot7, function (slot0)
			slot0_1:PlayMapTransition("LevelMapTransition_" .. slot5_1, slot6_1, slot0)
		end)
	end

	seriesAsync(slot7, function ()
		slot0_1:SwitchBGMapType(slot1_1:getConfig("pos_type"))
		slot0_1:SwitchBG(slot4_1, nil, slot3_1)
	end)
end

slot0_0.SwitchBGMapType = function(slot0, slot1)
	local slot7
	if slot0.posType == slot1 then
		return
	end

	for slot5, slot6 in ipairs({
		slot0.map,
		slot0.float
	}) do
		slot7 = GetOrAddComponent(slot6, typeof(AspectRatioFitter))
		slot7.aspectRatio = 1.7777777777777777
		slot7.enabled = slot1 == 0

		if slot1 == 1 then
			slot6.anchorMin = Vector2(0.5, 0.5)
			slot6.anchorMax = Vector2(0.5, 0.5)

			setSizeDelta(slot7, {
				x = 2520,
				y = 1440
			})
		end
	end
end

slot0_0.GetMapBG = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot9, slot10, slot6_1, slot7_1
	if not table.contains(slot7_0, slot1.id) then
		return {
			slot0:GetMapElement(slot1)
		}
	end

	slot3 = slot1.id
	slot4 = table.indexof(slot7_0, slot3) - 1
	slot5 = bit.lshift(bit.rshift(slot4, 1), 1) + 1
	slot6_1 = _.map({
		slot7_0[slot5],
		slot7_0[slot5 + 1]
	}, function (slot0)
		return getProxy(ChapterProxy):getMapById(slot0)
	end)

	if _.all(slot6_1, function (slot0)
		return slot0:isAllChaptersClear()
	end) then
		slot7_1 = {
			slot0:GetMapElement(slot1)
		}

		if not slot2 or math.abs(slot3 - slot2) ~= 1 then
			return slot7_1
		end

		return slot7_1, slot9_0[bit.rshift(slot5 - 1, 1) + 1], bit.band(slot4, 1) == 1
	else
		slot7_1 = 0

		(function ()
			for slot4, slot5 in ipairs(slot6_1[1]:getChapters()) do
				if not slot5:isClear() then
					return
				end

				slot7_1 = slot7_1 + 1
			end

			if not slot6_1[2]:isAnyChapterUnlocked(true) then
				return
			end

			slot7_1 = slot7_1 + 1

			for slot5, slot6 in ipairs(slot6_1[2]:getChapters()) do
				if not slot6:isClear() then
					return
				end

				slot7_1 = slot7_1 + 1
			end
		end)()

		slot9 = nil

		if slot7_1 > 0 then
			slot10 = slot8_0[bit.rshift(slot5 - 1, 1) + 1]
			slot9 = {
				{
					BG = "map_" .. slot10[1],
					Animator = slot10[2]
				},
				{
					BG = "map_" .. slot10[3] + slot7_1,
					Animator = slot10[4]
				}
			}
		else
			slot9 = {
				slot0:GetMapElement(slot1)
			}
		end

		return slot9
	end
end

slot0_0.GetMapElement = function(slot0, slot1)
	local slot5, slot6, slot2_1, slot3_1
	slot2_1 = slot1:getConfig("bg")
	slot3_1 = slot1:getConfig("ani_controller")

	if slot3_1 and #slot3_1 > 0 then
		(function ()
			local slot0, slot13, slot19
			slot0 = getProxy(ChapterProxy)

			for slot4, slot5 in ipairs(slot3_1) do
				for slot10, slot11 in ipairs(_.rest(slot5[2], 2)) do
					if string.find(slot11, "^map_") and slot5[1] == slot3_0 then
						slot13 = false

						for slot17, slot18 in ipairs(slot5[2][1]) do
							slot19 = slot0:GetChapterItemById(slot18)

							if slot19 and slot19:isClear() then
								slot13 = true

								break
							end
						end

						if not slot13 then
							slot2_1 = slot11

							return
						end
					end
				end
			end
		end)()
	end

	slot5, slot6 = slot0:GetMapAnimator(slot1)

	return {
		BG = slot2_1,
		AnimatorController = slot6,
		Animator = slot5
	}
end

slot0_0.GetMapAnimator = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1:getConfig("ani_name")

	if slot1:getConfig("animtor") == 1 and slot2_1 and #slot2_1 > 0 then
		local slot3_1
		slot3_1 = slot1:getConfig("ani_controller")

		if slot3_1 and #slot3_1 > 0 then
			(function ()
				local slot0, slot13, slot19
				slot0 = getProxy(ChapterProxy)

				for slot4, slot5 in ipairs(slot3_1) do
					for slot10, slot11 in ipairs(_.rest(slot5[2], 2)) do
						if string.find(slot11, "^effect_") and slot5[1] == slot3_0 then
							slot13 = false

							for slot17, slot18 in ipairs(slot5[2][1]) do
								slot19 = slot0:GetChapterItemById(slot18)

								if slot19 and slot19:isClear() then
									slot13 = true

									break
								end
							end

							if not slot13 then
								slot2_1 = "map_" .. string.sub(slot11, 8)

								return
							end
						end
					end
				end
			end)()
		end

		return slot2_1, slot3_1
	end
end

slot0_0.PlayMapTransition = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5_1
	slot0_1.mapTransitions = slot0_1.mapTransitions or {}

	if slot0_1.mapTransitions[slot1_1] then
		slot0_1._loader:CancelRequest(slot0_1.mapTransitions[slot1_1])

		slot0_1.mapTransitions[slot1_1] = nil
	end

	slot5_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot3
			slot3 = slot0_1._loader
			slot0_1.mapTransitions[slot1_1] = slot3:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
				slot5_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		local slot1, slot0_2
		slot0_1:frozen()
		existCall(slot3_1, slot5_1)
		slot5_1:SetActive(true)

		slot0_2 = tf(slot5_1)

		pg.UIMgr.GetInstance():OverlayPanel(slot0_2)

		slot1 = slot5_1:GetComponent(typeof(Animator))

		slot1:Play(slot2_1 and "Sequence" or "Inverted", -1, 0)
		slot0_2:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1._tf)
			existCall(slot4_1, slot5_1)

			if slot0_1.mapTransitions[slot1_1] then
				slot0_1._loader:CancelRequest(slot0_1.mapTransitions[slot1_1])

				slot0_1.mapTransitions[slot1_1] = nil
			end

			slot0_1:unfrozen()
		end)
	end)
end

slot0_0.DestroyLevelStageView = function(slot0)
	if slot0.levelStageView then
		slot0.levelStageView:Destroy()

		slot0.levelStageView = nil
	end
end

slot0_0.displayAmbushInfo = function(slot0, slot1)
	slot0.levelAmbushView = LevelAmbushView.New(slot0.topPanel, slot0.event, slot0.contextData)

	slot0.levelAmbushView:Load()
	slot0.levelAmbushView:ActionInvoke("SetFuncOnComplete", slot1)
end

slot0_0.hideAmbushInfo = function(slot0)
	if slot0.levelAmbushView then
		slot0.levelAmbushView:Destroy()

		slot0.levelAmbushView = nil
	end
end

slot0_0.doAmbushWarning = function(slot0_1, slot1_1)
	local slot2
	slot0_1:frozen()

	slot2 = {}

	if not slot0_1.ambushWarning then
		table.insert(slot2, function (slot0_2)
			local slot2
			if slot0_1.requestDic.ambushWarning then
				slot0_1._loader:CancelRequest(slot0_1.requestDic.ambushWarning)

				slot0_1.requestDic.ambushWarning = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestDic.ambushWarning = slot2:GetPrefab("ui/ambushwarnui", "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.ambushWarning = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		local slot0, slot1
		slot0_1.ambushWarning:SetActive(true)

		slot0 = tf(slot0_1.ambushWarning)

		slot0:SetParent(pg.UIMgr.GetInstance().OverlayMain.transform, false)
		slot0:SetSiblingIndex(1)

		slot1 = slot0:GetComponent("DftAniEvent")

		slot1:SetTriggerEvent(function (slot0)
			slot1_1()
		end)
		slot1:SetEndEvent(function (slot0)
			slot0_1.ambushWarning:SetActive(false)
			slot0_1:unfrozen()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
		Timer.New(function ()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
		end, 1, 1):Start()
	end)
end

slot0_0.destroyAmbushWarn = function(slot0)
	if slot0.requestDic.ambushWarning then
		slot0._loader:CancelRequest(slot0.requestDic.ambushWarning)

		slot0.requestDic.ambushWarning = nil
	end
end

slot0_0.displayStrategyInfo = function(slot0_1, slot1_1)
	local slot2, slot4
	slot0_1.levelStrategyView = LevelStrategyView.New(slot0_1.topPanel, slot0_1.event, slot0_1.contextData)
	slot2 = slot0_1.levelStrategyView

	slot2:Load()

	slot2 = slot0_1.levelStrategyView

	slot2:ActionInvoke("set", slot1_1)

	slot4 = slot0_1.levelStrategyView

	slot4:ActionInvoke("setCBFunc", function ()
		local slot1, slot2, slot3
		slot1 = slot0_1.contextData.chapterVO.fleet
		slot2 = pg.strategy_data_template[slot1_1.id]

		if not slot1:canUseStrategy(slot1_1) then
			return
		end

		slot3 = slot1:getNextStgUser(slot1_1.id)

		if slot2.type == ChapterConst.StgTypeForm then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot3,
				arg1 = slot1_1.id
			})
		elseif slot2.type == ChapterConst.StgTypeConsume then
			slot0_1:emit(LevelMediator2.ON_OP, {
				type = ChapterConst.OpStrategy,
				id = slot3,
				arg1 = slot1_1.id
			})
		end

		slot0_1:hideStrategyInfo()
	end, function ()
		slot0_1:hideStrategyInfo()
	end)
end

slot0_0.hideStrategyInfo = function(slot0)
	if slot0.levelStrategyView then
		slot0.levelStrategyView:Destroy()

		slot0.levelStrategyView = nil
	end
end

slot0_0.displayRepairWindow = function(slot0_1, slot1_1)
	local slot6, slot8, slot9, slot10, slot2_1, slot4_1, slot5_1, slot7_1
	slot2_1 = slot0_1.contextData.chapterVO
	slot4_1, slot5_1, slot6, slot7_1 = nil
	slot4_1 = getProxy(ChapterProxy).repairTimes
	slot5_1, slot9, slot7_1 = ChapterConst.GetRepairParams()
	slot0_1.levelRepairView = LevelRepairView.New(slot0_1.topPanel, slot0_1.event, slot0_1.contextData)
	slot8 = slot0_1.levelRepairView

	slot8:Load()

	slot8 = slot0_1.levelRepairView

	slot8:ActionInvoke("set", slot4_1, slot5_1, slot9, slot7_1)

	slot10 = slot0_1.levelRepairView

	slot10:ActionInvoke("setCBFunc", function ()
		if slot5_1 - math.min(slot4_1, slot5_1) == 0 and slot0_1.player:getTotalGem() < slot7_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_rmb"))

			return
		end

		slot0_1:emit(LevelMediator2.ON_OP, {
			type = ChapterConst.OpRepair,
			id = slot2_1.fleet.id,
			arg1 = slot1_1.id
		})
		slot0_1:hideRepairWindow()
	end, function ()
		slot0_1:hideRepairWindow()
	end)
end

slot0_0.hideRepairWindow = function(slot0)
	if slot0.levelRepairView then
		slot0.levelRepairView:Destroy()

		slot0.levelRepairView = nil
	end
end

slot0_0.displayRemasterPanel = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1.levelRemasterView

	slot2:Load()

	slot3 = slot0_1.levelRemasterView

	slot3:ActionInvoke("Show")

	slot3 = slot0_1.levelRemasterView

	slot3:ActionInvoke("set", function (slot0)
		slot0_1:ShowSelectedMap(slot0)
	end, slot1)
end

slot0_0.hideRemasterPanel = function(slot0)
	if slot0.levelRemasterView:isShowing() then
		slot0.levelRemasterView:ActionInvoke("Hide")
	end
end

slot0_0.initGrid = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.contextData.chapterVO

	if not slot2 then
		return
	end

	slot0_1:enableLevelCamera()
	setActive(slot0_1.uiMain, true)

	slot0_1.levelGrid.localEulerAngles = Vector3(slot2.theme.angle, 0, 0)
	slot0_1.grid = LevelGrid.New(slot0_1.dragLayer)

	slot0_1.grid:attach(slot0_1)
	slot0_1.grid:ExtendItem("shipTpl", slot0_1.shipTpl)
	slot0_1.grid:ExtendItem("subTpl", slot0_1.subTpl)
	slot0_1.grid:ExtendItem("transportTpl", slot0_1.transportTpl)
	slot0_1.grid:ExtendItem("enemyTpl", slot0_1.enemyTpl)
	slot0_1.grid:ExtendItem("championTpl", slot0_1.championTpl)
	slot0_1.grid:ExtendItem("oniTpl", slot0_1.oniTpl)
	slot0_1.grid:ExtendItem("arrowTpl", slot0_1.arrowTarget)
	slot0_1.grid:ExtendItem("destinationMarkTpl", slot0_1.destinationMarkTpl)

	slot0_1.grid.onShipStepChange = function(slot0)
		slot0_1.levelStageView:updateAmbushRate(slot0)
	end

	slot0_1.grid:initAll(slot1)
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

slot0_0.doTracking = function(slot0_1, slot1_1)
	local slot2
	slot0_1:frozen()

	slot2 = {}

	if not slot0_1.radar then
		table.insert(slot2, function (slot0_2)
			local slot2
			if slot0_1.requestDic.RadarEffectUI then
				slot0_1._loader:CancelRequest(slot0_1.requestDic.RadarEffectUI)

				slot0_1.requestDic.RadarEffectUI = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestDic.RadarEffectUI = slot2:GetPrefab("ui/RadarEffectUI", "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.radar = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		local slot0
		slot0_1.radar:SetActive(true)

		slot0 = tf(slot0_1.radar)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetSiblingIndex(1)
		slot0:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1.radar:SetActive(false)
			slot0_1:unfrozen()
			slot1_1()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WEIGHANCHOR_SEARCH)
	end)
end

slot0_0.destroyTracking = function(slot0)
	if slot0.requestDic.RadarEffectUI then
		slot0._loader:CancelRequest(slot0.requestDic.RadarEffectUI)

		slot0.requestDic.RadarEffectUI = nil
	end
end

slot0_0.doPlayAirStrike = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {}

	if not slot0_1.airStrike then
		table.insert(slot4, function (slot0_2)
			local slot2
			if slot0_1.requestDic.AirStrike then
				slot0_1._loader:CancelRequest(slot0_1.requestDic.AirStrike)

				slot0_1.requestDic.AirStrike = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestDic.AirStrike = slot2:GetPrefab("ui/AirStrike", "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.airStrike = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot4, function ()
		local slot0, slot1
		slot0_1.playing = true

		slot0_1:frozen()
		slot0_1.airStrike:SetActive(true)

		slot0 = tf(slot0_1.airStrike)

		slot0:SetParent(pg.UIMgr.GetInstance().OverlayMain.transform, false)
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

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
	end)
end

slot0_0.destroyAirStrike = function(slot0)
	if slot0.airStrike then
		slot0.airStrike:GetComponent("DftAniEvent"):SetEndEvent(nil)

		slot0.airStrike = nil
	end

	if slot0.requestDic.AirStrike then
		slot0._loader:CancelRequest(slot0.requestDic.AirStrike)

		slot0.requestDic.AirStrike = nil
	end
end

slot0_0.doPlayAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5, slot4_1
	slot0_1.uiAnims = slot0_1.uiAnims or {}
	slot4_1 = slot0_1.uiAnims[slot1_1]
	slot5 = {}

	if not slot4_1 then
		table.insert(slot5, function (slot0_2)
			local slot3
			if slot0_1.requestDic["anims_" .. slot1_1] then
				slot0_1._loader:CancelRequest(slot0_1.requestDic["anims_" .. slot1_1])

				slot0_1.requestDic["anims_" .. slot1_1] = nil
			end

			slot3 = slot0_1._loader
			slot0_1.requestDic["anims_" .. slot1_1] = slot3:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.uiAnims[slot1_1] = slot0
				slot4_1 = slot0_1.uiAnims[slot1_1]

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot5, function ()
		local slot0_2
		slot0_1.playing = true

		slot0_1:frozen()
		slot4_1:SetActive(true)

		slot0_2 = tf(slot4_1)

		pg.UIMgr.GetInstance():OverlayPanel(slot0_2)

		if slot3_1 then
			slot3_1(slot4_1)
		end

		slot0_2:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1.playing = false

			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_2, slot0_1._tf)

			if slot2_1 then
				slot2_1(slot4_1)
			end

			slot0_1:unfrozen()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
	end)
end

slot0_0.destroyUIAnims = function(slot0)
	if slot0.uiAnims then
		for slot4, slot5 in pairs(slot0.uiAnims) do
			pg.UIMgr.GetInstance():UnOverlayPanel(tf(slot5), slot0._tf)
			slot5:GetComponent("DftAniEvent"):SetEndEvent(nil)
		end

		slot0.uiAnims = nil
	end
end

slot0_0.doPlayTorpedo = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if not slot0_1.torpetoAni then
		table.insert(slot2, function (slot0_2)
			local slot2
			if slot0_1.requestDic.Torpeto then
				slot0_1._loader:CancelRequest(slot0_1.requestDic.Torpeto)

				slot0_1.requestDic.Torpeto = nil
			end

			slot2 = slot0_1._loader
			slot0_1.requestDic.Torpeto = slot2:GetPrefab("ui/" .. Torpeto, "", true, function (slot0)
				slot0:SetActive(true)

				slot0_1.torpetoAni = slot0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		local slot0
		slot0_1.playing = true

		slot0_1:frozen()
		slot0_1.torpetoAni:SetActive(true)

		slot0 = tf(slot0_1.torpetoAni)

		slot0:SetParent(slot0_1.topPanel, false)
		slot0:SetAsLastSibling()
		slot0:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1.playing = false

			SetActive(slot0_1.torpetoAni, false)

			if slot1_1 then
				slot1_1()
			end

			slot0_1:unfrozen()
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_WARNING)
	end)
end

slot0_0.destroyTorpedo = function(slot0)
	if slot0.torpetoAni then
		slot0.torpetoAni:GetComponent("DftAniEvent"):SetEndEvent(nil)

		slot0.torpetoAni = nil
	end

	if slot0.requestDic.Torpeto then
		slot0._loader:CancelRequest(slot0.requestDic.Torpeto)

		slot0.requestDic.Torpeto = nil
	end
end

slot0_0.doPlayStrikeAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot11, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot0_1.strikeAnims = slot0_1.strikeAnims or {}
	slot4_1, slot5_1, slot6_1 = nil

	slot7_1 = function()
		local slot0, slot1
		if coroutine.status(slot6_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot6_1)

			assert(slot0, debug.traceback(slot6_1, slot1))
		end
	end

	slot6_1 = coroutine.create(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot6_2
		slot0_1.playing = true

		slot0_1:frozen()

		slot0 = slot0_1.strikeAnims[slot2_1]

		setActive(slot0, true)

		slot1 = tf(slot0)
		slot2 = findTF(slot1, "torpedo")
		slot3 = findTF(slot1, "mask/painting")
		slot4 = findTF(slot1, "ship")

		setParent(slot4_1, slot3:Find("fitter"), false)
		slot5_1:SetParent(slot4)
		setActive(slot4, false)
		setActive(slot2, false)
		slot1:SetParent(pg.UIMgr.GetInstance().OverlayMain.transform, false)
		slot1:SetAsLastSibling()

		slot5 = slot1:GetComponent("DftAniEvent")
		slot6_2 = slot5_1:GetSkeletonGraphic()

		slot5:SetStartEvent(function (slot0)
			slot5_1:SetAction("attack", 0)

			slot6_2.freeze = true
		end)
		slot5:SetTriggerEvent(function (slot0)
			slot6_2.freeze = false

			slot5_1:SetActionCallBack(function (slot0)
				if slot0 == "action" then
					-- Nothing
				elseif slot0 == "finish" then
					slot6_2.freeze = true
				end
			end)
		end)
		slot5:SetEndEvent(function (slot0)
			slot6_2.freeze = false

			slot7_1()
		end)
		onButton(slot0_1, slot1, slot7_1, SFX_CANCEL)
		coroutine.yield()
		slot0_1._loader:RemoveInst(slot3)
		slot5_1:SetActionCallBack(nil)

		slot6_2.freeze = false

		slot5_1:Dispose()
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

	slot0_1._loader:GetPainting(slot1_1:getPainting(), true, function (slot0)
		slot4_1 = slot0

		ShipExpressionHelper.SetExpression(slot4_1, slot1_1:getPainting())
		slot8_1()
	end)

	slot5_1 = SpineAnimChar.New()

	slot5_1:SetPaint(slot1_1:getPrefab())
	slot5_1:Load(true, function (slot0)
		slot5_1:SetLocalScale(Vector3.one)
		slot8_1()
	end)

	slot0_1.strikeChars = slot0_1.strikeChars or {}

	table.insert(slot0_1.strikeChars, slot5_1)

	if not slot0_1.strikeAnims[slot2_1] then
		if slot0_1.requestDic["strike_" .. slot2_1] then
			slot0_1._loader:CancelRequest(slot0_1.requestDic["strike_" .. slot2_1])

			slot0_1.requestDic["strike_" .. slot2_1] = nil
		end

		slot11 = slot0_1._loader
		slot0_1.requestDic["strike_" .. slot2_1] = slot11:GetPrefab("ui/" .. slot2_1, "", true, function (slot0)
			slot0_1.strikeAnims[slot2_1] = slot0

			slot8_1()
		end)
	end
end

slot0_0.destroyStrikeAnim = function(slot0)
	if slot0.strikeChars then
		for slot4, slot5 in ipairs(slot0.strikeChars) do
			if slot5 and not slot5:isDispose() then
				slot5:Dispose()
			end
		end

		slot0.strikeChars = nil
	end

	if slot0.strikeAnims then
		for slot4, slot5 in pairs(slot0.strikeAnims) do
			slot5:GetComponent("DftAniEvent"):SetEndEvent(nil)
		end

		slot0.strikeAnims = nil
	end
end

slot0_0.doPlayEnemyAnim = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot10, slot4_1, slot5_1, slot6_1, slot7_1
	slot0_1.strikeAnims = slot0_1.strikeAnims or {}
	slot4_1, slot5_1 = nil

	slot6_1 = function()
		local slot0, slot1
		if coroutine.status(slot5_1) == "suspended" then
			slot0, slot1 = coroutine.resume(slot5_1)

			assert(slot0, debug.traceback(slot5_1, slot1))
		end
	end

	slot5_1 = coroutine.create(function ()
		local slot0, slot1, slot2, slot3, slot4, slot5_2
		slot0_1.playing = true

		slot0_1:frozen()

		slot0 = slot0_1.strikeAnims[slot2_1]

		setActive(slot0, true)

		slot1 = tf(slot0)
		slot2 = findTF(slot1, "torpedo")
		slot3 = findTF(slot1, "ship")

		slot4_1:SetParent(slot3)
		setActive(slot3, false)
		setActive(slot2, false)
		slot1:SetParent(pg.UIMgr.GetInstance().OverlayMain.transform, false)
		slot1:SetAsLastSibling()

		slot4 = slot1:GetComponent("DftAniEvent")
		slot5_2 = slot4_1:GetSkeletonGraphic()

		slot4:SetStartEvent(function (slot0)
			slot4_1:SetAction("attack", 0)

			slot5_2.freeze = true
		end)
		slot4:SetTriggerEvent(function (slot0)
			slot5_2.freeze = false

			slot4_1:SetActionCallBack(function (slot0)
				if slot0 == "action" then
					-- Nothing
				elseif slot0 == "finish" then
					slot5_2.freeze = true
				end
			end)
		end)
		slot4:SetEndEvent(function (slot0)
			slot5_2.freeze = false

			slot6_1()
		end)
		onButton(slot0_1, slot1, slot6_1, SFX_CANCEL)
		coroutine.yield()
		slot4_1:SetActionCallBack(nil)

		slot5_2.freeze = false

		slot4_1:Dispose()
		setActive(slot0, false)

		slot0_1.playing = false

		slot0_1:unfrozen()

		if slot3_1 then
			slot3_1()
		end
	end)

	slot7_1 = function()
		if slot0_1.strikeAnims[slot2_1] and slot4_1 then
			slot6_1()
		end
	end

	slot4_1 = SpineAnimChar.New()

	slot4_1:SetPaint(slot1:getPrefab())
	slot4_1:Load(true, function (slot0)
		slot0:SetLocalScale(Vector3.one)
		slot7_1()
	end)

	slot0_1.strikeChars = slot0_1.strikeChars or {}

	table.insert(slot0_1.strikeChars, slot4_1)

	if not slot0_1.strikeAnims[slot2_1] then
		if slot0_1.requestDic["strike_" .. slot2_1] then
			slot0_1._loader:CancelRequest(slot0_1.requestDic["strike_" .. slot2_1])

			slot0_1.requestDic["strike_" .. slot2_1] = nil
		end

		slot10 = slot0_1._loader
		slot0_1.requestDic["strike_" .. slot2_1] = slot10:GetPrefab("ui/" .. slot2_1, "", true, function (slot0)
			slot0_1.strikeAnims[slot2_1] = slot0

			slot7_1()
		end)
	end
end

slot0_0.doPlayCommander = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1
	slot0_1:frozen()
	setActive(slot0_1.commanderTinkle, true)

	slot3 = slot1:getSkills()

	setText(slot0_1.commanderTinkle:Find("name"), #slot3 > 0 and slot3[1]:getConfig("name") or "")
	setImageSprite(slot0_1.commanderTinkle:Find("icon"), LoadSprite("commanderhrz/" .. slot1:getConfig("painting"), ""))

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

slot0_0.strikeEnemy = function(slot0, slot1, slot2, slot3_1)
	local slot4
	slot4 = slot0.grid:shakeCell(slot1)

	if not slot4 then
		slot3_1()

		return
	end

	slot0:easeDamage(slot4, slot2, function ()
		slot3_1()
	end)
end

slot0_0.easeDamage = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot7, slot5_1, slot6_1
	slot0_1:frozen()

	slot4 = slot0_1.levelCam
	slot5_1 = tf(slot0_1:GetDamageText())
	slot6_1 = slot0_1.uiCam
	slot5_1.position = slot6_1:ScreenToWorldPoint(slot4:WorldToScreenPoint(slot1.position))
	slot6_1 = slot5_1.localPosition
	slot6_1.y = slot6_1.y + 40
	slot6_1.z = 0

	setText(slot5_1, slot2)

	slot5_1.localPosition = slot6_1
	slot7 = LeanTween.value(go(slot5_1), 0, 1, 1)
	slot7 = slot7:setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot1 = slot5_1.localPosition
		slot1.y = slot6_1.y + 60 * slot0
		slot5_1.localPosition = slot1

		setTextAlpha(slot5_1, 1 - slot0)
	end))

	slot7:setOnComplete(System.Action(function ()
		slot0_1:ReturnDamageText(slot5_1)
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

slot0_0.GetDamageText = function(slot0)
	local slot1, slot2
	slot1 = table.remove(slot0.damageTextPool)

	if not slot1 then
		slot1 = Instantiate(slot0.damageTextTemplate)
		slot2 = tf(slot0.damageTextTemplate):GetSiblingIndex()

		setParent(slot1, tf(slot0.damageTextTemplate).parent)
		tf(slot1):SetSiblingIndex(slot2 + 1)
	end

	table.insert(slot0.damageTextActive, slot1)
	setActive(slot1, true)

	return slot1
end

slot0_0.ReturnDamageText = function(slot0, slot1)
	assert(slot1)

	if not slot1 then
		return
	end

	slot1 = go(slot1)

	table.removebyvalue(slot0.damageTextActive, slot1)
	table.insert(slot0.damageTextPool, slot1)
	setActive(slot1, false)
end

slot0_0.resetLevelGrid = function(slot0)
	slot0.dragLayer.localPosition = Vector3.zero
end

slot0_0.ShowCurtains = function(slot0, slot1)
	setActive(slot0.curtain, slot1)
end

slot0_0.frozen = function(slot0)
	slot0.frozenCount = slot0.frozenCount + 1
	slot0.canvasGroup.blocksRaycasts = slot0.frozenCount == 0

	if slot0.frozenCount == 0 and slot0.frozenCount ~= 0 then
		slot0:emit(LevelUIConst.ON_FROZEN)
	end
end

slot0_0.unfrozen = function(slot0, slot1)
	if slot0.exited then
		return
	end

	slot0.frozenCount = slot0.frozenCount - (slot1 == -1 and slot0.frozenCount or slot1 or 1)
	slot0.canvasGroup.blocksRaycasts = slot0.frozenCount == 0

	if slot0.frozenCount ~= 0 and slot0.frozenCount == 0 then
		slot0:emit(LevelUIConst.ON_UNFROZEN)
	end
end

slot0_0.isfrozen = function(slot0)
	return slot0.frozenCount > 0
end

slot0_0.enableLevelCamera = function(slot0)
	slot0.levelCamIndices = math.max(slot0.levelCamIndices - 1, 0)

	if slot0.levelCamIndices == 0 then
		slot0.levelCam.enabled = true

		pg.LayerWeightMgr.GetInstance():CreateRefreshHandler()
	end
end

slot0_0.disableLevelCamera = function(slot0)
	slot0.levelCamIndices = slot0.levelCamIndices + 1

	if slot0.levelCamIndices > 0 then
		slot0.levelCam.enabled = false

		pg.LayerWeightMgr.GetInstance():CreateRefreshHandler()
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

slot0_0.openCommanderPanel = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = slot2_1.id

	slot0_1.levelCMDFormationView:setCallback(function (slot0)
		if not slot3_1 then
			if slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
				slot0_1:emit(LevelMediator2.ON_COMMANDER_SKILL, slot0.skill)
			elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
				slot0_1.contextData.commanderSelected = {
					chapterId = slot4_1,
					fleetId = slot1_1.id
				}

				slot0_1:emit(LevelMediator2.ON_SELECT_COMMANDER, slot0.pos, slot1_1.id, slot2_1)
				slot0_1:closeCommanderPanel()
			else
				slot0_1:emit(LevelMediator2.ON_COMMANDER_OP, {
					FleetType = LevelUIConst.FLEET_TYPE_SELECT,
					data = slot0,
					fleetId = slot1_1.id,
					chapterId = slot4_1
				}, slot2_1)
			end
		elseif slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
			slot0_1:emit(LevelMediator2.ON_COMMANDER_SKILL, slot0.skill)
		elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
			slot0_1.contextData.eliteCommanderSelected = {
				index = slot3_1,
				pos = slot0.pos,
				chapterId = slot4_1
			}

			slot0_1:emit(LevelMediator2.ON_SELECT_ELITE_COMMANDER, slot3_1, slot0.pos, slot2_1)
			slot0_1:closeCommanderPanel()
		else
			slot0_1:emit(LevelMediator2.ON_COMMANDER_OP, {
				FleetType = LevelUIConst.FLEET_TYPE_EDIT,
				data = slot0,
				index = slot3_1,
				chapterId = slot4_1
			}, slot2_1)
		end
	end)
	slot0_1.levelCMDFormationView:Load()
	slot0_1.levelCMDFormationView:ActionInvoke("update", slot1_1, slot0_1.commanderPrefabs)
	slot0_1.levelCMDFormationView:ActionInvoke("Show")
end

slot0_0.updateCommanderPrefab = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updatePrefabs", slot0.commanderPrefabs)
	end
end

slot0_0.closeCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:ActionInvoke("Hide")
end

slot0_0.destroyCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:Destroy()

	slot0.levelCMDFormationView = nil
end

slot0_0.setSpecialOperationTickets = function(slot0, slot1)
	slot0.spTickets = slot1
end

slot0_0.HandleShowMsgBox = function(slot0, slot1)
	pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1)
end

slot0_0.updatePoisonAreaTip = function(slot0)
	local slot3, slot9, slot1_1
	slot1_1 = slot0.contextData.chapterVO
	slot3 = (function (slot0)
		local slot1, slot2, slot3, slot9
		slot1 = {}
		slot2 = pg.map_event_list[slot1_1.id]
		slot2 = slot2 or {}
		slot3 = nil
		slot3 = slot1_1:isLoop() and (slot2.event_list_loop or {}) or slot2.event_list or {}

		for slot7, slot8 in ipairs(slot3) do
			slot9 = pg.map_event_template[slot8]

			if slot9.c_type == slot0 then
				table.insert(slot1, slot9)
			end
		end

		return slot1
	end)(ChapterConst.EvtType_Poison)

	if slot3 then
		for slot7, slot8 in ipairs(slot3) do
			slot9 = slot8.round_gametip

			if slot9 ~= nil and slot9 ~= "" and slot1_1:getRoundNum() == slot9[1] then
				pg.TipsMgr.GetInstance():ShowTips(i18n(slot9[2]))
			end
		end
	end
end

slot0_0.updateVoteBookBtn = function(slot0)
	setActive(slot0._voteBookBtn, false)
end

slot0_0.RecordLastMapOnExit = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterProxy)

	if slot1 and not slot0.contextData.noRecord then
		slot2 = slot0.contextData.map

		if not slot2 then
			return
		end

		if slot2:NeedRecordMap() then
			slot1:recordLastMap(ChapterProxy.LAST_MAP, slot2.id)
		end

		if slot2:isActivity() and not slot2:isActExtra() then
			slot1:recordLastMap(ChapterProxy.LAST_MAP_FOR_ACTIVITY, slot2.id)
		end
	end
end

slot0_0.IsActShopActive = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0.contextData.map and getProxy(ActivityProxy):getActivityById(slot0.contextData.map:getConfig("on_activity"))
	slot1 = slot1 or nil
	slot2 = slot1 and not slot1:isEnd() and slot1:GetConfigClientSetting("PTID")
	slot3 = getProxy(ActivityProxy)
	slot4 = slot3
	slot3 = slot3.getActivityByType(slot4, ActivityConst.ACTIVITY_TYPE_LOTTERY)

	if slot3 then
		slot4 = slot3:isEnd()

		if not slot4 then
			slot4 = slot3:getConfig("config_client").resId

			if slot4 == slot2 then
				slot4 = true

				return slot4
			end
		end
	end

	slot4 = slot1 and not slot1:isEnd() and slot1:GetConfigClientPTActivity()

	if slot4 and getProxy(ActivityProxy):GetShopActivityByRes(slot4:GetPTDrop()) or nil then
		return true
	end
end

slot0_0.OnStartChapterAuto = function(slot0, slot1)
	if slot0.levelInfoView:isShowing() then
		slot0:hideChapterPanel()
	end

	if slot0.levelInfoSPView and slot0.levelInfoSPView:isShowing() then
		slot0:HideLevelInfoSPPanel()
	end
end

slot0_0.OnEndChapterAuto = function(slot0, slot1)
end

slot0_0.OnAddChapterAutoTimeDone = function(slot0)
	if slot0.levelInfoView:isShowing() then
		slot0.levelInfoView:RefreshChapterAutoPanel()
	end

	if slot0.levelInfoSPView and slot0.levelInfoSPView:isShowing() then
		slot0.levelInfoView:RefreshChapterAutoPanel()
	end
end

slot0_0.ShowChapterAutoDetailPanel = function(slot0, slot1)
	slot0.chapterAutoDetailPanel:Load()
	slot0.chapterAutoDetailPanel:ActionInvoke("Enter", slot1)
end

slot0_0.HideChapterAutoDetailPanel = function(slot0)
	if slot0.chapterAutoDetailPanel:isShowing() then
		slot0.chapterAutoDetailPanel:Hide()
	end
end

slot0_0.DestroyChapterAutoDetailPanel = function(slot0)
	if slot0.chapterAutoDetailPanel then
		slot0.chapterAutoDetailPanel:Destroy()

		slot0.chapterAutoDetailPanel = nil
	end
end

slot0_0.InitEasterEgg = function(slot0)
	if EasterEggTools.IsEnabled(EasterEggTools.GetActivity(), EasterEggConst.SCENE.LevelScene) then
		slot0.easterEggView = EasterEggView.New(findTF(slot0.entranceLayer, "easterEggBtn"), slot0, EasterEggConst.SCENE.LevelScene)
		slot3 = nil
		slot4 = slot0.easterEggView

		slot4:SetEasterEggCallBack(function (slot0, slot1)
			slot1()
		end, function (slot0)
			slot0()
		end)
	end
end

slot0_0.ShowEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:ShowEasterEgg()
	end
end

slot0_0.HideEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:HideEasterEgg()
	end
end

slot0_0.ExitEasterEgg = function(slot0)
	if slot0.easterEggView then
		slot0.easterEggView:willExit()
	end
end

slot0_0.willExit = function(slot0)
	slot0:ExitEasterEgg()
	slot0:ClearMapTransitions()
	slot0._loader:RemoveInst(slot0.entranceLayer:Find("enters/enter_ready/activity"))

	slot0.entranceActivityBg = nil
	slot0.entranceActivityBgPath = nil

	if slot0.contextData.chapterVO then
		slot0:UnOverlayPanel(slot0.topPanel, slot0._tf)
	end

	if slot0.levelFleetView and slot0.levelFleetView.selectIds then
		slot0.contextData.selectedFleetIDs = {}

		for slot4, slot5 in pairs(slot0.levelFleetView.selectIds) do
			for slot9, slot10 in pairs(slot5) do
				slot0.contextData.selectedFleetIDs[#slot0.contextData.selectedFleetIDs + 1] = slot10
			end
		end
	end

	slot0:destroyChapterPanel()
	slot0:DestroyLevelInfoSPPanel()
	slot0:destroyFleetEdit()
	slot0:destroyCommanderPanel()
	slot0:DestroyLevelStageView()
	slot0:hideRepairWindow()
	slot0:hideStrategyInfo()
	slot0:hideRemasterPanel()
	slot0:hideSpResult()
	slot0:destroyGrid()
	slot0:destroyAmbushWarn()
	slot0:destroyAirStrike()
	slot0:destroyTorpedo()
	slot0:destroyStrikeAnim()
	slot0:destroyTracking()
	slot0:destroyUIAnims()
	slot0:DestroyChapterAutoDetailPanel()

	for slot4, slot5 in pairs(slot0.mbDict) do
		slot5:Destroy()
	end

	slot0.mbDict = nil

	for slot4, slot5 in pairs(slot0.tweens) do
		LeanTween.cancel(slot5)
	end

	slot0.tweens = nil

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

	for slot4, slot5 in ipairs(slot0.damageTextActive) do
		LeanTween.cancel(slot5)
	end

	LeanTween.cancel(go(slot0.avoidText))

	slot0.map.localScale = Vector3.one
	slot0.map.pivot = Vector2(0.5, 0.5)
	slot0.float.localScale = Vector3.one
	slot4 = 0.5
	slot0.float.pivot = Vector2(0.5, slot4)

	for slot4, slot5 in ipairs(slot0.mapTFs) do
		clearImageSprite(slot5)
	end

	_.each(slot0.cloudRTFs, function (slot0)
		clearImageSprite(slot0)
	end)
	Destroy(slot0.enemyTpl)
	slot0:RecordLastMapOnExit()
	slot0.levelRemasterView:Destroy()
end

return slot0_0
