slot0 = class("IslandAnimationAttachmentHelper")

slot0.ResolveId = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = pg.island_animation_attachments[slot1]

	if not slot2 or not slot0_1 then
		return slot1
	end

	slot3 = slot2.override

	if slot3 == "" or type(slot3) ~= "table" then
		return slot1
	end

	slot4 = function(slot0)
		local slot1
		if not slot0 or slot0 == "" then
			return false
		end

		slot1 = slot0_1.runtimeAnimatorController

		if not slot1 then
			return false
		end

		return string.gsub(slot1.name, "%(Clone%)$", "") == slot0
	end

	if type(slot3[1]) == "table" then
		for slot8, slot9 in ipairs(slot3) do
			if slot4(slot9[1]) then
				return slot9[2] or slot1
			end
		end
	elseif slot4(slot3[1]) then
		return slot3[2] or slot1
	end

	return slot1
end

return slot0
