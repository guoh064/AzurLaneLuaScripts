local slot0, slot5, slot7, slot8, slot14, slot15, slot16, slot17, slot20, slot21, slot22, slot24, slot25, slot26, slot27, slot29, slot40, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot19_0, slot31_0, slot35_0, slot36_0
slot0 = tonumber
slot1_0 = type
slot2_0 = print
slot3_0 = error
slot4_0 = setmetatable
slot5 = require("lpeg")
slot6_0 = slot5
slot7 = getmetatable(slot6_0.P(0))
slot8 = _VERSION

if slot8 == "Lua 5.2" then
	_ENV = nil
end

slot9_0 = slot5.P(1)
slot10_0 = {
	nl = slot5.P("\n")
}
slot11_0, slot12_0, slot13_0 = nil

slot14 = function()
	local slot0
	slot6_0.locale(slot10_0)

	slot10_0.a = slot10_0.alpha
	slot10_0.c = slot10_0.cntrl
	slot10_0.d = slot10_0.digit
	slot10_0.g = slot10_0.graph
	slot10_0.l = slot10_0.lower
	slot10_0.p = slot10_0.punct
	slot10_0.s = slot10_0.space
	slot10_0.u = slot10_0.upper
	slot10_0.w = slot10_0.alnum
	slot10_0.x = slot10_0.xdigit
	slot10_0.A = slot9_0 - slot10_0.a
	slot10_0.C = slot9_0 - slot10_0.c
	slot10_0.D = slot9_0 - slot10_0.d
	slot10_0.G = slot9_0 - slot10_0.g
	slot10_0.L = slot9_0 - slot10_0.l
	slot10_0.P = slot9_0 - slot10_0.p
	slot10_0.S = slot9_0 - slot10_0.s
	slot10_0.U = slot9_0 - slot10_0.u
	slot10_0.W = slot9_0 - slot10_0.w
	slot10_0.X = slot9_0 - slot10_0.x
	slot11_0 = {}
	slot12_0 = {}
	slot13_0 = {}
	slot0 = {
		__mode = "v"
	}

	slot4_0(slot11_0, slot0)
	slot4_0(slot12_0, slot0)
	slot4_0(slot13_0, slot0)
end

slot14()

slot15 = slot5.P(function (slot0, slot1)
	slot2_0(slot1, slot0:sub(1, slot1 - 1))

	return slot1
end)

slot16 = function(slot0, slot1)
	local slot2
	slot2 = slot1 and slot1[slot0]

	if not slot2 then
		slot3_0("undefined name: " .. slot0)
	end

	return slot2
end

