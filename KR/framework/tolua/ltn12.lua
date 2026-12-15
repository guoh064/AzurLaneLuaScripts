local slot2, slot10, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot11_0, slot12_0
slot0_0 = require("string")
slot1_0 = require("table")
slot2 = unpack or slot1_0.unpack
slot3_0 = _G
slot4_0 = {}

if module then
	ltn12 = slot4_0
end

slot5_0 = {}
slot6_0 = {}
slot7_0 = {}
slot8_0 = {}
slot4_0.filter = slot5_0
slot4_0.source = slot6_0
slot4_0.sink = slot7_0
slot4_0.pump = slot8_0
slot9_0 = slot2 or slot1_0.unpack
slot10 = slot3_0.select
slot4_0.BLOCKSIZE = 2048
slot4_0._VERSION = "LTN12 1.0.3"

slot5_0.cycle = function(slot0_1, slot1_1, slot2_1)
	slot3_0.assert(slot0_1)

	return function (slot0)
		local slot1, slot2
		slot1 = nil
		slot2, slot1_1 = slot0_1(slot1_1, slot0, slot2_1)

		return slot2
	end
end

slot5_0.chain = function(...)
	local slot0_1, slot1_1, slot2_1, slot3_1, slot4_1
	slot0_1 = {
		...
	}
	slot1_1 = slot3_0.select("#", ...)
	slot2_1 = 1
	slot3_1 = 1
	slot4_1 = ""

	return function (slot0)
		local slot2
		slot4_1 = slot0 and slot4_1

		while true do
			if slot3_1 == slot2_1 then
				slot0 = slot0_1[slot3_1](slot0)

				if slot0 == "" or slot2_1 == slot1_1 then
					return slot0
				elseif slot0 then
					slot3_1 = slot3_1 + 1
				else
					slot2_1 = slot2_1 + 1
					slot3_1 = slot2_1
				end
			else
				slot2 = slot3_1
				slot0 = slot0_1[slot2](slot0 or "")

				if slot0 == "" then
					slot3_1 = slot3_1 - 1
					slot0 = slot4_1
				elseif slot0 then
					if slot3_1 == slot1_1 then
						return slot0
					else
						slot3_1 = slot3_1 + 1
					end
				else
					slot3_0.error("filter returned inappropriate nil")
				end
			end
		end
	end
end

slot11_0 = function()
	return nil
end

slot6_0.empty = function()
	return slot11_0
end

slot6_0.error = function(slot0_1)
	return function ()
		return nil, slot0_1
	end
end

slot6_0.file = function(slot0_1, slot1)
	if slot0_1 then
		return function ()
			local slot0
			slot0 = slot0_1:read(slot4_0.BLOCKSIZE)

			if not slot0 then
				slot0_1:close()
			end

			return slot0
		end
	else
		return slot6_0.error(slot1 or "unable to open file")
	end
end

slot6_0.simplify = function(slot0_1)
	slot3_0.assert(slot0_1)

	return function ()
		local slot0, slot1
		slot0, slot1 = slot0_1()
		slot0_1 = slot1 or slot0_1

		if not slot0 then
			return nil, slot1
		else
			return slot0
		end
	end
end

slot6_0.string = function(slot0_1)
	if slot0_1 then
		local slot1_1
		slot1_1 = 1

		return function ()
			local slot0
			slot0 = slot0_0.sub(slot0_1, slot1_1, slot1_1 + slot4_0.BLOCKSIZE - 1)
			slot1_1 = slot1_1 + slot4_0.BLOCKSIZE

			if slot0 ~= "" then
				return slot0
			else
				return nil
			end
		end
	else
		return slot6_0.empty()
	end
end

slot6_0.rewind = function(slot0_1)
	local slot1_1
	slot3_0.assert(slot0_1)

	slot1_1 = {}

	return function (slot0)
		if not slot0 then
			slot0 = slot1_0.remove(slot1_1)

			if not slot0 then
				return slot0_1()
			else
				return slot0
			end
		else
			slot1_0.insert(slot1_1, slot0)
		end
	end
end

