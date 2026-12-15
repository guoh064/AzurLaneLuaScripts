local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("LevelInfoView", import("..base.BaseSubView"))
slot0_0.CHAPTER_GUIDE_NAME = "CHAPTER_AUTO_GUIDE"

slot0_0.getUIName = function(slot0)
	return "LevelStageInfoView"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"ui/levelstageinfoview_atlas",
		"passstate"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getLevelInfoViewResList = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot1 and slot1:getConfigTable()

	if slot3 and slot3.icon and slot3.icon[1] then
		table.insert(slot2, string.format(ResPathSupport.ConstPath.SpineQIcon.Base, slot3.icon[1], ""))
	end

	slot0:insertLevelInfoViewDropResList(slot2, slot1)

	return slot2
end

slot0_0.insertLevelInfoViewDropResList = function(slot0, slot1_1, slot2)
	if not slot2 then
		return
	end

	_.each(slot0_0.getChapterAwards(slot2), function (slot0)
		local slot2
		slot2 = Drop.Create(slot0):getIcon()

		if noEmptyStr(slot2) then
			table.insert(slot1_1, slot2)
		end
	end)
end

slot0_0.downloadLevelInfoViewResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getLevelInfoViewResList(slot1), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot2_1()
	end)
end

slot0_0.OnInit = function(slot0)
	slot0.loader = AutoLoader.New()

	slot0:InitUI()
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	slot0.onConfirm = nil
	slot0.onCancel = nil

	if slot0.LTid then
		LeanTween.cancel(slot0.LTid)

		slot0.LTid = nil
	end

	slot0.loader:Clear()
end

slot0_0.Show = function(slot0)
	setActive(slot0._tf, true)
	slot0:BlurPanel(slot0._tf)
	slot0:CheckGuide()
end

slot0_0.CheckGuide = function(slot0_1)
	local slot2
	slot2 = pg.chapter_auto_statistics[slot0_1.chapter.id]

	if not ChapterAutoProxy.IsSystemOpen() or not slot2 or pg.NewStoryMgr.GetInstance():IsPlayed(slot0_0.CHAPTER_GUIDE_NAME) then
		return
	end

	onNextTick(function ()
		if slot0_1._state == slot0_0.STATES.DESTROY or not slot0_1:isShowing() then
			return
		end

		if not pg.NewStoryMgr.GetInstance():IsPlayed(slot0_0.CHAPTER_GUIDE_NAME) then
			pg.NewGuideMgr.GetInstance():Play(slot0_0.CHAPTER_GUIDE_NAME)
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot0_0.CHAPTER_GUIDE_NAME
			})
		end
	end)
end

slot0_0.Hide = function(slot0)
	slot0:clear()
	setActive(slot0._tf, false)
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.setCBFunc = function(slot0, slot1, slot2)
	slot0.onConfirm = slot1
	slot0.onCancel = slot2
end

