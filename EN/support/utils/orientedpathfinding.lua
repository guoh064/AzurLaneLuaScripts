local slot0_0, slot1_0
slot0_0 = class("OrientedPathFinding", PathFinding)
OrientedPathFinding = slot0_0

slot0_0.Find = function(slot0, slot1, slot2)
	slot1 = {
		row = slot1.row,
		column = slot1.column
	}
	slot2 = {
		row = slot2.row,
		column = slot2.column
	}

	if slot0.cells[slot1.row][slot1.column].priority < 0 or slot0.cells[slot2.row][slot2.column].priority < 0 then
		return 0, {}
	else
		return slot0:_Find(slot1, slot2)
	end
end

slot1_0 = {
	{
		1,
		0
	},
	{
		-1,
		0
	},
	{
		0,
		1
	},
	{
		0,
		-1
	}
}

slot0_0._Find = function(slot0_1, slot1, slot2)
	local slot4, slot8, slot9, slot20, slot3_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot0_0.PrioForbidden
	slot4 = {}
	slot5_1 = {
		slot1
	}
	slot6_1 = {}
	slot7_1 = {
		[slot1.row] = {
			[slot1.column] = {
				priority = 0,
				path = {}
			}
		}
	}

	while #slot5_1 > 0 do
		local slot8_1
		slot8_1 = table.remove(slot5_1, 1)

		if slot8_1.row == slot2.row and slot8_1.column == slot2.column then
			slot9 = slot7_1[slot8_1.row][slot8_1.column]
			slot3_1 = slot9.priority
			slot4 = slot9.path

			break
		end

		table.insert(slot6_1, slot8_1)
		_.each(slot1_0, function (slot0)
			local slot3, slot4, slot5, slot6, slot11, slot1_2
			slot1_2 = {
				row = slot8_1.row + slot0[1],
				column = slot8_1.column + slot0[2]
			}

			if not (_.any(slot5_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end) or _.any(slot6_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end)) and slot1_2.row >= 0 and slot1_2.row < slot0_1.rows and slot1_2.column >= 0 and slot1_2.column < slot0_1.columns and not slot0_0.IsDirectionForbidden(slot0_1.cells[slot8_1.row][slot8_1.column], slot0[1], slot0[2]) then
				slot3 = slot7_1[slot8_1.row][slot8_1.column]
				slot4 = slot3.priority + slot0_1.cells[slot1_2.row][slot1_2.column].priority

				if slot4 < slot0_0.PrioObstacle then
					slot5 = Clone(slot3)

					table.insert(slot5.path, slot1_2)

					slot5.priority = slot4
					slot7_1[slot1_2.row] = slot7_1[slot1_2.row] or {}
					slot7_1[slot1_2.row][slot1_2.column] = slot5
					slot6 = 0

					for slot10 = #slot5_1, 1, -1 do
						slot11 = slot5_1[slot10]

						if slot7_1[slot11.row][slot11.column].priority <= slot5.priority then
							slot6 = slot10

							break
						end
					end

					table.insert(slot5_1, slot6 + 1, slot1_2)
				else
					slot3_1 = math.min(slot3_1, slot4)
				end
			end
		end)
	end

	if slot0_0.PrioObstacle <= slot3_1 then
		slot8 = 1000000
		slot9 = slot0_0.PrioForbidden

		for slot13, slot14 in pairs(slot7_1) do
			for slot18, slot19 in pairs(slot14) do
				slot20 = math.abs(slot2.row - slot13) + math.abs(slot2.column - slot18)

				if slot8 > slot20 or slot20 == slot8 and slot19.priority < slot9 then
					slot8 = slot20
					slot9 = slot19.priority
					slot4 = slot19.path
				end
			end
		end
	end

	return slot3_1, slot4
end

slot0_0.IsDirectionForbidden = function(slot0, slot1, slot2)
	if slot0.forbiddens == ChapterConst.ForbiddenNone then
		return
	end

	slot3 = nil

	return bit.band(slot1 ~= 0 and (slot1 < 0 and ChapterConst.ForbiddenUp or ChapterConst.ForbiddenDown) or slot2 < 0 and ChapterConst.ForbiddenLeft or ChapterConst.ForbiddenRight, slot0.forbiddens) > 0
end

return slot0_0
