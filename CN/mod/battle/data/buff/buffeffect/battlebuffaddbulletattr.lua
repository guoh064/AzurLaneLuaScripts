local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffAddBulletAttr = class("BattleBuffAddBulletAttr", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAddBulletAttr.__name = "BattleBuffAddBulletAttr"
slot1_0 = slot0_0.Battle.BattleBuffAddBulletAttr

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._attr = slot0._tempData.arg_list.attr
	slot0._number = slot0._tempData.arg_list.number
	slot0._rate = slot0._tempData.arg_list.rate or 10000
	slot0._bulletID = slot0._tempData.arg_list.bulletID
	slot0._weaponIndexList = slot0._tempData.arg_list.index
	slot0._numberBase = slot0._number
	slot0._displacementConvert = slot0._tempData.arg_list.displacement_convert
	slot0._displacementDynamic = slot0._tempData.arg_list.displacement_convert_dynamic
end

slot1_0.onStack = function(slot0, slot1, slot2)
	slot0._number = slot0._numberBase * slot2._stack
end

slot1_0.onBulletCreate = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:calcBulletAttr(slot3)
end

slot1_0.onInternalBulletCreate = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:calcBulletAttr(slot3)
end

slot1_0.onManualBulletCreate = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:calcBulletAttr(slot3)
end

slot1_0.onBulletCollideBefore = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:displacementConvert(slot3, slot1)
	slot0:calcBulletAttr(slot3)
end

slot1_0.onBombBulletBang = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:displacementConvert(slot3, slot1)
	slot0:calcBulletAttr(slot3)
end

slot1_0.onTorpedoBulletBang = function(slot0, slot1, slot2, slot3)
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot0:displacementConvert(slot3, slot1)
	slot0:calcBulletAttr(slot3)
end

slot1_0.displacementConvert = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3 = slot1._bullet

	if slot0._displacementConvert then
		slot4 = slot3:GetCurrentDistance()
		slot5 = slot0._displacementConvert.base
		slot6 = slot0._displacementConvert.rate
		slot7 = slot0._displacementConvert.max

		if slot6 > 0 then
			slot0._number = math.min(math.max(slot4 - slot5, 0) * slot6, slot7)
		elseif slot6 < 0 then
			slot0._number = math.min(math.max(0, slot7 + (slot4 - slot5) * slot6), slot7)
		elseif slot6 == 0 then
			slot0._number = 0
		end
	elseif slot0._displacementDynamic then
		slot5 = slot0._displacementDynamic.base
		slot6 = slot0._displacementDynamic.rate
		slot7 = slot0._displacementDynamic.max
		slot8 = slot0:getTargetList(slot2, slot0._displacementDynamic.check_caster, slot0._displacementDynamic)

		if slot8 and #slot8 > 0 then
			slot0._number = math.min(math.max(Vector3.Distance(slot8[1]:GetPosition(), slot3:GetPosition()) - slot5, 0) * slot6, slot7)
		else
			slot0._number = 0
		end
	end
end

slot1_0.calcBulletAttr = function(slot0, slot1)
	local slot2, slot3, slot4
	if slot0_0.Battle.BattleFormulas.IsHappen(slot0._rate) then
		slot2 = slot1._bullet
		slot3 = slot2:GetWeapon():GetEquipmentIndex()
		slot4 = false

		if not slot0._weaponIndexList then
			slot4 = true
		elseif #slot0._weaponIndexList == 0 and slot3 == nil then
			slot4 = true
		elseif table.contains(slot0._weaponIndexList, slot3) then
			slot4 = true
		end

		if slot4 then
			if slot0._bulletID then
				if slot2:GetTemplate().id == slot0._bulletID then
					slot0_0.Battle.BattleAttr.Increase(slot2, slot0._attr, slot0._number)
				end
			else
				slot0_0.Battle.BattleAttr.Increase(slot2, slot0._attr, slot0._number)
			end
		end
	end
end
