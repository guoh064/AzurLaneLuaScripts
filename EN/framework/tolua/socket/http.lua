local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0
slot0_0 = require("socket")
slot1_0 = require("socket.url")
slot2_0 = require("ltn12")
slot3_0 = require("mime")
slot4_0 = require("string")
slot5_0 = require("socket.headers")
slot6_0 = _G
slot7_0 = require("table")
slot0_0.http = {}
slot8_0 = slot0_0.http
slot8_0.TIMEOUT = 60
slot8_0.USERAGENT = slot0_0._VERSION
slot9_0 = {
	http = true
}
slot10_0 = 80

slot11_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2, slot3, slot4, slot5 = nil
	slot1 = slot1 or {}
	slot2, slot5 = slot0:receive()

	if slot5 then
		return nil, slot5
	end

	while slot2 ~= "" do
		slot3, slot4 = slot0_0.skip(2, slot4_0.find(slot2, "^(.-):%s*(.*)"))

		if not slot3 or not slot4 then
			return nil, "malformed reponse headers"
		end

		slot3 = slot4_0.lower(slot3)
		slot2, slot5 = slot0:receive()

		if slot5 then
			return nil, slot5
		end

		while slot4_0.find(slot2, "^%s") do
			slot4 = slot4 .. slot2
			slot2 = slot0:receive()

			if slot5 then
				return nil, slot5
			end
		end

		if slot1[slot3] then
			slot1[slot3] = slot1[slot3] .. ", " .. slot4
		else
			slot1[slot3] = slot4
		end
	end

	return slot1
end

slot0_0.sourcet["http-chunked"] = function (slot0_1, slot1_1)
	return slot6_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function ()
			local slot0, slot1, slot2, slot3, slot4, slot5
			slot0, slot1 = slot0_1:receive()

			if slot1 then
				return nil, slot1
			end

			slot2 = slot6_0.tonumber(slot4_0.gsub(slot0, ";.*", ""), 16)

			if not slot2 then
				return nil, "invalid chunk size"
			end

			if slot2 > 0 then
				slot3, slot4, slot5 = slot0_1:receive(slot2)

				if slot3 then
					slot0_1:receive()
				end

				return slot3, slot4
			else
				slot1_1, slot1 = slot11_0(slot0_1, slot1_1)

				if not slot1_1 then
					return nil, slot1
				end
			end
		end
	})
end

slot0_0.sinkt["http-chunked"] = function (slot0_1)
	return slot6_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function (slot0, slot1, slot2)
			if not slot1 then
				return slot0_1:send("0\r\n\r\n")
			end

			return slot0_1:send(slot4_0.format("%X\r\n", slot4_0.len(slot1)) .. slot1 .. "\r\n")
		end
	})
end

slot12_0 = {
	__index = {}
}

