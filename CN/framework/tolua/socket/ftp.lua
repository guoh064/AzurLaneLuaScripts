local slot3, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0
slot0_0 = _G
slot1_0 = require("table")
slot2_0 = require("string")
slot3 = require("math")
slot4_0 = require("socket")
slot5_0 = require("socket.url")
slot6_0 = require("socket.tp")
slot7_0 = require("ltn12")
slot4_0.ftp = {}
slot8_0 = slot4_0.ftp
slot8_0.TIMEOUT = 60
slot9_0 = 21
slot8_0.USER = "ftp"
slot8_0.PASSWORD = "anonymous@anonymous.org"
slot10_0 = {
	__index = {}
}

slot8_0.open = function(slot0, slot1, slot2)
	local slot4_1
	slot4_1 = slot0_0.setmetatable({
		tp = slot4_0.try(slot6_0.connect(slot0, slot1 or slot9_0, slot8_0.TIMEOUT, slot2))
	}, slot10_0)
	slot4_1.try = slot4_0.newtry(function ()
		slot4_1:close()
	end)

	return slot4_1
end

slot10_0.__index.portconnect = function(slot0)
	slot0.try(slot0.server:settimeout(slot8_0.TIMEOUT))

	slot0.data = slot0.try(slot0.server:accept())

	slot0.try(slot0.data:settimeout(slot8_0.TIMEOUT))
end

slot10_0.__index.pasvconnect = function(slot0)
	slot0.data = slot0.try(slot4_0.tcp())

	slot0.try(slot0.data:settimeout(slot8_0.TIMEOUT))
	slot0.try(slot0.data:connect(slot0.pasvt.address, slot0.pasvt.port))
end

slot10_0.__index.login = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0.try(slot0.tp:command("user", slot1 or slot8_0.USER))

	slot3, slot4 = slot0.try(slot0.tp:check({
		"2..",
		331
	}))

	if slot3 == 331 then
		slot0.try(slot0.tp:command("pass", slot2 or slot8_0.PASSWORD))
		slot0.try(slot0.tp:check("2.."))
	end

	return 1
end

slot10_0.__index.pasv = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8, slot9
	slot0.try(slot0.tp:command("pasv"))

	slot1, slot2 = slot0.try(slot0.tp:check("2.."))
	slot4, slot5, slot6, slot7, slot8, slot9 = slot4_0.skip(2, slot2_0.find(slot2, "(%d+)%D(%d+)%D(%d+)%D(%d+)%D(%d+)%D(%d+)"))

	slot0.try(slot4 and slot5 and slot6 and slot7 and slot8 and slot9, slot2)

	slot0.pasvt = {
		address = slot2_0.format("%d.%d.%d.%d", slot4, slot5, slot6, slot7),
		port = slot8 * 256 + slot9
	}

	if slot0.server then
		slot0.server:close()

		slot0.server = nil
	end

	return slot0.pasvt.address, slot0.pasvt.port
end

slot10_0.__index.epsv = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7
	slot0.try(slot0.tp:command("epsv"))

	slot1, slot2 = slot0.try(slot0.tp:check("229"))
	slot4, slot5, slot6, slot7 = slot2_0.match(slot2, "%((.)(.-)%1(.-)%1(.-)%1%)")

	slot0.try(slot7, "invalid epsv response")

	slot0.pasvt = {
		address = slot0.tp:getpeername(),
		port = slot7
	}

	if slot0.server then
		slot0.server:close()

		slot0.server = nil
	end

	return slot0.pasvt.address, slot0.pasvt.port
end

slot10_0.__index.port = function(slot0, slot1, slot2)
	local slot3
	slot0.pasvt = nil

	if not slot1 then
		slot3, slot2 = slot0.try(slot0.tp:getsockname())
		slot0.server = slot0.try(slot4_0.bind(slot3, 0))
		slot1, slot2 = slot0.try(slot0.server:getsockname())

		slot0.try(slot0.server:settimeout(slot8_0.TIMEOUT))
	end

	slot3 = slot2 % 256

	slot0.try(slot0.tp:command("port", slot2_0.gsub(slot2_0.format("%s,%d,%d", slot1, (slot2 - slot3) / 256, slot3), "%.", ",")))
	slot0.try(slot0.tp:check("2.."))

	return 1
