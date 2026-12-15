local slot1, slot2, slot0_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleTorpedoBullet
slot2 = slot0_0.Battle.BattleResourceManager
slot0_0.Battle.BattleTorpedoBullet = class("BattleTorpedoBullet", slot0_0.Battle.BattleBullet)
slot0_0.Battle.BattleTorpedoBullet.__name = "BattleTorpedoBullet"
slot3_0 = slot0_0.Battle.BattleTorpedoBullet

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.Dispose = function(slot0)
	if slot0._alert then
		slot0._alert:Dispose()
	end

	slot3_0.super.Dispose(slot0)
end

slot3_0.Advance = function(slot0)
	slot0._speed = slot0._speed * 2
end

slot3_0.GetZExtraOffset = function(slot0)
	return 0
end

slot3_0.MakeAlert = function(slot0, slot1)
	slot0._alert = slot0_0.Battle.TorAlert.New(slot1)

	slot0._alert:SetPosition(slot0._bulletData:GetPosition(), slot0._bulletData:GetYAngle())
end

slot3_0.Neutrailze = function(slot0)
	SetActive(slot0._go, false)
end
