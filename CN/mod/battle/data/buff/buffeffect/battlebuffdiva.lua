local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffDiva", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffDiva = slot1_0
slot1_0.__name = "BattleBuffDiva"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.onInitGame = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.Battle.BattleDataProxy.GetInstance():GetBGMList()

	pg.BgmMgr.GetInstance():Push(BattleScene.__cname, slot3[math.random(#slot3)])
end

slot1_0.onTrigger = function(slot0)
	local slot1
	slot1 = slot0_0.Battle.BattleDataProxy.GetInstance():GetBGMList(true)

	pg.BgmMgr.GetInstance():Push(BattleScene.__cname, slot1[math.random(#slot1)])
end
