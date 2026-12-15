local slot0, slot1, slot2, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleDataFunction
slot2 = slot0.Battle.BattleConst
slot3_0 = class("BattleCardPuzzleSkillMoveTo", slot0.Battle.BattleCardPuzzleSkillEffect)
slot0.Battle.BattleCardPuzzleSkillMoveTo = slot3_0
slot3_0.__name = "BattleCardPuzzleSkillMoveTo"

slot3_0.Ctor = function(slot0, slot1)
	slot3_0.super.Ctor(slot0, slot1)
end

slot3_0.HoldForInput = function(slot0)
	return false
end

slot3_0.SkillEffectHandler = function(slot0_1)
	local slot3
	slot3 = slot0_1:GetCardPuzzleComponent():TakeoverMovecontroller(slot0_1._card:GetInputPoint(), function ()
		slot0_1:Finale()
	end)
end

slot3_0.Finale = function(slot0)
	slot3_0.super.Finale(slot0)
	slot0:GetCardPuzzleComponent():ReturnMovecontroller()
end