slot0_0.InitUI = function(slot0_1)
	slot0_1.titleBG = slot0_1._tf:Find("panel/title")
	slot0_1.titleBGDecoration = slot0_1._tf:Find("panel/title/Image")
	slot0_1.titleIcon = slot0_1._tf:Find("panel/title/icon")
	slot0_1.txTitle = slot0_1._tf:Find("panel/title_form")
	slot0_1.txTitleOriginPosY = slot0_1.txTitle.anchoredPosition.y
	slot0_1.txTitleHead = slot0_1._tf:Find("panel/title_head")

	setActive(slot0_1.txTitleHead, false)

	slot0_1.txIntro = slot0_1._tf:Find("panel/intro")
	slot0_1.txCost = slot0_1._tf:Find("panel/cost/text")
	slot0_1.progressBar = slot0_1._tf:Find("panel/progress")
	slot0_1.txProgress = slot0_1._tf:Find("panel/progress/Text/value")
	slot0_1.progress = slot0_1._tf:Find("panel/progress")
	slot0_1.head = slot0_1._tf:Find("panel/head/Image")
	slot0_1.trAchieveTpl = slot0_1._tf:Find("panel/achieve")
	slot0_1.trAchieves = slot0_1._tf:Find("panel/achieves")
	slot0_1.passStateMask = slot0_1._tf:Find("panel/passState")
	slot0_1.passState = slot0_1._tf:Find("panel/passState/Image")

	setActive(slot0_1.passState, true)

	slot0_1.winCondDesc = slot0_1._tf:Find("panel/win_conditions/desc")
	slot0_1.winCondAwardBtn = slot0_1._tf:Find("panel/win_conditions/icon")
	slot0_1.loseCondDesc = slot0_1._tf:Find("panel/lose_conditions/desc")
	slot0_1.achieveList = UIItemList.New(slot0_1.trAchieves, slot0_1.trAchieveTpl)

	setActive(slot0_1.trAchieveTpl, false)

	slot0_1.trDropTpl = slot0_1._tf:Find("panel/drops/frame/list/item")
	slot0_1.trDrops = slot0_1._tf:Find("panel/drops/frame/list")
	slot0_1.dropList = UIItemList.New(slot0_1.trDrops, slot0_1.trDropTpl)

	slot0_1.dropList:make(function (slot0, slot1, slot2)
		slot0_1:updateDrop(slot0, slot1, slot2)
	end)
	setActive(slot0_1.trDropTpl, false)

	slot0_1.btnAuto = slot0_1._tf:Find("panel/auto_button")
	slot0_1.btnConfirm = slot0_1._tf:Find("panel/start_button")
	slot0_1.btnConfirm_l = slot0_1._tf:Find("panel/start_button_l")
	slot0_1.btnCancel = slot0_1._tf:Find("panel/btnBack")
	slot0_1.quickPlayGroup = slot0_1._tf:Find("panel/quickPlay")
	slot0_1.descQuickPlay = slot0_1.quickPlayGroup:Find("desc")
	slot0_1.toggleQuickPlay = slot0_1.quickPlayGroup:GetComponent(typeof(Toggle))
	slot0_1.bottomExtra = slot0_1._tf:Find("panel/BottomExtra")
	slot0_1.layoutView = GetComponent(slot0_1.bottomExtra:Find("LoopGroup/view"), typeof(LayoutElement))
	slot0_1.rtViewContainer = slot0_1.bottomExtra:Find("LoopGroup/view/container")

	setText(slot0_1.bottomExtra:Find("LoopGroup/Loop/Text"), i18n("autofight_farm"))

	slot0_1.loopToggle = slot0_1.bottomExtra:Find("LoopGroup/Loop/Toggle")
	slot0_1.loopOn = slot0_1.loopToggle:Find("on")
	slot0_1.loopOff = slot0_1.loopToggle:Find("off")
	slot0_1.loopHelp = slot0_1.bottomExtra:Find("ButtonHelp")
	slot0_1.costLimitTip = slot0_1.bottomExtra:Find("LoopGroup/view/container/CostLimit")

	setActive(slot0_1.costLimitTip, false)

	slot0_1.autoFightToggle = slot0_1.bottomExtra:Find("LoopGroup/view/container/AutoFight")

	setText(slot0_1.autoFightToggle:Find("Text"), i18n("autofight"))

	slot0_1.delayTween = {}
	slot0_1.doEaseIn = true
end

slot1_0 = 525
slot2_0 = 373

slot0_0.set = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = getProxy(ChapterProxy)
	slot3_1 = slot3_1:getChapterById(slot1_1, true)

	slot0_1:downloadLevelInfoViewResList(slot3_1, function ()
		slot0_1:setAfterResDownload(slot1_1, slot2_1, slot3_1)
	end)
end

