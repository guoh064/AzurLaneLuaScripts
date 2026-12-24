local slot0_0
slot0_0 = class("MilitaryExerciseScene", import("..base.BaseUI"))
slot0_0.TYPE_SHOP = 1

slot0_0.getUIName = function(slot0)
	return "MilitaryExerciseUI"
end

slot0_0.getResource = function(slot0)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot1_1, slot2_1
	slot1_1 = {
		"weaponframes",
		"shiptype",
		"bg/star_level_card_1",
		"bg/star_level_card_2",
		"bg/star_level_card_3",
		"bg/star_level_card_3_1",
		"bg/star_level_card_4",
		"bg/star_level_card_4_0",
		"bg/star_level_card_4_1",
		"bg/star_level_card_5",
		"bg/star_level_card_5_0",
		"bg/star_level_card_5_1"
	}

	slot2_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot3 = function(slot0, slot1)
		local slot2
		slot2 = SeasonInfo.getEmblem(slot0, slot1)

		if noEmptyStr(slot2) then
			slot2_1("emblem/" .. slot2)
			slot2_1("emblem/n_" .. slot2)
		end
	end

	slot4 = getProxy(MilitaryExerciseProxy):RawGetSeasonInfo()

	if slot4 then
		local slot5_1
		slot3(slot4.score, slot4.rank)

		slot5_1 = getProxy(BayProxy)

		slot6 = function(slot0)
			local slot1, slot2, slot6
			slot1 = ipairs
			slot2 = slot0 or {}

			for slot4, slot5 in slot1(slot2) do
				slot6 = slot5_1:RawGetShipById(slot5)

				if slot6 then
					slot2_1("SquareIcon/" .. slot6:getPainting())
				end
			end
		end

		slot6(checkExist(slot4, {
			"fleet",
			"mainShips"
		}))
		slot6(checkExist(slot4, {
			"fleet",
			"vanguardShips"
		}))

		slot7 = ipairs
		slot8 = slot4.rivals or {}

		for slot10, slot11 in slot7(slot8) do
			slot3(slot11.score, slot11.rank)

			slot12 = checkExist(pg.ship_skin_template, {
				slot11.skinId,
				"painting"
			})

			if slot12 then
				slot2_1("SquareIcon/" .. slot12.painting)
			end
		end
	end

	slot5 = ipairs
	slot6 = pg.arena_data_rank.all or {}

	for slot8, slot9 in slot5(slot6) do
		slot10 = ipairs
		slot11 = pg.arena_data_rank[slot9].award_list or {}

		for slot13, slot14 in slot10(slot11) do
			if slot14[1] ~= nil then
				slot2_1(Drop.Create(slot14):getIcon())
			end
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.setShips = function(slot0, slot1)
	slot0.ships = slot1
end

slot0_0.setFleet = function(slot0, slot1)
	slot0.fleet = slot1
end

slot0_0.setRivals = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		return slot0.rank < slot1.rank
	end)

	slot0.rivalVOs = slot1
end

slot0_0.setExerciseCount = function(slot0, slot1)
	slot0.exerciseCount = slot1
end

slot0_0.setSeasonTime = function(slot0, slot1)
	slot0.seasonTime = slot1
end

slot0_0.setRecoverTime = function(slot0, slot1)
	slot0.recoverTime = slot1
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0:setSeasonTime(slot1.stopTime)
end

slot0_0.updateSeaInfoVO = function(slot0, slot1)
	slot0.seasonInfo = slot1

	slot0:setFleet(slot1.fleet)
	slot0:setRivals(slot1.rivals)
	slot0:setExerciseCount(slot1.fightCount)
	slot0:setRecoverTime(slot1.resetTime)
end

slot0_0.setSeasonInfo = function(slot0, slot1)
	slot0:updateSeaInfoVO(slot1)
	slot0:setFleet(slot1.fleet)
	slot0:setRivals(slot1.rivals)
	slot0:setExerciseCount(slot1.fightCount)
	slot0:setRecoverTime(slot1.resetTime)
	slot0:updateSeasonTime()
	slot0:initPlayerFleet()
	slot0:initPlayerInfo()
	slot0:updateRivals()
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/backBtn")
	slot0._normalUIMain = pg.UIMgr.GetInstance().UIMain
	slot0._overlayUIMain = pg.UIMgr.GetInstance().OverlayMain
	slot0.top = findTF(slot0._tf, "blur_panel/adapt/top")
	slot0.awardPanel = slot0._tf:Find("award_info_panel")

	setActive(slot0.awardPanel, false)

	slot0.rivalList = slot0._tf:Find("center/rival_list")
	slot0.bottomPanel = slot0._tf:Find("bottom")
	slot0.shipTpl = slot0:getTpl("fleet_info/shiptpl", slot0.bottomPanel)
	slot0.emptyTpl = slot0:getTpl("fleet_info/emptytpl", slot0.bottomPanel)
	slot0.mainContainer = slot0.bottomPanel:Find("fleet_info/main")
	slot0.vanguardContainer = slot0.bottomPanel:Find("fleet_info/vanguard")
	slot0.rankCfg = pg.arena_data_rank

	slot0:uiStartAnimating()
