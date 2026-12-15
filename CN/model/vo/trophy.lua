local slot0_0
slot0_0 = class("Trophy", import(".BaseVO"))
slot0_0.INTAMACT_TYPE = 1043
slot0_0.COMPLEX_TROPHY_TYPE = 160
slot0_0.ALWAYS_SHOW = 0
slot0_0.ALWAYS_HIDE = 1
slot0_0.HIDE_BEFORE_UNLOCK = 2
slot0_0.COMING_SOON = 3

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot1.id
	slot0.subTrophyList = {}

	slot0:update(slot1)
end

slot0_0.generateDummyTrophy = function(slot0)
	return Trophy.New({
		timestamp = -1,
		progress = 0,
		id = slot0
	})
end

slot0_0.bindConfigTable = function(slot0)
	return pg.medal_template
end

slot0_0.update = function(slot0, slot1)
	slot0.progress = slot1.progress
	slot0.timestamp = slot1.timestamp
	slot0.new = slot1.new
end

slot0_0.isNew = function(slot0)
	return slot0.isNew == true
end

slot0_0.clearNew = function(slot0)
	slot0.isNew = nil
end

slot0_0.updateTimeStamp = function(slot0, slot1)
	if slot1 > 0 then
		slot0.isNew = true
	end

	slot0.timestamp = slot1
end

slot0_0.isComplexTrophy = function(slot0)
	return slot0:getConfig("target_type") == slot0.COMPLEX_TROPHY_TYPE
end

slot0_0.bindTrophys = function(slot0, slot1)
	slot0.subTrophyList[slot1.id] = slot1
end

slot0_0.getSubTrophy = function(slot0)
	return slot0.subTrophyList
end

slot0_0.getTargetID = function(slot0)
	return slot0:getConfig("target_id")
end

slot0_0.canClaimed = function(slot0)
	return slot0:getProgressRate() >= 1
end

slot0_0.isClaimed = function(slot0)
	return slot0.timestamp > 0
end

slot0_0.isDummy = function(slot0)
	return slot0.timestamp == -1
end

slot0_0.getProgressRate = function(slot0)
	slot1, slot2 = slot0:getProgress()

	return slot1 / slot2
end

slot0_0.getProgress = function(slot0)
	local slot1
	if slot0:isComplexTrophy() then
		slot1 = 0

		for slot5, slot6 in pairs(slot0.subTrophyList) do
			if slot6:isClaimed() then
				slot1 = slot1 + 1
			end
		end

		return slot1, slot0:getConfig("target_num")
	else
		return slot0.progress, slot0:getConfig("target_num")
	end
end

slot0_0.getHideType = function(slot0)
	return slot0:getConfig("hide")
end

slot0_0.isHide = function(slot0)
	local slot1
	slot1 = slot0:getConfig("hide")

	if slot1 == slot0_0.ALWAYS_HIDE then
		return true
	elseif slot1 == slot0_0.HIDE_BEFORE_UNLOCK and slot0.timestamp <= 0 then
		return true
	else
		return false
	end
end

slot0_0.isMaxLevel = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("next")
	slot2 = slot0:bindConfigTable()

	return slot1 == 0 or slot2[slot1] == nil
end

slot0_0.getTargetType = function(slot0)
	return slot0:getConfig("target_type")
end

slot0_0.isLoverLetter = function(slot0)
	return slot0.id > 1000000000
end

slot0_0.IsLoveLetterID = function(slot0)
	return slot0 > 1000000000
end

return slot0_0
