slot0 = class("MusicBeatGameMenuUI")

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12, slot13, slot15, slot16
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1._gameVo = slot3
	slot0_1.menuUI = findTF(slot0_1._tf, "ui/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1._gameVo.totalTimes
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}
	slot0_1.textLastTimes = findTF(slot0_1.menuUI, "lastTimes/desc")
	slot0_1.btnRank = findTF(slot0_1.menuUI, "btnRank")
	slot0_1.btnHome = findTF(slot0_1.menuUI, "btnHome")
	slot4 = GetComponent(slot0_1.btnRank, typeof(Image))

	slot4:SetNativeSize()

	slot0_1.imgHelp = findTF(slot0_1.menuUI, "imgHelp")
	slot0_1.highScore = findTF(slot0_1.menuUI, "highScore/text")

	setActive(slot0_1.imgHelp, false)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1._event:emit(MusicBeatGameEvent.CLOSE_GAME)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnRule"), function ()
		slot0_1._event:emit(MusicBeatGameEvent.SHOW_RULE, true)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.imgHelp, function ()
		slot0_1._event:emit(MusicBeatGameEvent.SHOW_RULE, false)
	end, SFX_CANCEL)

	slot0_1.btnStart = findTF(slot0_1.menuUI, "btnStart")

	onButton(slot0_1._event, slot0_1.btnStart, function ()
		slot0_1._event:emit(MusicBeatGameEvent.READY_START)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.btnRank, function ()
		slot0_1._event:emit(MusicBeatGameEvent.SHOW_RANK)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.btnHome, function ()
		slot0_1._event:emit(MusicBeatGameEvent.ON_HOME)
	end, SFX_CANCEL)

	slot4 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot5 = slot0_1._gameVo.drop

	for slot9 = 1, 7 do
		local slot14_1
		slot10 = slot9
		slot11 = tf(instantiate(slot4))
		slot11.name = "battleItem_" .. slot9

		setParent(slot11, findTF(slot0_1.menuUI, "battList/Viewport/Content"))

		slot12 = slot9
		slot13 = findTF(slot11, "icon")
		slot14_1 = {
			type = slot5[slot9][1],
			id = slot5[slot9][2],
			count = slot5[slot9][3]
		}

		updateDrop(slot13, slot14_1)
		onButton(slot0_1._event, slot13, function ()
			slot0_1._event:emit(BaseUI.ON_DROP, slot14_1)
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot13)
		setActive(slot11, true)
		table.insert(slot0_1.battleItems, slot11)

		slot15 = slot0_1._gameVo:getGameUseTimes()
		slot16 = slot0_1._gameVo:getGameTimes()
	end

	setText(findTF(slot0_1.menuUI, "btnRule/text"), i18n("beat_game_rule"))
	setText(findTF(slot0_1.menuUI, "btnStart/text"), i18n("beat_game_start"))
	setText(findTF(slot0_1.menuUI, "btnRank/text"), i18n("beat_game_rank"))
end

slot0.show = function(slot0, slot1)
	setActive(slot0.menuUI, slot1)
end

slot0.setGameRoomUI = function(slot0, slot1)
	if slot1 then
		setActive(findTF(slot0.menuUI, "lastTimes"), false)
		setActive(findTF(slot0.menuUI, "btnRank"), false)
	end
end

slot0.update = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot0.mgHubData = slot1
	slot2 = slot0:getGameUsedTimes(slot1)
	slot3 = slot0:getGameTimes(slot1)

	setText(slot0.textLastTimes, slot3)

	for slot7 = 1, 7 do
		setActive(findTF(slot0.battleItems[slot7], "lock"), false)
		setActive(findTF(slot0.battleItems[slot7], "clear"), false)

		if slot7 <= slot2 then
			setActive(findTF(slot0.battleItems[slot7], "clear"), true)
		elseif slot7 == slot2 + 1 and slot3 >= 1 then
			-- Nothing
		elseif slot2 >= slot7 or slot7 > slot2 + slot3 then
			setActive(findTF(slot0.battleItems[slot7], "lock"), true)
		end
	end

	slot5 = 1 - (slot2 - 3 < 0 and 0 or slot2 - 3) / (slot0.totalTimes - 4)

	if slot5 > 1 then
		slot5 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot5)

	slot6 = getProxy(MiniGameProxy):GetHighScore(slot0._gameVo.gameId)

	setText(slot0.highScore, slot6 and #slot6 > 0 and slot6[1] or 0)
end

slot0.CheckGet = function(slot0)
	local slot1, slot2
	slot1 = slot0.mgHubData
	slot2 = slot0:getUltimate(slot1)

	setActive(findTF(slot0.menuUI, "got"), false)

	if not slot2 then
		return
	end

	if slot2 ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	elseif slot2 == 0 and slot0._gameVo.totalTimes <= slot0:getGameUsedTimes(slot1) then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0.showRankUI = function(slot0)
	triggerButton(slot0.btnRank)
end

slot0.getGameTimes = function(slot0, slot1)
	return slot1.count
end

slot0.getGameUsedTimes = function(slot0, slot1)
	return slot1.usedtime
end

slot0.getUltimate = function(slot0, slot1)
	return slot1.ultimate
end

return slot0
