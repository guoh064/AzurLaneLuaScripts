local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleMainFleetCharacterFactory = singletonClass("BattleMainFleetCharacterFactory", slot0_0.Battle.BattlePlayerCharacterFactory)
slot0_0.Battle.BattleMainFleetCharacterFactory.__name = "BattleMainFleetCharacterFactory"
slot1_0 = slot0_0.Battle.BattleMainFleetCharacterFactory

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0)

	slot0.ARROW_BAR_NAME = "EnemyArrowContainer/MainArrow"
end

slot1_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleMainFleetCharacter.New()
end

slot1_0.MakeModel = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = function(slot0)
		local slot1
		slot1_1:AddModel(slot0)

		slot1 = slot0_1:GetSceneMediator()

		slot1_1:CameraOrthogonal(slot0_0.Battle.BattleCameraUtil.GetInstance():GetCamera())
		slot1:AddPlayerCharacter(slot1_1)
		slot0_1:MakeUIComponentContainer(slot1_1)
		slot0_1:MakeFXContainer(slot1_1)
		slot0_1:MakePopNumPool(slot1_1)
		slot0_1:MakeBloodBar(slot1_1)
		slot0_1:MakeWaveFX(slot1_1)
		slot0_1:MakeSmokeFX(slot1_1)
		slot0_1:MakeArrowBar(slot1_1)
	end

	slot0_1:GetCharacterPool():InstCharacter(slot1_1:GetModleID(), function (slot0)
		slot3_1(slot0)
	end)
end
