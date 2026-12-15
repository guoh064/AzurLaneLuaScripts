local slot0, slot2, slot1_0
slot0 = class("RapidSeasideMusicGamePage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 88
slot2 = "temp"

slot0.OnInit = function(slot0)
	slot0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(slot1_0)
	slot0.drops = pg.mini_game[slot1_0].simple_config_data.drop_ids
	slot0.totalTimes = #slot0.drops
	slot0.useTimes = slot0.mgHubData.usedtime
	slot0.gameTimes = slot0.mgHubData.count
	slot0.highestScore = slot0._tf:Find("ad/record/img/Text")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot4, slot5, slot6
	slot0_1.btnStart = findTF(slot0_1._tf, "ad/list/start")
	slot0_1.btnRule = findTF(slot0_1._tf, "ad/list/rule")
	slot0_1.btnRank = findTF(slot0_1._tf, "ad/list/rank")

	setText(findTF(slot0_1.btnStart, "Text"), i18n("beat_game_go"))
	setText(findTF(slot0_1.btnRule, "Text"), i18n("beat_game_rule"))
	setText(findTF(slot0_1.btnRank, "Text"), i18n("beat_game_rank"))
	GetComponent(findTF(slot0_1._tf, "ad/desc"), typeof(Image)):SetNativeSize()

	slot0_1.awardsTf = findTF(slot0_1._tf, "ad/awards")
	slot0_1.awardContent = findTF(slot0_1._tf, "ad/awards/content")
	slot4 = ScrollRect
	slot0_1.awardsRect = GetComponent(slot0_1.awardsTf, typeof(slot4))
	slot0_1.itemTpl = findTF(slot0_1._tf, "ad/awards/content/itemTpl")

	setActive(slot0_1.itemTpl, false)

	for slot4 = 1, #slot0_1.drops do
		local slot7_1
		slot5 = tf(Instantiate(slot0_1.itemTpl))

		setParent(slot5, slot0_1.awardContent)
		setActive(slot5, true)

		slot6 = slot0_1.drops[slot4]
		slot7_1 = {
			type = slot6[1],
			id = slot6[2],
			count = slot6[3]
		}

		updateDrop(findTF(slot5, "ad/IconTpl"), slot7_1)
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot7_1)
		end, SFX_PANEL)
		setText(findTF(slot5, "ad/day"), "DAY" .. slot4)
		setActive(findTF(slot5, "ad/lock"), slot4 > slot0_1.useTimes + slot0_1.gameTimes)
		setActive(findTF(slot5, "ad/got"), slot4 <= slot0_1.useTimes)
	end

	onButton(slot0_1, slot0_1.btnStart, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_0)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnRule, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.musicbeat_minigame_help.tip
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnRank, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, {
			rank = true,
			id = slot1_0
		})
	end, SFX_CONFIRM)

	slot1 = 0

	if slot0_1.mgHubData.highScores[slot1_0] and slot0_1.mgHubData.highScores[slot1_0][1] then
		slot1 = slot0_1.mgHubData.highScores[slot1_0][1]
	end

	setText(slot0_1.highestScore, slot1)
	scrollTo(slot0_1.awardsRect, 1 - (slot0_1.totalTimes - 7 < 0 and 0 or slot0_1.totalTimes - 7) / (slot0_1.totalTimes - 7), 0)
end

slot0.willExit = function(slot0)
end

return slot0