end

slot0_0.updatePlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(findTF(slot0._tf:Find("bottom/player_info"), "statistics_panel/exploit_bg/score"), slot1.exploit)
end

slot0_0.uiStartAnimating = function(slot0)
	slot2 = slot0.bottomPanel.localPosition.y

	setAnchoredPosition(slot0.bottomPanel, {
		y = slot2 - 308
	})
	shiftPanel(slot0.bottomPanel, nil, slot2, 0.3, 0, true, true)
end

slot0_0.uiExitAnimating = function(slot0)
	shiftPanel(slot0.bottomPanel, nil, slot0.bottomPanel.localPosition.y - 308, 0.3, 0, true, true)
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.isOpenRivalInfoPanel then
			slot0_1:closeRivalInfoPanel()
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SFX_CANCEL)
	setActive(slot0_1._tf:Find("stamp"), getProxy(TaskProxy):mingshiTouchFlagEnabled())

	if LOCK_CLICK_MINGSHI then
		setActive(slot0_1._tf:Find("stamp"), false)
	end

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("stamp"), function ()
		getProxy(TaskProxy):dealMingshiTouchFlag(10)
	end, SFX_CONFIRM)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bottom/buttons/rank_btn"), function ()
		slot0_1:emit(MilitaryExerciseMediator.OPEN_RANK)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bottom/buttons/shop_btn"), function ()
		slot0_1:emit(MilitaryExerciseMediator.OPEN_SHOP)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bottom/buttons/award_btn"), function ()
		slot0_1.isOpenAwards = true

		pg.UIMgr.GetInstance():BlurPanel(slot0_1.awardPanel)

		if not slot0_1.isInitAward then
			slot0_1:initAwards()

			slot0_1.isInitAward = true
		else
			setActive(slot0_1.awardPanel, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._tf, "center/replace_rival_btn"), function ()
		slot0_1:emit(MilitaryExerciseMediator.REPLACE_RIVALS)
	end, SFX_PANEL)

	if slot0_1.contextData.mode == slot0_0.TYPE_SHOP then
		triggerToggle(slot0_1.shopBtn, true)
	end
end

slot0_0.updateSeasonTime = function(slot0)
	slot0.seasonInfoPanel = slot0._tf:Find("center/season_info")

	slot0:updateSeasonLeftTime(slot0.seasonTime)
	slot0:updateRecoverTime(slot0.recoverTime)
	slot0:updateExerciseCount()
end

slot0_0.updateExerciseCount = function(slot0)
	setText(findTF(slot0.seasonInfoPanel, "count"), math.max(slot0.exerciseCount or 0, 0) .. "/" .. SeasonInfo.MAX_FIGHTCOUNT)
end

slot0_0.updateSeasonLeftTime = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	if slot0_1.leftTimeTimer then
		slot0_1.leftTimeTimer:Stop()

		slot0_1.leftTimeTimer = nil
	end

	slot2_1 = findTF(slot0_1.seasonInfoPanel, "left_time_container/day")
	slot3_1 = findTF(slot0_1.seasonInfoPanel, "left_time_container/time")
	slot0_1.leftTimeTimer = Timer.New(function ()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 > 0 then
			slot1, slot2, slot3, slot4 = pg.TimeMgr.GetInstance():parseTimeFrom(slot0)

			setText(slot2_1, slot1)
			setText(slot3_1, string.format("%02d:%02d:%02d", slot2, slot3, slot4))
		else
			setText(slot2_1, 0)
			setText(slot3_1, string.format("%02d:%02d:%02d", 0, 0, 0))
			slot0_1.leftTimeTimer:Stop()

			slot0_1.leftTimeTimer = nil
		end
	end, 1, -1)

	slot0_1.leftTimeTimer:Start()
	slot0_1.leftTimeTimer.func()
end

slot0_0.updateRecoverTime = function(slot0_1, slot1_1)
	local slot2_1
	if slot0_1.recoverTimer then
		slot0_1.recoverTimer:Stop()

		slot0_1.recoverTimer = nil
	end

	slot2_1 = findTF(slot0_1.seasonInfoPanel, "recover_container/time")

	if slot1_1 == 0 then
		setTextWithFontRuns(slot2_1, "", true)

		return
	end

	slot0_1.recoverTimer = Timer.New(function ()
		local slot0
		slot0 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 > 0 then
			setTextWithFontRuns(slot2_1, i18n("exercise_count_recover_tip", pg.TimeMgr.GetInstance():DescCDTime(slot0)), true)
		else
			slot0_1.recoverTimer:Stop()

			slot0_1.recoverTimer = nil

			setTextWithFontRuns(slot2_1, "", true)
		end
	end, 1, -1)

	slot0_1.recoverTimer:Start()
	slot0_1.recoverTimer.func()