slot8_0.open = function(slot0, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0_0.try((slot2 or slot0_0.tcp)())
	slot4_1 = slot6_0.setmetatable({
		c = slot3
	}, slot12_0)
	slot4_1.try = slot0_0.newtry(function ()
		slot4_1:close()
	end)

	slot4_1.try(slot3:settimeout(slot8_0.TIMEOUT))
	slot4_1.try(slot3:connect(slot0, slot1 or slot10_0))

	return slot4_1
end

slot12_0.__index.sendrequestline = function(slot0, slot1, slot2)
	return slot0.try(slot0.c:send(slot4_0.format("%s %s HTTP/1.1\r\n", slot1 or "GET", slot2)))
end

slot12_0.__index.sendheaders = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot5_0.canonic
	slot3 = "\r\n"

	for slot7, slot8 in slot6_0.pairs(slot1) do
		slot3 = (slot2[slot7] or slot7) .. ": " .. slot8 .. "\r\n" .. slot3
	end

	slot0.try(slot0.c:send(slot3))

	return 1
end

slot12_0.__index.sendbody = function(slot0, slot1, slot2, slot3)
	local slot4
	slot2 = slot2 or slot2_0.source.empty()
	slot3 = slot3 or slot2_0.pump.step
	slot4 = "http-chunked"

	if slot1["content-length"] then
		slot4 = "keep-open"
	end

	return slot0.try(slot2_0.pump.all(slot2, slot0_0.sink(slot4, slot0.c), slot3))
end

slot12_0.__index.receivestatusline = function(slot0)
	local slot1
	slot1 = slot0.try(slot0.c:receive(5))

	if slot1 ~= "HTTP/" then
		return nil, slot1
	end

	slot1 = slot0.try(slot0.c:receive("*l", slot1))

	return slot0.try(slot6_0.tonumber(slot0_0.skip(2, slot4_0.find(slot1, "HTTP/%d*%.%d* (%d%d%d)"))), slot1)
end

slot12_0.__index.receiveheaders = function(slot0)
	return slot0.try(slot11_0(slot0.c))
end

slot12_0.__index.receivebody = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot2 = slot2 or slot2_0.sink.null()
	slot3 = slot3 or slot2_0.pump.step
	slot4 = slot6_0.tonumber(slot1["content-length"])
	slot5 = slot1["transfer-encoding"]
	slot6 = "default"

	if slot5 and slot5 ~= "identity" then
		slot6 = "http-chunked"
	elseif slot6_0.tonumber(slot1["content-length"]) then
		slot6 = "by-length"
	end

	return slot0.try(slot2_0.pump.all(slot0_0.source(slot6, slot0.c, slot4), slot2, slot3))
end

slot12_0.__index.receive09body = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot2_0.source.rewind(slot0_0.source("until-closed", slot0.c))

	slot4(slot1)

	return slot0.try(slot2_0.pump.all(slot4, slot2, slot3))
end

slot12_0.__index.close = function(slot0)
	return slot0.c:close()
end

slot13_0 = function(slot0)
	local slot1
	slot1 = slot0

	if not slot0.proxy and not slot8_0.PROXY then
		slot1 = {
			path = slot0_0.try(slot0.path, "invalid path 'nil'"),
			params = slot0.params,
			query = slot0.query,
			fragment = slot0.fragment
		}
	end

	return slot1_0.build(slot1)
end

slot14_0 = function(slot0)
	local slot1
	slot1 = slot0.proxy
	slot1 = slot1 or slot8_0.PROXY

	if slot1 then
		slot1 = slot1_0.parse(slot1)

		return slot1.host, slot1.port or 3128
	else
		return slot0.host, slot0.port
	end
end

slot15_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot4_0.gsub(slot0.authority, "^.-@", "")
	slot2 = {
		te = "trailers",
		connection = "close, TE",
		["user-agent"] = slot8_0.USERAGENT,
		host = slot1
	}

	if slot0.user and slot0.password then
		slot2.authorization = "Basic " .. slot3_0.b64(slot0.user .. ":" .. slot0.password)
	end

	slot3 = slot0.proxy
	slot3 = slot3 or slot8_0.PROXY

	if slot3 then
		slot3 = slot1_0.parse(slot3)

		if slot3.user and slot3.password then
			slot2["proxy-authorization"] = "Basic " .. slot3_0.b64(slot3.user .. ":" .. slot3.password)
		end
	end

	slot4 = slot6_0.pairs
	slot5 = slot0.headers or slot2

	for slot7, slot8 in slot4(slot5) do
		slot2[slot4_0.lower(slot7)] = slot8
	end

	return slot2
end

slot16_0 = {
	scheme = "http",
	path = "/",
	host = "",
	port = slot10_0
}

slot17_0 = function(slot0)
	local slot1
	slot1 = slot0.url and slot1_0.parse(slot0.url, slot16_0)
	slot1 = slot1 or {}

	for slot5, slot6 in slot6_0.pairs(slot0) do
		slot1[slot5] = slot6
	end

	if slot1.port == "" then
		slot1.port = slot10_0
	end

	if not slot1.host or slot1.host == "" then
		slot0_0.try(nil, "invalid host '" .. slot6_0.tostring(slot1.host) .. "'")
	end

	slot1.uri = slot0.uri or slot13_0(slot1)
	slot1.headers = slot15_0(slot1)
	slot1.host, slot1.port = slot14_0(slot1)

	return slot1
end

slot18_0 = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot2.location

	if not slot3 then
		return false
	end

	slot3 = slot4_0.gsub(slot3, "%s", "")

	if slot3 == "" then
		return false
	end

	slot4 = slot4_0.match(slot3, "^([%w][%w%+%-%.]*)%:")

	if slot4 and not slot9_0[slot4] then
		return false
	end

	return slot0.redirect ~= false and (slot1 == 301 or slot1 == 302 or slot1 == 303 or slot1 == 307) and (not slot0.method or slot0.method == "GET" or slot0.method == "HEAD") and (not slot0.nredirects or slot0.nredirects < 5)
end

slot19_0 = function(slot0, slot1)
	if slot0.method == "HEAD" then
		return nil
	end

	if slot1 == 204 or slot1 == 304 then
		return nil
	end

	if slot1 >= 100 and slot1 < 200 then
		return nil
	end

	return 1
end

slot20_0, slot21_0 = nil

slot21_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2, slot3, slot4, slot5 = slot20_0({
		url = slot1_0.absolute(slot0.url, slot1),
		source = slot0.source,
		sink = slot0.sink,
		headers = slot0.headers,
		proxy = slot0.proxy,
		nredirects = (slot0.nredirects or 0) + 1,
		create = slot0.create
	})
	slot4 = slot4 or {}
	slot4.location = slot4.location or slot1

	return slot2, slot3, slot4, slot5
end

slot20_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot17_0(slot0)
	slot2 = slot8_0.open(slot1.host, slot1.port, slot1.create)

	slot2:sendrequestline(slot1.method, slot1.uri)
	slot2:sendheaders(slot1.headers)

	if slot1.source then
		slot2:sendbody(slot1.headers, slot1.source, slot1.step)
	end

	slot3, slot4 = slot2:receivestatusline()

	if not slot3 then
		slot2:receive09body(slot4, slot1.sink, slot1.step)

		return 1, 200
	end

	slot5 = nil

	while slot3 == 100 do
		slot5 = slot2:receiveheaders()
		slot3, slot4 = slot2:receivestatusline()
	end

	slot5 = slot2:receiveheaders()

	if slot18_0(slot1, slot3, slot5) and not slot1.source then
		slot2:close()

		return slot21_0(slot0, slot5.location)
	end

	if slot19_0(slot1, slot3) then
		slot2:receivebody(slot5, slot1.sink, slot1.step)
	end

	slot2:close()

	return 1, slot3, slot5, slot4
end

slot22_0 = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {
		url = slot0,
		sink = slot2_0.sink.table(slot2),
		target = slot2
	}

	if slot1 then
		slot3.source = slot2_0.source.string(slot1)
		slot3.headers = {
			["content-type"] = "application/x-www-form-urlencoded",
			["content-length"] = slot4_0.len(slot1)
		}
		slot3.method = "POST"
	end

	return slot3
end

slot8_0.genericform = slot22_0

slot23_0 = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot22_0(slot0, slot1)
	slot3, slot4, slot5, slot6 = slot20_0(slot2)

	return slot7_0.concat(slot2.target), slot4, slot5, slot6
end

slot8_0.request = slot0_0.protect(function (slot0, slot1)
	if slot6_0.type(slot0) == "string" then
		return slot23_0(slot0, slot1)
	else
		return slot20_0(slot0)
	end
end)

return slot8_0
