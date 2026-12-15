local slot0_0
slot0_0 = class("ChapterAutoTicket")
slot0_0.TYPE = {
	TIME = 3,
	WORLD = 2,
	MAIN = 1
}
slot0_0.GET_SHOW_ID = {
	[slot0_0.TYPE.MAIN] = 68710,
	[slot0_0.TYPE.TIME] = 68711,
	[slot0_0.TYPE.WORLD] = 68712
}
slot0_0.FOREVER_TIME = 4294967295.0

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.time
	slot0.type = slot1.type
	slot0.count = slot1.num
	slot0.expireTime = slot0.id
end

slot0_0.GetRemainTime = function(slot0)
	return slot0.expireTime - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.IsForever = function(slot0)
	return slot0.expireTime == slot0_0.FOREVER_TIME
end

slot0_0.IsExpired = function(slot0)
	return slot0:GetRemainTime() < 0
end

slot0_0.WillExpire = function(slot0)
	local slot1
	slot1 = slot0:GetRemainTime()

	return slot1 > 0 and slot1 < 86400 * pg.gameset.auto_battle_ticket_warning_time.key_value
end

slot0_0.GetCount = function(slot0)
	return slot0.count
end

slot0_0.IncreaseCount = function(slot0, slot1)
	slot0.count = slot0.count + slot1
end

slot0_0.ReduceCount = function(slot0, slot1)
	slot0.count = math.max(0, slot0.count - slot1)
end

slot0_0.GetDrop = function(slot0)
	return Drop.New({
		count = 0,
		type = DROP_TYPE_VITEM,
		id = slot0_0.GET_SHOW_ID[slot0]
	})
end

slot0_0.CreateByItem = function(slot0, slot1)
	return slot0_0.New({
		type = slot0,
		time = slot0_0.GetExpireTimeByArg(slot1:getConfig("drop_arg")),
		num = slot1.count
	})
end

slot0_0.GetExpireTimeByArg = function(slot0)
	local slot1, slot2_1
	if type(slot0) ~= "table" then
		return slot0_0.FOREVER_TIME
	end

	if #slot0 == 0 then
		return slot0_0.FOREVER_TIME
	end

	slot1 = slot0[1]
	slot2_1 = slot0[2]

	if type(slot1) == "table" then
		return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot0)
	end

	if type(slot1) == "string" then
		local slot3_1
		slot3_1 = pg.TimeMgr.GetInstance()

		return switch(slot1, {
			always = function ()
				return slot0_0.FOREVER_TIME
			end,
			day = function ()
				return slot3_1:GetTimeToNextTime() + slot2_1 * 86400
			end,
			week = function ()
				return slot3_1:GetNextWeekTime(1, 0, 0, 0) + slot2_1 * 604800
			end,
			month = function ()
				local slot0, slot1
				slot0 = slot3_1:STimeDescS(slot3_1:GetServerTime(), "*t")
				slot1 = slot0.month + slot2_1 + 1

				return slot3_1:Table2ServerTime({
					hour = 0,
					min = 0,
					sec = 0,
					day = 1,
					year = slot0.year + math.floor((slot1 - 1) / 12),
					month = (slot1 - 1) % 12 + 1
				})
			end,
			year = function ()
				local slot3
				slot3 = slot3_1

				return slot3_1:Table2ServerTime({
					hour = 0,
					month = 1,
					min = 0,
					sec = 0,
					day = 1,
					year = tonumber(slot3_1:STimeDescS(slot3:GetServerTime(), "%Y")) + slot2_1 + 1
				})
			end,
			act = function ()
				local slot0
				slot0 = getProxy(ActivityProxy):getActivityById(slot2_1)

				if not slot0 or slot0:isEnd() then
					return 0
				else
					return slot0.stopTime
				end
			end
		}, function ()
			return slot0_0.FOREVER_TIME
		end)
	end

	return slot0_0.FOREVER_TIME
end

return slot0_0
