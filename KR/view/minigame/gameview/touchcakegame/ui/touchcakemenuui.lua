local slot0, slot1_0, slot2_0
slot0 = class("TouchCakeMenuUI")
slot1_0, slot2_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot9, slot10, slot11, slot12, slot14, slot15
	slot0_1._tf = slot1
	slot1_0 = TouchCakeGameVo
	slot2_0 = TouchCakeGameEvent
	slot0_1._event = slot2
	slot0_1.menuUI = findTF(slot0_1._tf, "ui/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot1_0.total_times
	slot0_1.battleItems = {}
	slot0_1.dropItems = {}
	slot0_1.textLastTimes = findTF(slot0_1.menuUI, "lastTimes/desc")
	slot3 = GetComponent(findTF(slot0_1.menuUI, "lastTimes/img"), typeof(Image))

	slot3:SetNativeSize()

	slot0_1.btnRank = findTF(slot0_1.menuUI, "btnRank")
	slot0_1.btnHome = findTF(slot0_1.menuUI, "btnHome")
	slot0_1.imgHelp = findTF(slot0_1.menuUI, "imgHelp")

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
		slot0_1._event:emit(slot2_0.CLOSE_GAME)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1.menuUI, "btnRule"), function ()
		slot0_1._event:emit(slot2_0.SHOW_RULE, true)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.imgHelp, function ()
		slot0_1._event:emit(slot2_0.SHOW_RULE, false)
	end, SFX_CANCEL)

	slot0_1.btnStart = findTF(slot0_1.menuUI, "btnStart")

	onButton(slot0_1._event, slot0_1.btnStart, function ()
		slot0_1._event:emit(slot2_0.READY_START)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.btnRank, function ()
		slot0_1._event:emit(slot2_0.SHOW_RANK)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1.btnHome, function ()
		slot0_1._event:emit(slot2_0.ON_HOME)
	end, SFX_CANCEL)

	slot3 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot4 = slot1_0.drop

	for slot8 = 1, 7 do
		local slot13_1
		slot9 = slot8
		slot10 = tf(instantiate(slot3))
		slot10.name = "battleItem_" .. slot8

		setParent(slot10, findTF(slot0_1.menuUI, "battList/Viewport/Content"))

		slot11 = slot8
		slot12 = findTF(slot10, "icon")
		slot13_1 = {
			type = slot4[slot8][1],
			id = slot4[slot8][2],
			amount = slot4[slot8][3]
		}

		updateDrop(slot12, slot13_1)
		onButton(slot0_1._event, slot12, function ()
			slot0_1._event:emit(BaseUI.ON_DROP, slot13_1)
		end, SFX_PANEL)
		table.insert(slot0_1.dropItems, slot12)
		setActive(slot10, true)
		table.insert(slot0_1.battleItems, slot10)

		slot14 = slot1_0.GetGameUseTimes()
		slot15 = slot1_0.GetGameTimes()
	end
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
	local slot2, slot3, slot5
	slot0.mgHubData = slot1
	slot2 = slot0:getGameUsedTimes(slot1)
	slot3 = slot0:getGameTimes(slot1)

	setActive(findTF(slot0.btnStart, "tip"), slot3 > 0)
	setText(slot0.textLastTimes, slot3)

	for slot7 = 1, 7 do
		setActive(findTF(slot0.battleItems[slot7], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot7], "state_current"), false)

		if slot7 <= slot2 then
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_clear/icon"))
			setActive(slot0.dropItems[slot7], true)
			setActive(findTF(slot0.battleItems[slot7], "state_clear"), true)
		elseif slot7 == slot2 + 1 and slot3 >= 1 then
			setActive(findTF(slot0.battleItems[slot7], "state_current"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_current/icon"))
			setActive(slot0.dropItems[slot7], true)
		elseif slot2 < slot7 and slot7 <= slot2 + slot3 then
			setActive(findTF(slot0.battleItems[slot7], "state_open"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_open/icon"))
			setActive(slot0.dropItems[slot7], true)
		else
			setActive(findTF(slot0.battleItems[slot7], "state_closed"), true)
			SetParent(slot0.dropItems[slot7], findTF(slot0.battleItems[slot7], "state_closed/icon"))
			setActive(slot0.dropItems[slot7], true)
		end
	end

	slot5 = 1 - (slot2 - 3 < 0 and 0 or slot2 - 3) / (slot0.totalTimes - 4)

	if slot5 > 1 then
		slot5 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot5)
end

slot0.CheckGet = function(slot0)
	local slot1, slot2
	slot1 = slot0.mgHubData

	setActive(findTF(slot0.menuUI, "got"), false)

	slot2 = slot0:getUltimate(slot1)

	if slot2 and slot2 ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot2 == 0 then
		if slot0:getGameUsedTimes(slot1) < slot1_0.total_times then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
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
