local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.CalmAntiSubState = class("CalmAntiSubState", slot0.Battle.IAntiSubState)
slot0.Battle.CalmAntiSubState.__name = "CalmAntiSubState"
slot1_0 = slot0.Battle.CalmAntiSubState

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.OnVigilantEngage = function(slot0, slot1)
	slot1:OnVigilantState()
end

slot1_0.OnMineExplode = function(slot0, slot1)
	slot1:OnSuspiciousState()
end

slot1_0.OnSubmarinFloat = function(slot0, slot1)
	slot1:OnSuspiciousState()
end

slot1_0.OnHateChain = function(slot0, slot1)
	slot1:OnSuspiciousState()
end

slot1_0.ToPreLevel = function(slot0, slot1)
end

slot1_0.GetWeaponUseable = function(slot0)
	return {}
end

slot1_0.CanDecay = function(slot0)
	return false
end

slot1_0.GetWarnMark = function(slot0)
	return 0
end

slot1_0.GetMeterSpeed = function(slot0)
	return -1
end

slot1_0.DecayDuration = function(slot0)
	return 0
end
