local slot1, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2_0 = singletonClass("BattlePopNumManager")
slot0_0.Battle.BattlePopNumManager = slot2_0
slot2_0.__name = "BattlePopNumManager"
slot2_0.CONTAINER_CHARACTER_HP = "HPTextCharacterContainer"
slot2_0.POP_SCORE = "score"
slot2_0.POP_MISS = "miss"
slot2_0.POP_HEAL = "heal"
slot2_0.POP_COMMON = "common"
slot2_0.POP_UNBREAK = "unbreak"
slot2_0.POP_NORMAL = "normal"
slot2_0.POP_EXPLO = "explo"
slot2_0.POP_PIERCE = "pierce"
slot2_0.POP_CT_NORMAL = "critical_normal"
slot2_0.POP_CT_EXPLO = "critical_explo"
slot2_0.POP_CT_PIERCE = "critical_pierce"
slot2_0.FontIndex = {
	slot2_0.POP_NORMAL,
	slot2_0.POP_PIERCE,
	slot2_0.POP_EXPLO,
	slot2_0.POP_UNBREAK
}
slot2_0.CTFontIndex = {
	slot2_0.POP_CT_NORMAL,
	slot2_0.POP_CT_PIERCE,
	slot2_0.POP_CT_EXPLO,
	slot2_0.POP_UNBREAK
}
slot2_0.AIR_UNIT_TYPE = {
	slot1.UnitType.AIRCRAFT_UNIT,
	slot1.UnitType.AIRFIGHTER_UNIT,
	slot1.UnitType.FUNNEL_UNIT,
	slot1.UnitType.UAV_UNIT
}

slot2_0.Ctor = function(slot0)
end

slot2_0.Init = function(slot0, slot1)
	slot0._allBundlePool = {}
	slot0._activeList = {}
	slot0._popSkin = slot1
end

slot2_0.GetPopSkin = function(slot0)
	return slot0._popSkin
end

slot2_0.InitialBundlePool = function(slot0, slot1)
	slot0._allBundlePool[slot0_0.Battle.BattlePopNumBundle.PRO] = pg.LuaObPool.New(slot0_0.Battle.BattlePopNumBundle, {
		containerTpl = slot1,
		type = slot0_0.Battle.BattlePopNumBundle.PRO
	}, 6)
	slot0._allBundlePool[slot0_0.Battle.BattlePopNumBundle.SLIM] = pg.LuaObPool.New(slot0_0.Battle.BattlePopNumBundle, {
		containerTpl = slot1,
		type = slot0_0.Battle.BattlePopNumBundle.SLIM
	}, 4)
end

slot2_0.InitialScorePool = function(slot0, slot1)
	slot0._allBundlePool[slot0_0.Battle.BattlePopNumBundle.PRO] = pg.LuaObPool.New(slot0_0.Battle.BattlePopNumBundle, {
		score = true,
		containerTpl = slot1,
		type = slot0_0.Battle.BattlePopNumBundle.PRO
	}, 1)
	slot0._allBundlePool[slot0_0.Battle.BattlePopNumBundle.SLIM] = pg.LuaObPool.New(slot0_0.Battle.BattlePopNumBundle, {
		score = true,
		containerTpl = slot1,
		type = slot0_0.Battle.BattlePopNumBundle.SLIM
	}, 2)
end

slot2_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._allBundlePool) do
		slot5:Dispose()
	end

	slot0._popSkin = nil
	slot0._activeList = {}
end

slot2_0.GetBundle = function(slot0, slot1)
	return slot0._allBundlePool[slot2_0.getBundleType(slot1)]:GetObject()
end

slot2_0.getType = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = 1
	slot5 = nil

	if slot0 and not slot2 then
		slot5 = slot2_0.POP_HEAL
	elseif slot2 then
		slot5 = slot2_0.POP_MISS
	elseif slot3 then
		slot6 = slot3[1]
		slot7 = slot3[2]
		slot5 = (not slot1 or slot2_0.CTFontIndex[slot6]) and slot2_0.FontIndex[slot6]
		slot4 = slot3[2]
	else
		slot5 = (not slot1 or slot2_0.POP_CT_EXPLO) and slot2_0.POP_COMMON
	end

	return slot5, slot4
end

slot2_0.getBundleType = function(slot0)
	local slot1
	slot1 = nil

	return (not table.contains(slot2_0.AIR_UNIT_TYPE, slot0) or slot0_0.Battle.BattlePopNumBundle.SLIM) and slot0_0.Battle.BattlePopNumBundle.PRO
end

slot2_0.generateTempPool = function(slot0, slot1, slot2, slot3, slot4)
	return pg.LuaObPool.New(slot0_0.Battle.BattlePopNum, {
		template = slot3.transform:Find(slot1).gameObject,
		parentTF = slot2,
		mgr = slot0
	}, slot4)
end

slot2_0.resetPopParent = function(slot0, slot1, slot2)
	slot1:UpdateInfo("parentTF", slot2)

	for slot6, slot7 in ipairs(slot1.list) do
		slot7:SetParent(slot2)
	end
end
