local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = class("BattleSkillFire", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillFire = slot3_0
slot3_0.__name = "BattleSkillFire"

slot3_0.Ctor = function(slot0, slot1, slot2)
	slot3_0.super.Ctor(slot0, slot1, slot2)

	slot0._weaponID = slot0._tempData.arg_list.weapon_id
	slot0._emitter = slot0._tempData.arg_list.emitter
	slot0._useSkin = slot0._tempData.arg_list.useSkin
	slot0._equipIndex = slot0._tempData.arg_list.equip_index or -1
	slot0._atkAttrConvert = slot0._tempData.arg_list.attack_attribute_convert
end

slot3_0.SetWeaponSkin = function(slot0, slot1)
	slot0._modelID = slot1
end

slot3_0.IsFinaleEffect = function(slot0)
	return true
end

slot3_0.DoDataEffect = function(slot0_1, slot1, slot2)
	local slot3
	if slot0_1._weapon == nil then
		slot0_1._weapon = slot0_0.Battle.BattleDataFunction.CreateWeaponUnit(slot0_1._weaponID, slot1, nil, slot0_1._equipIndex)

		if BATTLE_DEBUG and (slot0_1._weapon:GetType() == slot2_0.EquipmentType.INTERCEPT_AIRCRAFT or slot0_1._weapon:GetType() == slot2_0.EquipmentType.STRIKE_AIRCRAFT) then
			slot0_1._weapon:GetATKAircraftList()
			slot0_1._weapon:GetDEFAircraftList()
		end

		if slot0_1._modelID then
			slot0_1._weapon:SetModelID(slot0_1._modelID)
		elseif slot0_1._useSkin then
			slot3 = slot1:GetPriorityWeaponSkin()

			if slot3 then
				slot0_1._weapon:SetModelID(slot1_0.GetEquipSkin(slot3))
			end
		end

		slot1:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CREATE_TEMPORARY_WEAPON, {
			weapon = slot0_1._weapon
		}))
	end

	slot3 = function()
		slot0_1._weapon:Clear()

		if slot0_1._finaleCallback then
			slot0_1._finaleCallback()
		end
	end

	if slot0_1._atkAttrConvert then
		slot0_1._weapon:SetAtkAttrTrasnform(slot0_1._atkAttrConvert.attr_type, slot0_1._atkAttrConvert.A, slot0_1._atkAttrConvert.B)
	end

	slot0_1._weapon:updateMovementInfo()
	slot0_1._weapon:SingleFire(slot2, slot0_1._emitter, slot3)
end

slot3_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:DoDataEffect(slot1)
end

slot3_0.Clear = function(slot0)
	slot3_0.super.Clear(slot0)

	if slot0._weapon and not slot0._weapon:GetHost():IsAlive() then
		slot0._weapon:Clear()
	end
end

slot3_0.Interrupt = function(slot0)
	slot3_0.super.Interrupt(slot0)

	if slot0._weapon then
		slot0._weapon:Cease()
		slot0._weapon:Clear()
	end
end

slot3_0.GetDamageSum = function(slot0)
	local slot1
	slot1 = 0

	if not slot0._weapon then
		slot1 = 0
	elseif slot0._weapon:GetType() == slot2_0.EquipmentType.INTERCEPT_AIRCRAFT or slot0._weapon:GetType() == slot2_0.EquipmentType.STRIKE_AIRCRAFT then
		for slot5, slot6 in ipairs(slot0._weapon:GetATKAircraftList()) do
			for slot11, slot12 in ipairs(slot6:GetWeapon()) do
				slot1 = slot1 + slot12:GetDamageSUM()
			end
		end
	else
		slot1 = slot0._weapon:GetDamageSUM()
	end

	return slot1
end
