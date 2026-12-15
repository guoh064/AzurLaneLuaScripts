local slot1, slot0_0
ys = ys or {}
slot0_0 = ys
slot1 = class("BattleDrops")
slot0_0.Battle.BattleDrops = slot1
slot1.__name = "BattleDrops"

slot1.Ctor = function(slot0, slot1)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)

	slot0._dropList = slot1
	slot0._resourceCount = 0
	slot0._itemCount = 0
end

slot1.CreateDrops = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot0._dropList[slot1]

	if slot3 ~= nil and #slot3 > 0 then
		slot2 = slot3[#slot3]
		slot3[#slot3] = nil
	end

	if slot2.resourceCount ~= nil then
		slot0._resourceCount = slot0._resourceCount + slot2.resourceCount
	end

	if slot2.itemCount ~= nil then
		slot0._itemCount = slot0._itemCount + slot2.itemCount
	end

	return slot2
end

slot1.GetDropped = function(slot0)
	return slot0._resourceCount, slot0._itemCount
end

slot1.Dispose = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end
