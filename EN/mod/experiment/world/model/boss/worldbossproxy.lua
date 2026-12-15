local slot0_0, slot1_0, slot2_0
slot0_0 = class("WorldBossProxy", import("....BaseEntity"))
slot1_0 = "WorldbossFleet"
slot2_0 = "WorldbossFleet_for_archives"
slot0_0.Fields = {
	ranks = "table",
	isSetup = "boolean",
	boss = "table",
	summonPtDailyAcc = "number",
	refreshBossesTime = "number",
	ptTime = "number",
	summonPtOldDailyAcc = "number",
	summonFree = "number",
	otherBosses = "table",
	summonPt = "number",
	highestDamage = "number",
	guildSupport = "number",
	archivesId = "number",
	fleet = "table",
	currentBossLV = "number",
	summonPtOld = "number",
	cacheLock = "number",
	tipProgress = "boolean",
	isFetched = "boolean",
	fleetForArchives = "table",
	autoFightFinishTime = "number",
	cacheBosses = "table",
	worldSupport = "number",
	friendSupport = "number",
	pt = "number",
	timers = "table"
}
slot0_0.REFRESH_BOSSES_TIME = 300
slot0_0.EventProcessBossListUpdated = "WorldBossProxy.EventProcessBossListUpdated"
slot0_0.EventCacheBossListUpdated = "WorldBossProxy.EventCacheBossListUpdated"
slot0_0.EventBossUpdated = "WorldBossProxy.EventBossUpdated"
slot0_0.EventFleetUpdated = "WorldBossProxy.EventFleetUpdated"
slot0_0.EventPtUpdated = "WorldBossProxy.EventPtUpdated"
slot0_0.EventRankListUpdated = "WorldBossProxy.EventRankListUpdated"
slot0_0.EventUnlockProgressUpdated = "WorldBossProxy.EventUnlockProgressUpdated"

slot0_0.Setup = function(slot0, slot1)
	local slot3
	slot0.pt = slot0:GetMaxPt() - (slot1.fight_count or 0)

	if slot1.self_boss then
		slot3 = WorldBoss.New()

		slot3:Setup(slot1.self_boss, getProxy(PlayerProxy):getData())

		if slot3:Active() then
			slot0.boss = slot3
		end
	end

	slot0.summonPt = slot1.summon_pt or 0
	slot0.summonPtOld = slot1.summon_pt_old or 0
	slot0.summonPtDailyAcc = slot1.summon_pt_daily_acc or 0
	slot0.summonPtOldDailyAcc = slot1.summon_pt_old_daily_acc or 0
	slot0.autoFightFinishTime = slot1.auto_fight_finish_time or 0
	slot0.summonFree = slot1.summon_free or 0
	slot0.archivesId = slot1.default_boss_id or 0
	slot0.highestDamage = slot1.auto_fight_max_damage or 0
	slot0.guildSupport = slot1.guild_support or 0
	slot0.friendSupport = slot1.friend_support or 0
	slot0.worldSupport = slot1.world_support or 0
	slot0.currentBossLV = slot1.self_boss_lv or 1
	slot0.cacheBosses = {}
	slot0.ranks = {}
	slot0.timers = {}
	slot0.fleet = nil
	slot0.fleetForArchives = nil

	slot0:GenFleet()

	slot0.refreshBossesTime = 0
	slot0.isSetup = true
	slot0.isFetched = false
end

slot0_0.CheckRemouldShip = function(slot0)
	if slot0.fleet and slot0.fleetForArchives then
		slot0:GenFleet()
	end
end

slot0_0.FriendSupported = function(slot0)
	return pg.TimeMgr.GetInstance():GetServerTime() < slot0.friendSupport
end

slot0_0.UpdateFriendSupported = function(slot0)
	slot0.friendSupport = pg.TimeMgr.GetInstance():GetServerTime() + pg.gameset.joint_boss_world_time.key_value
end

slot0_0.ClearFriendSupported = function(slot0)
	slot0.friendSupport = 0
end

slot0_0.GetNextFriendSupportTime = function(slot0)
	return slot0.friendSupport
end

slot0_0.GuildSupported = function(slot0)
	return pg.TimeMgr.GetInstance():GetServerTime() < slot0.guildSupport
end

slot0_0.UpdateGuildSupported = function(slot0)
	slot0.guildSupport = pg.TimeMgr.GetInstance():GetServerTime() + pg.gameset.joint_boss_world_time.key_value
end

slot0_0.ClearGuildSupported = function(slot0)
	slot0.guildSupport = 0
end

slot0_0.GetNextGuildSupportTime = function(slot0)
	return slot0.guildSupport
