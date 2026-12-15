local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.VigilantAntiSubState = class("VigilantAntiSubState", slot0.Battle.IAntiSubState)
slot0.Battle.VigilantAntiSubState.__name = "VigilantAntiSubState"
slot1_0 = slot0.Battle.VigilantAntiSubState

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.OnVigilantEngage = function(slot0, slot1)
end

slot1_0.OnMineExplode = function(slot0, slot1)
end

slot1_0.OnSubmarinFloat = function(slot0, slot1)
end

slot1_0.OnHateChain = function(slot0, slot1)
	slot1:OnEngageState(true)
end

slot1_0.ToPreLevel = function(slot0, slot1)
	slot1:OnSuspiciousState()
end

slot1_0.GetWeaponUseable = function(slot0)
	return {}
end

slot1_0.CanDecay = function(slot0)
	return true
end

slot1_0.GetWarnMark = function(slot0)
	return 2
end

slot1_0.GetMeterSpeed = function(slot0)
	return 1.3
end

slot1_0.DecayDuration = function(slot0)
	return 2
end
