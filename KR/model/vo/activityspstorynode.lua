local slot0_0
slot0_0 = class("ActivitySpStoryNode", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_sp_story
end

slot0_0.NODE_TYPE = {
	OPTION_BRANCH = 3,
	UNRELEASED = 99,
	STORY = 1,
	BATTLE = 2
}

slot0_0.GetType = function(slot0)
	return slot0:getConfig("story_type")
end

slot0_0.GetStoryName = function(slot0)
	return slot0:getConfig("story")
end

slot0_0.GetDisplayName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetPreNodes = function(slot0)
	local slot1
	slot1 = slot0:getConfig("pre_event")

	if type(slot1) ~= "table" then
		return {}
	end

	return slot1
end

slot0_0.IsOptionNode = function(slot0)
	local slot2_1
	slot2_1 = nil

	_.each(slot0:GetUnlockConditions(), function (slot0)
		if slot0[1] == slot0_0.CONDITION.PRE_OPTION then
			slot2_1 = true
		end
	end)

	return slot2_1
end

slot0_0.GetPreEvent = function(slot0)
	local slot2
	slot2 = _.detect(slot0:GetUnlockConditions(), function (slot0)
		return slot0[1] == slot0_0.CONDITION.PRE_PASSED or slot0[1] == slot0_0.CONDITION.PRE_OPTION
	end)

	if slot2 and slot2[2] and slot2[2] > 0 then
		return slot2[2]
	end

	return 0
end

slot0_0.CONDITION = {
	TASK_FINISHED = 6,
	PRE_PASSED = 4,
	PRE_OPTION = 5,
	PASSCHAPTER = 2,
	PT = 3,
	TIME = 1
}

slot0_0.GetUnlockConditions = function(slot0)
	local slot1
	slot1 = slot0:getConfig("lock")

	if type(slot1) ~= "table" then
		return {}
	end

	return slot1
end

slot0_0.GetUnlockDesc = function(slot0)
	return slot0:getConfig("unlock_conditions")
end

slot0_0.GetCleanBG = function(slot0)
	return slot0:getConfig("change_background")
end

slot0_0.GetCleanBGM = function(slot0)
	return slot0:getConfig("change_bgm")
end

slot0_0.GetCleanAnimator = function(slot0)
	local slot1
	slot1 = slot0:getConfig("change_prefab")

	if slot1 == "" then
		slot1 = nil
	end

	return slot1
end

slot0_0.IsRecrew = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("label_key")

	if type(slot1) ~= "table" then
		return nil
	end

	slot2 = StoryStep.GetGlobalFlagKey(slot1.flagID) .. slot1.flagIndex

	if not PlayerPrefs.HasKey(slot2) then
		return false
	end

	return PlayerPrefs.GetInt(slot2) > 0
end

slot0_0.GetOptionBranchByStoryName = function(slot0, slot1_1)
	local slot2, slot3_1, slot4_1
	slot2 = pg.activity_sp_story
	slot3_1 = nil

	for slot7, slot8 in pairs(slot2) do
		local slot9_1
		slot9_1 = slot8.story

		if slot9_1 == slot0 then
			slot3_1 = slot7
		end
	end

	slot4_1 = nil

	for slot8, slot9_1 in pairs(slot2) do
		if slot9_1.lock then
			_.each(slot9_1.lock, function (slot0)
				if slot0[1] == slot0_0.CONDITION.PRE_OPTION and slot0[2] == slot3_1 and slot0[3] == slot1_1 then
					slot4_1 = slot9_1
				end
			end)
		end
	end

	return slot4_1
end

return slot0_0
