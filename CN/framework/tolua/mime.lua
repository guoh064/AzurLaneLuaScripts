local slot3, slot6, slot7, slot8, slot9, slot10, slot0_0, slot1_0, slot4_0, slot5_0
slot0_0 = _G
slot1_0 = require("ltn12")
slot3 = require("io")
slot4_0 = require("string")
slot5_0 = require("mime.core")
slot6 = {}
slot7 = {}
slot8 = {}
slot5_0.encodet = slot6
slot5_0.decodet = slot7
slot5_0.wrapt = slot8

slot9 = function(slot0_1)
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

slot6.base64 = function()
	return slot1_0.filter.cycle(slot5_0.b64, "")
end

slot6["quoted-printable"] = function (slot0)
	return slot1_0.filter.cycle(slot5_0.qp, "", slot0 == "binary" and "=0D=0A" or "\r\n")
end

slot7.base64 = function()
	return slot1_0.filter.cycle(slot5_0.unb64, "")
end

slot7["quoted-printable"] = function ()
	return slot1_0.filter.cycle(slot5_0.unqp, "")
end

slot10 = function(slot0)
	if slot0 then
		if slot0 == "" then
			return "''"
		else
			return slot4_0.len(slot0)
		end
	else
		return "nil"
	end
end

slot8.text = function(slot0)
	slot0 = slot0 or 76

	return slot1_0.filter.cycle(slot5_0.wrp, slot0, slot0)
end

slot8.base64 = slot8.text
slot8.default = slot8.text

slot8["quoted-printable"] = function ()
	return slot1_0.filter.cycle(slot5_0.qpwrp, 76, 76)
end

slot5_0.encode = slot9(slot6)
slot5_0.decode = slot9(slot7)
slot5_0.wrap = slot9(slot8)

slot5_0.normalize = function(slot0)
	return slot1_0.filter.cycle(slot5_0.eol, 0, slot0)
end

slot5_0.stuff = function()
	return slot1_0.filter.cycle(slot5_0.dot, 2)
end

return slot5_0
