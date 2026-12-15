local slot0_0
slot0_0 = class("IslandCustomerHudPanel", import("Mod.Island.Core.View.IslandBaseHudPanel"))

slot0_0.GetUIName = function(slot0)
	return "IslandCustomerHud"
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.hudImage = slot0_1._tf:Find("hudImage")
	slot0_1.unitPosition = pg.island_world_objects[slot0_1.unitId].param.position
	slot0_1.images = pg.island_set.island_manage_bubble_resource.key_value_varchar
	slot0_1.durations = pg.island_set.island_manage_bubble_duration.key_value_varchar
	slot0_1.cds = pg.island_set.island_manage_bubble_cd.key_value_varchar

	GetImageSpriteFromAtlasAsync(slot0_1.images[math.random(#slot0_1.images)], "", slot0_1.hudImage)

	slot0_1.timer = Timer.New(function ()
		slot0_1.active = not slot0_1.active

		if slot0_1.active then
			GetImageSpriteFromAtlasAsync(slot0_1.images[math.random(#slot0_1.images)], "", slot0_1.hudImage)

			slot0_1.timer.duration = math.random(slot0_1.durations[1], slot0_1.durations[2])
		else
			slot0_1.timer.duration = math.random(slot0_1.cds[1], slot0_1.cds[2])
		end
	end, math.random(slot0_1.durations[1], slot0_1.durations[2]), -1)

	slot0_1.timer:Start()
end

slot0_0.OnDispose = function(slot0)
	slot0.timer:Stop()

	slot0.timer = nil

	slot0_0.super.OnDispose(slot0)
end

return slot0_0
