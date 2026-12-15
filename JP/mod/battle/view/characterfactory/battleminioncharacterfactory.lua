local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleMinionCharacterFactory", slot0_0.Battle.BattleCharacterFactory)
slot0_0.Battle.BattleMinionCharacterFactory = slot1_0
slot1_0.__name = "BattleMinionCharacterFactory"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleMinionCharacter.New()
end

slot1_0.MakeModel = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = slot1_1:GetUnitData()

	slot3_1 = function(slot0)
		local slot1
		slot1_1:AddModel(slot0)

		slot1 = slot0_1:GetSceneMediator()

		slot1_1:CameraOrthogonal(slot0_0.Battle.BattleCameraUtil.GetInstance():GetCamera())
		slot1:AddEnemyCharacter(slot1_1)
		slot0_1:MakeUIComponentContainer(slot1_1)
		slot0_1:MakeFXContainer(slot1_1)
		slot0_1:MakePopNumPool(slot1_1)
		slot0_1:MakeBloodBar(slot1_1)
		slot0_1:MakeWaveFX(slot1_1)
		slot0_1:MakeSmokeFX(slot1_1)
		slot1_1:UpdateDiveInvisible(true)
		slot1_1:UpdateBlindInvisible()

		for slot6, slot7 in ipairs(slot2_1:GetTemplate().appear_fx) do
			slot1_1:AddFX(slot7)
		end

		if slot1_1:GetUnitData():GetAimBias() then
			slot0_1:MakeAimBiasBar(slot1_1)
		end
	end

	slot0_1:GetCharacterPool():InstCharacter(slot1_1:GetModleID(), function (slot0)
		slot3_1(slot0)
	end)
end

slot1_0.MakeBloodBar = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1:GetUnitData()
	slot3 = nil
	slot4 = slot0:GetHPBarPool():GetHPBar((slot2:GetIFF() ~= slot0_0.Battle.BattleConfig.FRIENDLY_CODE or slot0_0.Battle.BattleHPBarManager.HP_BAR_FRIENDLY) and slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE)
	slot5 = slot2:GetTemplate().icon_type
	slot6 = findTF(slot4, "type")

	if slot6 then
		SetActive(slot6, false)
	end

	slot1:AddHPBar(slot4)
	slot1:UpdateHPBarPosition()
end

slot1_0.MakeAimBiasBar = function(slot0, slot1)
	slot1:AddAimBiasBar(slot1._HPBarTf:Find("biasBar"))
	slot1:AddAimBiasFogFX()
end

slot1_0.MakeWaveFX = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetUnitData():GetTemplate().wave_fx

	if slot2 ~= "" then
		slot1:AddWaveFX(slot2)
	end
end

slot1_0.RemoveCharacter = function(slot0, slot1)
	slot0_0.Battle.BattleCameraUtil.GetInstance():StartShake(pg.shake_template[slot0_0.Battle.BattleConst.ShakeType.UNIT_DIE])
	slot1_0.super.RemoveCharacter(slot0, slot1)
end
