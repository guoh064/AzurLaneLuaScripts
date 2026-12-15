local slot0_0
slot0_0 = {}

if module then
	mbox = slot0_0
end

slot0_0.split_message = function(slot0)
	local slot1_1
	slot1_1 = {}
	slot0 = string.gsub(slot0, "\r\n", "\n")

	string.gsub(slot0, "^(.-\n)\n", function (slot0)
		slot1_1.headers = slot0
	end)
	string.gsub(slot0, "^.-\n\n(.*)", function (slot0)
		slot1_1.body = slot0
	end)

	if not slot1_1.body then
		string.gsub(slot0, "^\n(.*)", function (slot0)
			slot1_1.body = slot0
		end)
	end

	if not slot1_1.headers and not slot1_1.body then
		slot1_1.headers = slot0
	end

	return slot1_1.headers or "", slot1_1.body or ""
end

slot0_0.split_headers = function(slot0)
	local slot1_1
	slot1_1 = {}

	string.gsub("\n" .. string.gsub(string.gsub(slot0, "\r\n", "\n"), "\n[ ]+", " "), "\n([^\n]+)", function (slot0)
		table.insert(slot1_1, slot0)
	end)

	return slot1_1
end

slot0_0.parse_header = function(slot0)
	slot1, slot2, slot3, slot4 = string.find(string.gsub(string.gsub(slot0, "\n[ ]+", " "), "\n+", ""), "([^%s:]-):%s*(.*)")

	return slot3, slot4
end

slot0_0.parse_headers = function(slot0)
	local slot1, slot2, slot7, slot8
	slot1 = slot0_0.split_headers(slot0)
	slot2 = {}

	for slot6 = 1, #slot1 do
		slot7, slot8 = slot0_0.parse_header(slot1[slot6])

		if slot7 then
			slot7 = string.lower(slot7)

			if slot2[slot7] then
				slot2[slot7] = slot2[slot7] .. ", " .. slot8
			else
				slot2[slot7] = slot8
			end
		end
	end

	return slot2
end

slot0_0.parse_from = function(slot0)
	local slot3, slot4
	slot1, slot2, slot3, slot4 = string.find(slot0, "^%s*(.-)%s*%<(.-)%>")

	if not slot4 then
		slot1, slot2, slot4 = string.find(slot0, "%s*(.+)%s*")
	end

	slot3 = slot3 or ""
	slot4 = slot4 or ""

	if slot3 == "" then
		slot3 = slot4
	end

	return string.gsub(slot3, "\"", ""), slot4
end

slot0_0.split_mbox = function(slot0)
	local slot1, slot4
	slot1 = {}
	slot0 = string.gsub(slot0, "\r\n", "\n") .. [[


From 
]]
	slot2 = 1
	slot3 = 1
	slot4 = 1

	while true do
		slot3, slot2 = string.find(slot0, [[


From .-
]], slot4)

		if not slot3 then
			break
		end

		table.insert(slot1, string.sub(slot0, slot4, slot3 - 1))

		slot4 = slot2 + 1
	end

	return slot1
end

slot0_0.parse = function(slot0)
	local slot1
	slot1 = slot0_0.split_mbox(slot0)

	for slot5 = 1, #slot1 do
		slot1[slot5] = slot0_0.parse_message(slot1[slot5])
	end

	return slot1
end

slot0_0.parse_message = function(slot0)
	local slot1
	slot1 = {}
	slot1.headers, slot1.body = slot0_0.split_message(slot0)
	slot1.headers = slot0_0.parse_headers(slot1.headers)

	return slot1
end

return slot0_0
