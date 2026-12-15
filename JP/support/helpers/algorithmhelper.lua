local slot0, slot1_0, slot2_0
AlgorithmHelper = {}
slot0 = AlgorithmHelper
slot1_0 = 1e+18

slot2_0 = function()
	return {
		first = 1,
		last = 0,
		data = {},
		push = function (slot0, slot1)
			slot0.last = slot0.last + 1
			slot0.data[slot0.last] = slot1
		end,
		pop = function (slot0)
			if slot0:isEmpty() then
				return nil
			end

			slot0.data[slot0.first] = nil
			slot0.first = slot0.first + 1

			return slot0.data[slot0.first]
		end,
		isEmpty = function (slot0)
			return slot0.last < slot0.first
		end
	}
end

slot0.KM = function(slot0_1, slot1)
	local slot12, slot13, slot16, slot17, slot18, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2_1 = {}
	slot3_1 = {}
	slot4_1 = {}
	slot5_1 = {}
	slot6_1 = {}
	slot7_1 = {}
	slot8_1 = {}
	slot9_1 = {}
	slot10_1 = {}

	for slot14 = 1, slot0_1 do
		slot2_1[slot14] = {}
		slot3_1[slot14] = -slot1_0
		slot4_1[slot14] = 0
		slot5_1[slot14] = 0
		slot6_1[slot14] = 0

		for slot18 = 1, slot0_1 do
			slot2_1[slot14][slot18] = -slot1_0
		end
	end

	for slot14, slot15 in ipairs(slot1) do
		slot16, slot17, slot18 = unpack(slot15)

		if slot2_1[slot16][slot17] < slot18 then
			slot2_1[slot16][slot17] = slot18
		end

		if slot3_1[slot16] < slot2_1[slot16][slot17] then
			slot3_1[slot16] = slot2_1[slot16][slot17]
		end
	end

	slot11_1 = function(slot0)
		while slot0 ~= 0 do
			slot5_1[slot9_1[slot0]] = slot0
			slot6_1[slot0] = slot9_1[slot0]
			slot0 = slot5_1[slot9_1[slot0]]
		end
	end

	slot12 = function(slot0)
		local slot1, slot2, slot7
		for slot4 = 1, slot0_1 do
			slot7_1[slot4] = false
			slot8_1[slot4] = false
			slot10_1[slot4] = slot1_0
		end

		slot1 = slot2_0()

		slot1:push(slot0)

		while true do
			while not slot1:isEmpty() do
				slot2 = slot1:pop()
				slot7_1[slot2] = true

				for slot6 = 1, slot0_1 do
					if not slot8_1[slot6] then
						slot7 = slot3_1[slot2] + slot4_1[slot6] - slot2_1[slot2][slot6]

						if slot7 < slot10_1[slot6] then
							slot10_1[slot6] = slot7
							slot9_1[slot6] = slot2

							if slot7 == 0 then
								slot8_1[slot6] = true

								if slot6_1[slot6] == 0 then
									slot11_1(slot6)

									return
								else
									slot1:push(slot6_1[slot6])
								end
							end
						end
					end
				end
			end

			slot2 = slot1_0

			for slot6 = 1, slot0_1 do
				if not slot8_1[slot6] and slot10_1[slot6] < slot2 then
					slot2 = slot10_1[slot6]
				end
			end

			for slot6 = 1, slot0_1 do
				if slot7_1[slot6] then
					slot3_1[slot6] = slot3_1[slot6] - slot2
				end

				if slot8_1[slot6] then
					slot4_1[slot6] = slot4_1[slot6] + slot2
				else
					slot10_1[slot6] = slot10_1[slot6] - slot2
				end
			end

			for slot6 = 1, slot0_1 do
				if not slot8_1[slot6] and slot10_1[slot6] == 0 then
					slot8_1[slot6] = true

					if slot6_1[slot6] == 0 then
						slot11_1(slot6)

						return
					else
						slot1:push(slot6_1[slot6])
					end
				end
			end
		end
	end

	for slot16 = 1, slot0_1 do
		slot12(slot16)
	end

	slot13 = 0

	for slot17 = 1, slot0_1 do
		slot13 = slot13 + slot3_1[slot17] + slot4_1[slot17]
	end

	return slot13, slot5_1
end

return slot0
