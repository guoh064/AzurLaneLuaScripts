local slot0_0
slot0_0 = class("IslandFollowNpcUnit", import(".IslandDressupNpcUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.randomizer = slot2.randomizer
end

slot0_0.OnInit = function(slot0, slot1, slot2)
	slot0_0.super.OnInit(slot0, slot1, slot2)
	slot0:WarpAgent()
end

slot0_0.ResetPosition = function(slot0)
	slot0._go.transform.eulerAngles = slot0.rotation
	slot0._go.transform.position = slot0:GetNavPosition()
end

slot0_0.GetNavPosition = function(slot0)
	local slot5, slot6, slot7
	for slot4 = 1, 100 do
		slot5 = IslandCalcUtil.GetRandomPointInSector(slot0.position, -slot0._go.transform.forward, 3, 270)
		slot6 = IslandHelper.IsPointInWalkableArea(slot5, 0.2)

		if slot6 then
			return slot5
		end

		slot7 = IslandHelper.SampleWalkablPosition(slot5, 2)

		if slot6 and slot7 ~= slot5 then
			return slot7
		end
	end

	return IslandHelper.SampleWalkablPosition(slot0.position, slot0.position.y * 1.1)
end

slot0_0.OnAttach = function(slot0, slot1)
	slot0_0.super.OnAttach(slot0, slot1)
	slot0:UpdateBtRandomizer()
	slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("following", true)
end

slot0_0.UpdateBtRandomizer = function(slot0)
	slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("randomizer", slot0.randomizer)
end

slot0_0.SetBtRandomizer = function(slot0)
	slot0:StopBt()

	slot0.randomizer = true

	slot0:UpdateBtRandomizer()
	slot0:RestartBt()
end

slot0_0.DoExitHandle = function(slot0)
	slot0.isExiting = true

	slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("following", false)
end

slot0_0.IsExitState = function(slot0)
	return slot0.isExiting
end

return slot0_0
