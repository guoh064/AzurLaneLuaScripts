local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleBossCharacterFactory", slot0_0.Battle.BattleEnemyCharacterFactory)
slot0_0.Battle.BattleBossCharacterFactory = slot1_0
slot1_0.__name = "BattleBossCharacterFactory"
slot1_0.BOMB_FX_NAME = "Bossbomb"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.HP_BAR_NAME = "BossBarContainer/heroBlood"
	slot0.DUAL_BAR_NAME = {
		"BossBarContainer/heroBlood_ivory",
		"BossBarContainer/heroBlood_ebony"
	}
end

slot1_0.CreateCharacter = function(slot0, slot1)
	slot3 = slot0:MakeCharacter()

	slot3:SetFactory(slot0)
	slot3:SetUnitData(slot1.unit)
	slot3:SetBossData(slot1.bossData)
	slot0:MakeModel(slot3)
	slot0:MakeCastClock(slot3)
	slot0:MakeBarrierClock(slot3)

	return slot3
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleBossCharacter:New()
end

slot1_0.MakeBloodBar = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:GetSceneMediator()
	slot3 = slot1:GetBossIndex()

	if slot3 then
		slot1:AddHPBar(slot2:InstantiateCharacterComponent(slot0.DUAL_BAR_NAME[slot3]))
	else
		slot1:AddHPBar(slot2:InstantiateCharacterComponent(slot0.HP_BAR_NAME), true)
	end
end

slot1_0.MakeAimBiasBar = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetHPBarPool():GetHPBar(slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE).transform

	setActive(slot2:Find("bg"), false)
	setActive(slot2:Find("blood"), false)
	slot1:AddAimBiasBar(slot2)
	slot1:AddAimBiasFogFX()
end

slot1_0.RemoveCharacter = function(slot0, slot1)
	slot1_0.super.RemoveCharacter(slot0, slot1)
end
