local slot0_0
LimitChallengeConst = {}
slot0_0 = LimitChallengeConst
slot0_0.OPEN_PRE_COMBAT_LAYER = "OPEN_PRE_COMBAT_LAYER"
slot0_0.REQ_CHALLENGE_INFO = "LimitChallengeConst.REQ_CHALLENGE_INFO"
slot0_0.REQ_CHALLENGE_INFO_DONE = "LimitChallengeConst.REQ_CHALLENGE_INFO_DONE"
slot0_0.GET_CHALLENGE_AWARD = "LimitChallengeConst.GET_CHALLENGE_AWARD"
slot0_0.GET_CHALLENGE_AWARD_DONE = "LimitChallengeConst.GET_CHALLENGE_AWARD_DONE"
slot0_0.UPDATE_PASS_TIME = "LimitChallengeConst.UPDATE_PASS_TIME"

slot0_0.RequestInfo = function()
	if pg.constellation_challenge_month and #pg.constellation_challenge_month.all > 0 and LimitChallengeConst.GetCurMonthConfig() then
		pg.m02:sendNotification(LimitChallengeConst.REQ_CHALLENGE_INFO)
	end
end

slot0_0.GetNextMonthTS = function()
	local slot1, slot2, slot3
	slot0 = pg.TimeMgr.GetInstance():GetServerTime()
	slot1 = tonumber(pg.TimeMgr.GetInstance():STimeDescS(slot0, "%Y"))
	slot2 = tonumber(pg.TimeMgr.GetInstance():STimeDescS(slot0, "%m"))

	print("------------", tostring(slot1), tostring(slot2))

	slot2 = slot2 + 1

	if slot2 > 12 then
		slot2 = 1
		slot1 = slot1 + 1
	end

	slot3 = pg.TimeMgr.GetInstance()

	return slot3:Table2ServerTime({
		hour = 0,
		min = 0,
		sec = 0,
		day = 1,
		year = slot1,
		month = slot2
	})
end

slot0_0.GetCurMonth = function()
	return tonumber(pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "%m"))
end

slot0_0.GetCurMonthConfig = function()
	return pg.constellation_challenge_month[slot0_0.GetCurMonth()]
end

slot0_0.GetChallengeIDByLevel = function(slot0)
	return LimitChallengeConst.GetCurMonthConfig().stage[slot0]
end

slot0_0.GetStageIDByLevel = function(slot0)
	return pg.expedition_constellation_challenge_template[slot0_0.GetChallengeIDByLevel(slot0)].dungeon_id
end

slot0_0.GetChallengeIDByStageID = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(pg.expedition_constellation_challenge_template.all) do
		slot6 = pg.expedition_constellation_challenge_template[slot5]

		if slot0 == slot6.dungeon_id then
			return slot6.id
		end
	end
end

slot0_0.IsOpen = function()
	local slot2, slot3
	slot0 = getProxy(PlayerProxy):getRawData().level
	slot2 = pg.SystemOpenMgr.GetInstance()
	slot3 = slot2
	slot2 = slot2.isOpenSystem(slot3, slot0, "ChallengeMainMediator")

	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0, "LimitChallengeMediator") and slot2
end

slot0_0.IsInAct = function()
	local slot0, slot1
	slot0 = pg.constellation_challenge_month and #pg.constellation_challenge_month.all > 0 and LimitChallengeConst.GetCurMonthConfig()
	slot1 = checkExist(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE), {
		"isEnd"
	}) == false

	return LOCK_LIMIT_CHALLENGE and slot1 or slot0
end

slot0_0.RedPointKey = "LimitChallengeMonth"

slot0_0.SetRedPointMonth = function()
	PlayerPrefs.SetInt(slot0_0.RedPointKey, slot0_0.GetCurMonth())
end

slot0_0.GetRedPointMonth = function()
	return PlayerPrefs.GetInt(slot0_0.RedPointKey, 0)
end

slot0_0.IsShowRedPoint = function()
	local slot2
	if LOCK_LIMIT_CHALLENGE then
		return false
	end

	if not slot0_0.IsOpen() then
		return false
	end

	if not slot0_0.IsInAct() then
		return false
	end

	if slot0_0.GetRedPointMonth() == slot0_0.GetCurMonth() then
		return false
	else
		slot2 = getProxy(LimitChallengeProxy)

		for slot7, slot8 in ipairs(slot0_0.GetCurMonthConfig().stage) do
			if not slot2:isAwardedByChallengeID(slot8) then
				return true
			end
		end

		return false
	end
end

return slot0_0
