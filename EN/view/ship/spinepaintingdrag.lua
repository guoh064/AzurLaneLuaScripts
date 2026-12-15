local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("SpinePaintingDrag")
slot1_0 = "spine_painting_idle_init_"
slot2_0 = "spine_painting_skin_init_"
slot3_0 = "spine_painting_lite_"

slot0.SetPaintingInitIdle = function(slot0, slot1, slot2)
	PlayerPrefs.SetString(slot1_0 .. tostring(slot0) .. tostring(slot1), slot2)
end

slot0.GetPaintingInitIdle = function(slot0, slot1)
	local slot3
	slot3 = PlayerPrefs.GetString(slot1_0 .. tostring(slot0) .. tostring(slot1))

	if slot3 and #slot3 > 0 then
		return slot3
	end

	return nil
end

slot0.SetPaintingInitSkin = function(slot0, slot1, slot2)
	PlayerPrefs.SetString(slot2_0 .. tostring(slot0) .. tostring(slot1), slot2)
end

slot0.GetPaintingInitSkin = function(slot0, slot1)
	local slot3
	slot3 = PlayerPrefs.GetString(slot2_0 .. tostring(slot0) .. tostring(slot1))

	if slot3 and #slot3 > 0 then
		return slot3
	end

	return nil
end

slot0.SetPaintingLite = function(slot0, slot1, slot2)
	PlayerPrefs.SetFloat(slot3_0 .. tostring(slot0) .. "_" .. tostring(slot1), slot2)
end

slot0.GetPaintingLite = function(slot0, slot1)
	local slot3
	slot3 = PlayerPrefs.GetFloat(slot3_0 .. tostring(slot0) .. "_" .. tostring(slot1))

	if slot3 and slot3 >= 0 then
		return slot3
	end

	return 0.5
end

return slot0