end

slot0_0.initPlayerFleet = function(slot0_1)
	local slot1, slot6, slot7
	slot1 = function(slot0_2, slot1, slot2_2)
		local slot3, slot4, slot5
		slot3 = cloneTplTo(slot0_1.shipTpl, slot1)
		slot4 = slot0_2.configId
		slot5 = slot0_2.skinId

		updateShip(slot3, slot0_2, {
			initStar = true
		})
		setText(findTF(slot3, "icon_bg/lv/Text"), slot0_2.level)
		onButton(slot0_1, slot3, function ()
			slot0_1:emit(MilitaryExerciseMediator.OPEN_DOCKYARD, slot2_2, slot0_2.id)
		end, SFX_PANEL)
	end

	removeAllChildren(slot0_1.mainContainer)
	removeAllChildren(slot0_1.vanguardContainer)

	for slot5 = 1, 3 do
		slot6 = slot0_1.fleet.mainShips[slot5]

		if slot6 then
			slot7 = slot0_1.ships[slot6]

			if slot7 then
				slot1(slot7, slot0_1.mainContainer, TeamType.Main)
			end
		else
			onButton(slot0_1, findTF(cloneTplTo(slot0_1.emptyTpl, slot0_1.mainContainer), "icon_bg"), function ()
				slot0_1:emit(MilitaryExerciseMediator.OPEN_DOCKYARD, TeamType.Main, 0)
			end, SFX_PANEL)
		end
	end

	for slot5 = 1, 3 do
		slot6 = slot0_1.fleet.vanguardShips[slot5]

		if slot6 then
			slot7 = slot0_1.ships[slot6]

			if slot7 then
				slot1(slot7, slot0_1.vanguardContainer, TeamType.Vanguard)
			end
		else
			onButton(slot0_1, findTF(cloneTplTo(slot0_1.emptyTpl, slot0_1.vanguardContainer), "icon_bg"), function ()
				slot0_1:emit(MilitaryExerciseMediator.OPEN_DOCKYARD, TeamType.Vanguard, 0)
			end, SFX_PANEL)
		end
	end
end

slot0_0.initPlayerInfo = function(slot0)
	local slot1, slot3, slot4, slot5, slot8
	slot1 = slot0.seasonInfo.score
	slot2 = slot0._tf:Find("bottom/player_info")

	setText(findTF(slot2, "statistics_panel/score_bg/score"), slot1)
	setText(findTF(slot2, "statistics_panel/rank_bg/score"), slot0.seasonInfo.rank)

	slot3 = findTF(slot2, "upgrade_tip/level")
	slot4 = findTF(slot2, "upgrade_rank_tip/level")
	slot5 = findTF(slot2, "upgrade_score_tip/level")

	assert(SeasonInfo.getMilitaryRank(slot1, slot0.seasonInfo.rank), ">>>" .. slot1 .. "--" .. slot0.seasonInfo.rank)

	slot7 = SeasonInfo.getEmblem(slot1, slot0.seasonInfo.rank)

	LoadImageSpriteAsync("emblem/" .. slot7, "", findTF(slot2, "medal_bg/medal"), true)
	LoadImageSpriteAsync("emblem/n_" .. slot7, "", findTF(slot2, "medal_bg/Text"), true)

	slot8 = findTF(slot2, "exp_slider"):GetComponent(typeof(Slider))
	slot9, slot10, slot11 = SeasonInfo.getNextMilitaryRank(slot1, slot0.seasonInfo.rank)
	slot1 = math.min(slot10, slot1)

	setText(slot3, slot9)
	setText(slot5, slot10)
	setText(slot4, slot11 > 0 and slot11 or "-")

	slot8.value = slot1 / slot10
end

