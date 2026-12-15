local slot0_0, slot1_0
slot0_0 = class("IslandStrollUnitVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = pg.island_strollnpc[slot2]
	slot0.shipId = slot1

	slot0_0.super.Ctor(slot0, {
		name = "StrollNpc",
		id = slot2,
		type = IslandConst.UNIT_TYPE_STROLL,
		modelId = slot3 or slot4.unit_id,
		behaviourTree = slot0:GetDefaultBt(slot4),
		position = {
			0,
			0,
			0
		},
		rotation = {
			0,
			0,
			0
		},
		scale = {
			0,
			0,
			0
		}
	})

	slot0.config = slot4
	slot0.actionFeedback = nil
	slot0.skillActionFeedback = nil
end

slot0_0.GetShipId = function(slot0)
	return slot0.shipId
end

slot0_0.IsSameShip = function(slot0, slot1)
	return slot0.shipId == slot1
end

slot0_0.SetSkillActionFeedback = function(slot0, slot1)
	slot0.skillActionFeedback = slot1
end

slot0_0.ClearSkillActionFeedback = function(slot0)
	slot0.skillActionFeedback = nil
end

slot0_0.ExistSkillActionFeedback = function(slot0)
	return slot0.skillActionFeedback ~= nil
end

slot0_0.SetActionFeedback = function(slot0, slot1)
	slot0.actionFeedback = slot1
end

slot0_0.ExistActionFeedback = function(slot0)
	return slot0.actionFeedback ~= nil
end

slot0_0.ClearActionFeedback = function(slot0)
	slot0.actionFeedback = nil
end

slot0_0.GetGreetingFeedback = function(slot0)
	return slot0.actionFeedback or slot0.skillActionFeedback
end

slot0_0.ExistGreetingActionFeedback = function(slot0)
	return slot0:GetGreetingFeedback() ~= nil
end

slot0_0.ClearGreetingActionFeedback = function(slot0)
	slot0.actionFeedback = nil
	slot0.skillActionFeedback = nil
end

slot0_0.OnlySkillActionFeedback = function(slot0)
	return not slot0:ExistActionFeedback() and slot0:ExistSkillActionFeedback()
end

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		if pg.island_action_feedback[slot7].feedback_type == slot0 then
			table.insert(slot2, slot7)
		end
	end

	if #slot2 <= 0 then
		return nil
	end

	return slot2[math.random(1, #slot2)]
end

slot0_0.GetResponeAction = function(slot0, slot1)
	local slot2, slot5
	slot2 = slot0:GetGreetingFeedback()
	slot5 = pg.island_action[slot1].feedback_type

	if slot2 and slot2 == slot1 then
		return slot1_0(slot5, pg.island_action_feedback.get_id_list_by_condition[1]), true
	else
		return slot1_0(slot5, pg.island_action_feedback.get_id_list_by_condition[2]), false
	end
end

slot0_0.GetDefaultBt = function(slot0, slot1)
	if not slot1.behaviourTree or slot1.behaviourTree == "" then
		return "Island/NodeCanvas/Npc/StrollNpc"
	end

	return slot1.behaviourTree
end

slot0_0.GetDefaultPathId = function(slot0, slot1_1)
	local slot2, slot3
	slot3 = slot0.config.mapId
	slot2 = _.detect(slot3, function (slot0)
		return slot0[1] == slot1_1
	end)

	return slot2 and slot2[2]
end

slot0_0.SetPath = function(slot0, slot1, slot2)
	slot0.position = BuildVector3(slot2)
	slot0.pathId = slot1
end

slot0_0.GetPath = function(slot0)
	return slot0.pathId
end

return slot0_0
