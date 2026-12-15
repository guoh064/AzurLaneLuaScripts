local slot4, slot5, slot6, slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = _G
slot1_0 = require("string")
slot2_0 = require("math")
slot3_0 = require("socket.core")
slot4 = slot3_0

slot4.connect4 = function(slot0, slot1, slot2, slot3)
	return slot3_0.connect(slot0, slot1, slot2, slot3, "inet")
end

slot4.connect6 = function(slot0, slot1, slot2, slot3)
	return slot3_0.connect(slot0, slot1, slot2, slot3, "inet6")
end

slot4.bind = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot12
	if slot0 == "*" then
		slot0 = "0.0.0.0"
	end

	slot3, slot4 = slot3_0.dns.getaddrinfo(slot0)

	if not slot3 then
		return nil, slot4
	end

	slot5, slot6 = nil
	slot4 = "no info on address"

	for slot10, slot11 in slot0_0.ipairs(slot3) do
		if slot11.family == "inet" then
			slot5, slot4 = slot3_0.tcp4()
		else
			slot5, slot4 = slot3_0.tcp6()
		end

		if not slot5 then
			return nil, slot4
		end

		slot5:setoption("reuseaddr", true)

		slot12, slot4 = slot5:bind(slot11.addr, slot1)

		if not slot12 then
			slot5:close()
		else
			slot12, slot4 = slot5:listen(slot2)

			if not slot12 then
				slot5:close()
			else
				return slot5
			end
		end
	end

	return nil, slot4
end

slot4.try = slot4.newtry()

slot4.choose = function(slot0_1)
	return function (slot0, slot1, slot2)
		local slot3, slot4
		slot4 = slot0

		if slot0_0.type(slot4) ~= "string" then
			slot4 = slot0
			slot2 = slot1
			slot1 = slot4
			slot0 = "default"
		end

		slot3 = slot0_1[slot0 or "nil"]

		if not slot3 then
			slot0_0.error("unknown key (" .. slot0_0.tostring(slot0) .. ")", 3)
		else
			return slot3(slot1, slot2)
		end
	end
end

slot5 = {}
slot6 = {}
slot4.sourcet = slot5
slot4.sinkt = slot6
slot4.BLOCKSIZE = 2048

slot6["close-when-done"] = function (slot0_1)
	return slot0_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function (slot0, slot1, slot2)
			if not slot1 then
				slot0_1:close()

				return 1
			else
				return slot0_1:send(slot1)
			end
		end
	})
end

slot6["keep-open"] = function (slot0_1)
	return slot0_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function (slot0, slot1, slot2)
			if slot1 then
				return slot0_1:send(slot1)
			else
				return 1
			end
		end
	})
end

slot6.default = slot6["keep-open"]
slot4.sink = slot4.choose(slot6)

slot5["by-length"] = function (slot0_1, slot1_1)
	return slot0_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function ()
			local slot1, slot2
			if slot1_1 <= 0 then
				return nil
			end

			slot1, slot2 = slot0_1:receive(slot2_0.min(slot3_0.BLOCKSIZE, slot1_1))

			if slot2 then
				return nil, slot2
			end

			slot1_1 = slot1_1 - slot1_0.len(slot1)

			return slot1
		end
	})
end

slot5["until-closed"] = function (slot0_1)
	local slot1_1
	slot1_1 = nil

	return slot0_0.setmetatable({
		getfd = function ()
			return slot0_1:getfd()
		end,
		dirty = function ()
			return slot0_1:dirty()
		end
	}, {
		__call = function ()
			local slot0, slot1, slot2
			if slot1_1 then
				return nil
			end

			slot0, slot1, slot2 = slot0_1:receive(slot3_0.BLOCKSIZE)

			if not slot1 then
				return slot0
			elseif slot1 == "closed" then
				slot0_1:close()

				slot1_1 = 1

				return slot2
			else
				return nil, slot1
			end
		end
	})
end

slot5.default = slot5["until-closed"]
slot4.source = slot4.choose(slot5)

return slot4
