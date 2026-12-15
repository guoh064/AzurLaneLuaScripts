local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = singletonClass("BattleNPCCharacterFactory", slot0_0.Battle.BattleEnemyCharacterFactory)
slot0_0.Battle.BattleNPCCharacterFactory = slot1_0
slot1_0.__name = "BattleNPCCharacterFactory"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.HP_BAR_NAME = slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE
end

slot1_0.CreateCharacter = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1.extraInfo
	slot4 = slot0:MakeCharacter()

	slot4:SetFactory(slot0)
	slot4:SetUnitData(slot1.unit)

	if slot2.modleID then
		slot4:SetModleID(slot2.modleID)
	end

	if slot2.HPColor then
		slot4:SetHPColor(slot2.HPColor)
	end

	if slot2.isUnvisible then
		slot4:SetUnvisible()
	end

	slot0:MakeModel(slot4)

	return slot4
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

		for slot6, slot7 in ipairs(slot2_1:GetTemplate().appear_fx) do
			slot1_1:AddFX(slot7)
		end

		slot1_1:MakeVisible()
	end

	slot0_1:GetCharacterPool():InstCharacter(slot1_1:GetModleID(), function (slot0)
		slot3_1(slot0)
	end)
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleNPCCharacter.New()
end

slot1_0.MakeBloodBar = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0:GetHPBarPool():GetHPBar(slot0.HP_BAR_NAME)
	slot3 = slot2.transform
	slot4 = slot1:GetHPColor()

	if slot4 then
		slot3:Find("blood"):GetComponent(typeof(Image)).color = slot4
	end

	slot1:AddHPBar(slot2)
	slot1:UpdateHPBarPosition()
end
