local slot0_0
slot0_0 = class("WorldBossConst")
slot0_0.WORLD_BOSS_ITEM_ID = 100000
slot0_0.WORLD_PAST_BOSS_ITEM_ID = 100002
slot0_0.ACHIEVE_STATE_NOSTART = 1
slot0_0.ACHIEVE_STATE_STARTING = 2
slot0_0.ACHIEVE_STATE_CLEAR = 3
slot0_0.BOSS_TYPE_CURR = 1
slot0_0.BOSS_TYPE_ARCHIVES = 2
slot0_0.STOP_AUTO_BATTLE_MANUAL = 1
slot0_0.STOP_AUTO_BATTLE_TIMEOVER = 2
slot0_0.AUTO_BATTLE_STATE_NORMAL = 0
slot0_0.AUTO_BATTLE_STATE_LOCK = 1
slot0_0.AUTO_BATTLE_STATE_STARTING = 2
slot0_0.AUTO_BATTLE_STATE_HIDE = 3

slot0_0.__IsCurrBoss = function(slot0)
	return slot0_0.GetCurrBossID() == slot0
end

slot0_0.IsAchieveBoss = function(slot0)
	return table.contains(slot0_0.GetAchieveBossIdList(), slot0)
end

slot0_0.IsCurrBoss = function(slot0)
	return slot0_0.GetCurrBossGroup() == slot0
end

slot0_0._IsCurrBoss = function(slot0)
	return slot0_0.GetCurrBossID() == slot0.config.id
end

slot0_0.GetCurrBossGroup = function()
	local slot0, slot5
	slot0 = pg.world_joint_boss_template

	for slot4 = #slot0.all, 1, -1 do
		slot5 = slot0.all[slot4]

		if type(slot0[slot5].state) == "table" and pg.TimeMgr.GetInstance():inTime(slot0[slot5].state) then
			return slot0[slot5].meta_id
		end
	end

	return nil
end

slot0_0.GetCurrBossID = function()
	local slot0, slot5
	slot0 = pg.world_joint_boss_template

	for slot4 = #slot0.all, 1, -1 do
		slot5 = slot0.all[slot4]

		if type(slot0[slot5].state) == "table" and pg.TimeMgr.GetInstance():inTime(slot0[slot5].state) then
			return slot0[slot5].id
		end
	end

	return nil
end

slot0_0.GetCurrBossLeftDay = function()
	local slot2, slot3
	slot2 = pg.TimeMgr.GetInstance():GetServerTime()
	slot3 = pg.TimeMgr.GetInstance():parseTimeFromConfig(pg.world_joint_boss_template[slot0_0.GetCurrBossID()].state[2])

	return pg.TimeMgr.GetInstance():DiffDay(slot2, slot3), (slot3 - slot2) % 86400
end

slot0_0.GetCurrBossDayIndex = function()
	local slot3
	slot3 = pg.TimeMgr.GetInstance()

	return slot3:DiffDay(pg.TimeMgr.GetInstance():parseTimeFromConfig(pg.world_joint_boss_template[slot0_0.GetCurrBossID()].state[1]), slot3:GetServerTime()) + 1
end

slot0_0.GetCurrBossStartTimeAndEndTime = function()
	return pg.world_joint_boss_template[slot0_0.GetCurrBossID()].state
end

slot0_0.GetCurrBossConsume = function()
	slot0 = pg.gameset.curr_boss_ticket.description

	return slot0[1], slot0[2], slot0[3]
end

slot0_0.GetCurrBossItemProgress = function()
	return nowWorld().worldBossProxy:GetSummonPt()
end

slot0_0.GetCurrBossItemAcc = function()
	return nowWorld().worldBossProxy:GetSummonPtDailyAcc()
end

slot0_0.CanUnlockCurrBoss = function()
	return slot0_0.GetCurrBossConsume() <= slot0_0.GetCurrBossItemProgress()
end

slot0_0.GetCurrBossItemCapacity = function()
	local slot2, slot3, slot4
	slot2, slot3, slot4 = slot0_0.GetCurrBossConsume()

	return slot0_0.GetCurrBossItemProgress(), slot0_0.GetCurrBossItemAcc(), slot3, slot4
