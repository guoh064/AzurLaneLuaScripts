local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleCardPuzzleFormulas
slot3 = slot0_0.Battle.BattleConst
slot4_0 = class("BattleCardPuzzleSkillFire", slot0_0.Battle.BattleCardPuzzleSkillEffect)
slot0_0.Battle.BattleCardPuzzleSkillFire = slot4_0
slot4_0.__name = "BattleCardPuzzleSkillFire"

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1)

	slot0._weaponID = slot0._tempData.arg_list.weapon_id
	slot0._emitter = slot0._tempData.arg_list.emitter
	slot0._useSkin = slot0._tempData.arg_list.useSkin
	slot0._enhance = slot0._tempData.arg_list.enhance_formula
end

slot4_0.SetWeaponSkin = function(slot0, slot1)
	slot0._modelID = slot1
end

slot4_0.SkillEffectHandler = function(slot0_1)
	local slot1, slot2
	if slot0_1._weapon == nil then
		slot0_1._weapon = slot0_0.Battle.BattleDataFunction.CreateWeaponUnit(slot0_1._weaponID, slot0_1._caster)

		if slot0_1._modelID then
			slot0_1._weapon:SetModelID(slot0_1._modelID)
		elseif slot0_1._useSkin then
			slot1 = slot0_1._caster:GetPriorityWeaponSkin()

			if slot1 then
				slot0_1._weapon:SetModelID(slot1_0.GetEquipSkin(slot1))
			end
		end

		slot0_1._caster:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CREATE_TEMPORARY_WEAPON, {
			weapon = slot0_1._weapon
		}))
	end

	slot1 = function()
		slot0_1._weapon:Clear()
		slot0_1:Finale()
	end

	if slot0_1._enhance then
		slot0_1._weapon:SetCardPuzzleDamageEnhance(slot2_0.parseFormula(slot0_1._enhance, slot0_1:GetCardPuzzleComponent():GetAttrManager()))
	end

	slot0_1._weapon:updateMovementInfo()

	slot2 = slot0_1:GetTarget()

	if #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			slot0_1._weapon:SingleFire(slot7, slot0_1._emitter, slot1)
		end
	else
		slot0_1._weapon:SingleFire(nil, slot0_1._emitter, slot1)
	end
end

slot4_0.Clear = function(slot0)
	slot4_0.super.Clear(slot0)

	if slot0._weapon and not slot0._weapon:GetHost():IsAlive() then
		slot0._weapon:Clear()
	end
end

slot4_0.Interrupt = function(slot0)
	slot4_0.super.Interrupt(slot0)

	if slot0._weapon then
		slot0._weapon:Cease()
		slot0._weapon:Clear()
	end
end
