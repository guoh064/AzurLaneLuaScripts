local slot0_0
slot0_0 = class("DailyLevelProxy", import(".NetProxy"))
slot0_0.ELITE_QUOTA_UPDATE = "DailyLevelProxy:ELITE_QUOTA_UPDATE"

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.eliteCount = 0
	slot0_1.chapterCountList = {}
	slot0_1.quickStages = {}

	slot0_1:on(13201, function (slot0)
		local slot2, slot6, slot7, slot8, slot9
		slot0_1.data = {}

		for slot4, slot5 in ipairs(slot0.count_list) do
			slot0_1.data[slot5.id] = slot5.count
		end

		slot0_1.eliteCount = slot0.elite_expedition_count
		getProxy(ChapterProxy).escortChallengeTimes = slot0.escort_expedition_count

		for slot5, slot6 in ipairs(slot0.chapter_count_list) do
			table.insert(slot0_1.chapterCountList, {
				id = slot6.id,
				count = slot6.count
			})
		end

		for slot5, slot6 in ipairs(slot0.quick_expedition_list) do
			slot0_1:AddQuickStage(slot6)
		end

		slot2 = pg.expedition_daily_template
		slot6 = slot2.all
		slot0_1.dailyList = _.reverse(Clone(slot6))

		for slot6 = #slot0_1.dailyList, 1, -1 do
			slot7 = slot2[slot0_1.dailyList[slot6]].limit_period
			slot8 = slot2[slot0_1.dailyList[slot6]].id
			slot9 = slot2[slot0_1.dailyList[slot6]].limit_time

			if slot7 and type(slot7) == "table" and pg.TimeMgr.GetInstance():inTime(slot7) and slot9 > (slot0_1.data[slot8] or 0) then
				slot0_1.dailyTip = true
			end
		end
	end)
end

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.DayCall] = function (slot0)
			slot0_1:resetDailyCount()
			slot0_1:clearChaptersDefeatCount()
		end
	}
end

slot0_0.AddQuickStage = function(slot0, slot1)
	slot0.quickStages[slot1] = true
end

slot0_0.CanQuickBattle = function(slot0, slot1)
	return slot0.quickStages[slot1] == true
end

slot0_0.clearChaptersDefeatCount = function(slot0)
	slot0.chapterCountList = {}
end

slot0_0.ifShowDailyTip = function(slot0)
	return slot0.dailyTip
end

slot0_0.setDailyTip = function(slot0, slot1)
	slot0.dailyTip = slot1
end

slot0_0.getChapterDefeatCount = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(slot0.chapterCountList, function (slot0)
		return slot0.id == slot1_1
	end)

	return slot2 and slot2.count or 0
end

slot0_0.updateChapterDefeatCount = function(slot0, slot1_1)
	local slot2, slot3
	slot2 = slot0:getChapterDefeatCount(slot1_1) + 1
	slot3 = _.detect(slot0.chapterCountList, function (slot0)
		return slot0.id == slot1_1
	end)

	if slot3 then
		slot3.count = slot2
	else
		table.insert(slot0.chapterCountList, {
			id = slot1_1,
			count = slot2
		})
	end
end

slot0_0.resetDailyCount = function(slot0)
	local slot1, slot2
	slot1 = pg.expedition_daily_template
	slot2 = pg.TimeMgr.GetInstance():GetServerWeek() == 1

	for slot6, slot7 in pairs(slot0.data) do
		if slot1[slot6].limit_type == 1 or slot1[slot6].limit_type == 2 and slot2 then
			slot0.data[slot6] = 0
		end
	end

	slot0.eliteCount = 0

	slot0:sendNotification(slot0_0.ELITE_QUOTA_UPDATE)
end

slot0_0.GetRestEliteCount = function(slot0)
	return math.max(0, pg.gameset.elite_quota.key_value - slot0.eliteCount)
end

slot0_0.IsEliteEnabled = function(slot0)
	return slot0:GetRestEliteCount() > 0
end

slot0_0.EliteCountPlus = function(slot0)
	slot0.eliteCount = math.min(slot0.eliteCount + 1, pg.gameset.elite_quota.key_value)

	slot0:sendNotification(slot0_0.ELITE_QUOTA_UPDATE)
end

return slot0_0
