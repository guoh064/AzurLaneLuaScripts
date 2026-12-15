local slot0_0
slot0_0 = class("IslandSystemBuilder", import(".IslandGenericBuilder"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot3 or IslandConst.UNIT_LIST_SYSTEM)

	slot0.cls = slot2
end

slot0_0.LoadAsset = function(slot0, slot1, slot2)
	slot2(GameObject.New())
end

slot0_0.GetModule = function(slot0, slot1, slot2)
	return slot0.cls.New(slot1, slot2)
end

return slot0_0
