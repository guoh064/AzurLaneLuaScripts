local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = _G
slot1_0 = require("string")
slot2_0 = require("socket")
slot3_0 = require("ltn12")
slot2_0.tp = {}
slot4_0 = slot2_0.tp
slot4_0.TIMEOUT = 60

slot5_0 = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7
	slot1, slot2, slot3 = nil
	slot4, slot5 = slot0:receive()
	slot6 = slot4

	if slot5 then
		return nil, slot5
	end

	slot1, slot3 = slot2_0.skip(2, slot1_0.find(slot4, "^(%d%d%d)(.?)"))

	if not slot1 then
		return nil, "invalid server reply"
	end

	if slot3 == "-" then
		repeat
			slot4, slot5 = slot0:receive()

			if slot5 then
				return nil, slot5
			end

			slot7, slot3 = slot2_0.skip(2, slot1_0.find(slot4, "^(%d%d%d)(.?)"))
			slot6 = slot6 .. "\n" .. slot4
		until slot1 == slot7 and slot3 == " "
	end

	return slot1, slot6
end

slot6_0 = {
	__index = {}
}

slot6_0.__index.getpeername = function(slot0)
	return slot0.c:getpeername()
end

slot6_0.__index.getsockname = function(slot0)
	return slot0.c:getpeername()
end

slot6_0.__index.check = function(slot0, slot1)
	local slot2, slot3
	slot2, slot3 = slot5_0(slot0.c)

	if not slot2 then
		return nil, slot3
	end

	if slot0_0.type(slot1) ~= "function" then
		if slot0_0.type(slot1) == "table" then
			for slot7, slot8 in slot0_0.ipairs(slot1) do
				if slot1_0.find(slot2, slot8) then
					return slot0_0.tonumber(slot2), slot3
				end
			end

			return nil, slot3
		elseif slot1_0.find(slot2, slot1) then
			return slot0_0.tonumber(slot2), slot3
		else
			return nil, slot3
		end
	else
		return slot1(slot0_0.tonumber(slot2), slot3)
	end
end

slot6_0.__index.command = function(slot0, slot1, slot2)
	slot1 = slot1_0.upper(slot1)

	if slot2 then
		return slot0.c:send(slot1 .. " " .. slot2 .. "\r\n")
	else
		return slot0.c:send(slot1 .. "\r\n")
	end
end

slot6_0.__index.sink = function(slot0, slot1, slot2)
	slot3, slot4 = slot0.c:receive(slot2)

	return slot1(slot3, slot4)
end

slot6_0.__index.send = function(slot0, slot1)
	return slot0.c:send(slot1)
end

slot6_0.__index.receive = function(slot0, slot1)
	return slot0.c:receive(slot1)
end

slot6_0.__index.getfd = function(slot0)
	return slot0.c:getfd()
end

slot6_0.__index.dirty = function(slot0)
	return slot0.c:dirty()
end

slot6_0.__index.getcontrol = function(slot0)
	return slot0.c
end

slot6_0.__index.source = function(slot0, slot1, slot2)
	local slot4, slot5
	slot4, slot5 = slot3_0.pump.all(slot1, slot2_0.sink("keep-open", slot0.c), slot2 or slot3_0.pump.step)

	return slot4, slot5
end

slot6_0.__index.close = function(slot0)
	slot0.c:close()

	return 1
end

slot4_0.connect = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4, slot5 = (slot3 or slot2_0.tcp)()

	if not slot4 then
		return nil, slot5
	end

	slot4:settimeout(slot2 or slot4_0.TIMEOUT)

	slot6, slot7 = slot4:connect(slot0, slot1)

	if not slot6 then
		slot4:close()

		return nil, slot7
	end

	return slot0_0.setmetatable({
		c = slot4
	}, slot6_0)
end

return slot4_0
