local slot0_0
slot0_0 = class("BossRushStoryNode", import("model.vo.BaseVO"))
slot0_0.TRIGGER_TYPE = {
	HIDE_READED = 4,
	ANY_STORY_READED = 6,
	STORY_READED = 3,
	SERIES_PASSED = 2,
	PT_GOT = 1,
	STORY_BRANCH = 5
}
slot0_0.NODE_TYPE = {
	BATTLE = 3,
	LOCATION = 4,
	NORMAL = 1,
	EVENT = 2
}
slot0_0.REPEATABLE_KEY = "repeatable"

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_series_enemy_story
end

slot0_0.Ctor = function(slot0, slot1, ...)
	slot0_0.super.Ctor(slot0, slot1, ...)

	slot0.configId = slot0.id
end

slot0_0.GetTriggers = function(slot0)
	local slot2, slot4
	slot1 = function(slot0)
		if type(slot0) ~= "table" then
			return {}
		end

		return slot0
	end

	slot2 = slot1(slot0:getConfig("trigger_type"))
	slot3 = slot1(slot0:getConfig("trigger_value"))
	slot4 = {}

	for slot8 = 1, #slot2 do
		table.insert(slot4, {
			type = slot2[slot8],
			value = slot3[slot8]
		})
	end

	return slot4
end

slot0_0.IsActive = function(slot0_1, slot1_1, slot2_1)
	return underscore.all(slot0_1:GetTriggers(), function (slot0)
		return slot0_1:_IsActive(slot1_1, slot2_1, slot0)
	end)
end

slot0_0._IsActive = function(slot0_1, slot1_1, slot2_1, slot3_1)
	return switch(slot3_1.type, {
		[slot0_0.TRIGGER_TYPE.PT_GOT] = function ()
			return slot3_1.value <= slot2_1.data1
		end,
		[slot0_0.TRIGGER_TYPE.SERIES_PASSED] = function ()
			return BossRushSeriesData.New({
				id = slot3_1.value,
				actId = slot1_1.id
			}):IsUnlock(slot1_1)
		end,
		[slot0_0.TRIGGER_TYPE.STORY_READED] = function ()
			return slot0_0.New({
				id = slot3_1.value
			}):IsReaded()
		end,
		[slot0_0.TRIGGER_TYPE.HIDE_READED] = function ()
			return not slot0_0.New({
				id = slot3_1.value
			}):IsReaded()
		end,
		[slot0_0.TRIGGER_TYPE.STORY_BRANCH] = function ()
			return slot0_1:IsActiveBranchType(slot1_1.id, slot3_1.value)
		end,
		[slot0_0.TRIGGER_TYPE.ANY_STORY_READED] = function ()
			return underscore.any(slot3_1.value, function (slot0)
				return slot0_0.New({
					id = slot0
				}):IsReaded()
			end)
		end
	}, function ()
		return false
	end)
end

slot0_0.IsReaded = function(slot0)
	local slot1
	slot1 = slot0:GetStory()

	if slot1 and slot1 ~= "" then
		return tobool(pg.NewStoryMgr.GetInstance():IsPlayed(slot1))
	else
		return true
	end
end

slot0_0.IsActiveBranchType = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot7
	slot3 = slot2[1]
	slot4 = slot2[2]
	slot5 = slot2[3]

	if not slot0_0.New({
		id = slot3
	}):IsReaded() then
		return false
	end

	if underscore.any(slot5, function (slot0)
		return not slot0_0.New({
			id = slot0
		}):IsReaded()
	end) then
		return true
	end

	slot7 = slot0_0.GetLocalBranchFlag(slot1, slot3)

	return slot7 == 0 or slot7 == slot4
end

slot0_0.IsLockBranchType = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1:GetTriggers()

	if underscore.all(slot3, function (slot0)
		return slot0.type ~= slot0_0.TRIGGER_TYPE.STORY_BRANCH
	end) then
		return false
	end

	return underscore.all(slot3, function (slot0)
		if slot0.type == slot0_0.TRIGGER_TYPE.STORY_BRANCH then
			if not slot0_0.New({
				id = slot0.value[1]
			}):IsReaded() then
				return false
			end

			return not slot0_0:IsActiveBranchType(slot1_1.id, slot0.value)
		else
			return slot0_1:_IsActive(slot1_1, slot2_1, slot0)
		end
	end)
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetIconName = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetStory = function(slot0)
	return slot0:getConfig("story")
end

slot0_0.GetActiveLink = function(slot0)
	return slot0:getConfig("line")
end

slot0_0.GetCleanBG = function(slot0)
	return noEmptyStr(slot0:getConfig("change_background"))
end

slot0_0.GetCleanBGM = function(slot0)
	return noEmptyStr(slot0:getConfig("change_bgm"))
end

slot0_0.GetCleanAnimator = function(slot0)
	return noEmptyStr(slot0:getConfig("change_prefab"))
end

slot0_0.GetParams = function(slot0, slot1)
	local slot2
	slot2 = noEmptyStr(slot0:getConfig("params"))

	if not slot2 then
		return nil
	end

	for slot6, slot7 in ipairs(slot2) do
		if slot7[1] == slot1 then
			return slot7
		end
	end

	return nil
end

slot0_0.IsRecrew = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("label_key")

	if type(slot1) ~= "table" then
		return nil
	end

	slot2 = StoryStep.GetGlobalFlagKey(slot1.flagID) .. slot1.flagIndex

	if not PlayerPrefs.HasKey(slot2) then
		return nil
	end

	return PlayerPrefs.GetInt(slot2) > 0
end

slot0_0.GetBranchFlagKey = function(slot0, slot1)
	return string.format("BossRushStoryNode_BranchSel_%s_%s_%s", getProxy(PlayerProxy):getRawData().id, slot0, slot1)
end

slot0_0.GetLocalBranchFlag = function(slot0, slot1)
	return PlayerPrefs.GetInt(slot0_0.GetBranchFlagKey(slot0, slot1), 0)
end

slot0_0.SetLocalBranchFlag = function(slot0, slot1, slot2)
	PlayerPrefs.SetInt(slot0_0.GetBranchFlagKey(slot0, slot1), slot2)
	PlayerPrefs.Save()
end

return slot0_0
