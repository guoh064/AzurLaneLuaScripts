local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourForce", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourForce = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourForce"

slot3_0.Ctor = function(slot0)
	slot0._moveEndTime = nil
	slot0._lastSpeed = nil
	slot0._speed = Vector3.zero
	slot0._targetIndex = 0

	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._route = slot1.route or {}
	slot0._moveEndTime = pg.TimeMgr.GetInstance():GetCombatTime()
	slot2 = slot0._unit:GetTemplate()
	slot3, slot4 = nil

	if #slot2.cld_data == 1 then
		slot3 = slot2.cld_data[1]
		slot4 = slot3
	elseif #slot2.cld_data == 2 then
		slot3, slot4 = unpack(slot2.cld_data)
	end

	slot5 = {
		slot0_0.Battle.BattleDataProxy.GetInstance():GetTotalBounds()
	}
	slot5[3] = slot5[3] + slot3
	slot5[4] = slot5[4] - slot3
	slot5[2] = slot5[2] + slot4
	slot5[1] = slot5[1] - slot4
	slot0._bounds = slot5
end

slot3_0.doBehaviour = function(slot0)
	local slot1, slot2
	slot1 = pg.TimeMgr.GetInstance():GetCombatTime()

	if slot0._moveEndTime and slot0._moveEndTime <= slot1 then
		slot0._targetIndex = slot0._targetIndex + 1
		slot0._moveEndTime = nil

		if slot0._lastSpeed then
			slot0._speed:Add(slot0._lastSpeed)

			slot0._lastSpeed = nil
		end

		slot2 = slot0._route[slot0._targetIndex]

		if slot2 then
			slot0._lastSpeed = Vector3(unpack(slot2)):Normalize() * slot2[4]
			slot0._moveEndTime = slot1 + slot2[5]
		end
	end

	slot0._unit._aoeData:SetPosition(slot0:UpdateAndRestrictPosition(slot0._unit._aoeData:GetPosition()))
	slot3_0.super.doBehaviour(slot0)
end

slot3_0.UpdateAndRestrictPosition = function(slot0, slot1)
	local slot2, slot3
	if slot0._speed:SqrMagnitude() < 0.01 then
		return slot1
	end

	slot2 = slot0._bounds
	slot3 = slot1 + slot0._speed

	if slot3.x < slot2[3] then
		slot0._speed.x = math.abs(slot0._speed.x)
		slot3.x = slot2[3] + math.abs(slot3.x - slot2[3])
	elseif slot2[4] < slot3.x then
		slot0._speed.x = -math.abs(slot0._speed.x)
		slot3.x = slot2[4] - math.abs(slot3.x - slot2[4])
	end

	if slot3.z < slot2[2] then
		slot0._speed.z = math.abs(slot0._speed.z)
		slot3.z = slot2[2] + math.abs(slot3.z - slot2[2])
	elseif slot2[1] < slot3.z then
		slot0._speed.z = -math.abs(slot0._speed.z)
		slot3.z = slot2[1] - math.abs(slot3.z - slot2[1])
	end

	return slot3
end

slot3_0.Dispose = function(slot0)
	slot3_0.super.Dispose(slot0)
	table.clear(slot0)
end
