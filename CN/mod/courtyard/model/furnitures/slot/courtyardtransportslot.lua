local slot0_0
slot0_0 = class("CourtYardTransportSlot", import(".CourtYardFurnitureBaseSlot"))

slot0_0.OnInit = function(slot0, slot1)
	slot0.name = slot1[1][1]
	slot0.defaultAction = slot1[1][2]
	slot0.actions = {}

	for slot5, slot6 in ipairs(slot1[2]) do
		table.insert(slot0.actions, {
			userAction = slot6[1],
			ownerAction = slot6[2],
			time = slot6[3]
		})
	end

	slot0.animators = {}
end

slot0_0.SetAnimators = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		table.insert(slot0.animators, {
			key = slot0.id .. "_" .. slot5,
			value = slot6
		})
	end
end

slot0_0.GetSpineDefaultAction = function(slot0)
	return slot0.defaultAction
end

slot0_0.OnAwake = function(slot0)
	slot0.animatorIndex = slot0.index
end

slot0_0.OnStart = function(slot0_1)
	local slot1
	slot1 = slot0_1.actions[slot0_1.index]

	slot0_1.user:UpdateInteraction({
		action = slot1.userAction,
		slot = slot0_1
	})
	slot0_1.owner:UpdateInteraction({
		action = slot1.ownerAction,
		slot = slot0_1
	})
	Timer.New(function ()
		slot0_1:End()
	end, slot1.time, 1):Start()
end

slot0_0.Occupy = function(slot0, slot1, slot2, slot3)
	slot0.index = 1

	slot0_0.super.Occupy(slot0, slot1, slot2, slot3)
end

slot0_0.Link = function(slot0, slot1, slot2, slot3)
	slot0.index = 2

	slot0_0.super.Occupy(slot0, slot1, slot2, slot3)
end

slot0_0.IsFirstTime = function(slot0)
	return slot0.index == 1
end

return slot0_0
