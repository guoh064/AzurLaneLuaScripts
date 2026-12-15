local slot0, slot1, slot2, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleUnitEvent
slot2 = slot0.Battle.BattleConfig
slot3_0 = class("BattleMainFleetCharacter", slot0.Battle.BattlePlayerCharacter)
slot0.Battle.BattleMainFleetCharacter = slot3_0
slot3_0.__name = "BattleMainFleetCharacter"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.Update = function(slot0)
	slot3_0.super.Update(slot0)
	slot0:UpdateArrowBarPosition()
end

slot3_0.AddArrowBar = function(slot0, slot1)
	slot3_0.super.AddArrowBar(slot0, slot1)
	setImageSprite(findTF(slot0._arrowBar, "icon"), LoadSprite("qicon/" .. slot0._unitData:GetTemplate().painting) or LoadSprite("heroicon/unknown"))
end

slot3_0.UpdateHPBarPosition = function(slot0)
	if not slot0._inViewArea then
		slot3_0.super.UpdateHPBarPosition(slot0)
	end
end

slot3_0.GetReferenceVector = function(slot0, slot1)
	if not slot0._inViewArea then
		return slot3_0.super.GetReferenceVector(slot0, slot1)
	else
		return slot0._arrowVector
	end
end
