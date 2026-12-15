local slot1, slot0_0
slot0_0 = class("GameHallListPanel")
slot1 = false
slot0_0.ScrollPosition = nil

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot7, slot11, slot12, slot8_1
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot0_1.content = findTF(slot0_1._tf, "ad/viewport/content")
	slot0_1.listTpl = findTF(slot0_1.content, "listTpl")

	setActive(slot0_1.listTpl, false)

	slot0_1.gameRoomDatas = {}

	for slot6, slot7 in ipairs(pg.game_room_template.all) do
		slot8_1 = pg.game_room_template[slot7].unlock_time

		if pg.TimeMgr.GetInstance():Table2ServerTime({
			year = slot8_1[1][1],
			month = slot8_1[1][2],
			day = slot8_1[1][3],
			hour = slot8_1[2][1],
			min = slot8_1[2][2],
			sec = slot8_1[2][3]
		}) < pg.TimeMgr.GetInstance():GetServerTime() then
			table.insert(slot0_1.gameRoomDatas, Clone(pg.game_room_template[slot7]))
		end
	end

	table.sort(slot0_1.gameRoomDatas, function (slot0, slot1)
		return slot0.order < slot1.order
	end)

	for slot6 = 1, #slot0_1.gameRoomDatas do
		slot7 = tf(instantiate(go(slot0_1.listTpl)))
		slot8_1 = slot0_1.gameRoomDatas[slot6]

		setParent(slot7, slot0_1.content)
		setActive(slot7, true)

		slot11 = getProxy(GameRoomProxy):getRoomScore(slot8_1.id)

		setActive(findTF(slot7, "empty"), slot11 == 0)
		setActive(findTF(slot7, "total"), slot11 > 0)
		setActive(findTF(slot7, "txtScore"), slot11 > 0)

		slot12 = nil

		setText(findTF(slot7, "txtScore"), slot11 < 10 and "00" .. slot11 or slot11 < 100 and "0" .. slot11 or "" .. slot11)
		setImageSprite(findTF(slot7, "mask/gameIcon"), LoadSprite("gamehallicon/" .. slot8_1.icon), true)
		onButton(slot0_1._event, slot7, function ()
			slot0_0.ScrollPosition = slot0_1.content.anchoredPosition

			slot0_1._event:emit(GameHallMediator.OPEN_MINI_GAME, slot8_1)
		end, SFX_CANCEL)
	end
end

slot0_0.setVisible = function(slot0_1, slot1)
	local slot2, slot3
	setActive(slot0_1._tf, slot1)

	if slot1 then
		slot2 = getProxy(GameRoomProxy):ticketMaxTip()

		if slot2 and not GameRoomProxy.ticket_remind then
			GameRoomProxy.ticket_remind = true
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = slot2,
				onYes = function ()
				end,
				onNo = function ()
					slot0_1:setVisible(false)
				end
			})
		end

		if slot0_0.ScrollPosition then
			slot0_1.content.anchoredPosition = slot0_0.ScrollPosition
		end
	end
end

slot0_0.getVisible = function(slot0)
	return isActive(slot0._tf)
end

slot0_0.dispose = function(slot0)
end

return slot0_0