slot0_0.setAfterResDownload = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot7, slot8, slot9, slot11, slot12, slot13, slot16, slot4_1, slot10_1, slot11_1
	slot0_1:cancelTween()

	slot0_1.chapter = slot3_1
	slot0_1.posStart = slot2 or Vector3(0, 0, 0)
	slot4_1 = getProxy(ChapterProxy):getMapById(slot3_1:getConfig("map"))
	slot5 = slot3_1:getConfigTable()
	slot6 = string.split(slot5.name, "|")
	slot7 = slot3_1:getPlayType() == ChapterConst.TypeDefence

	GetSpriteFromAtlasAsync("ui/levelstageinfoview_atlas", slot7 and "title_print_defense" or "title_print", function (slot0)
		if not IsNil(slot0_1.titleBGDecoration) then
			slot0_1.titleBGDecoration:GetComponent(typeof(Image)).sprite = slot0
		end
	end)
	GetSpriteFromAtlasAsync("ui/levelstageinfoview_atlas", slot7 and "titlebar_bg_defense" or "titlebar_bg", function (slot0)
		if not IsNil(slot0_1.titleBG) then
			slot0_1.titleBG:GetComponent(typeof(Image)).sprite = slot0
		end
	end)
	setActive(slot0_1.titleIcon, slot7)

	slot8 = slot0_1.progressBar.sizeDelta
	slot9 = slot7 and slot2_0
	slot8.x = slot9 or slot1_0
	slot0_1.progressBar.sizeDelta = slot8

	setText(slot0_1.txTitle:Find("title_index"), slot5.chapter_name .. "  ")
	setText(slot0_1.txTitle:Find("title"), slot6[1])
	setText(slot0_1.txTitle:Find("title_en"), slot6[2] or "")
	setActive(slot0_1.txTitleHead, slot6[3] and #slot6[3] > 0)
	setAnchoredPosition(slot0_1.txTitle, {
		y = slot6[3] and #slot6[3] > 0 and slot0_1.txTitleOriginPosY or slot0_1.txTitleOriginPosY + 8
	})
	setText(slot0_1.txTitleHead, slot6[3] or "")
	setText(slot0_1.winCondDesc, i18n("text_win_condition") .. "：" .. i18n(slot3_1:getConfig("win_condition_display")))
	setText(slot0_1.loseCondDesc, i18n("text_lose_condition") .. "：" .. i18n(slot3_1:getConfig("lose_condition_display")))
	setActive(slot0_1.winCondAwardBtn, slot3_1:getPlayType() == ChapterConst.TypeDefence)

	if not slot3_1:existAchieve() then
		setActive(slot0_1.passState, false)
		setActive(slot0_1.progress, false)
		setActive(slot0_1.trAchieves, false)
	else
		setActive(slot0_1.passState, true)
		setActive(slot0_1.progress, true)
		setActive(slot0_1.trAchieves, true)

		slot0_1.passState.localPosition = Vector3(-slot0_1.passState.rect.width, 0, 0)
		slot10_1 = slot3_1:hasMitigation()

		setActive(slot0_1.passState, slot10_1)

		if slot10_1 then
			setImageSprite(slot0_1.passState, GetSpriteFromAtlas("passstate", slot3_1:getRiskLevel()), true)
		end

		setWidgetText(slot0_1.progress, i18n("levelScene_threat_to_rule_out", ": "))

		slot13 = LeanTween.value(go(slot0_1.progress), 0, slot3_1.progress, 0.5)
		slot13 = slot13:setDelay(0.15)

		table.insert(slot0_1.delayTween, slot13:setOnUpdate(System.Action_float(function (slot0)
			setSlider(slot0_1.progress, 0, 100, slot0)
			setText(slot0_1.txProgress, math.floor(slot0) .. "%")
		end)).uniqueId)

		slot11_1 = slot0_1.achieveList

		slot11_1:align(#slot3_1.achieves)

		slot11_1 = slot0_1.achieveList

		slot11_1:each(function (slot0, slot1_2)
			local slot2, slot3, slot4_2
			slot2 = slot3_1.achieves[slot0 + 1]
			slot3 = findTF(slot1_2, "desc")

			setText(slot3, ChapterConst.GetAchieveDesc(slot2.type, slot3_1))
			setTextColor(slot3, Color.white)
			setActive(findTF(slot1_2, "star"), false)
			setActive(findTF(slot1_2, "star_empty"), true)

			slot4_2 = ChapterConst.IsAchieved(slot2)

			table.insert(slot0_1.delayTween, LeanTween.delayedCall(0.15 + (slot0 + 1) * 0.15, System.Action(function ()
				if not IsNil(slot1_2) then
					setTextColor(findTF(slot1_2, "desc"), slot4_2 and Color.yellow or Color.white)
					setActive(findTF(slot1_2, "star"), slot4_2)
					setActive(findTF(slot1_2, "star_empty"), not slot4_2)
				end
			end)).uniqueId)
		end)
	end

	setText(slot0_1.txIntro, slot5.profiles)
	setText(slot0_1.txCost, slot5.oil)

	if slot5.icon and slot5.icon[1] then
		setActive(slot0_1.head.parent, true)
		setImageSprite(slot0_1.head, LoadSprite("qicon/" .. slot5.icon[1]))
	else
		setActive(slot0_1.head.parent, false)
	end

	slot0_1.awards = slot0_0.getChapterAwards(slot0_1.chapter)

	slot0_1.dropList:align(#slot0_1.awards)

	slot10_1 = slot3_1:existLoop()

	setActive(slot0_1.bottomExtra, slot10_1)

	if slot10_1 then
		local slot12_1, slot14_1, slot18_1, slot17_1
		slot11_1 = slot3_1:canActivateLoop()
		slot12_1 = "chapter_loop_flag_" .. slot3_1.id
		slot13 = PlayerPrefs.GetInt(slot12_1, -1)
		slot14_1 = (slot13 == 1 or slot13 == -1) and slot11_1

		setActive(slot0_1.loopOn, slot14_1)
		setActive(slot0_1.loopOff, not slot14_1)
		setActive(slot0_1.costLimitTip, #slot3_1:getConfig("use_oil_limit") > 0)
		onNextTick(function ()
			Canvas.ForceUpdateCanvases()

			slot0_1.layoutView.preferredWidth = slot14_1 and slot0_1.rtViewContainer.rect.width or 0
		end)
		onButton(slot0_1, slot0_1.loopToggle, function ()
			local slot0, slot1, slot2
			if not slot11_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_activate_loop_mode_failed"))

				return
			end

			slot0 = not slot0_1.loopOn.gameObject.activeSelf

			PlayerPrefs.SetInt(slot12_1, slot0 and 1 or 0)
			PlayerPrefs.Save()
			setActive(slot0_1.loopOn, slot0)
			setActive(slot0_1.loopOff, not slot0)

			slot1 = 0
			slot2 = 0

			if slot0 then
				slot2 = slot0_1.rtViewContainer.rect.width
			else
				slot1 = slot0_1.rtViewContainer.rect.width
			end

			if slot0_1.LTid then
				LeanTween.cancel(slot0_1.LTid)

				slot0_1.LTid = nil
			end

			slot0_1.LTid = LeanTween.value(slot1, slot2, 0.3):setOnUpdate(System.Action_float(function (slot0)
				slot0_1.layoutView.preferredWidth = slot0
			end)):setOnComplete(System.Action(function ()
				slot0_1.LTid = nil
			end)).uniqueId
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.loopHelp, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("levelScene_loop_help_tip")
			})
		end)

		slot16 = AutoBotCommand.autoBotSatisfied()
		slot18_1 = slot3_1.id
		slot17_1 = "chapter_autofight_flag_" .. slot18_1
		slot18_1 = slot16 and PlayerPrefs.GetInt(slot17_1, 1) == 1

		onToggle(slot0_1, slot0_1.autoFightToggle, function (slot0)
			if slot0 ~= slot18_1 then
				slot18_1 = slot0

				PlayerPrefs.SetInt(slot17_1, slot18_1 and 1 or 0)
				PlayerPrefs.Save()
			end
		end, SFX_UI_TAG)
		triggerToggle(slot0_1.autoFightToggle, slot18_1)
		setActive(slot0_1.autoFightToggle, slot16)
	end

	onButton(slot0_1, slot0_1.btnConfirm, function ()
		if getProxy(PlayerProxy):getRawData():getMaxShipBag() <= getProxy(BayProxy):getShipCount() then
			NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)

			return
		end

		if not slot0_1.onConfirm then
			return
		end

		slot0_1.onConfirm(slot1_1, slot10_1 and slot0_1.loopOn.gameObject.activeSelf and 1 or 0)
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnConfirm_l, function ()
		triggerButton(slot0_1.btnConfirm)
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnCancel, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)

	slot11 = slot3_1:getConfig("risk_levels") or {}

	onButton(slot0_1, slot0_1.passState, function ()
		local slot0, slot1
		if not slot3_1:hasMitigation() then
			return
		end

		slot0 = i18n("level_risk_level_desc", slot3_1:getChapterState()) .. i18n("level_risk_level_mitigation_rate", slot3_1:getRemainPassCount(), slot3_1:getMitigationRate())

		if slot4_1:getMapType() == Map.ELITE then
			slot0 = slot0 .. "\n" .. i18n("level_diffcult_chapter_state_safety")
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			content = slot0
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.head, function ()
		triggerButton(slot0_1.passState)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.winCondAwardBtn, function ()
		slot0_1:ShowChapterRewardPanel()
	end)
	setText(slot0_1.descQuickPlay, i18n("desc_quick_play"))

	slot12 = slot3_1:CanQuickPlay()

	setActive(slot0_1.quickPlayGroup, slot12)

	if slot12 then
		local slot13_1
		slot13_1 = "chapter_quickPlay_flag_" .. slot3_1.id

		onToggle(slot0_1, slot0_1.toggleQuickPlay, function (slot0)
			PlayerPrefs.SetInt(slot13_1, slot0 and 1 or 0)
			PlayerPrefs.Save()
		end, SFX_PANEL)
		triggerToggle(slot0_1.toggleQuickPlay, PlayerPrefs.GetInt(slot13_1, 1) == 1)
	end

	if slot0_1.doEaseIn then
		slot13 = slot0_1._tf:Find("panel")
		slot13.transform.localPosition = slot0_1.posStart

		table.insert(slot0_1.delayTween, LeanTween.move(slot13, Vector3.zero, 0.2).uniqueId)

		slot13.localScale = Vector3.zero

		table.insert(slot0_1.delayTween, LeanTween.scale(slot13, Vector3(1, 1, 1), 0.2).uniqueId)
	end

	table.insert(slot0_1.delayTween, LeanTween.moveX(slot0_1.passState, 0, 0.35):setEase(LeanTweenType.easeInOutSine):setDelay(0.3).uniqueId)
	slot0_1:UpdateChapterAutoBtn()
end

slot0_0.UpdateChapterAutoBtn = function(slot0_1)
	local slot1, slot3, slot4, slot2_1, slot5_1
	slot1 = pg.chapter_auto_statistics[slot0_1.chapter.id]
	slot2_1 = ChapterAutoProxy.IsSystemOpen()

	setActive(slot0_1.btnAuto, slot1)
	setActive(slot0_1.btnConfirm, slot1)
	setActive(slot0_1.btnConfirm_l, not slot1)

	if not slot1 then
		return
	end

	slot3 = slot0_1.chapter:isClear()
	slot4 = getProxy(ChapterAutoProxy)
	slot5_1 = slot4
	slot4 = slot4.GetRecord(slot5_1, ChapterAutoProxy.TYPE.SLG, slot0_1.chapter.id)
	slot5_1 = slot2_1 and slot3 and slot4 > 0

	setGray(slot0_1.btnAuto, not slot5_1, true)
	onButton(slot0_1, slot0_1.btnAuto, function ()
		local slot0
		if slot5_1 then
			slot0 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

			if not slot0 then
				slot0_1:ShowChapterAutoPanel()
			else
				slot0_1:CheckChapterAutoOccupied(slot0)
			end
		elseif slot2_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_chapter_unlock_tip"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_unlock_tip"))
		end
	end, SFX_PANEL)