end

slot10_0.__index.eprt = function(slot0, slot1, slot2, slot3)
	local slot4
	slot0.pasvt = nil

	if not slot2 then
		slot4, slot3 = slot0.try(slot0.tp:getsockname())
		slot0.server = slot0.try(slot4_0.bind(slot4, 0))
		slot2, slot3 = slot0.try(slot0.server:getsockname())

		slot0.try(slot0.server:settimeout(slot8_0.TIMEOUT))
	end

	slot0.try(slot0.tp:command("eprt", slot2_0.format("|%s|%s|%d|", slot1, slot2, slot3)))
	slot0.try(slot0.tp:check("2.."))

	return 1
end

slot10_0.__index.send = function(slot0_1, slot1)
	local slot2, slot5, slot10, slot4_1, slot6_1, slot7_1
	slot0_1.try(slot0_1.pasvt or slot0_1.server, "need port or pasv first")

	if slot0_1.pasvt then
		slot0_1:pasvconnect()
	end

	slot2 = slot1.argument or slot5_0.unescape(slot2_0.gsub(slot1.path or "", "^[/\\]", ""))

	if slot2 == "" then
		slot2 = nil
	end

	slot0_1.try(slot0_1.tp:command(slot1.command or "stor", slot2))

	slot4_1, slot5 = slot0_1.try(slot0_1.tp:check({
		"2..",
		"1.."
	}))

	if not slot0_1.pasvt then
		slot0_1:portconnect()
	end

	slot6_1 = slot1.step
	slot6_1 = slot6_1 or slot7_0.pump.step
	slot7_1 = {
		slot0_1.tp
	}

	slot0_1.try(slot7_0.pump.all(slot1.source, slot4_0.sink("close-when-done", slot0_1.data), function (slot0, slot1)
		if slot4_0.select(slot7_1, nil, 0)[slot6_0] then
			slot4_1 = slot0_1.try(slot0_1.tp:check("2.."))
		end

		return slot6_1(slot0, slot1)
	end))

	if slot2_0.find(slot4_1, "1..") then
		slot0_1.try(slot0_1.tp:check("2.."))
	end

	slot0_1.data:close()

	slot10 = slot4_0.skip(1, slot0_1.data:getstats())
	slot0_1.data = nil

	return slot10
end

slot10_0.__index.receive = function(slot0, slot1)
	local slot2, slot4, slot5
	slot0.try(slot0.pasvt or slot0.server, "need port or pasv first")

	if slot0.pasvt then
		slot0:pasvconnect()
	end

	slot2 = slot1.argument or slot5_0.unescape(slot2_0.gsub(slot1.path or "", "^[/\\]", ""))

	if slot2 == "" then
		slot2 = nil
	end

	slot0.try(slot0.tp:command(slot1.command or "retr", slot2))

	slot4, slot5 = slot0.try(slot0.tp:check({
		"1..",
		"2.."
	}))

	if slot4 >= 200 and slot4 <= 299 then
		slot1.sink(slot5)

		return 1
	end

	if not slot0.pasvt then
		slot0:portconnect()
	end

	slot0.try(slot7_0.pump.all(slot4_0.source("until-closed", slot0.data), slot1.sink, slot1.step or slot7_0.pump.step))

	if slot2_0.find(slot4, "1..") then
		slot0.try(slot0.tp:check("2.."))
	end

	slot0.data:close()

	slot0.data = nil

	return 1
end

slot10_0.__index.cwd = function(slot0, slot1)
	slot0.try(slot0.tp:command("cwd", slot1))
	slot0.try(slot0.tp:check(250))

	return 1
end

slot10_0.__index.type = function(slot0, slot1)
	slot0.try(slot0.tp:command("type", slot1))
	slot0.try(slot0.tp:check(200))

	return 1
end

slot10_0.__index.greet = function(slot0)
	if slot2_0.find(slot0.try(slot0.tp:check({
		"1..",
		"2.."
	})), "1..") then
		slot0.try(slot0.tp:check("2.."))
	end

	return 1
end

slot10_0.__index.quit = function(slot0)
	slot0.try(slot0.tp:command("quit"))
	slot0.try(slot0.tp:check("2.."))

	return 1
