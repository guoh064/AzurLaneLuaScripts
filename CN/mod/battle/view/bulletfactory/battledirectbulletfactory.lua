local slot0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst.AircraftUnitType
slot2_0 = slot0.Battle.BattleConst.CharacterUnitType
slot0.Battle.BattleDirectBulletFactory = singletonClass("BattleDirectBulletFactory", slot0.Battle.BattleBulletFactory)
slot0.Battle.BattleDirectBulletFactory.__name = "BattleDirectBulletFactory"
slot3_0 = slot0.Battle.BattleDirectBulletFactory

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.CreateBullet = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9
	slot0:PlayFireFX(slot1, slot2, slot3, slot4, slot5, nil)

	slot6 = slot2:GetDirectHitUnit()

	if slot6 == nil then
		return
	end

	slot7 = slot6:GetUniqueID()
	slot8 = slot6:GetUnitType()
	slot9 = nil

	if table.contains(slot1_0, slot8) then
		slot9 = slot3_0.GetSceneMediator():GetAircraft(slot7)
	elseif table.contains(slot2_0, slot8) then
		slot9 = slot3_0.GetSceneMediator():GetCharacter(slot7)
	end

	if slot9 then
		slot9:AddFX(slot2:GetTemplate().hit_fx)
		slot0:GetDataProxy():HandleDamage(slot2, slot6)
	end
end
