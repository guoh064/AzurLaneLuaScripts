local slot0_0, slot1_0, slot2_0
slot0_0 = class("IslandVisitorUnit", import(".IslandNavigableUnit"))
slot1_0 = 3
slot2_0 = 6

slot0_0.OnUpdate = function(slot0)
	if slot0.delayTime == 0 then
		return
	end

	if slot0.isSleeping then
		return
	end

	slot0:MoveHandle()
	slot0:AnimHandle()
end

slot0_0.OnStart = function(slot0)
	slot0.behaviourTreeOwner.graph.blackboard:SetVariableValue("playerId", tostring(slot0.id))
end

slot0_0.OnLaterAttach = function(slot0, slot1)
	slot0_0.super.OnLaterAttach(slot0, slot1)

	slot0.delayTime = 0
	slot0.syncData = nil
	slot0.animSpeed = 0
end

slot0_0.UpdateSyncData = function(slot0, slot1)
	slot0.syncData = slot1
	slot0.delayTime = IslandConst.SYNC_TIME_INTERVAL
end

slot0_0.Sleep = function(slot0)
	slot0.isSleeping = true
end

slot0_0.WakeUp = function(slot0)
	slot0.isSleeping = false
end

slot0_0.MoveHandle = function(slot0)
	local slot1, slot3
	slot1 = slot0.delayTime - Time.deltaTime
	slot2 = Time.deltaTime / slot0.delayTime
	slot3, slot4 = nil

	if slot1 > 0 then
		slot3 = Vector3.Lerp(slot0:GetPosition(), slot0.syncData.pos, slot2)
		slot4 = Quaternion.Lerp(slot0:GetRotation(), slot0:GetSyncDataRotation(), slot2)
		slot0.delayTime = slot1
	else
		slot3 = slot0.syncData.pos
		slot4 = slot0:GetSyncDataRotation()
		slot0.delayTime = 0
	end

	if Time.deltaTime > 0 then
		slot5 = (slot3 - slot0:GetPosition()) / Time.deltaTime
		slot0.speed = Vector2(slot5.x, slot5.z).magnitude
	end

	slot0:SetPosition(slot3)
	slot0:SetRotation(slot4)
end

slot0_0.AnimHandle = function(slot0)
	local slot1, slot3, slot8, slot9, slot10
	slot1 = slot0.speed
	slot1 = slot1 or 0

	if slot1 < 0.1 then
		slot1 = 0
	end

	slot0.animSpeed = Mathf.Lerp(slot0.animSpeed, slot1, (slot0.animSpeed < slot1 and slot1_0 or slot2_0) * Time.deltaTime)
	slot3 = slot0:GetAnimator()

	slot3:SetFloat(IslandConst.SPEED_FLAG_HASH, slot0.animSpeed)

	for slot7 = 1, slot3.layerCount do
		slot8 = slot7 - 1

		if not slot3:IsInTransition(slot8) then
			slot9 = slot0.syncData.status[slot7]
			slot10 = slot3:GetCurrentAnimatorStateInfo(slot8)

			if slot9 and slot10.shortNameHash ~= slot9 then
				slot3:CrossFadeInFixedTime(slot9, 0.25, slot8)
			end
		end
	end
end

slot0_0.GetSyncDataRotation = function(slot0)
	return slot0.syncData.dir
end

slot0_0.GetPosition = function(slot0)
	return slot0._go.transform.position
end

slot0_0.GetRotation = function(slot0)
	return slot0._go.transform.rotation
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0._go.transform.position = slot1
end

slot0_0.SetRotation = function(slot0, slot1)
	slot0._go.transform.rotation = slot1
end

slot0_0.SetShipDressHelper = function(slot0, slot1)
	slot0.shipDressHelper = slot1
end

slot0_0.OnDetach = function(slot0)
	if slot0.shipDressHelper then
		slot0.shipDressHelper:Destroy()
	end
end

slot0_0.OnChangeDress = function(slot0, slot1)
	for slot5, slot6 in pairs(slot1) do
		if slot6.changedDressColorId then
			if not slot6.changeedDressId then
				slot0.shipDressHelper:ChangeCommanderPartColor(slot5, slot6.changedDressColorId)
			else
				slot0.shipDressHelper:ChangeDressByType(slot5, {
					id = slot6.changeedDressId,
					colorId = slot6.changedDressColorId
				})
			end
		end
	end
end

return slot0_0