slot6_0.chain = function(slot0_1, slot1_1, ...)
	local slot3_1, slot2_1, slot4_1, slot5_1
	if ... then
		slot3_1 = slot1_1
		slot1_1 = slot5_0.chain(slot3_1, ...)
	end

	slot3_0.assert(slot0_1 and slot1_1)

	slot2_1 = ""
	slot3_1 = ""
	slot4_1 = "feeding"
	slot5_1 = nil

	return function ()
		if not slot3_1 then
			slot3_0.error("source is empty!", 2)
		end

		while true do
			if slot4_1 == "feeding" then
				slot2_1, slot5_1 = slot0_1()

				if slot5_1 then
					return nil, slot5_1
				end

				slot3_1 = slot1_1(slot2_1)

				if not slot3_1 then
					if slot2_1 then
						slot3_0.error("filter returned inappropriate nil")
					else
						return nil
					end
				elseif slot3_1 ~= "" then
					slot4_1 = "eating"

					if slot2_1 then
						slot2_1 = ""
					end

					return slot3_1
				end
			else
				slot3_1 = slot1_1(slot2_1)

				if slot3_1 == "" then
					if slot2_1 == "" then
						slot4_1 = "feeding"
					else
						slot3_0.error("filter returned \"\"")
					end
				elseif not slot3_1 then
					if slot2_1 then
						slot3_0.error("filter returned inappropriate nil")
					else
						return nil
					end
				else
					return slot3_1
				end
			end
		end
	end
end

slot6_0.cat = function(...)
	local slot0_1, slot1_1
	slot0_1 = {
		...
	}
	slot1_1 = slot1_0.remove(slot0_1, 1)

	return function ()
		local slot0, slot1
		while slot1_1 do
			slot0, slot1 = slot1_1()

			if slot0 then
				return slot0
			end

			if slot1 then
				return nil, slot1
			end

			slot1_1 = slot1_0.remove(slot0_1, 1)
		end
	end
end

slot7_0.table = function(slot0_1)
	slot0_1 = slot0_1 or {}

	return function (slot0, slot1)
		if slot0 then
			slot1_0.insert(slot0_1, slot0)
		end

		return 1
	end, slot0_1
end

slot7_0.simplify = function(slot0_1)
	slot3_0.assert(slot0_1)

	return function (slot0, slot1)
		local slot2, slot3, slot4
		slot4 = slot1
		slot2, slot3 = slot0_1(slot0, slot4)

		if not slot2 then
			return nil, slot3
		end

		slot0_1 = slot3 or slot0_1

		return 1
	end
end

slot7_0.file = function(slot0_1, slot1)
	if slot0_1 then
		return function (slot0, slot1)
			if not slot0 then
				slot0_1:close()

				return 1
			else
				return slot0_1:write(slot0)
			end
		end
	else
		return slot7_0.error(slot1 or "unable to open file")
	end
end

slot12_0 = function()
	return 1
end

slot7_0.null = function()
	return slot12_0
end

slot7_0.error = function(slot0_1)
	return function ()
		return nil, slot0_1
	end
end

slot7_0.chain = function(slot0_1, slot1_1, ...)
	local slot2
	if ... then
		slot2 = {
			slot0_1,
			slot1_1,
			...
		}
		slot1_1 = slot1_0.remove(slot2, #slot2)
		slot0_1 = slot5_0.chain(slot9_0(slot2))
	end

	slot3_0.assert(slot0_1 and slot1_1)

	return function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		if slot0 ~= "" then
			slot3 = slot0
			slot2 = slot0_1(slot3)
			slot3 = slot0 and ""

			while true do
				slot4, slot5 = slot1_1(slot2, slot1)

				if not slot4 then
					return nil, slot5
				end

				if slot2 == slot3 then
					return 1
				end

				slot2 = slot0_1(slot3)
			end
		else
			return 1
		end
	end
end

slot8_0.step = function(slot0, slot1)
	slot2, slot3 = slot0()
	slot4, slot5 = slot1(slot2, slot3)

	if slot2 and slot4 then
		return 1
	else
		return nil, slot3 or slot5
	end
end

slot8_0.all = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3_0.assert(slot0 and slot1)

	slot2 = slot2 or slot8_0.step

	while true do
		slot3, slot4 = slot2(slot0, slot1)

		if not slot3 then
			if slot4 then
				return nil, slot4
			else
				return 1
			end
		end
	end
end

return slot4_0
