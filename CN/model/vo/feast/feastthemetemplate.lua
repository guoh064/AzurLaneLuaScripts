local slot0_0
slot0_0 = class("FeastThemeTemplate", import("model.vo.NewBackYard.BackYardSelfThemeTemplate"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.mapSize = slot3
end

slot0_0.GetMapSize = function(slot0)
	return slot0.mapSize
end

return slot0_0
