local slot0, slot1_0, slot2_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst
slot0.Battle.EngageAntiSubState = class("EngageAntiSubState", slot0.Battle.IAntiSubState)
slot0.Battle.EngageAntiSubState.__name = "EngageAntiSubState"
slot2_0 = slot0.Battle.EngageAntiSubState

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.OnVigilantEngage = function(slot0, slot1)
end

slot2_0.OnMineExplode = function(slot0, slot1)
end

slot2_0.OnSubmarinFloat = function(slot0, slot1)
end

slot2_0.ToPreLevel = function(slot0, slot1)
	slot1:OnVigilantState()
end

slot2_0.OnHateChain = function(slot0)
end

slot2_0.GetWeaponUseable = function(slot0)
	return {
		slot1_0.OXY_STATE.FLOAT
	}
end

slot2_0.CanDecay = function(slot0)
	return true
end

slot2_0.GetWarnMark = function(slot0)
	return 3
end

slot2_0.GetMeterSpeed = function(slot0)
	return 5
end

slot2_0.DecayDuration = function(slot0)
	return 3
end
