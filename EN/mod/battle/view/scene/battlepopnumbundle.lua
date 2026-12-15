local slot1, slot2, slot0_0, slot3_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleUnitEvent
slot2 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattlePopNumManager
slot0_0.Battle.BattlePopNumBundle = class("BattlePopNumBundle")
slot0_0.Battle.BattlePopNumBundle.__name = "BattlePopNumBundle"
slot4_0 = slot0_0.Battle.BattlePopNumBundle
slot4_0.PRO = 0
slot4_0.SLIM = 1

slot4_0.Ctor = function(slot0, slot1, slot2)
	slot0.pool = slot1
	slot0._container = cloneTplTo(slot2.containerTpl, slot2.containerTpl.parent)
	slot0._bundleType = slot2.type
	slot0._score = slot2.score

	slot0:init()
end

slot4_0.InitPopScore = function(slot0, slot1)
	slot0._allPool[slot3_0.POP_SCORE] = slot0:generateTempPool(slot3_0.POP_SCORE, slot0._container, slot1, 1)
end

slot4_0.GetContainer = function(slot0)
	return slot0._container
end

slot4_0.init = function(slot0)
	local slot1
	slot0._allPool = {}
	slot1 = slot3_0.GetInstance():GetPopSkin()

	if slot0._score then
		slot0._allPool[slot3_0.POP_SCORE] = slot0:generateTempPool(slot3_0.POP_SCORE, slot0._container, slot1, 1)
	else
		slot0._allPool[slot3_0.POP_COMMON] = slot0:generateTempPool(slot3_0.POP_COMMON, slot0._container, slot1, 1)
		slot0._allPool[slot3_0.POP_CT_EXPLO] = slot0:generateTempPool(slot3_0.POP_CT_EXPLO, slot0._container, slot1, 0)
		slot0._allPool[slot3_0.POP_MISS] = slot0:generateTempPool(slot3_0.POP_MISS, slot0._container, slot1, 0)
		slot0._allPool[slot3_0.POP_NORMAL] = slot0:generateTempPool(slot3_0.POP_NORMAL, slot0._container, slot1, 0)
		slot0._allPool[slot3_0.POP_CT_NORMAL] = slot0:generateTempPool(slot3_0.POP_CT_NORMAL, slot0._container, slot1, 0)

		if slot0._bundleType == slot4_0.PRO then
			slot0._allPool[slot3_0.POP_UNBREAK] = slot0:generateTempPool(slot3_0.POP_UNBREAK, slot0._container, slot1, 1)
			slot0._allPool[slot3_0.POP_HEAL] = slot0:generateTempPool(slot3_0.POP_HEAL, slot0._container, slot1, 1)
			slot0._allPool[slot3_0.POP_EXPLO] = slot0:generateTempPool(slot3_0.POP_EXPLO, slot0._container, slot1, 0)
			slot0._allPool[slot3_0.POP_PIERCE] = slot0:generateTempPool(slot3_0.POP_PIERCE, slot0._container, slot1, 0)
			slot0._allPool[slot3_0.POP_CT_PIERCE] = slot0:generateTempPool(slot3_0.POP_CT_PIERCE, slot0._container, slot1, 0)
		end
	end
end

slot4_0.Clear = function(slot0)
	slot0.pool:Recycle(slot0)
end

slot4_0.GetPop = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot9
	slot6, slot7 = slot3_0.getType(slot1, slot2, slot3, slot5)
	slot9 = slot0._allPool[slot6]:GetObject()

	if slot6 ~= slot3_0.POP_MISS then
		slot9:SetText(slot4)
	end

	slot9:SetScale(slot7)

	return slot9
end

slot4_0.GetScorePop = function(slot0, slot1)
	local slot3
	slot3 = slot0._allPool[slot3_0.POP_SCORE]:GetObject()

	slot3:SetText(slot1)

	return slot3
end

slot4_0.generateTempPool = function(slot0, slot1, slot2, slot3, slot4)
	return pg.LuaObPool.New(slot0_0.Battle.BattlePopNum, {
		template = slot3.transform:Find(slot1).gameObject,
		parentTF = slot2,
		mgr = slot0
	}, slot4)
end

slot4_0.Init = function(slot0)
end

slot4_0.Recycle = function(slot0)
end

slot4_0.IsScorePop = function(slot0)
	return slot0._score
end

slot4_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0._allPool) do
		slot5:Dispose()
	end

	slot0._allPool = nil

	Object.Destroy(slot0._container.gameObject)

	slot0._container = nil
end
