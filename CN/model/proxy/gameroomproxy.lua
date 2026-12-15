local slot0_0
slot0_0 = class("GameRoomProxy", import(".NetProxy"))
slot0_0.coin_res_id = 11
slot0_0.ticket_res_id = 12
slot0_0.ticket_remind = false

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.rooms = {}

	slot0_1:on(26120, function (slot0)
		slot0_1.weekly = slot0.weekly_free
		slot0_1.monthlyTicket = slot0.monthly_ticket

		if slot0.rooms then
			for slot4, slot5 in ipairs(slot0.rooms) do
				table.insert(slot0_1.rooms, {
					roomId = slot5.roomid,
					maxScore = slot5.max_score
				})
			end
		end

		slot0_1.payCoinCount = slot0.pay_coin_count
		slot0_1.firstEnter = slot0.first_enter
	end)
end

slot0_0.getRoomScore = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.rooms) do
		if slot6.roomId == slot1 then
			return slot6.maxScore
		end
	end

	return 0
end

slot0_0.storeGameScore = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot0.rooms) do
		if slot7.roomId == slot1 and slot7.maxScore < slot2 then
			slot7.maxScore = slot2

			return
		end
	end

	table.insert(slot0.rooms, {
		roomId = slot1,
		maxScore = slot2
	})
end

slot0_0.getCoin = function(slot0)
	return getProxy(PlayerProxy):getRawData():getResource(slot0_0.coin_res_id)
end

slot0_0.getTicket = function(slot0)
	return getProxy(PlayerProxy):getRawData():getResource(slot0_0.ticket_res_id)
end

slot0_0.getMonthlyTicket = function(slot0)
	return slot0.monthlyTicket
end

slot0_0.setMonthlyTicket = function(slot0, slot1)
	slot0.monthlyTicket = slot0.monthlyTicket + slot1
end

slot0_0.lastMonthlyTicket = function(slot0)
	local slot1
	slot1 = pg.gameset.game_ticket_month.key_value - slot0.monthlyTicket

	return slot1 < 0 and 0 or slot1
end

slot0_0.lastTicketMax = function(slot0)
	local slot1
	slot1 = pg.gameset.game_room_remax.key_value - slot0:getTicket()

	return slot1 < 0 and 0 or slot1
end

slot0_0.ticketMaxTip = function(slot0)
	if slot0:lastMonthlyTicket() <= 200 then
		return i18n("game_ticket_max_month")
	elseif slot0:lastTicketMax() <= 200 then
		return i18n("game_ticket_max_all")
	end

	return nil
end

slot0_0.getFirstEnter = function(slot0)
	return slot0.firstEnter == 0
end

slot0_0.getPayCoinCount = function(slot0)
	return slot0.payCoinCount
end

slot0_0.setPayCoinCount = function(slot0, slot1)
	slot0.payCoinCount = slot0.payCoinCount + slot1
end

slot0_0.setFirstEnter = function(slot0)
	slot0.firstEnter = 1
end

slot0_0.getWeekly = function(slot0)
	return slot0.weekly == 0
end

slot0_0.setWeekly = function(slot0)
	slot0.weekly = 1
end

slot0_0.getTip = function(slot0)
	if slot0.firstEnter == 0 then
		return true
	end

	if slot0.weekly == 0 then
		return true
	end

	return false
end

return slot0_0