end

slot0_0.WorldSupported = function(slot0)
	return pg.TimeMgr.GetInstance():GetServerTime() < slot0.worldSupport
end

slot0_0.UpdateWorldSupported = function(slot0)
	slot0.worldSupport = pg.TimeMgr.GetInstance():GetServerTime() + pg.gameset.joint_boss_world_time.key_value
end

slot0_0.ClearWorldSupported = function(slot0)
	slot0.worldSupport = 0
end

slot0_0.GetNextWorldSupportTime = function(slot0)
	return slot0.worldSupport
end

slot0_0.UpdateAutoBattleFinishTime = function(slot0, slot1)
	slot0.autoFightFinishTime = slot1
end

slot0_0.InAutoBattle = function(slot0)
	return slot0.autoFightFinishTime > 0
end

slot0_0.ClearAutoBattle = function(slot0)
	slot0.autoFightFinishTime = 0
end

slot0_0.GetAutoBattleFinishTime = function(slot0)
	return slot0.autoFightFinishTime
end

slot0_0.GetHighestDamage = function(slot0)
	return slot0.highestDamage
end

slot0_0.UpdateHighestDamage = function(slot0, slot1)
	if slot0.highestDamage < slot1 then
		slot0.highestDamage = slot1
	end
end

slot0_0.ClearHighestDamage = function(slot0)
	slot0.highestDamage = 0
end

slot0_0.AddSummonFree = function(slot0, slot1)
	slot0.summonFree = slot0.summonFree + slot1
end

slot0_0.GetSummonPt = function(slot0)
	return slot0.summonPt
end

slot0_0.AddSummonPt = function(slot0, slot1)
	slot2, slot3, slot4 = WorldBossConst.GetCurrBossConsume()

	if slot3 < slot0.summonPtDailyAcc + slot1 then
		slot1 = slot3 - slot0.summonPtDailyAcc
	end

	if slot1 <= 0 then
		return
	end

	slot5 = slot0.summonPt
	slot0.summonPt = math.min(slot0.summonPt + slot1, slot4)
	slot0.summonPtDailyAcc = math.min(slot0.summonPtDailyAcc + math.min(slot4 - slot5, slot1), slot3)

	slot0:UpdatedUnlockProgress(slot5, slot0.summonPt)
end

slot0_0.ConsumeSummonPt = function(slot0, slot1)
	slot0.summonPt = slot0.summonPt - slot1

	slot0:DispatchEvent(slot0_0.EventUnlockProgressUpdated)
end

slot0_0.GetSummonPtDailyAcc = function(slot0)
	return slot0.summonPtDailyAcc
end

slot0_0.ClearSummonPtDailyAcc = function(slot0)
	slot0.summonPtDailyAcc = 0

	slot0:DispatchEvent(slot0_0.EventUnlockProgressUpdated)
end

slot0_0.GetSummonPtOld = function(slot0)
	return slot0.summonPtOld
end

slot0_0.AddSummonPtOld = function(slot0, slot1)
	local slot5
	slot2, slot3, slot4 = WorldBossConst.GetAchieveBossConsume()

	if slot3 < slot0.summonPtOldDailyAcc + slot1 then
		slot1 = slot3 - slot0.summonPtOldDailyAcc
	end

	if slot1 <= 0 then
		return
	end

	slot5 = slot0.summonPtOld
	slot0.summonPtOld = math.min(slot0.summonPtOld + slot1, slot4)
	slot0.summonPtOldDailyAcc = math.min(slot0.summonPtOldDailyAcc + math.min(slot4 - slot5, slot1), slot3)
end

slot0_0.ConsumeSummonPtOld = function(slot0, slot1)
	slot0.summonPtOld = slot0.summonPtOld - slot1

	slot0:DispatchEvent(slot0_0.EventUnlockProgressUpdated)
end

slot0_0.ClearSummonPtOldAcc = function(slot0)
	slot0.summonPtOldDailyAcc = 0

	slot0:DispatchEvent(slot0_0.EventUnlockProgressUpdated)
end

slot0_0.GetSummonPtOldAcc = function(slot0)
	return slot0.summonPtOldDailyAcc
end

slot0_0.GetArchivesId = function(slot0)
	return slot0.archivesId
end

slot0_0.SetArchivesId = function(slot0, slot1)
	slot0.archivesId = slot1
end

slot0_0.BossId2FleetKey = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetBossById(slot1)

	if slot2 and not WorldBossConst._IsCurrBoss(slot2) then
		return slot2_0
	else
		return slot1_0
	end
end

