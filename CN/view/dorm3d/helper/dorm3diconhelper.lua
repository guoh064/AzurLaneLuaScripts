local slot0_0
slot0_0 = class("Dorm3dIconHelper")
slot0_0.CAMERA_VOLUME = 1
slot0_0.CAMERA_FRAME = 2
slot0_0.DORM_STORY = 3

slot0_0.UpdateDorm3dIcon = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.Data2Config(slot1)

	GetImageSpriteFromAtlasAsync("weaponframes", slot2.frame, slot0)
	GetImageSpriteFromAtlasAsync(slot2.icon, "", slot0:Find("icon"))
	setText(slot0:Find("count/Text"), "x" .. slot2.count)
	setText(slot0:Find("name/Text"), slot2.name)
end

slot0_0.Data2Config = function(slot0_1)
	local slot1
	slot1 = switch(slot0_1[1], {
		[slot0_0.CAMERA_VOLUME] = function ()
			local slot0
			slot0 = pg.dorm3d_camera_volume_template[slot0_1[2]]

			return {
				name = slot0.name,
				icon = slot0.icon,
				rarity = slot0.rarity,
				desc = slot0.desc
			}
		end,
		[slot0_0.CAMERA_FRAME] = function ()
			local slot0
			slot0 = pg.dorm3d_camera_photo_frame[slot0_1[2]]

			return {
				name = slot0.name,
				icon = slot0.icon,
				rarity = slot0.rarity,
				desc = slot0.desc
			}
		end,
		[slot0_0.DORM_STORY] = function ()
			local slot0
			slot0 = pg.dorm3d_recall[slot0_1[2]]

			return {
				name = slot0.name,
				icon = "dorm3dicon/" .. slot0.image .. "_icon",
				rarity = slot0.rarity,
				desc = slot0.desc
			}
		end
	})
	slot1.frame = "dorm3d_" .. (slot1.rarity and ItemRarity.Rarity2Print(slot1.rarity) or "2")
	slot1.count = slot0_1[3]

	return slot1
end

slot0_0.SplitStory = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = nil

	for slot6, slot7 in pairs(slot0) do
		if slot7[1] ~= slot0_0.DORM_STORY then
			table.insert(slot1, slot7)
		else
			slot2 = slot7
		end
	end

	return slot1, slot2
end

return slot0_0