end

slot0_0.GetAchieveBossConsume = function()
	slot0 = pg.gameset.past_joint_boss_ticket.description

	return slot0[1], slot0[2], slot0[3]
end

slot0_0.GetAchieveBossItemProgress = function()
	return nowWorld().worldBossProxy:GetSummonPtOld()
end

slot0_0.GetSummonPtOldAcc = function()
	return nowWorld().worldBossProxy:GetSummonPtOldAcc()
end

slot0_0.CanUnlockArchivesBoss = function()
	return slot0_0.GetAchieveBossConsume() <= slot0_0.GetAchieveBossItemProgress()
end

slot0_0.GetAchieveBossItemCapacity = function()
	local slot2, slot3, slot4
	slot2, slot3, slot4 = slot0_0.GetAchieveBossConsume()

	return slot0_0.GetAchieveBossItemProgress(), slot0_0.GetSummonPtOldAcc(), slot3, slot4
end

slot0_0.GetAchieveBossIdList = function()
	local slot0, slot1, slot6
	slot0 = {}
	slot1 = pg.world_joint_boss_template

	for slot5 = 1, #slot1.all do
		slot6 = slot1.all[slot5]

		if slot1[slot6].state == "always" then
			table.insert(slot0, slot1[slot6].meta_id)
		end
	end

	return slot0
end

slot0_0.GetAchieveBossList = function()
	local slot0, slot1, slot6
	slot0 = {}
	slot1 = pg.world_joint_boss_template

	for slot5 = 1, #slot1.all do
		slot6 = slot1.all[slot5]

		if slot1[slot6].state == "always" then
			table.insert(slot0, slot1[slot6])
		end
	end

	return slot0
end

slot0_0.GetCurrBossItemInfo = function()
	local slot5, slot6
	slot0, slot1, slot2, slot3 = WorldBossConst.GetCurrBossItemCapacity()
	slot5 = string.split(i18n("world_boss_item_info"), "|")
	slot6 = slot5[2]

	for slot10, slot11 in ipairs({
		slot1,
		slot2,
		slot0,
		slot3
	}) do
		slot6 = string.gsub(slot6, "$" .. slot10, slot11)
	end

	return {
		rarity = 4,
		name = slot5[1],
		display = slot6,
		icon = {
			"Props/world_boss_record"
		}
	}
end

slot0_0.GetAchieveBossItemInfo = function()
	local slot5, slot6
	slot0, slot1, slot2, slot3 = WorldBossConst.GetAchieveBossItemCapacity()
	slot5 = string.split(i18n("world_past_boss_item_info"), "|")
	slot6 = slot5[2]

	for slot10, slot11 in ipairs({
		slot1,
		slot2,
		slot0,
		slot3
	}) do
		slot6 = string.gsub(slot6, "$" .. slot10, slot11)
	end

	return {
		rarity = 4,
		name = slot5[1],
		display = slot6,
		icon = {
			"Props/world_past_boss_record"
		}
	}
end

slot0_0.IsClearAllAchieveBoss = function()
	return _.all(slot0_0.GetAchieveBossIdList(), function (slot0)
		return not getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot0).metaPtData:CanGetNextAward()
	end)
end

slot0_0.GetArchivesId = function()
	return nowWorld():GetBossProxy():GetArchivesId()
end

slot0_0.GetAchieveState = function()
	local slot0, slot3
	slot0 = slot0_0.GetArchivesId()

	if slot0 == 0 then
		return slot0_0.ACHIEVE_STATE_NOSTART
	end

	if #slot0_0.GetAchieveBossIdList() == 0 then
		return slot0_0.ACHIEVE_STATE_NOSTART
	elseif slot0_0.IsClearAllAchieveBoss() then
		return slot0_0.ACHIEVE_STATE_CLEAR
	else
		slot3 = getProxy(MetaCharacterProxy):getMetaProgressVOByID(pg.world_joint_boss_template[slot0].meta_id)

		if not slot3.metaPtData:CanGetNextAward() or slot3.metaPtData:IsMaxPt() then
			return slot0_0.ACHIEVE_STATE_NOSTART
		else
			return slot0_0.ACHIEVE_STATE_STARTING
		end
	end
