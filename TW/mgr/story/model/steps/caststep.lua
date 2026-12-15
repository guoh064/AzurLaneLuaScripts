local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("CastStep", import(".StoryStep"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.layout = slot1.layout
	slot0.time = slot1.time or 5
	slot0.spacing = slot1.spacing or 35
end

slot0_0.GetMode = function(slot0)
	return Story.MODE_CAST
end

slot0_0.DataToLayout = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot9
	if slot1[1] == slot1_0 then
		slot2 = HXSet.hxLan(slot1[2])

		return {
			type = slot1_0,
			text = slot2
		}
	elseif slot1[1] == slot2_0 then
		slot2 = Vector2(slot1[3] or 0, slot1[4] or 0)

		return {
			type = slot2_0,
			path = slot1[2],
			size = slot2
		}
	elseif slot1[1] == slot3_0 then
		slot2 = {}
		slot3 = slot1[2]
		slot4 = slot0:ShouldReplacePlayer()

		for slot8 = 1, #slot3 do
			slot9 = slot3[slot8]

			if slot4 then
				slot9 = slot0:ReplacePlayerName(slot9)
			end

			if slot0:ShouldReplaceCar2026() then
				slot9 = slot0:ReplaceCar2026Name(slot9)
			end

			table.insert(slot2, HXSet.hxLan(slot9))
		end

		slot5 = {
			type = slot3_0,
			names = slot2,
			column = slot1[3] or 2,
			evenColumnColor = slot1[4] or "#c2c2c2"
		}

		return slot5
	elseif slot1[1] == slot4_0 then
		return {
			type = slot4_0
		}
	end
end

slot0_0.GetLayout = function(slot0)
	local slot1
	slot1 = {}
	slot2 = ipairs
	slot3 = slot0.layout or {}

	for slot5, slot6 in slot2(slot3) do
		table.insert(slot1, slot0:DataToLayout(slot6))
	end

	return slot1
end

slot0_0.GetSpacing = function(slot0)
	return slot0.spacing
end

slot0_0.GetPlayTime = function(slot0)
	return slot0.time
end

return slot0_0
