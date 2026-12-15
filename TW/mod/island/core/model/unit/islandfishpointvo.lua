local slot0_0
slot0_0 = class("IslandFishPointVO", import(".IslandUnitVO"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	local slot3
	slot3 = pg.island_world_objects[slot2]

	slot0_0.super.Ctor(slot0, {
		behaviourTree = "",
		id = slot1,
		name = "fishPoint" .. slot1,
		type = IslandConst.UNIT_TYPE_FISH_POINT,
		modelId = slot3.unitId,
		position = slot3.param.position,
		rotation = slot3.param.rotation,
		scale = {
			1,
			1,
			1
		}
	})
end

return slot0_0
