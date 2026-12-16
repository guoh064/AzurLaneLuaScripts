local slot0, slot1_0
slot0 = class("CarRacingGamePage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 91

slot0.OnInit = function(slot0)
	slot0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(slot1_0)
	slot0.drops = pg.mini_game[slot1_0].simple_config_data.drop_ids
	slot0.totalTimes = #slot0.drops
	slot0.useTimes = slot0.mgHubData.usedtime
	slot0.gameTimes = slot0.mgHubData.count
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot5, slot6, slot7, slot9
	slot0_1.highScoreText = findTF(slot0_1._tf, "ad/best_time/Text")
	slot0_1.btnRank = findTF(slot0_1._tf, "ad/rank_btn")
	slot0_1.bestTime = findTF(slot0_1._tf, "ad/best_time/Text")
	slot0_1.btnStart = findTF(slot0_1._tf, "ad/start_btn")

	onButton(slot0_1, slot0_1.btnRank, function ()
		slot0_1:getRankData(slot1_0, function (slot0)
			slot0_1:UpdateRankData(slot0)
		end)
		slot0_1:PopRankUI(true)
	end, SFX_CANCEL)
	slot0_1:initRankUI()

	slot5 = SFX_CANCEL

	onButton(slot0_1, slot0_1.btnStart, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_0)
	end, slot5)

	slot0_1.battleItems = {}
	slot0_1._tplBattleItem = findTF(slot0_1._tf, "ad/awards/Viewport/Content/item_tpl")

	setActive(slot0_1._tplBattleItem, false)

	slot1 = slot0_1.drops

	for slot5 = 1, 7 do
		local slot10_1
		slot6 = slot5
		slot7 = tf(instantiate(slot0_1._tplBattleItem))
		slot7.name = "award_" .. slot5

		setParent(slot7, findTF(slot0_1._tf, "ad/awards/Viewport/Content"))
		setText(findTF(slot7, "ad/desc"), "DAY" .. slot5)

		slot9 = findTF(slot7, "ad/iconMask/icon")
		slot10_1 = {
			type = slot1[slot5][1],
			id = slot1[slot5][2],
			count = slot1[slot5][3]
		}

		updateDrop(slot9, slot10_1)
		onButton(slot0_1, slot9, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot10_1)
		end, SFX_PANEL)
		setActive(slot7, true)
		table.insert(slot0_1.battleItems, slot7)
	end
end

slot0.OnUpdateFlush = function(slot0)
	local slot5, slot6
	slot0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(slot1_0)
	slot0.useTimes = slot0.mgHubData.usedtime
	slot0.gameTimes = slot0.mgHubData.count

	for slot4 = 1, 7 do
		slot5 = findTF(slot0.battleItems[slot4], "ad/lock")
		slot6 = findTF(slot0.battleItems[slot4], "ad/got")

		setActive(slot5, false)
		setActive(slot6, false)

		if slot4 <= slot0.useTimes then
			setActive(slot6, true)
		elseif slot4 == slot0.useTimes + 1 and slot0.gameTimes >= 1 then
			-- Nothing
		elseif slot0.useTimes >= slot4 or slot4 > slot0.useTimes + slot0.gameTimes then
			setActive(slot5, true)
		end
	end

	setText(slot0.highScoreText, CarRacingGameHelper.GetTimeHHMM(CarRacingGameHelper.GetBestTime()))
end

