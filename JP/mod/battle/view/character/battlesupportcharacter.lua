local slot0, slot1, slot2_0, slot3_0, slot4_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConst
slot2_0 = slot0.Battle.BattleConfig
slot3_0 = slot0.Battle.BattleUnitEvent
slot0.Battle.BattleSupportCharacter = class("BattleSupportCharacter", slot0.Battle.BattleCharacter)
slot0.Battle.BattleSupportCharacter.__name = "BattleSupportCharacter"
slot4_0 = slot0.Battle.BattleSupportCharacter

slot4_0.Ctor = function(slot0)
	slot4_0.super.Ctor(slot0)

	slot0._preCastBound = false
end

slot4_0.RegisterWeaponListener = function(slot0, slot1)
	slot4_0.super.RegisterWeaponListener(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot3_0.WEAPON_PRE_CAST, slot0.onWeaponPreCast)
	slot1:RegisterEventListener(slot0, slot3_0.WEAPON_PRE_CAST_FINISH, slot0.onWeaponPrecastFinish)
end

slot4_0.UnregisterWeaponListener = function(slot0, slot1)
	slot4_0.super.UnregisterWeaponListener(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot3_0.WEAPON_PRE_CAST)
	slot1:UnregisterEventListener(slot0, slot3_0.WEAPON_PRE_CAST_FINISH)
end

slot4_0.Update = function(slot0)
end

slot4_0.UpdateHPBarPosition = function(slot0)
end

slot4_0.SpawnBullet = function(slot0, slot1, slot2, slot3, slot4)
	slot0._bulletFactoryList[slot1:GetTemplate().type]:CreateBullet(slot0._tf, slot1, slot0._unitData:GetPosition(), slot3, slot0._unitData:GetDirection())
end

slot4_0.AddFX = function(slot0, slot1, slot2, slot3, slot4)
	if slot4 then
		slot4()
	end
end

slot4_0.updateComponentVisible = function(slot0)
	local slot2, slot3, slot4
	if slot0._unitData:GetIFF() ~= slot2_0.FOE_CODE then
		return
	end

	slot2 = slot0._unitData:GetDiveDetected()
	slot3 = slot0._unitData
	slot4 = slot3
	slot3 = slot3.GetDiveInvisible(slot4)
	slot4 = slot0._unitData:GetExposed() and (not slot3 or not not slot2)

	SetActive(slot0._HPBarTf, slot4)
	SetActive(slot0._FXAttachPoint, slot4)
end

slot4_0.updateComponentDiveInvisible = function(slot0)
	local slot2, slot3
	slot2 = slot0._unitData:GetDiveInvisible()
	slot3 = nil
	slot3 = (slot0._unitData:GetDiveDetected() and slot0._unitData:GetIFF() == slot2_0.FOE_CODE or not slot2) and true or false

	SetActive(slot0._HPBarTf, slot3)
	SetActive(slot0._FXAttachPoint, slot3)
end

slot4_0.Dispose = function(slot0)
	slot0:AddShaderColor()
	slot4_0.super.Dispose(slot0)
end

slot4_0.GetModleID = function(slot0)
	return slot0._unitData:GetTemplate().prefab
end

slot4_0.OnAnimatorTrigger = function(slot0)
	slot0._unitData:CharacterActionTriggerCallback()
end

slot4_0.OnAnimatorEnd = function(slot0)
	slot0._unitData:CharacterActionEndCallback()
end

slot4_0.OnAnimatorStart = function(slot0)
	slot0._unitData:CharacterActionStartCallback()
end

slot4_0.UpdateAimBiasBar = function(slot0)
	local slot1
	slot4_0.super.UpdateAimBiasBar(slot0)

	if slot0._fogFx then
		slot1 = slot0:GetUnitData():GetAimBias():GetCurrentRate()
		slot0._fogFx.transform.localScale = Vector3(slot1, slot1, 1)
	end
end
