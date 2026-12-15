slot0 = class("IslandVirtualInteractBuilder", import(".IslandItemInteractBuilder"))

slot0.GetModule = function(slot0, slot1, slot2)
	return IslandVirtualInteractUnit.New(slot1, slot2)
end

slot0.Load = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = nil

	table.insert(slot3, function (slot0)
		slot4_1 = GameObject.New("VirtualInteractUnit" .. slot1_1.id)

		slot0()
	end)
	table.insert(slot3, function (slot0)
		slot0_1:SetupBT(slot4_1, slot1_1:GetBehaviourTree(), slot0)
	end)
	seriesAsync(slot3, function ()
		slot2_1(slot4_1)
	end)
end

return slot0