slot0_0.updateRivals = function(slot0)
	slot0.rivalTFs = {}

	for slot4 = 1, 4 do
		table.insert(slot0.rivalTFs, slot0.rivalList:GetChild(slot4 - 1))
	end

	for slot4 = 1, 4 do
		setActive(slot0.rivalTFs[slot4], slot4 <= #slot0.rivalVOs)

		if slot4 <= #slot0.rivalVOs then
			slot0:updateRival(slot4)
		end
	end
end

slot0_0.updateRival = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot3_1
	slot2 = slot0_1.rivalTFs[slot1]
	slot3_1 = slot0_1.rivalVOs[slot1]

	assert(SeasonInfo.getMilitaryRank(slot3_1.score, slot3_1.rank), ">>>" .. slot3_1.score .. "--" .. slot3_1.rank)

	slot5 = findTF(slot2, "shiptpl")
	slot6 = SeasonInfo.getEmblem(slot3_1.score, slot3_1.rank)

	LoadImageSpriteAsync("emblem/" .. slot6, "", findTF(slot2, "medal"), true)
	LoadImageSpriteAsync("emblem/n_" .. slot6, "", findTF(slot2, "Text"), true)
	updateDrop(slot5, {
		type = DROP_TYPE_SHIP,
		id = slot3_1.icon,
		skinId = slot3_1.skinId,
		propose = slot3_1.proposeTime,
		remoulded = slot3_1.remoulded
	}, {
		initStar = true
	})
	setActive(findTF(slot5, "icon_bg/lv"), false)
	setText(findTF(slot2, "rank_bg/rank_container/name"), slot3_1.rank)
	setText(findTF(slot2, "name_container/name"), slot3_1.name)
	setText(findTF(slot2, "name_container/lv"), "Lv." .. slot3_1.level)
	setText(findTF(slot2, "comprehensive_panel/comprehensive/main_fleet/value"), slot3_1:GetGearScoreSum(TeamType.Main))
	setText(findTF(slot2, "comprehensive_panel/comprehensive/vanguard_fleet/value"), slot3_1:GetGearScoreSum(TeamType.Vanguard))
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(MilitaryExerciseMediator.OPEN_RIVAL_INFO, slot3_1)
	end, SFX_PANEL)
end

slot0_0.initAwards = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot8, slot13, slot5_1
	assert(not slot0_1.isInitAward, "已经初始化奖励列表")
	setActive(slot0_1.awardPanel, true)

	slot3 = slot0_1.awardPanel

	onButton(slot0_1, slot3:Find("top/btnBack"), function ()
		slot0_1:closeAwards()
	end, SFX_CANCEL)

	slot1 = slot0_1.awardPanel

	setText(slot1:Find("bg/frame/content/time_panel/Text"), i18n("exercise_time_tip", "   " .. os.date("%Y.%m.%d", slot0_1.activity.data1) .. " — " .. os.date("%Y.%m.%d", slot0_1.activity.stopTime)))

	slot2 = slot0_1.awardPanel

	setText(slot2:Find("bg/frame/content/desc_panel/Text"), i18n("exercise_rule_tip"))

	slot3 = slot0_1.awardPanel
	slot3 = slot3:Find("bg/frame/content/award_panel/award_list")
	slot4 = slot0_1:getTpl("awardtpl", slot3)
	slot5_1 = slot0_1:getTpl("awards/equipmenttpl", slot4)
	slot6 = slot3:Find("linetpl")
	slot7 = slot0_1.awardPanel

	setText(slot7:Find("bg/frame/content/award_panel/Text"), i18n("exercise_award_tip"))

	slot8 = function(slot0, slot1)
		local slot2, slot3, slot7, slot9
		slot2 = slot0:Find("awards")
		slot3 = slot0_1.rankCfg[slot1]
		slot7 = ":"

		setText(findTF(slot0, "Text"), slot3.name .. slot7)

		for slot7, slot8_2 in ipairs(slot3.award_list) do
			slot9 = cloneTplTo(slot5_1, slot2)

			updateDrop(slot9, {
				type = slot8_2[1],
				id = slot8_2[2],
				count = slot8_2[3]
			})
			onButton(slot0_1, slot9:Find("icon_bg"), function ()
				slot0_1:emit(BaseUI.ON_ITEM, slot8_2[1] == 1 and id2ItemId(slot8_2[2]) or slot8_2[2])
			end, SFX_PANEL)
		end

		setText(findTF(slot0, "upgrade_score_tip/level"), slot3.point)
		setText(findTF(slot0, "upgrade_rank_tip/level"), slot3.order > 0 and slot3.order or "-")
	end

	for slot12 = #slot0_1.rankCfg.all, 1, -1 do
		slot13 = slot0_1.rankCfg.all[slot12]

		if #slot0_1.rankCfg[slot13].award_list > 0 then
			slot8(cloneTplTo(slot4, slot3), slot13)
			cloneTplTo(slot6, slot3)
		end
	end
end

slot0_0.closeAwards = function(slot0)
	if slot0.isOpenAwards then
		setActive(slot0.awardPanel, false)

		slot0.isOpenAwards = false

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.awardPanel, slot0._tf)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isOpenAwards then
		slot0:closeAwards()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		slot0:emit(slot0_0.ON_BACK)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	if slot0.leftTimeTimer then
		slot0.leftTimeTimer:Stop()

		slot0.leftTimeTimer = nil
	end

	if slot0.recoverTimer then
		slot0.recoverTimer:Stop()

		slot0.recoverTimer = nil
	end

	slot0:closeAwards()
end

return slot0_0
