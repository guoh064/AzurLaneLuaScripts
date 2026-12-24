local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleAirFighterCharacterFactory = singletonClass("BattleAirFighterCharacterFactory", slot0_0.Battle.BattleAircraftCharacterFactory)
slot0_0.Battle.BattleAirFighterCharacterFactory.__name = "BattleAirFighterCharacterFactory"

slot0_0.Battle.BattleAirFighterCharacterFactory.Ctor = function(slot0)
	slot0_0.Battle.BattleAirFighterCharacterFactory.super.Ctor(slot0)

	slot0.HP_BAR_NAME = slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE
end

slot0_0.Battle.BattleAirFighterCharacterFactory.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleAirFighterCharacter.New()
end

slot0_0.Battle.BattleAirFighterCharacterFactory.MakeModel = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = function(slot0)
		local slot1
		slot1_1:AddModel(slot0)
		slot1_1:InitWeapon()

		slot1 = slot0_1:GetSceneMediator()

		slot1_1:CameraOrthogonal(slot0_0.Battle.BattleCameraUtil.GetInstance():GetCamera())
		slot1:AddAirCraftCharacter(slot1_1)
		slot0_1:MakeUIComponentContainer(slot1_1)
		slot0_1:MakeFXContainer(slot1_1)
		slot0_1:MakePopNumPool(slot1_1)
		slot0_1:MakeBloodBar(slot1_1)
		slot0_1:MakeShadow(slot1_1)
		slot1_1:SyncStrikeState()
	end

	slot0_1:GetCharacterPool():InstAirCharacter(slot1_1:GetModleID(), function (slot0)
		slot2_1(slot0)
	end)
end

slot0_0.Battle.BattleAirFighterCharacterFactory.MakeBloodBar = function(slot0, slot1)
	slot2 = slot0:GetHPBarPool():GetHPBar(slot0.HP_BAR_NAME)

	slot1:AddHPBar(slot2)
	slot2:SetActive(false)
	slot1:UpdateHPBarPosition()
end
