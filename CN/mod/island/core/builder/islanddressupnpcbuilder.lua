slot0 = class("IslandDressupNpcBuilder", import(".IslandNpcBuilder"))

slot0.GetModule = function(slot0, slot1, slot2)
	return IslandDressupNpcUnit.New(slot1, slot2)
end

slot0.LoadOtherPart = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot5_1
	slot5_1 = slot3.shipId

	if not slot5_1 or slot5_1 == 0 then
		slot4_1()

		return
	end

	seriesAsync({
		function (slot0)
			local slot2
			slot2 = IslandShipDressHelperNew.New(slot0_1.view:GetIsland())

			slot2_1:SetShipDressHelper(slot2)
			slot2:PreLoadShipDressupItem(slot1_1, slot5_1, slot0)
		end
	}, function ()
		existCall(slot4_1)
	end)
end

return slot0
