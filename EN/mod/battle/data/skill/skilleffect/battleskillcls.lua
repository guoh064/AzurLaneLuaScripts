local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleSkillCLS", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillCLS = slot1_0
slot1_0.__name = "BattleSkillCLS"
slot1_0.TYPE_BULLET = 1
slot1_0.TYPE_AIRCRAFT = 2
slot1_0.TYPE_MINION = 3
slot1_0.TYPE_AOE = 4

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1, lv)

	slot0._clsTypeList = slot0._tempData.arg_list.typeList or {}
end

slot1_0.DoDataEffect = function(slot0, slot1)
	slot0:doCls(slot1)
end

slot1_0.DoDataEffectWithoutTarget = function(slot0, slot1)
	slot0:doCls(slot1)
end

slot1_0.doCls = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot3 = slot1:GetIFF() * -1

	for slot7, slot8 in ipairs(slot0._clsTypeList) do
		if slot8 == slot1_0.TYPE_BULLET then
			slot2:CLSBullet(slot3)
		elseif slot8 == slot1_0.TYPE_AIRCRAFT then
			slot2:CLSAircraft(slot3)
		elseif slot8 == slot1_0.TYPE_MINION then
			slot2:CLSMinion()
		elseif slot8 == slot1_0.TYPE_AOE then
			slot2:CLSAOE()
		end
	end
end
