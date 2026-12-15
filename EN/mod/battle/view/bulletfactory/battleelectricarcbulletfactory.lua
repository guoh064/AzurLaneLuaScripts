local slot0, slot1, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot2_0 = slot0.Battle.BattleConst.AircraftUnitType
slot3_0 = slot0.Battle.BattleConst.CharacterUnitType
slot0.Battle.BattleElectricArcBulletFactory = singletonClass("BattleElectricArcBulletFactory", slot0.Battle.BattleBulletFactory)
slot0.Battle.BattleElectricArcBulletFactory.__name = "BattleElectricArcBulletFactory"
slot4_0 = slot0.Battle.BattleElectricArcBulletFactory

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)
end

slot4_0.CreateBullet = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot10
	slot0:PlayFireFX(slot1, slot2, slot3, slot4, slot5, nil)

	slot6 = slot2:GetDirectHitUnit()

	if slot6 == nil then
		return
	end

	slot7 = slot6:GetUniqueID()
	slot8 = slot6:GetUnitType()
	slot9 = nil

	if table.contains(slot2_0, slot8) then
		slot9 = slot4_0.GetSceneMediator():GetAircraft(slot7)
	elseif table.contains(slot3_0, slot8) then
		slot9 = slot4_0.GetSceneMediator():GetCharacter(slot7)
	end

	if slot9 then
		slot9:AddFX(slot2:GetTemplate().hit_fx)
		slot0:GetDataProxy():HandleDamage(slot2, slot6)

		slot10 = slot2:GetWeapon():GetHost()

		if slot10 then
			slot0:GetSceneMediator():AddArcEffect(slot2:GetTemplate().modle_ID, slot0:GetSceneMediator():GetCharacter(slot10:GetUniqueID()), slot6, slot2:GetWeapon():GetTemplateData().spawn_bound)
		end
	end
end
