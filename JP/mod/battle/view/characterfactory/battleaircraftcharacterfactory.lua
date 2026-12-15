local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = singletonClass("BattleAircraftCharacterFactory", slot0_0.Battle.BattleCharacterFactory)
slot0_0.Battle.BattleAircraftCharacterFactory = slot2_0
slot2_0.__name = "BattleAircraftCharacterFactory"
slot2_0.BOMB_FX_NAME = "feijibaozha"

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.MakeCharacter = function(slot0)
	return slot0_0.Battle.BattleAircraftCharacter.New()
end

slot2_0.MakeModel = function(slot0_1, slot1_1)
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
		slot0_1:MakeShadow(slot1_1)

		if slot1_1:GetUnitData():GetIFF() == slot1_0.FOE_CODE then
			slot0_1:MakePopNumPool(slot1_1)
			slot0_1:MakeBloodBar(slot1_1)
		end
	end

	slot0_1:GetCharacterPool():InstAirCharacter(slot1_1:GetModleID(), function (slot0)
		slot2_1(slot0)
	end)
end

slot2_0.MakeBloodBar = function(slot0, slot1)
	local slot2
	slot2 = nil

	slot1:AddHPBar((not slot1:GetUnitData():IsPlayerAircraft() or slot0:GetHPBarPool():GetHPBar(slot0_0.Battle.BattleHPBarManager.HP_BAR_FRIENDLY)) and slot0:GetHPBarPool():GetHPBar(slot0_0.Battle.BattleHPBarManager.HP_BAR_FOE))
	slot1:UpdateHPBarPosition()
end

slot2_0.SetHPBarWidth = function(slot0, slot1, slot2)
	local slot6
	slot3 = 40
	slot4 = slot1.transform
	slot4.sizeDelta = Vector2(slot3, slot4.rect.height)
	slot6 = slot4:Find("blood").transform
	slot6.sizeDelta = Vector2(slot3 - slot2 or 0, slot6.rect.height)
end

slot2_0.MakeShadow = function(slot0, slot1)
	slot1:AddShadow()
	slot1:UpdateShadow()
end
