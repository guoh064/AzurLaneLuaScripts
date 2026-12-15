local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattlePlayerCharacterFactory", slot0_0.Battle.BattleCharacterFactory)
slot0_0.Battle.BattlePlayerCharacterFactory = slot1_0
slot1_0.__name = "BattlePlayerCharacterFactory"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.HP_BAR_NAME = slot0_0.Battle.BattleHPBarManager.HP_BAR_FRIENDLY
	slot0.CD_BAR_NAME = "CDBarContainer/chargeWeaponCD"
	slot0.CHARGE_AREA_NAME = "ChargeAreaContainer/ChargeArea"
	slot0.ARROW_BAR_NAME = "EnemyArrowContainer/MainArrow"
	slot0.SUB_ARROW_BAR = "EnemyArrowContainer/SubArrow"
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattlePlayerCharacter.New()
end

slot1_0.MakeModel = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = function(slot0)
		local slot1, slot2
		slot1_1:AddModel(slot0)

		slot1 = slot0_1:GetSceneMediator()

		slot1_1:CameraOrthogonal(slot0_0.Battle.BattleCameraUtil.GetInstance():GetCamera())
		slot1:AddPlayerCharacter(slot1_1)
		slot0_1:MakeUIComponentContainer(slot1_1)
		slot0_1:MakeFXContainer(slot1_1)
		slot0_1:MakePopNumPool(slot1_1)
		slot0_1:MakeBloodBar(slot1_1)
		slot0_1:MakeArrowBar(slot1_1)
		slot0_1:MakeWaveFX(slot1_1)
		slot0_1:MakeSmokeFX(slot1_1)
		slot0_1:MakeSkinOrbit(slot1_1)

		slot2 = slot1_1:GetUnitData()

		if slot2:GetCloak() then
			slot0_1:MakeCloakBar(slot1_1)
		end

		slot1_1:UpdateDiveInvisible()

		if #slot2:GetTorpedoList() > 0 then
			slot0_1:MakeTorpedoTrack(slot1_1)
		end

		if slot2:GetAimBias() and slot2:GetAimBias():GetHost() == slot2 then
			slot0_1:MakeAimBiasBar(slot1_1)
		end
	end

	slot0_1:GetCharacterPool():InstCharacter(slot1_1:GetModleID(), function (slot0)
		slot3_1(slot0)
	end)
end

slot1_0.MakeBloodBar = function(slot0, slot1)
	slot2 = slot0:GetHPBarPool():GetHPBar(slot0.HP_BAR_NAME)

	LuaHelper.SetTFChildActive(slot2.transform, "torpedoIcons", true)
	slot1:AddHPBar(slot2)
end

slot1_0.MakeAimBiasBar = function(slot0, slot1)
	slot1:AddAimBiasBar(slot1._HPBarTf:Find("biasBar"))
end

slot1_0.MakeShieldBar = function(slot0, slot1)
	slot1:AddShieldBar(slot1._HPBarTf:Find("shieldBar"))
end

slot1_0.MakeChargeArea = function(slot0, slot1)
	slot2 = slot0:GetSceneMediator():InstantiateCharacterComponent(slot0.CHARGE_AREA_NAME)
	slot2.transform.localEulerAngles = Vector3(60, 0, 0)

	slot1:AddChargeArea(slot2)
end

slot1_0.MakeTorpedoTrack = function(slot0, slot1)
	slot1:AddTorpedoTrack(slot0:GetFXPool():GetFX("SquareAlert", slot1:GetTf()))
end

slot1_0.RemoveCharacter = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetSceneMediator()

	if not slot2 or slot2 == slot0_0.Battle.BattleConst.UnitDeathReason.KILLED then
		slot0_0.Battle.BattleCameraUtil.GetInstance():StartShake(pg.shake_template[slot0_0.Battle.BattleConst.ShakeType.UNIT_DIE])
	end

	slot1_0.super.RemoveCharacter(slot0, slot1, slot2)
end
