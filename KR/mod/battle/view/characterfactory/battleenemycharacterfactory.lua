local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleEnemyCharacterFactory", slot0_0.Battle.BattleCharacterFactory)
slot0_0.Battle.BattleEnemyCharacterFactory = slot1_0
slot1_0.__name = "BattleEnemyCharacterFactory"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.HP_BAR_NAME = slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE
	slot0.ARROW_BAR_NAME = "EnemyArrowContainer/EnemyArrow"
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleEnemyCharacter.New()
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
		slot0_1:MakeArrowBar(slot1_1)
		slot1_1:UpdateDiveInvisible(true)
		slot1_1:UpdateCharacterForceDetected()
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

slot1_0.MakeArrowBar = function(slot0, slot1)
	slot1:AddArrowBar(slot0:GetArrowPool():GetArrow())
	slot1:UpdateArrowBarPosition()
end

slot1_0.GetArrowPool = function(slot0)
	return slot0_0.Battle.BattleArrowManager.GetInstance()
end

slot1_0.MakeBloodBar = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0:GetHPBarPool():GetHPBar(slot0.HP_BAR_NAME)
	slot4 = findTF(slot2, "type")

	if slot1:GetUnitData():GetTemplate().icon_type ~= 0 then
		slot5 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:GetUnitData():GetTemplate().icon_type))

		setImageSprite(slot4, slot5, true)
		setImageSprite(findTF(slot4, "type"), slot5, true)
		SetActive(slot4, true)
	else
		SetActive(slot4, false)
	end

	slot1:AddHPBar(slot2)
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
