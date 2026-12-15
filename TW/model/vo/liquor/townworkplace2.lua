local slot0_0
slot0_0 = class("TownWorkplace2", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	ROLE = 3,
	RATIO = 2,
	NUMBER = 1
}

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0.id = slot1
	slot0.configId = slot0.id
	slot0.startTime = slot2
	slot0.storedGold = 0
	slot0.gold_time_limit = pg.activity_town_2[ActivityConst.LiquorFloor_ACT_ID].gold_time_limit
end

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_town_work_level_2
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetGoldUnit = function(slot0)
	return slot0:GetType() == slot0_0.TYPE.NUMBER and slot0:GetTypeParam() or 0
end

slot0_0.GetGoldRatio = function(slot0)
	return slot0:GetType() == slot0_0.TYPE.UPPER and slot0:GetTypeParam() or 0
end

slot0_0.GetEffectStr = function(slot0)
	return slot0:GetType() == TownWorkplace2.TYPE.NUMBER and string.format("+%s/H", TownActivity2.GoldToShow(slot0:GetGoldUnit() * 3600)) or string.format("+%d%%", slot0:GetGoldRatio() / 100)
end

slot0_0.GetNextId = function(slot0_1)
	return underscore.detect(slot0_1:bindConfigTable().all, function (slot0)
		local slot1
		slot1 = slot0_1:bindConfigTable()[slot0]

		return slot1.group == slot0_1:GetGroup() and slot1.level == slot0_1:GetLevel() + 1
	end)
end

slot0_0.GetLastId = function(slot0_1)
	if slot0_1:GetLevel() == 0 then
		return nil
	end

	return underscore.detect(slot0_1:bindConfigTable().all, function (slot0)
		local slot1
		slot1 = slot0_1:bindConfigTable()[slot0]

		return slot1.group == slot0_1:GetGroup() and slot1.level == slot0_1:GetLevel() - 1
	end)
end

slot0_0.GetId = function(slot0)
	return slot0:getConfig("id")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("desc")
end

slot0_0.GetIcon = function(slot0)
	return slot0:getConfig("pic")
end

slot0_0.GetGroup = function(slot0)
	return slot0:getConfig("group")
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetLevel = function(slot0)
	return slot0:getConfig("level")
end

slot0_0.GetNeedTownLv = function(slot0)
	return slot0:getConfig("town_level")
end

slot0_0.GetTypeParam = function(slot0)
	return slot0:getConfig("type_param")
end

slot0_0.GetUpgrade = function(slot0)
	return slot0:getConfig("upgrade")
end

slot0_0.OnUpdateTime = function(slot0, slot1)
	slot0.storedGold = slot0:GetGoldUnit() * (slot1 - slot0.startTime)
end

slot0_0.GetStoredGold = function(slot0)
	return slot0.storedGold
end

slot0_0.ResetStartTime = function(slot0, slot1)
	slot0.startTime = slot1
	slot0.gold_time_limit = slot0.gold_time_limit - slot1

	return slot0:GetGoldUnit() * (slot1 - slot0.startTime)
end

slot0_0.OnStartTime = function(slot0)
	local slot2
	slot2 = pg.TimeMgr.GetInstance():GetServerTime() - slot0.startTime

	if slot0.gold_time_limit <= slot2 then
		slot2 = slot0.gold_time_limit
	end

	return slot0:GetGoldUnit() * slot2
end

return slot0_0
