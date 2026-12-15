local slot3, slot0_0, slot1_0, slot2_0, slot4_0, slot6_0, slot7_0, slot8_0
slot0_0 = require("string")
slot1_0 = _G
slot2_0 = require("table")
slot3 = require("socket")
slot3.url = {}
slot4_0 = slot3.url
slot4_0._VERSION = "URL 1.0.3"

slot4_0.escape = function(slot0)
	return slot0_0.gsub(slot0, "([^A-Za-z0-9_])", function (slot0)
		return slot0_0.format("%%%02x", slot0_0.byte(slot0))
	end)
end

slot6_0 = (function (slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in slot1_0.ipairs(slot0) do
		slot1[slot0[slot5]] = 1
	end

	return slot1
end)({
	"-",
	"_",
	".",
	"!",
	"~",
	"*",
	"'",
	"(",
	")",
	":",
	"@",
	"&",
	"=",
	"+",
	"$",
	","
})

slot7_0 = function(slot0)
	return slot0_0.gsub(slot0, "([^A-Za-z0-9_])", function (slot0)
		if slot6_0[slot0] then
			return slot0
		else
			return slot0_0.format("%%%02x", slot0_0.byte(slot0))
		end
	end)
end

slot4_0.unescape = function(slot0)
	return slot0_0.gsub(slot0, "%%(%x%x)", function (slot0)
		return slot0_0.char(slot1_0.tonumber(slot0, 16))
	end)
end

slot8_0 = function(slot0, slot1)
	local slot2, slot3
	if slot0_0.sub(slot1, 1, 1) == "/" then
		return slot1
	end

	slot2 = slot0_0.gsub(slot0_0.gsub(slot0_0.gsub(slot0, "[^/]*$", "") .. slot1, "([^/]*%./)", function (slot0)
		if slot0 ~= "./" then
			return slot0
		else
			return ""
		end
	end), "/%.$", "/")
	slot3 = nil

	while slot3 ~= slot2 do
		slot3 = slot2
		slot2 = slot0_0.gsub(slot3, "([^/]*/%.%./)", function (slot0)
			if slot0 ~= "../../" then
				return ""
			else
				return slot0
			end
		end)
	end

	return slot0_0.gsub(slot3, "([^/]*/%.%.)$", function (slot0)
		if slot0 ~= "../.." then
			return ""
		else
			return slot0
		end
	end)
end

slot4_0.parse = function(slot0, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = {}
	slot3 = slot1_0.pairs
	slot4 = slot1 or slot2_1

	for slot6, slot7 in slot3(slot4) do
		slot2_1[slot6] = slot7
	end

	if not slot0 or slot0 == "" then
		return nil, "invalid url"
	end

	slot0 = slot0_0.gsub(slot0_0.gsub(slot0_0.gsub(slot0_0.gsub(slot0_0.gsub(slot0, "#(.*)$", function (slot0)
		slot2_1.fragment = slot0

		return ""
	end), "^([%w][%w%+%-%.]*)%:", function (slot0)
		slot2_1.scheme = slot0

		return ""
	end), "^//([^/]*)", function (slot0)
		slot2_1.authority = slot0

		return ""
	end), "%?(.*)", function (slot0)
		slot2_1.query = slot0

		return ""
	end), "%;(.*)", function (slot0)
		slot2_1.params = slot0

		return ""
	end)

	if slot0 ~= "" then
		slot2_1.path = slot0
	end

	slot3 = slot2_1.authority

	if not slot3 then
		return slot2_1
	end

	slot3 = slot0_0.gsub(slot0_0.gsub(slot3, "^([^@]*)@", function (slot0)
		slot2_1.userinfo = slot0

		return ""
	end), ":([^:%]]*)$", function (slot0)
		slot2_1.port = slot0

		return ""
	end)

	if slot3 ~= "" then
		slot2_1.host = slot0_0.match(slot3, "^%[(.+)%]$") or slot3
	end

	slot4 = slot2_1.userinfo

	if not slot4 then
		return slot2_1
	end

	slot2_1.user = slot0_0.gsub(slot4, ":([^:]*)$", function (slot0)
		slot2_1.password = slot0

		return ""
	end)

	return slot2_1
end

slot4_0.build = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot4_0.build_path(slot4_0.parse_path(slot0.path or ""))

	if slot0.params then
		slot2 = slot2 .. ";" .. slot0.params
	end

	if slot0.query then
		slot2 = slot2 .. "?" .. slot0.query
	end

	slot3 = slot0.authority

	if slot0.host then
		slot3 = slot0.host

		if slot0_0.find(slot3, ":") then
			slot3 = "[" .. slot3 .. "]"
		end

		if slot0.port then
			slot3 = slot3 .. ":" .. slot0.port
		end

		slot4 = slot0.userinfo

		if slot0.user then
			slot4 = slot0.user

			if slot0.password then
				slot4 = slot4 .. ":" .. slot0.password
			end
		end

		if slot4 then
			slot3 = slot4 .. "@" .. slot3
		end
	end

	if slot3 then
		slot2 = "//" .. slot3 .. slot2
	end

	if slot0.scheme then
		slot2 = slot0.scheme .. ":" .. slot2
	end

	if slot0.fragment then
		slot2 = slot2 .. "#" .. slot0.fragment
	end

	return slot2
end

slot4_0.absolute = function(slot0, slot1)
	local slot2, slot3
	slot2 = nil

	if slot1_0.type(slot0) == "table" then
		slot2 = slot0
		slot0 = slot4_0.build(slot2)
	else
		slot2 = slot4_0.parse(slot0)
	end

	slot3 = slot4_0.parse(slot1)

	if not slot2 then
		return slot1
	elseif not slot3 then
		return slot0
	elseif slot3.scheme then
		return slot1
	else
		slot3.scheme = slot2.scheme

		if not slot3.authority then
			slot3.authority = slot2.authority

			if not slot3.path then
				slot3.path = slot2.path

				if not slot3.params then
					slot3.params = slot2.params

					if not slot3.query then
						slot3.query = slot2.query
					end
				end
			else
				slot3.path = slot8_0(slot2.path or "", slot3.path)
			end
		end

		return slot4_0.build(slot3)
	end
end

slot4_0.parse_path = function(slot0)
	local slot1_1
	slot1_1 = {}
	slot0 = slot0 or ""

	slot0_0.gsub(slot0, "([^/]+)", function (slot0)
		slot2_0.insert(slot1_1, slot0)
	end)

	for slot5 = 1, #slot1_1 do
		slot1_1[slot5] = slot4_0.unescape(slot1_1[slot5])
	end

	if slot0_0.sub(slot0, 1, 1) == "/" then
		slot1_1.is_absolute = 1
	end

	if slot0_0.sub(slot0, -1, -1) == "/" then
		slot1_1.is_directory = 1
	end

	return slot1_1
end

slot4_0.build_path = function(slot0, slot1)
	local slot2, slot3
	slot2 = ""
	slot3 = #slot0

	if slot1 then
		for slot7 = 1, slot3 - 1 do
			slot2 = slot2 .. slot0[slot7] .. "/"
		end

		if slot3 > 0 then
			slot2 = slot2 .. slot0[slot3]

			if slot0.is_directory then
				slot2 = slot2 .. "/"
			end
		end
	else
		for slot7 = 1, slot3 - 1 do
			slot2 = slot2 .. slot7_0(slot0[slot7]) .. "/"
		end

		if slot3 > 0 then
			slot2 = slot2 .. slot7_0(slot0[slot3])

			if slot0.is_directory then
				slot2 = slot2 .. "/"
			end
		end
	end

	if slot0.is_absolute then
		slot2 = "/" .. slot2
	end

	return slot2
end

return slot4_0