slot0_0.GenFleet = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetCacheShips(slot1_0)
	slot0.fleet = TypedFleet.New({
		id = 1,
		name = i18n("world_boss_fleet"),
		ship_list = slot1,
		fleetType = FleetType.Normal
	})
	slot2 = slot0:GetCacheShips(slot2_0)
	slot0.fleetForArchives = TypedFleet.New({
		id = 1,
		name = i18n("world_boss_fleet"),
		ship_list = slot2,
		fleetType = FleetType.Normal
	})
end

slot0_0.GetCacheShips = function(slot0, slot1)
	local slot4, slot5, slot6, slot12, slot13, slot14
	slot2 = function(slot0, slot1)
		if TeamType.GetTeamShipMax(slot0:getTeamType()) < slot1 + 1 then
			return true
		end

		return false
	end

	slot4 = string.split(PlayerPrefs.GetString(slot1 .. getProxy(PlayerProxy):getRawData().id), "|")
	slot5 = {}
	slot6 = {
		[TeamType.Vanguard] = 0,
		[TeamType.Main] = 0,
		[TeamType.Submarine] = 0
	}

	if slot4 and #slot4 > 0 and (#slot4 ~= 1 or slot4[1] ~= "") then
		for slot10, slot11 in ipairs(slot4) do
			slot12 = tonumber(slot11)
			slot13 = getProxy(BayProxy):getShipById(slot12)

			if slot13 then
				slot14 = slot13:getTeamType()

				if not slot2(slot13, slot6[slot14]) then
					slot6[slot14] = slot6[slot14] + 1

					table.insert(slot5, slot12)
				end
			end
		end
	end

	return slot5
end

slot0_0.GetFleet = function(slot0, slot1)
	local slot3, slot8
	slot3 = nil
	slot3 = (slot2_0 ~= slot0:BossId2FleetKey(slot1) or slot0.fleetForArchives) and slot0.fleet
	slot3 = slot3 or Fleet.New({
		id = 1,
		name = i18n("world_boss_fleet"),
		ship_list = {},
		fleetType = FleetType.Normal
	})

	for slot7 = #slot3.ships, 1, -1 do
		slot8 = slot3.ships[slot7]

		if not getProxy(BayProxy):getShipById(slot8) then
			slot3:removeShipById(slot8)
		end
	end

	return slot3
end

slot0_0.UpdateFleet = function(slot0, slot1, slot2)
	if slot2_0 == slot0:BossId2FleetKey(slot1) then
		slot0.fleetForArchives = slot2
	else
		slot0.fleet = slot2
	end

	slot0:DispatchEvent(slot0_0.EventFleetUpdated)
end

slot0_0.SavaCacheShips = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot0:BossId2FleetKey(slot1)
	slot5 = ""

	for slot9, slot10 in ipairs(slot2:getShipIds()) do
		slot5 = slot5 .. slot10 .. "|"
	end

	PlayerPrefs.SetString(slot3 .. getProxy(PlayerProxy):getRawData().id, slot5)
	PlayerPrefs.Save()
end

slot0_0.ClearCacheShips = function(slot0, slot1)
	PlayerPrefs.DeleteKey(slot0:BossId2FleetKey(slot1) .. getProxy(PlayerProxy):getRawData().id)
	PlayerPrefs.Save()
end

slot0_0.UpdteRefreshBossesTime = function(slot0)
	slot0.refreshBossesTime = pg.TimeMgr.GetInstance():GetServerTime() + slot0_0.REFRESH_BOSSES_TIME
end

slot0_0.ShouldRefreshBosses = function(slot0)
	return slot0.refreshBossesTime <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.UpdateCacheBoss = function(slot0, slot1)
	if slot0:IsSelfBoss(slot1) then
		slot0:UpdateSelfBoss(slot1)
	else
		slot0.cacheBosses[slot1.id] = slot1

		slot0:BalanceMaxBossCnt()
	end
end

