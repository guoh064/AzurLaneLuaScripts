local slot0_0, slot1_0, slot2_0
slot0_0 = class("OrientedWeightPathFinding", OrientedPathFinding)
OrientedWeightPathFinding = slot0_0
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

slot2_0 = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot6, slot10, slot11, slot22, slot5_1, slot7_1, slot8_1, slot9_1
	slot5_1 = slot0_0.PrioForbidden
	slot6 = {}
	slot7_1 = {
		slot3
	}
	slot8_1 = {}
	slot9_1 = {
		[slot3.row] = {
			[slot3.column] = {
				priority = 0,
				enemyCount = 0,
				path = {}
			}
		}
	}

	while #slot7_1 > 0 do
		local slot10_1
		slot10_1 = table.remove(slot7_1, 1)

		if slot10_1.row == slot4.row and slot10_1.column == slot4.column then
			slot11 = slot9_1[slot10_1.row][slot10_1.column]
			slot5_1 = slot11.priority
			slot6 = slot11.path

			break
		end

		table.insert(slot8_1, slot10_1)
		_.each(slot1_0, function (slot0)
			local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot15, slot16, slot1_2
			slot1_2 = {
				row = slot10_1.row + slot0[1],
				column = slot10_1.column + slot0[2]
			}

			if not _.any(slot8_1, function (slot0)
				return slot0.row == slot1_2.row and slot0.column == slot1_2.column
			end) and slot1_2.row >= 0 and slot1_2.row < slot1_1 and slot1_2.column >= 0 and slot1_2.column < slot2_1 and not slot0_0.IsDirectionForbidden(slot0_1[slot10_1.row][slot10_1.column], slot0[1], slot0[2]) then
				slot3 = slot9_1[slot10_1.row][slot10_1.column]
				slot4 = slot0_1[slot1_2.row][slot1_2.column]
				slot5 = slot3.priority + slot4.priority
				slot6 = slot3.enemyCount + (slot4.isEnemy and 1 or 0)

				if slot5 < slot0_0.PrioObstacle then
					slot7 = Clone(slot3)

					table.insert(slot7.path, slot1_2)

					slot7.priority = slot5
					slot7.enemyCount = slot3.enemyCount + slot6
					slot8 = _.detect(slot7_1, function (slot0)
						return slot0.row == slot1_2.row and slot0.column == slot1_2.column
					end)
					slot9 = not slot8

					if slot8 then
						slot10 = slot9_1[slot1_2.row][slot1_2.column]
						slot9 = slot7.enemyCount < slot10.enemyCount or slot10.enemyCount == slot7.enemyCount and slot7.priority < slot10.priority

						if slot9 then
							table.removebyvalue(slot7_1, slot8)
						end
					end

					if slot9 then
						slot9_1[slot1_2.row] = slot9_1[slot1_2.row] or {}
						slot9_1[slot1_2.row][slot1_2.column] = slot7
						slot10 = 0

						for slot14 = #slot7_1, 1, -1 do
							slot15 = slot7_1[slot14]
							slot16 = slot9_1[slot15.row][slot15.column]

							if slot16.enemyCount < slot7.enemyCount or slot7.enemyCount == slot16.enemyCount and slot16.priority <= slot7.priority then
								slot10 = slot14

								break
							end
						end

						table.insert(slot7_1, slot10 + 1, slot1_2)
					end
				else
					slot5_1 = math.min(slot5_1, slot5)
				end
			end
		end)
	end

	if slot0_0.PrioObstacle <= slot5_1 then
		slot10 = 1000000
		slot11 = slot0_0.PrioForbidden

		for slot15, slot16 in pairs(slot9_1) do
			for slot20, slot21 in pairs(slot16) do
				slot22 = math.abs(slot4.row - slot15) + math.abs(slot4.column - slot20)

				if slot10 > slot22 or slot22 == slot10 and slot21.priority < slot11 then
					slot10 = slot22
					slot11 = slot21.priority
					slot6 = slot21.path
				end
			end
		end
	end

	return slot5_1, slot6
end

slot0_0.StaticFind = function(slot0, slot1, slot2, slot3, slot4)
	slot3 = {
		row = slot3.row,
		column = slot3.column
	}
	slot4 = {
		row = slot4.row,
		column = slot4.column
	}

	if slot0[slot3.row][slot3.column].priority < 0 or slot0[slot4.row][slot4.column].priority < 0 then
		return 0, {}
	else
		return slot2_0(slot0, slot1, slot2, slot3, slot4)
	end
end

return slot0_0