end

slot0_0.GetBossOilConsume = function(slot0)
	slot1 = pg.gameset.joint_boss_oil_consume.description

	return slot1[math.min(slot0, #slot1)]
end

slot0_0.GetArchivesBossAutoBattleSecond = function()
	return pg.gameset.past_joint_boss_autofight_time.key_value
end

slot0_0.GetArchivesBossAutoBattleMinute = function()
	return math.ceil(slot0_0.GetArchivesBossAutoBattleSecond() / 60)
end

slot0_0.GetHighestDamage = function()
	return math.max(nowWorld():GetBossProxy():GetHighestDamage(), 1)
end

slot0_0.GetAutoBattleCnt = function()
	return math.ceil(nowWorld():GetBossProxy():GetSelfBoss().hp / slot0_0.GetHighestDamage())
end

slot0_0.GetAutoBattleOilConsume = function()
	local slot3, slot4
	slot3 = 0
	slot4 = nowWorld():GetBossProxy():GetSelfBoss().fightCount

	for slot8 = slot4 + 1, slot4 + slot0_0.GetAutoBattleCnt() do
		slot3 = slot3 + WorldBossConst.GetBossOilConsume(slot8)
	end

	return slot3
end

slot0_0.InAutoBattle = function()
	return nowWorld():GetBossProxy():InAutoBattle()
end

slot0_0.GetAutoBattleLeftTime = function()
	return nowWorld():GetBossProxy():GetAutoBattleFinishTime() - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.GetAutoBattleState = function(slot0)
	if not slot0 or slot0:isDeath() then
		return slot0_0.AUTO_BATTLE_STATE_HIDE
	end

	if WorldBossConst.InAutoBattle() then
		return slot0_0.AUTO_BATTLE_STATE_STARTING
	elseif slot0:isDeath() then
		return slot0_0.AUTO_BATTLE_STATE_HIDE
	elseif slot0:GetSelfFightCnt() <= 0 or nowWorld():GetBossProxy():GetHighestDamage() <= 0 then
		return slot0_0.AUTO_BATTLE_STATE_LOCK
	else
		return slot0_0.AUTO_BATTLE_STATE_NORMAL
	end
end

slot0_0.BossId2MetaId = function(slot0)
	return pg.world_joint_boss_template[slot0].meta_id
end

slot0_0.MetaId2BossId = function(slot0)
	for slot4, slot5 in ipairs(pg.world_joint_boss_template.all) do
		if slot0_0.BossId2MetaId(slot5) == slot0 then
			return slot5
		end
	end
end

slot0_0.AnyArchivesBossCanGetAward = function()
	return _.any(slot0_0.GetAchieveBossIdList(), function (slot0)
		return getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot0).metaPtData:CanGetAward()
	end)
end

slot0_0.GetCommissionSceneMetaBossBtnState = function()
	local slot0, slot1, slot2
	slot0 = nowWorld()

	if not slot0 or not slot0:IsActivate() then
		return CommissionMetaBossBtn.STATE_LOCK
	end

	slot1 = slot0:GetBossProxy()

	if not slot1 or not slot1.isSetup or not slot1:IsOpen() then
		return CommissionMetaBossBtn.STATE_LOCK
	end

	slot2 = slot1:GetSelfBoss()

	if slot2 and WorldBossConst.GetAutoBattleState(slot2) == WorldBossConst.AUTO_BATTLE_STATE_STARTING then
		if WorldBossConst.GetAutoBattleLeftTime() > 0 then
			return CommissionMetaBossBtn.STATE_AUTO_BATTLE
		else
			return CommissionMetaBossBtn.STATE_FINSH_BATTLE
		end
	end

	if slot1:NeedTip() or WorldBossConst.AnyArchivesBossCanGetAward() then
		return CommissionMetaBossBtn.STATE_GET_AWARDS
	end

	return CommissionMetaBossBtn.STATE_NORMAL
end

return slot0_0
