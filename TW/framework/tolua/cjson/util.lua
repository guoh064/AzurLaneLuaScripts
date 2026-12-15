local slot0_0, slot1_0, slot2_0, slot3_0, slot6_0, slot7_0, slot8_0, slot10_0
slot0_0 = require("cjson")

slot1_0 = function(slot0)
	local slot1, slot2
	slot1 = 0
	slot2 = 0

	for slot6, slot7 in pairs(slot0) do
		if type(slot6) == "number" then
			if slot1 < slot6 then
				slot1 = slot6
			end

			slot2 = slot2 + 1
		else
			return -1
		end
	end

	if slot1 > slot2 * 2 then
		return -1
	end

	return slot1
end

slot2_0 = nil

slot3_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3, slot4, slot5 = nil

	if slot1 then
		slot4 = "\n" .. slot1 .. "  "
		slot5 = slot1 .. "  "
	else
		slot5 = false
		slot4 = " "
		slot3 = " "
	end

	slot2 = slot2 + 1

	if slot2 > 50 then
		return "Cannot serialise any further: too many nested tables"
	end

	slot6 = slot1_0(slot0)
	slot7 = false
	slot8 = {
		"{" .. slot4
	}

	if slot6 > 0 then
		for slot12 = 1, slot6 do
			if slot7 then
				table.insert(slot8, "," .. slot4)
			end

			table.insert(slot8, slot2_0(slot0[slot12], slot5, slot2))

			slot7 = true
		end
	elseif slot6 < 0 then
		for slot12, slot13 in pairs(slot0) do
			if slot7 then
				table.insert(slot8, "," .. slot4)
			end

			table.insert(slot8, ("[%s] = %s"):format(slot2_0(slot12, slot5, slot2), slot2_0(slot13, slot5, slot2)))

			slot7 = true
		end
	end

	table.insert(slot8, slot3 .. "}")

	return table.concat(slot8)
end

slot2_0 = function(slot0, slot1, slot2)
	if slot1 == nil then
		slot1 = ""
	end

	if slot2 == nil then
		slot2 = 0
	end

	if slot0 == slot0_0.null then
		return "json.null"
	elseif type(slot0) == "string" then
		return ("%q"):format(slot0)
	elseif type(slot0) == "nil" or type(slot0) == "number" or type(slot0) == "boolean" then
		return tostring(slot0)
	elseif type(slot0) == "table" then
		return slot3_0(slot0, slot1, slot2)
	else
		return "\"<" .. type(slot0) .. ">\""
	end
end

slot6_0 = function(slot0, slot1)
	local slot2, slot4
	slot2 = type(slot0)

	if slot2 ~= type(slot1) then
		return false
	end

	if slot2 == "number" and slot0 ~= slot0 and slot1 ~= slot1 then
		return true
	end

	if slot2 ~= "table" then
		return slot0 == slot1
	end

	slot4 = {}

	for slot8, slot9 in pairs(slot0) do
		slot4[slot8] = true
	end

	for slot8, slot9 in pairs(slot1) do
		if not slot4[slot8] then
			return false
		end

		if not slot6_0(slot0[slot8], slot1[slot8]) then
			return false
		end

		slot4[slot8] = nil
	end

	for slot8, slot9 in pairs(slot4) do
		return false
	end

	return true
end

slot7_0 = 0
slot8_0 = 0

slot10_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8
	slot5 = function(slot0, slot1, slot2)
		local slot3
		slot3 = {
			[true] = ":success",
			[false] = ":error"
		}

		if slot1 ~= nil then
			slot0 = slot0 .. slot3[slot1]
		end

		print(("[%s] %s"):format(slot0, slot2_0(slot2, false)))
	end

	slot6 = {
		pcall(slot1, unpack(slot2))
	}
	slot7 = table.remove(slot6, 1)
	slot8 = false

	if slot7 == slot3 and slot6_0(slot6, slot4) then
		slot8 = true
		slot7_0 = slot7_0 + 1
	end

	slot8_0 = slot8_0 + 1

	print(("==> Test [%d] %s: %s"):format(slot8_0, slot0, ({
		[true] = "PASS",
		[false] = "FAIL"
	})[slot8]))
	slot5("Input", nil, slot2)

	if not slot8 then
		slot5("Expected", slot3, slot4)
	end

	slot5("Received", slot7, slot6)
	print()

	return slot8, slot6
end

return {
	serialise_value = slot2_0,
	file_load = function (slot0)
		local slot1, slot2
		slot1 = nil

		if slot0 == nil then
			slot1 = io.stdin
		else
			slot2 = nil
			slot1, slot2 = io.open(slot0, "rb")

			if slot1 == nil then
				error(("Unable to read '%s': %s"):format(slot0, slot2))
			end
		end

		slot2 = slot1:read("*a")

		if slot0 ~= nil then
			slot1:close()
		end

		if slot2 == nil then
			error("Failed to read " .. slot0)
		end

		return slot2
	end,
	file_save = function (slot0, slot1)
		local slot2
		slot2 = nil

		if slot0 == nil then
			slot2 = io.stdout
		else
			slot3 = nil
			slot2, slot3 = io.open(slot0, "wb")

			if slot2 == nil then
				error(("Unable to write '%s': %s"):format(slot0, slot3))
			end
		end

		slot2:write(slot1)

		if slot0 ~= nil then
			slot2:close()
		end
	end,
	compare_values = slot6_0,
	run_test_summary = function ()
		return slot7_0, slot8_0
	end,
	run_test = slot10_0,
	run_test_group = function (slot0)
		local slot1
		slot1 = function(slot0, slot1, slot2)
			local slot5
			if type(slot0) == "string" and #slot0 > 0 then
				slot5 = slot0

				print("==> " .. slot5)
			end

			slot1(unpack(slot2 or {}))
			print()
		end

		for slot5, slot6 in ipairs(slot0) do
			if slot6[4] == nil then
				slot1(unpack(slot6))
			else
				slot10_0(unpack(slot6))
			end
		end
	end,
	run_script = function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1 or {}
		slot3 = nil

		if _G.setfenv then
			slot3 = loadstring(slot0)

			if slot3 then
				setfenv(slot3, slot2)
			end
		else
			slot3 = load(slot0, nil, nil, slot2)
		end

		if slot3 == nil then
			error("Invalid syntax.")
		end

		slot3()

		return slot2
	end
}
