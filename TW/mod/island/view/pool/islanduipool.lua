local slot0_0
slot0_0 = class("IslandUIPool", import(".IslandObjectPool"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3, slot4)

	slot0.canDel = slot5
end

slot0_0.CanDelete = function(slot0)
	local slot2
	slot2 = slot0

	return slot0_0.super.CanDelete(slot2) and slot0.canDel
end

slot0_0.ActiveOrDisactiveItem = function(slot0, slot1, slot2)
	slot3 = GetOrAddComponent(slot1, typeof(CanvasGroup))
	slot3.alpha = slot2 and 1 or 0
	slot3.blocksRaycasts = slot2
end

return slot0_0