end

slot10_0.__index.close = function(slot0)
	if slot0.data then
		slot0.data:close()
	end

	if slot0.server then
		slot0.server:close()
	end

	return slot0.tp:close()
end

slot11_0 = function(slot0)
	local slot1
	if slot0.url then
		slot1 = slot5_0.parse(slot0.url)

		for slot5, slot6 in slot0_0.pairs(slot0) do
			slot1[slot5] = slot6
		end

		return slot1
	else
		return slot0
	end
end

slot12_0 = function(slot0)
	local slot1, slot2
	slot0 = slot11_0(slot0)

	slot4_0.try(slot0.host, "missing hostname")

	slot1 = slot8_0.open(slot0.host, slot0.port, slot0.create)

	slot1:greet()
	slot1:login(slot0.user, slot0.password)

	if slot0.type then
		slot1:type(slot0.type)
	end

	slot1:epsv()

	slot2 = slot1:send(slot0)

	slot1:quit()
	slot1:close()

	return slot2
end

slot13_0 = {
	scheme = "ftp",
	path = "/"
}

slot14_0 = function(slot0)
	local slot1, slot2
	slot1 = slot4_0.try(slot5_0.parse(slot0, slot13_0))

	slot4_0.try(slot1.scheme == "ftp", "wrong scheme '" .. slot1.scheme .. "'")
	slot4_0.try(slot1.host, "missing hostname")

	slot2 = "^type=(.)$"

	if slot1.params then
		slot1.type = slot4_0.skip(2, slot2_0.find(slot1.params, slot2))

		slot4_0.try(slot1.type == "a" or slot1.type == "i", "invalid type '" .. slot1.type .. "'")
	end

	return slot1
end

slot8_0.genericform = slot14_0

slot15_0 = function(slot0, slot1)
	local slot2
	slot2 = slot14_0(slot0)
	slot2.source = slot7_0.source.string(slot1)

	return slot12_0(slot2)
end

slot8_0.put = slot4_0.protect(function (slot0, slot1)
	if slot0_0.type(slot0) == "string" then
		return slot15_0(slot0, slot1)
	else
		return slot12_0(slot0)
	end
end)

slot16_0 = function(slot0)
	local slot1
	slot0 = slot11_0(slot0)

	slot4_0.try(slot0.host, "missing hostname")

	slot1 = slot8_0.open(slot0.host, slot0.port, slot0.create)

	slot1:greet()
	slot1:login(slot0.user, slot0.password)

	if slot0.type then
		slot1:type(slot0.type)
	end

	slot1:epsv()
	slot1:receive(slot0)
	slot1:quit()

	return slot1:close()
end

slot17_0 = function(slot0)
	local slot1, slot2
	slot1 = slot14_0(slot0)
	slot2 = {}
	slot1.sink = slot7_0.sink.table(slot2)

	slot16_0(slot1)

	return slot1_0.concat(slot2)
end

slot8_0.command = slot4_0.protect(function (slot0)
	local slot1, slot2, slot3
	slot0 = slot11_0(slot0)

	slot4_0.try(slot0.host, "missing hostname")
	slot4_0.try(slot0.command, "missing command")

	slot1 = slot8_0.open(slot0.host, slot0.port, slot0.create)

	slot1:greet()
	slot1:login(slot0.user, slot0.password)

	if type(slot0.command) == "table" then
		slot2 = slot0.argument or {}
		slot3 = slot0.check
		slot3 = slot3 or {}

		for slot7, slot8 in ipairs(slot0.command) do
			slot1.try(slot1.tp:command(slot8, slot2[slot7]))

			if slot3[slot7] then
				slot1.try(slot1.tp:check(slot3[slot7]))
			end
		end
	else
		slot1.try(slot1.tp:command(slot0.command, slot0.argument))

		if slot0.check then
			slot1.try(slot1.tp:check(slot0.check))
		end
	end

	slot1:quit()

	return slot1:close()
end)
slot8_0.get = slot4_0.protect(function (slot0)
	if slot0_0.type(slot0) == "string" then
		return slot17_0(slot0)
	else
		return slot16_0(slot0)
	end
end)

return slot8_0