slot0_0.BalanceMaxBossCnt = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot11
	slot1 = pg.gameset.boss_cnt_limit.description

	if table.getCount(slot0.cacheBosses) < slot1[1] then
		return
	end

	slot2 = {}
	slot3 = {}
	slot4 = {}
	slot5 = {}

	for slot9, slot10 in pairs(slot0.cacheBosses) do
		slot11 = slot10:GetType()

		if slot10:isDeath() or slot10:IsExpired() then
			table.insert(slot5, slot10)
		elseif slot11 == WorldBoss.BOSS_TYPE_FRIEND then
			table.insert(slot4, slot10)
		elseif slot11 == WorldBoss.BOSS_TYPE_GUILD then
			table.insert(slot3, slot10)
		elseif slot11 == WorldBoss.BOSS_TYPE_WORLD then
			table.insert(slot2, slot10)
		end
	end

	if slot1[2] < #slot2 then
		table.sort(slot2, function (slot0, slot1)
			return slot0:GetJoinTime() < slot1:GetJoinTime()
		end)

		if slot2[1] then
			table.insert(slot5, slot2[1])
		end
	end

	if slot1[3] < #slot3 then
		table.sort(slot3, function (slot0, slot1)
			return slot0:GetJoinTime() < slot1:GetJoinTime()
		end)

		if slot3[1] then
			table.insert(slot5, slot3[1])
		end
	end

	if slot1[4] < #slot4 then
		table.sort(slot4, function (slot0, slot1)
			return slot0:GetJoinTime() < slot1:GetJoinTime()
		end)

		if slot4[1] then
			table.insert(slot5, slot4[1])
		end
	end

	if #slot5 > 0 then
		for slot9, slot10 in ipairs(slot5) do
			if slot0.cacheBosses[slot10.id] and slot10.id ~= slot0.cacheLock then
				slot0.cacheBosses[slot10.id] = nil
			end
		end

		slot0:DispatchEvent(slot0_0.EventCacheBossListUpdated)
	end
end

slot0_0.RemoveCacheBoss = function(slot0, slot1)
	if slot0.cacheBosses[slot1] then
		slot0.cacheBosses[slot1] = nil

		slot0:DispatchEvent(slot0_0.EventCacheBossListUpdated)
	end
end

slot0_0.GetCacheBoss = function(slot0, slot1)
	return slot0.cacheBosses[slot1]
end

slot0_0.LockCacheBoss = function(slot0, slot1)
	slot0.cacheLock = slot1
end

slot0_0.UnlockCacheBoss = function(slot0)
	slot0.cacheLock = nil
end

slot0_0.canGetSelfAward = function(slot0)
	local slot1, slot2
	slot2 = slot0
	slot1 = slot0.GetSelfBoss(slot2)

	return slot1 and slot1:isDeath()
end

slot0_0.UpdateSelfBoss = function(slot0, slot1)
	if slot0.boss and slot1 and not slot1:isSameLevel(slot0.boss) then
		slot0.fleet:clearFleet()
	end

	slot0.boss = slot1

	slot0:DispatchEvent(slot0_0.EventBossUpdated)
end

slot0_0.RemoveSelfBoss = function(slot0)
	if slot0.boss then
		slot0:UpdateSelfBoss(nil)
	end

	slot0:ClearHighestDamage()
	slot0:ClearAutoBattle()
	slot0:ClearFriendSupported()
	slot0:ClearGuildSupported()
	slot0:ClearWorldSupported()
end

slot0_0.updateBossHp = function(slot0, slot1, slot2)
	local slot3
	if slot0.boss and slot1 == slot0.boss.id then
		slot0.boss:UpdateHp(slot2)
		slot0:UpdateSelfBoss(slot0.boss)
	else
		slot3 = slot0.cacheBosses[slot1]

		if slot3 then
			slot3:UpdateHp(slot2)
			slot0:UpdateCacheBoss(slot3)
		end
	end
end

slot0_0.GetBossById = function(slot0, slot1)
	local slot2
	if slot0.boss and slot0.boss.id == slot1 then
		return slot0.boss
	end

	slot2 = slot0.cacheBosses[slot1]

	if slot2 then
		return slot2
	end
end

slot0_0.GetSelfBoss = function(slot0)
	return slot0.boss
end

slot0_0.IsSelfBoss = function(slot0, slot1)
	assert(slot1)

	return slot0.boss and slot0.boss.id == slot1.id or slot1:IsSelf()
end

slot0_0.GetBoss = function(slot0)
	return slot0.boss
end

slot0_0.ExistSelfBoss = function(slot0)
	return slot0.boss ~= nil and not slot0.boss:IsExpired()
end

slot0_0.GetCacheBossList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.cacheBosses) do
		if not slot0:IsSelfBoss(slot6) then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.reducePt = function(slot0)
	slot0.pt = slot0.pt - 1

	slot0:DispatchEvent(slot0_0.EventPtUpdated)
end

slot0_0.increasePt = function(slot0)
	slot0.pt = math.min(slot0:GetMaxPt(), slot0.pt + pg.gameset.joint_boss_ap_recove_cnt_pre_day.key_value)

	slot0:DispatchEvent(slot0_0.EventPtUpdated)
end

