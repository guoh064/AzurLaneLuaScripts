local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleConst
slot0_0.Battle.BattleHammerHeadWeaponUnit = class("BattleHammerHeadWeaponUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleHammerHeadWeaponUnit.__name = "BattleHammerHeadWeaponUnit"
slot3_0 = slot0_0.Battle.BattleHammerHeadWeaponUnit

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.DoAttack = function(slot0, slot1)
	local slot2, slot3
	if slot0._tmpData.bullet_ID[1] then
		slot2 = slot1_0.GetBulletTmpDataFromID(slot0._tmpData.bullet_ID[1]).type

		if slot2 == slot2_0.BulletType.DIRECT or slot2 == slot2_0.BulletType.ANTI_AIR or slot2 == slot2_0.BulletType.ANTI_SEA then
			slot3 = slot0:Spawn(slot0._tmpData.bullet_ID[1], slot1)

			slot3:SetDirectHitUnit(slot1)
			slot0:DispatchBulletEvent(slot3)
		else
			slot3_0.super.DoAttack(slot0, slot1)
			slot0._host:HandleDamageToDeath()

			return
		end
	end

	slot0_0.Battle.PlayBattleSFX(slot0._tmpData.fire_sfx)
	slot0:TriggerBuffOnFire()
	slot0:CheckAndShake()
	slot0._host:HandleDamageToDeath()
end
