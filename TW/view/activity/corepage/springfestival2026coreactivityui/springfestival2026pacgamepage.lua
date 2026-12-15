local slot0, slot1_0
slot0 = class("SpringFestival2026PacGamePage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 81

slot0.OnInit = function(slot0)
	slot0.mgHubData = getProxy(MiniGameProxy):GetHubByGameId(slot1_0)
	slot0.drops = pg.mini_game[slot1_0].simple_config_data.drop_ids
	slot0.totalTimes = #slot0.drops
	slot0.useTimes = slot0.mgHubData.usedtime
	slot0.gameTimes = slot0.mgHubData.count
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot5, slot6, slot7, slot9
	slot0_1.highScore = findTF(slot0_1._tf, "ad/title/text")
	slot0_1.btnRule = findTF(slot0_1._tf, "ad/rule")

	setText(findTF(slot0_1.btnRule, "text"), i18n("pac_game_rule_btn"))
	onButton(slot0_1, slot0_1.btnRule, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.pac_minigame_help.tip
		})
	end, SFX_CANCEL)

	slot0_1.btnStart = findTF(slot0_1._tf, "ad/start")

	setText(findTF(slot0_1.btnStart, "text"), i18n("pac_game_start_btn"))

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
		setText(findTF(slot7, "ad/desc"), i18n("which_day_2", slot5))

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
	local slot1, slot5, slot6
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

	slot1 = getProxy(MiniGameProxy):GetHighScore(slot1_0)

	setText(slot0.highScore, i18n("pac_game_high_score_tip", slot1 and #slot1 > 0 and slot1[1] or 0))
end

slot0.willExit = function(slot0)
end

return slot0