slot0_0.SetRank = function(slot0, slot1, slot2)
	local slot3
	slot0.ranks[slot1] = slot2
	slot3 = slot0:GetBossById(slot1)

	if slot3 then
		slot3:SetRankCnt(#slot2)
	end

	slot0:addTimer(slot1)
	slot0:DispatchEvent(slot0_0.EventRankListUpdated, slot1)
end

slot0_0.GetRank = function(slot0, slot1)
	return slot0.ranks[slot1]
end

slot0_0.ClearRank = function(slot0, slot1)
	slot0.ranks[slot1] = nil
end

slot0_0.addTimer = function(slot0_1, slot1_1)
	if not slot1_1 then
		return
	end

	if slot0_1.timers[slot1_1] then
		slot0_1.timers[slot1_1]:Stop()

		slot0_1.timers[slot1_1] = nil
	end

	slot0_1.timers[slot1_1] = Timer.New(function ()
		if slot0_1.ranks then
			slot0_1.ranks[slot1_1] = nil
		end

		if slot0_1.timer and slot0_1.timers[slot1_1] then
			slot0_1.timers[slot1_1]:Stop()

			slot0_1.timers[slot1_1] = nil
		end
	end, 300, 1)

	slot0_1.timers[slot1_1]:Start()
end

slot0_0.GetPt = function(slot0)
	return slot0.pt
end

slot0_0.GetMaxPt = function(slot0)
	return pg.gameset.joint_boss_ap_max.key_value
end

slot0_0.isMaxPt = function(slot0)
	return slot0.pt == slot0:GetMaxPt()
end

slot0_0.GetRecoverPtTime = function(slot0)
	return pg.gameset.joint_boss_ap_recover_time.key_value
end

slot0_0.GetNextReconveTime = function(slot0)
	return slot0.ptTime
end

slot0_0.updatePtTime = function(slot0, slot1)
	slot0.ptTime = slot1
end

slot0_0.Dispose = function(slot0)
	local slot1, slot2
	slot0_0.super.Dispose(slot0)

	slot1 = pairs
	slot2 = slot0.timers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Stop()
	end

	slot0.timers = nil
end

slot0_0.NeedTip = function(slot0_1)
	return (function ()
		if slot0_1.boss and slot0_1.boss:isDeath() and not slot0_1.boss:IsExpired() and not slot0_1.boss:ShouldWaitForResult() then
			return true
		end

		return false
	end)()
end

slot0_0.UpdatedUnlockProgress = function(slot0, slot1_1, slot2_1)
	local slot5
	if slot2_1 <= slot1_1 or not nowWorld():IsSystemOpen(WorldConst.SystemWorldBoss) then
		slot0.tipProgress = false
	elseif not (pg.NewStoryMgr.GetInstance():IsPlayed("WorldG190") or not GUIDE_WROLD) then
		slot0.tipProgress = true
	else
		slot5 = getProxy(SettingsProxy):GetWorldBossProgressTipTable()

		if #slot5 == 0 then
			slot0.tipProgress = false
		else
			slot0.tipProgress = _.any(slot5, function (slot0)
				return slot1_1 < tonumber(slot0) and tonumber(slot0) <= slot2_1
			end)
		end
	end

	slot0:DispatchEvent(slot0_0.EventUnlockProgressUpdated)
end

slot0_0.ShouldTipProgress = function(slot0)
	return slot0.tipProgress
end

slot0_0.ClearTipProgress = function(slot0)
	slot0.tipProgress = false
end

slot0_0.GetCanGetAwardBoss = function(slot0)
	return nil
end

slot0_0.ExistSelfBossAward = function(slot0)
	if slot0.boss and slot0.boss:isDeath() and not slot0.boss:IsExpired() then
		return true
	end

	return false
end

slot0_0.ExistCacheBoss = function(slot0)
	return table.getCount(slot0.cacheBosses) ~= 0
end

slot0_0.IsOpen = function(slot0)
	return WorldBossConst.GetCurrBossID() ~= nil
end

slot0_0.IsNeedSupport = function()
	local slot2
	slot0 = WorldBossConst.GetCurrBossDayIndex()
	slot1 = pg.gameset.world_metaboss_supportattack.description
	slot2 = nowWorld():GetBossProxy():GetSelfBoss()

	if not slot2 then
		return
	end

	if not WorldBossConst._IsCurrBoss(slot2) then
		return
	end

	if slot0 < slot1[1] then
		return
	end

	return true
end

slot0_0.GetSupportValue = function()
	if not WorldBossProxy.IsNeedSupport() then
		return
	end

	slot1 = pg.gameset.world_metaboss_supportattack.description

	assert(slot1[6], "Missing WorldBoss SupportAttack Buff")

	return true, 0, slot1[6]
end

return slot0_0
