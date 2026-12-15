local slot0_0
slot0_0 = class("BossRushSeriesData", import("model.vo.baseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_series_enemy
end

slot0_0.ENERGY_WARN = 30
slot0_0.TYPE = {
	EXTRA = 3,
	NORMAL = 1,
	SP = 2
}
slot0_0.MODE = {
	MULTIPLE = 2,
	SINGLE = 1
}

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.configId = slot0.id
	slot0.stageLevel = 0
	slot0.battleStatistics = {}
end

slot0_0.PassStage = function(slot0, slot1)
	table.insert(slot0.battleStatistics, slot1)

	slot0.stageLevel = slot0.stageLevel + 1
end

slot0_0.GetBattleStatistics = function(slot0)
	return slot0.battleStatistics
end

slot0_0.GetStaegLevel = function(slot0)
	return slot0.stageLevel
end

slot0_0.GetNextStage = function(slot0)
	return {
		stageId = 1
	}
end

slot0_0.GetMode = function(slot0)
	assert(slot0.mode)

	return slot0.mode
end

slot0_0.AddFinalResults = function(slot0, slot1)
	slot0.battleResults = slot1
end

slot0_0.GetFinalResults = function(slot0)
	return slot0.battleResults
end

slot0_0.AddEXScore = function(slot0, slot1)
	slot0.exScores = slot0.exScores or {}

	table.insert(slot0.exScores, slot1.score)
end

slot0_0.GetEXScores = function(slot0)
	return slot0.exScores or {}
end

slot0_0.GetFleets = function(slot0, slot1)
	return getProxy(FleetProxy):GetBossRushFleets(slot0.actId, slot1 or slot0:GetFleetIds())
end

slot0_0.CopyFleetsByOther = function(slot0, slot1)
	local slot2, slot3, slot4, slot8
	slot2 = slot1:GetFleets()
	slot3 = slot0:GetFleetIds()

	for slot7 = 1, #slot2 - 1 do
		assert(slot3[slot7])

		slot8 = TypedFleet.New(setmetatable({
			id = slot3[slot7]
		}, {
			__index = slot2[slot7]:SeparateOut()
		}))

		if slot7 == 1 and not slot0:IsSingleFight() then
			slot8:allClear()
		end

		getProxy(FleetProxy):updateActivityFleet(slot0.actId, slot3[slot7], slot8)
	end

	slot4 = getProxy(FleetProxy)

	slot4:updateActivityFleet(slot0.actId, slot3[#slot3], TypedFleet.New(setmetatable({
		id = slot3[#slot3]
	}, {
		__index = slot2[#slot2]:SeparateOut()
	})))
	getProxy(FleetProxy):commitActivityFleet(slot0.actId)
end

slot0_0.IsFleetsEmpty = function(slot0)
	return getProxy(FleetProxy):IsBossRushFleetsEmpty(slot0.actId, slot0:GetFleetIds())
end

slot0_0.GetExpeditionIds = function(slot0)
	return slot0:getConfig("expedition_id")
end

slot0_0.GetFleetIds = function(slot0)
	if slot0.fleetIds then
		return slot0.fleetIds
	end

	slot0.fleetIds = slot0.StaticCalculateFleetIds(slot0.id, #slot0:GetExpeditionIds())

	return slot0.fleetIds
end

slot0_0.GetModeFleetIDs = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:GetFleetIds()
	slot3, slot4 = nil

	if slot1 == slot0_0.MODE.SINGLE then
		slot3 = {
			slot2[1]
		}
		slot4 = {
			slot2[#slot2]
		}
	elseif slot1 == slot0_0.MODE.MULTIPLE then
		slot3 = underscore.rest(slot2)
		slot4 = {
			table.remove(slot3)
		}
	else
		assert(false)
	end

	return slot3, slot4
end

slot0_0.GetStageFleets = function(slot0, slot1, slot2)
	slot3, slot4 = slot0:GetModeFleetIDs(slot1)

	return slot3[slot2] or slot3[1], slot4[1]
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetPreSeriesId = function(slot0)
	return slot0:getConfig("pre_chapter")
end

slot0_0.IsUnlock = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetPreSeriesId()

	return slot2 == 0 or slot1:HasPassSeries(slot2)
end

slot0_0.GetSeriesCode = function(slot0)
	return slot0:getConfig("chapter_name")
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetLimitations = function(slot0)
	return slot0:getConfig("limitation")
end

slot0_0.GetOilCost = function(slot0)
	return slot0:getConfig("oil")
end

slot0_0.GetDescription = function(slot0)
	return slot0:getConfig("profiles")
end

slot0_0.IsSingleFight = function(slot0)
	return slot0:getConfig("whether_singlefight") == 1
end

slot0_0.GetBossIcons = function(slot0)
	return slot0:getConfig("boss_icon")
end

slot0_0.GetPassAwards = function(slot0)
	return slot0:getConfig("pass_awards_display")
end

slot0_0.GetAdditionalAwards = function(slot0)
	return slot0:getConfig("additional_awards_display")
end

slot0_0.GetDefeatStories = function(slot0)
	return slot0:getConfig("defeat_story")
end

slot0_0.GetDefeatStoriesCount = function(slot0)
	return slot0:getConfig("defeat_story_count")
end

slot0_0.GetMaxBonusCount = function(slot0)
	return slot0:getConfig("count")
end

slot0_0.GetOilLimit = function(slot0)
	return slot0:getConfig("use_oil_limit")
end

slot0_0.GetEXParamater = function(slot0)
	return slot0:getConfig("ex_count")
end

slot0_0.StaticCalculateFleetIds = function(slot0_1, slot1)
	assert(slot1 <= 10, "expedition List Too long")

	return underscore.map(_.range(0, slot1 + 1), function (slot0)
		return slot0_1 * 10 + slot0
	end)
end

return slot0_0