slot17 = function(slot0, slot1)
	slot3_0(("pattern error near '%s'"):format(#slot0 < slot1 + 20 and slot0:sub(slot1) or slot0:sub(slot1, slot1 + 20) .. "..."), 2)
end

slot19_0 = function(slot0, slot1, slot2)
	local slot3
	if slot1_0(slot2) ~= "string" then
		return nil
	end

	slot3 = #slot2 + slot1

	if slot0:sub(slot1, slot3 - 1) == slot2 then
		return slot3
	else
		return nil
	end
end

slot20 = (slot10_0.space + "--" * (slot9_0 - slot10_0.nl)^0)^0
slot21 = slot5.R("AZ", "az", "__") * slot5.R("AZ", "az", "__", "09")^0
slot22 = slot20 * "<-"
slot21 = slot5.C(slot21)
slot24 = slot21 * slot5.Carg(1)
slot25 = slot5.C(slot5.R("09")^1) * slot20 / slot0
slot26 = "'" * slot5.C((slot9_0 - "'")^0) * "'" + "\"" * slot5.C((slot9_0 - "\"")^0) * "\""
slot27 = "%" * slot24 / function (slot0, slot1)
	local slot2
	slot2 = slot1 and slot1[slot0]
	slot2 = slot2 or slot10_0[slot0]

	if not slot2 then
		slot3_0("name '" .. slot0 .. "' undefined")
	end

	return slot2
end
slot29 = slot27 + slot5.Cs(slot9_0 * slot5.P("-") / "" * (slot9_0 - "]")) / slot6_0.R + slot5.C(slot9_0)

slot31_0 = function(slot0, slot1, slot2)
	if slot0[slot1] then
		slot3_0("'" .. slot1 .. "' already defined as a rule")
	else
		slot0[slot1] = slot2
	end

	return slot0
end

slot35_0 = slot20 * slot5.Cg(slot5.Cc(false), "G") * slot5.P({
	"Exp",
	Exp = slot20 * (slot5.V("Grammar") + slot5.Cf(slot5.V("Seq") * ("/" * slot20 * slot5.V("Seq"))^0, slot7.__add)),
	Seq = slot5.Cf(slot5.Cc(slot5.P("")) * slot5.V("Prefix")^0, slot7.__mul) * (#(slot5.P("/") + ")" + "}" + ":}" + "~}" + "|}" + slot21 * slot22 + -1) + slot17),
	Prefix = "&" * slot20 * slot5.V("Prefix") / slot7.__len + "!" * slot20 * slot5.V("Prefix") / slot7.__unm + slot5.V("Suffix"),
	Suffix = slot5.Cf(slot5.V("Primary") * slot20 * ((slot5.P("+") * slot5.Cc(1, slot7.__pow) + slot5.P("*") * slot5.Cc(0, slot7.__pow) + slot5.P("?") * slot5.Cc(-1, slot7.__pow) + "^" * (slot5.Cg(slot25 * slot5.Cc(function (slot0, slot1)
		local slot2
		slot2 = slot6_0.P(true)

		while slot1 >= 1 do
			if slot1 % 2 >= 1 then
				slot2 = slot2 * slot0
			end

			slot0 = slot0 * slot0
			slot1 = slot1 / 2
		end

		return slot2
	end)) + slot5.Cg(slot5.C(slot5.S("+-") * slot5.R("09")^1) * slot5.Cc(slot7.__pow))) + "->" * slot20 * (slot5.Cg((slot26 + slot25) * slot5.Cc(slot7.__div)) + slot5.P("{}") * slot5.Cc(nil, slot5.Ct) + slot5.Cg(slot24 / slot16 * slot5.Cc(slot7.__div))) + "=>" * slot20 * slot5.Cg(slot24 / slot16 * slot5.Cc(slot5.Cmt))) * slot20)^0, function (slot0, slot1, slot2)
		return slot2(slot0, slot1)
	end),
	Primary = "(" * slot5.V("Exp") * ")" + slot26 / slot6_0.P + "[" * slot5.C(slot5.P("^")^-1) * slot5.Cf(slot29 * (slot29 - "]")^0, slot7.__add) / function (slot0, slot1)
		local slot2
		slot2 = slot0 == "^" and slot9_0 - slot1

		return slot2 or slot1
	end * "]" + slot27 + "{:" * (slot21 * ":" + slot5.Cc(nil)) * slot5.V("Exp") * ":}" / function (slot0, slot1)
		return slot6_0.Cg(slot1, slot0)
	end + "=" * slot21 / function (slot0)
		return slot6_0.Cmt(slot6_0.Cb(slot0), slot19_0)
	end + slot5.P("{}") / slot6_0.Cp + "{~" * slot5.V("Exp") * "~}" / slot6_0.Cs + "{|" * slot5.V("Exp") * "|}" / slot6_0.Ct + "{" * slot5.V("Exp") * "}" / slot6_0.C + slot5.P(".") * slot5.Cc(slot9_0) + (slot21 * -slot22 + "<" * slot21 * ">") * slot5.Cb("G") / function (slot0, slot1)
		if not slot1 then
			slot3_0("rule '" .. slot0 .. "' used outside a grammar")
		else
			return slot6_0.V(slot0)
		end
	end,
	Definition = slot21 * slot22 * slot5.V("Exp"),
	Grammar = slot5.Cg(slot5.Cc(true), "G") * slot5.Cf(slot5.V("Definition") / function (slot0, slot1)
		return slot31_0({
			slot0
		}, slot0, slot1)
	end * slot5.Cg(slot5.V("Definition"))^0, slot31_0) / slot6_0.P
}) / slot6_0.P * (-slot9_0 + slot17)

slot36_0 = function(slot0, slot1)
	local slot2
	if slot6_0.type(slot0) == "pattern" then
		return slot0
	end

	slot2 = slot35_0:match(slot0, 1, slot1)

	if not slot2 then
		slot3_0("incorrect pattern", 3)
	end

	return slot2
end

slot40 = {
	compile = slot36_0,
	match = function (slot0, slot1, slot2)
		local slot3
		slot3 = slot11_0[slot1]

		if not slot3 then
			slot3 = slot36_0(slot1)
			slot11_0[slot1] = slot3
		end

		return slot3:match(slot0, slot2 or 1)
	end,
	find = function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot7
		slot3 = slot12_0[slot1]

		if not slot3 then
			slot7 = 1 * slot6_0.V(1)
			slot3 = slot6_0.P({
				slot6_0.Cp() * slot36_0(slot1) / 0 * slot6_0.Cp() + slot7
			})
			slot12_0[slot1] = slot3
		end

		slot4, slot5 = slot3:match(slot0, slot2 or 1)

		if slot4 then
			return slot4, slot5 - 1
		else
			return slot4
		end
	end,
	gsub = function (slot0, slot1, slot2)
		local slot3, slot4
		slot3 = slot13_0[slot1]
		slot3 = slot3 or {}
		slot13_0[slot1] = slot3
		slot4 = slot3[slot2]

		if not slot4 then
			slot4 = slot6_0.Cs((slot36_0(slot1) / slot2 + 1)^0)
			slot3[slot2] = slot4
		end

		return slot4:match(slot0)
	end,
	updatelocale = slot14
}

if slot8 == "Lua 5.1" then
	-- Nothing
end

return slot40
