local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleOpticalSightView = class("BattleOpticalSightView")
slot2_0 = slot0_0.Battle.BattleOpticalSightView
slot2_0.__name = "BattleOpticalSightView"
slot2_0.SIGHT_A = slot1.ChargeWeaponConfig.SIGHT_A
slot2_0.SIGHT_B = slot1.ChargeWeaponConfig.SIGHT_B
slot2_0.SIGHT_C = slot1.ChargeWeaponConfig.SIGHT_C

slot2_0.Ctor = function(slot0, slot1)
	slot0._sightTF = slot1:Find("Sight")
	slot0._rulerTF = slot1:Find("Ruler")
	slot0._cornerTF = slot1:Find("Corners")
	slot0._active = false
end

slot2_0.SetAreaBound = function(slot0, slot1, slot2)
	slot0._totalLeftBound = slot1
	slot0._totalRightBound = slot2
end

slot2_0.SetActive = function(slot0, slot1)
	slot0._active = slot1

	SetActive(slot0._sightTF, slot1)
	SetActive(slot0._rulerTF, slot1)
	SetActive(slot0._cornerTF, slot1)
end

slot2_0.Update = function(slot0)
	local slot2
	if not slot0._active then
		return
	end

	slot2 = slot0_0.Battle.BattleVariable.CameraPosToUICamera(Vector3.New(math.min(slot0._fleetVO:GetMotion():GetPos().x + slot2_0.SIGHT_C, slot0._totalRightBound), 0, 5 + slot0._fleetVO:GetMotion():GetPos().z))
	slot0._sightTF.position = slot2
	slot0._rulerTF.position = Vector3.New(0, slot2.y)
end

slot2_0.SetFleetVO = function(slot0, slot1)
	slot0._fleetVO = slot1
end

slot2_0.Dispose = function(slot0)
	slot0._sightTF = nil
	slot0._rulerTF = nil
	slot0._cornerTF = nil
	slot0._fleetVO = nil
end
