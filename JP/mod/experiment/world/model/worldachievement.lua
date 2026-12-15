slot0 = class("WorldAchievement", import("...BaseEntity"))
slot0.Fields = {
	triggers = "table",
	id = "number",
	config = "table"
}

slot0.Setup = function(slot0, slot1)
	local slot2
	slot0.id = slot1
	slot0.config = pg.world_target_data[slot0.id]

	assert(slot0.config, "world_target_data not exist: " .. slot0.id)

	slot2 = {}

	for slot6, slot7 in ipairs(slot0.config.condition) do
		slot8 = WorldTrigger.New()

		slot8:Setup(slot7[1])

		slot8.progress = 0
		slot8.maxProgress = slot7[2]
		slot8.desc = slot0.config.condition_text[slot6]

		table.insert(slot2, slot8)
	end

	slot0.triggers = slot2
end

slot0.NetUpdate = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = nil
	slot3_1 = {}

	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0_1:GetTrigger(slot0.trigger_id)

		assert(slot1, "can not find trigger: " .. slot0.trigger_id)

		if slot1 then
			slot1.progress = slot0.count

			if not slot1:IsAchieved() and slot1:IsAchieved() then
				if #slot0_1.triggers > 1 then
					table.insert(slot3_1, slot1:GetDesc())
				end

				if slot0_1:IsAchieved() then
					slot2_1 = slot0_1
				end
			end
		end
	end)

	return slot3_1, slot2_1
end

slot0.GetTrigger = function(slot0, slot1_1)
	return _.detect(slot0.triggers, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0.GetTriggers = function(slot0)
	return slot0.triggers
end

slot0.IsAchieved = function(slot0)
	return _.all(slot0.triggers, function (slot0)
		return slot0:IsAchieved()
	end)
end

slot0.GetProgress = function(slot0)
	if #slot0.triggers > 1 then
		return _.reduce(slot0.triggers, 0, function (slot0, slot1)
			return slot0 + (slot1:IsAchieved() and 1 or 0)
		end)
	else
		return slot0.triggers[1]:GetProgress()
	end
end

slot0.GetMaxProgress = function(slot0)
	if #slot0.triggers > 1 then
		return #slot0.triggers
	else
		return slot0.triggers[1]:GetMaxProgress()
	end
end

return slot0