slot0.OnShowFlush = function(slot0)
	if slot0.battleItems then
		slot0:OnUpdateFlush()
	end
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.initRankUI = function(slot0_1)
	slot0_1.rankUI = findTF(slot0_1._tf, "pop/RankUI")

	slot0_1:PopRankUI(false)

	slot0_1._rankImg = findTF(slot0_1.rankUI, "ad/img")
	slot0_1._rankBtnClose = findTF(slot0_1.rankUI, "ad/btnClose")
	slot0_1._rankContent = findTF(slot0_1.rankUI, "ad/list/content")
	slot0_1._rankItemTpl = findTF(slot0_1.rankUI, "ad/list/content/itemTpl")
	slot0_1._rankEmpty = findTF(slot0_1.rankUI, "ad/empty")
	slot0_1._rankDesc = findTF(slot0_1.rankUI, "ad/desc")
	slot0_1._rankItems = {}

	setActive(slot0_1._rankItemTpl, false)
	onButton(slot0_1._event, findTF(slot0_1.rankUI, "ad/close"), function ()
		slot0_1:PopRankUI(false)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1._rankBtnClose, function ()
		slot0_1:PopRankUI(false)
	end, SFX_CANCEL)
	setText(slot0_1._rankDesc, i18n("carracing_minigame_ranktip"))
	setText(findTF(slot0_1.rankUI, "ad/bg/bg_high/rank_text"), i18n("carracing_minigame_ranktext"))
	setText(findTF(slot0_1.rankUI, "ad/bg/bg_high/time_text"), i18n("carracing_minigame_timetext"))
end

slot0.PopRankUI = function(slot0, slot1)
	if slot1 == true then
		pg.UIMgr.GetInstance():BlurPanel(slot0.rankUI)
	elseif slot1 == false then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rankUI)
	end

	setActive(slot0.rankUI, slot1)
end

slot0.getRankData = function(slot0, slot1, slot2_1)
	pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
		id = slot1,
		callback = function (slot0)
			local slot1, slot6
			slot1 = {}

			for slot5 = 1, #slot0 do
				slot6 = {}

				for slot10, slot11 in pairs(slot0[slot5]) do
					slot6[slot10] = slot11
				end

				table.insert(slot1, slot6)
			end

			table.sort(slot1, function (slot0, slot1)
				if slot0.score ~= slot1.score then
					return slot1.score < slot0.score
				elseif slot0.time_data ~= slot1.time_data then
					return slot1.time_data < slot0.time_data
				else
					return slot0.player_id < slot1.player_id
				end
			end)

			if slot2_1 then
				slot2_1(slot1)
			end
		end
	})
end

slot0.UpdateRankData = function(slot0, slot1)
	for slot5 = 1, #slot1 do
		slot6 = nil

		if slot5 > #slot0._rankItems then
			slot7 = tf(instantiate(slot0._rankItemTpl))

			setActive(slot7, false)
			setParent(slot7, slot0._rankContent)
			table.insert(slot0._rankItems, slot7)
		end

		slot6 = slot0._rankItems[slot5]

		slot0:SetRankItemData(slot6, slot1[slot5], slot5)
		setActive(slot6, true)
	end

	for slot5 = #slot1 + 1, #slot0._rankItems do
		setActive(slot0._rankItems[slot5], false)
	end

	setActive(slot0._rankEmpty, #slot1 == 0)
	setActive(slot0._rankImg, #slot1 > 0)
end

slot0.SetRankItemData = function(slot0, slot1, slot2, slot3)
	local slot9
	slot6 = slot2.position
	slot7 = slot2.score
	slot8 = slot2.time_data
	slot9 = getProxy(PlayerProxy):isSelf(slot2.player_id)

	setText(findTF(slot1, "nameText"), slot2.name)
	slot0:setChildVisible(findTF(slot1, "bg"), false)
	slot0:setChildVisible(findTF(slot1, "rank"), false)

	if slot3 <= 3 then
		setActive(findTF(slot1, "bg/" .. slot3), true)
		setActive(findTF(slot1, "rank/" .. slot3), true)
	elseif slot9 then
		setActive(findTF(slot1, "bg/me"), true)
		setActive(findTF(slot1, "rank/count"), true)
	else
		setActive(findTF(slot1, "bg/other"), true)
		setActive(findTF(slot1, "rank/count"), true)
	end

	setText(findTF(slot1, "rank/count"), tostring(slot3))
	setText(findTF(slot1, "time"), CarRacingGameHelper.GetTimeHHMM(CarRacingGameHelper.ScoreToTime(slot7)))
	setActive(findTF(slot1, "imgMy"), slot9)
	setText(findTF(slot1, "imgMy/Text"), i18n("carracing_minigame_own_rank"))
end

slot0.willExit = function(slot0)
end

return slot0