end

slot0_0.CheckChapterAutoOccupied = function(slot0, slot1)
	switch(slot1, {
		[ChapterAutoProxy.TYPE.WORLD] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			local slot3, slot1_2, slot2_2
			slot1_2 = pg.activity_series_enemy_auto[getProxy(ChapterAutoProxy):GetCommissionList()[1].id].link_id
			slot2_2 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot1_2) ~= nil
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					if slot2_2 then
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_REMASTER, {
							id = slot1_2
						})
					else
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
					end
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end
	})
end

slot0_0.cancelTween = function(slot0)
	_.each(slot0.delayTween, function (slot0)
		LeanTween.cancel(slot0)
	end)

	slot0.delayTween = {}
end

slot3_0 = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot2:Find("LevelDropUpTag")

	if not (slot1:getConfig("type") == 99) then
		setActive(slot4, false)

		return
	end

	setActive(slot4, _.all(slot1:getConfig("display_icon"), function (slot0)
		slot2 = slot0[2]

		return slot0[1] == DROP_TYPE_SHIP
	end) and slot0 and LevelDropUpActUtil.IsDropUpChapter(slot0.id))
end

slot0_0.updateDrop = function(slot0_1, slot1, slot2, slot3)
	if slot1 == UIItemList.EventUpdate then
		local slot5_1
		slot5_1 = Drop.Create(slot0_1.awards[slot2 + 1])

		updateDrop(slot3, slot5_1)
		slot3_0(slot0_1.chapter, slot5_1, slot3)
		onButton(slot0_1, slot3, function ()
			local slot2
			if ({
				[99.0] = true
			})[slot5_1:getConfig("type")] then
				slot2 = slot0_1

				slot2:emit(LevelMediator2.GET_CHAPTER_DROP_SHIP_LIST, slot0_1.chapter.id, function (slot0)
					local slot2, slot8, slot9
					slot2 = {}

					for slot6, slot7 in ipairs(slot5_1:getConfig("display_icon")) do
						slot8 = slot7[1]
						slot9 = slot7[2]
						slot2[#slot2 + 1] = {
							type = slot8,
							id = slot9,
							anonymous = slot8 == DROP_TYPE_SHIP and not table.contains(slot0, slot9)
						}
					end

					slot0_1:emit(BaseUI.ON_DROP_LIST, {
						item2Row = true,
						itemList = slot2,
						content = slot5_1:getConfig("display")
					})
					slot0_1:initTestShowDrop(slot5_1, Clone(slot2))
				end)
			else
				slot0_1:emit(BaseUI.ON_DROP, slot5_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.getChapterAwards = function(slot0)
	local slot1, slot2, slot4, slot6, slot7, slot13, slot20, slot23
	slot1 = Clone(slot0:getConfig("awards"))
	slot2 = slot0:getStageExtraAwards()

	if slot2 then
		for slot6 = #slot2, 1, -1 do
			table.insert(slot1, 1, slot2[slot6])
		end
	end

	slot3 = function(slot0)
		return _.all(slot0, function (slot0)
			return #slot0 >= 3
		end)
	end

	slot4 = {
		slot0:getConfig("boss_expedition_id"),
		slot0:getConfig("ai_expedition_list")
	}

	if slot0:getPlayType() == ChapterConst.TypeMultiStageBoss then
		table.insert(slot4, pg.chapter_model_multistageboss[slot0.id].boss_expedition_id)
	end

	slot6 = {}
	slot7 = {}

	for slot11, slot12 in ipairs(_.flatten(slot4)) do
		slot13 = checkExist(pg.expedition_activity_template[slot12], {
			"pt_drop_display"
		})

		if slot13 and type(slot13) == "table" and slot3(slot13) then
			for slot17, slot18 in ipairs(slot13) do
				slot19, slot20, slot21, slot22 = unpack(slot18)
				slot23 = slot20 .. "_" .. slot21

				if not slot7[slot23] then
					slot7[slot23] = {}

					table.insert(slot6, slot23)
				end

				slot7[slot23][slot19] = slot22
			end
		end
	end

	slot8 = getProxy(ActivityProxy)

	for slot12 = #slot6, 1, -1 do
		slot13, slot14 = unpack(underscore.map(string.split(slot6[slot12], "_"), function (slot0)
			return tonumber(slot0)
		end))

		for slot18, slot19 in pairs(slot7[slot6[slot12]]) do
			slot20 = slot8:getActivityById(slot18)

			if slot20 and not slot20:isEnd() then
				if slot13 == DROP_TYPE_RESOURCE then
					table.insert(slot1, 1, {
						DROP_TYPE_ITEM,
						id2ItemId(slot14),
						slot19
					})

					break
				end

				table.insert(slot1, 1, {
					slot13,
					slot14,
					slot19
				})

				break
			end
		end
	end

	return slot1
end

slot0_0.initTestShowDrop = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5
	if IsUnityEditor then
		slot3 = pg.MsgboxMgr.GetInstance()._go
		slot4 = slot3.transform:Find("button_test_show_drop")

		if IsNil(slot4) then
			slot4 = GameObject.New("button_test_show_drop")

			slot4:AddComponent(typeof(Button))
			slot4:AddComponent(typeof(RectTransform))
			slot4:AddComponent(typeof(Image))
		end

		slot5 = slot4:GetComponent(typeof(RectTransform))

		slot5:SetParent(slot3.transform, false)

		slot5.anchoredPosition = Vector3(-239, 173, 0)
		slot5.sizeDelta = Vector2(40, 40)

		onButton(slot0_1, slot5, function ()
			_.each(slot2_1, function (slot0)
				slot0.anonymous = false
			end)
			slot0_1:emit(BaseUI.ON_DROP_LIST, {
				item2Row = true,
				itemList = slot2_1,
				content = slot1_1:getConfig("display")
			})
		end)
	end
end

slot0_0.clearTestShowDrop = function(slot0)
	local slot2
	if IsUnityEditor then
		slot2 = pg.MsgboxMgr.GetInstance()._go.transform:Find("button_test_show_drop")

		if not IsNil(slot2) then
			Destroy(slot2)
		end
	end
end

slot0_0.ShowChapterRewardPanel = function(slot0)
	if slot0.rewardPanel == nil then
		slot0.rewardPanel = ChapterRewardPanel.New(slot0._tf.parent, slot0.event, slot0.contextData)

		slot0.rewardPanel:Load()
	end

	slot0.rewardPanel:ActionInvoke("Enter", slot0.chapter)
end

slot0_0.ClearChapterRewardPanel = function(slot0)
	if slot0.rewardPanel ~= nil then
		slot0.rewardPanel:Destroy()

		slot0.rewardPanel = nil
	end
end

slot0_0.ShowChapterAutoPanel = function(slot0)
	if slot0.autoPanel == nil then
		slot0.autoPanel = ChapterAutoPanel.New(slot0._tf, slot0.event, slot0.contextData)

		slot0.autoPanel:Load()
	end

	slot0.autoPanel:ActionInvoke("Enter", slot0.chapter)
end

slot0_0.RefreshChapterAutoPanel = function(slot0)
	if slot0.autoPanel and slot0.autoPanel:isShowing() then
		slot0.autoPanel:ActionInvoke("RefreshView")
	end
end

slot0_0.ClearChapterAutoPanel = function(slot0)
	if slot0.autoPanel ~= nil then
		slot0.autoPanel:Destroy()

		slot0.autoPanel = nil
	end
end

slot0_0.clear = function(slot0)
	slot0:cancelTween()
	slot0.dropList:each(function (slot0, slot1)
		clearDrop(slot1)
	end)
	slot0:clearTestShowDrop()
	slot0:ClearChapterRewardPanel()
	slot0:ClearChapterAutoPanel()
end

return slot0_0
