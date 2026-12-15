slot0 = class("IslandSystemDelegationUnitBuilder", import(".IslandSystemNpcBuilder"))

slot0.GetModule = function(slot0, slot1, slot2)
	return IslandSystemDelegationUnit.New(slot1, slot2)
end

slot0.SetTag = function(slot0, slot1)
	slot1.tag = IslandConst.TAG_NPC
end

slot0.AddComponents = function(slot0, slot1, slot2)
	slot3 = GetOrAddComponent(slot1, typeof(CharacterController))
	slot3.slopeLimit = 50
	slot3.stepOffset = 0.3
	slot3.stepOffset = 0.08
	slot3.minMoveDistance = 0
	slot3.height = 1.76
	slot3.stepOffset = 0.4
	slot3.center = Vector3(0, 0.96, 0)

	GetOrAddComponent(slot1, typeof(CharacterHandleController))
end

slot0.LoadOtherPart = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot6, slot5_1
	if slot3.type == IslandConst.UNIT_TYPE_SYSTEM_DELEAGTION_ANIMATION then
		slot4_1()

		return
	end

	slot5_1 = slot3.id
	slot6 = slot3.isChicken

	if slot5_1 == 1 or slot6 then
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
