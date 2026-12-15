local slot7, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot8_0
slot0_0 = string
slot1_0 = math
slot2_0 = print
slot3_0 = getmetatable
slot4_0 = table
slot5_0 = ipairs
slot6_0 = tostring
slot7 = require("protobuf.descriptor")

module("protobuf.text_format")

format = function(slot0)
	local slot1, slot6, slot10
	slot1 = slot0_0.len(slot0)

	for slot5 = 1, slot1, 16 do
		slot6 = ""
		slot10 = slot1

		for slot10 = slot5, slot1_0.min(slot5 + 16 - 1, slot10) do
			slot6 = slot0_0.format("%s  %02x", slot6, slot0_0.byte(slot0, slot10))
		end

		slot2_0(slot6)
	end
end

slot8_0 = slot7.FieldDescriptor

msg_format_indent = function(slot0_1, slot1_1, slot2_1)
	local slot8
	for slot6_1, slot7 in slot1_1.ListFields(slot1_1) do
		slot8 = function(slot0)
			local slot1
			slot1 = slot6_1.name

			slot0_1(slot0_0.rep(" ", slot2_1))

			if slot6_1.type == slot8_0.TYPE_MESSAGE then
				if slot3_0(slot1_1)._extensions_by_name[slot6_1.full_name] then
					slot0_1("[" .. slot1 .. "] {\n")
				else
					slot0_1(slot1 .. " {\n")
				end

				msg_format_indent(slot0_1, slot0, slot2_1 + 4)
				slot0_1(slot0_0.rep(" ", slot2_1))
				slot0_1("}\n")
			else
				slot0_1(slot0_0.format("%s: %s\n", slot1, slot6_0(slot0)))
			end
		end

		if slot6_1.label == slot8_0.LABEL_REPEATED then
			for slot12, slot13 in slot5_0(slot7) do
				slot8(slot13)
			end
		else
			slot8(slot7)
		end
	end
end

msg_format = function(slot0)
	local slot1_1
	slot1_1 = {}

	msg_format_indent(function (slot0)
		slot1_1[#slot1_1 + 1] = slot0
	end, slot0, 0)

	return slot4_0.concat(slot1_1)
end
