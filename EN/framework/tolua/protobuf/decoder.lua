local slot1, slot3, slot5, slot10, slot11, slot13, slot16, slot17, slot0_0, slot2_0, slot4_0, slot6_0, slot7_0, slot8_0, slot9_0, slot15_0
slot0_0 = string
slot1 = table
slot2_0 = assert
slot3 = ipairs
slot4_0 = error
slot5 = print
slot6_0 = require("pb")
slot7_0 = require("protobuf.encoder")
slot8_0 = require("protobuf.wire_format")

module("protobuf.decoder")

slot9_0 = slot6_0.varint_decoder
slot10 = slot6_0.signed_varint_decoder
slot11 = slot6_0.varint_decoder
slot13 = slot6_0.varint_decoder64
ReadTag = slot6_0.read_tag

slot15_0 = function(slot0_1, slot1_1)
	return function (slot0, slot1, slot2, slot3_2, slot4_2)
		if slot2 then
			local slot5_2
			slot5_2 = slot9_0

			return function (slot0, slot1, slot2, slot3, slot4)
				local slot5, slot6, slot7, slot8
				slot5 = slot4[slot3_2]

				if slot5 == nil then
					slot5 = slot4_2(slot3)
					slot4[slot3_2] = slot5
				end

				slot6 = nil
				slot7, slot1 = slot5_2(slot0, slot1)
				slot6 = slot7 + slot1

				if slot2 < slot6 then
					slot4_0("Truncated message.")
				end

				slot7 = nil

				while slot1 < slot6 do
					slot8, slot1 = slot1_1(slot0, slot1)
					slot5[#slot5 + 1] = slot8
				end

				if slot6 < slot1 then
					slot5:remove(#slot5)
					slot4_0("Packed element was truncated.")
				end

				return slot1
			end
		elseif slot1 then
			local slot5_2_1, slot6_2, slot7_2
			slot5_2_1 = slot7_0.TagBytes(slot0, slot0_1)
			slot6_2 = #slot5_2_1
			slot7_2 = slot0_0.sub

			return function (slot0, slot1, slot2, slot3, slot4)
				local slot5, slot6, slot7
				slot5 = slot4[slot3_2]

				if slot5 == nil then
					slot5 = slot4_2(slot3)
					slot4[slot3_2] = slot5
				end

				while true do
					slot6, slot7 = slot1_1(slot0, slot1)

					slot5:append(slot6)

					if slot7_2(slot0, slot7 + 1, slot7 + slot6_2) ~= slot5_2_1 or slot2 <= slot7 then
						if slot2 < slot7 then
							slot4_0("Truncated message.")
						end

						return slot7
					end
				end
			end
		else
			return function (slot0, slot1, slot2, slot3, slot4)
				slot4[slot3_2], slot1 = slot1_1(slot0, slot1)

				if slot2 < slot1 then
					slot4[slot3_2] = nil

					slot4_0("Truncated message.")
				end

				return slot1
			end
		end
	end
end

slot16 = function(slot0, slot1_1, slot2_1)
	return slot15_0(slot0, function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = slot1_1(slot0, slot1)

		return slot2_1(slot2), slot3
	end)
end

slot17 = function(slot0, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot6_0.struct_unpack

	InnerDecode = function(slot0, slot1)
		return slot3_1(slot2_1, slot0, slot1), slot1 + slot1_1
	end

	return slot15_0(slot0, InnerDecode)
end

Int32Decoder = slot15_0(slot8_0.WIRETYPE_VARINT, slot6_0.signed_varint_decoder)
EnumDecoder = Int32Decoder
Int64Decoder = slot15_0(slot8_0.WIRETYPE_VARINT, slot6_0.signed_varint_decoder64)
UInt32Decoder = slot15_0(slot8_0.WIRETYPE_VARINT, slot11)
UInt64Decoder = slot15_0(slot8_0.WIRETYPE_VARINT, slot13)
SInt32Decoder = slot16(slot8_0.WIRETYPE_VARINT, slot11, slot8_0.ZigZagDecode32)
SInt64Decoder = slot16(slot8_0.WIRETYPE_VARINT, slot13, slot8_0.ZigZagDecode64)
Fixed32Decoder = slot17(slot8_0.WIRETYPE_FIXED32, 4, slot0_0.byte("I"))
Fixed64Decoder = slot17(slot8_0.WIRETYPE_FIXED64, 8, slot0_0.byte("Q"))
SFixed32Decoder = slot17(slot8_0.WIRETYPE_FIXED32, 4, slot0_0.byte("i"))
SFixed64Decoder = slot17(slot8_0.WIRETYPE_FIXED64, 8, slot0_0.byte("q"))
FloatDecoder = slot17(slot8_0.WIRETYPE_FIXED32, 4, slot0_0.byte("f"))
DoubleDecoder = slot17(slot8_0.WIRETYPE_FIXED64, 8, slot0_0.byte("d"))
BoolDecoder = slot16(slot8_0.WIRETYPE_VARINT, slot9_0, function (slot0)
	return slot0 ~= 0
end)

StringDecoder = function(slot0, slot1, slot2, slot3_1, slot4_1)
	local slot5_1, slot6_1
	slot5_1 = slot9_0
	slot6_1 = slot0_0.sub

	slot2_0(not slot2)

	if slot1 then
		local slot7_1, slot8_1
		slot7_1 = slot7_0.TagBytes(slot0, slot8_0.WIRETYPE_LENGTH_DELIMITED)
		slot8_1 = #slot7_1

		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7, slot8
			slot5 = slot4[slot3_1]

			if slot5 == nil then
				slot5 = slot4_1(slot3)
				slot4[slot3_1] = slot5
			end

			while true do
				slot6, slot7 = nil
				slot8, slot1 = slot5_1(slot0, slot1)
				slot7 = slot1 + slot8

				if slot2 < slot7 then
					slot4_0("Truncated string.")
				end

				slot5:append(slot6_1(slot0, slot1 + 1, slot7))

				if slot6_1(slot0, slot7 + 1, slot7 + slot8_1) ~= slot7_1 or slot7 == slot2 then
					return slot7
				end
			end
		end
	else
		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7
			slot5, slot6 = nil
			slot7, slot1 = slot5_1(slot0, slot1)
			slot6 = slot1 + slot7

			if slot2 < slot6 then
				slot4_0("Truncated string.")
			end

			slot4[slot3_1] = slot6_1(slot0, slot1 + 1, slot6)

			return slot6
		end
	end
end

BytesDecoder = function(slot0, slot1, slot2, slot3_1, slot4_1)
	local slot5_1, slot6_1
	slot5_1 = slot9_0
	slot6_1 = slot0_0.sub

	slot2_0(not slot2)

	if slot1 then
		local slot7_1, slot8_1
		slot7_1 = slot7_0.TagBytes(slot0, slot8_0.WIRETYPE_LENGTH_DELIMITED)
		slot8_1 = #slot7_1

		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7, slot8
			slot5 = slot4[slot3_1]

			if slot5 == nil then
				slot5 = slot4_1(slot3)
				slot4[slot3_1] = slot5
			end

			while true do
				slot6, slot7 = nil
				slot8, slot1 = slot5_1(slot0, slot1)
				slot7 = slot1 + slot8

				if slot2 < slot7 then
					slot4_0("Truncated string.")
				end

				slot5:append(slot6_1(slot0, slot1 + 1, slot7))

				if slot6_1(slot0, slot7 + 1, slot7 + slot8_1) ~= slot7_1 or slot7 == slot2 then
					return slot7
				end
			end
		end
	else
		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7
			slot5, slot6 = nil
			slot7, slot1 = slot5_1(slot0, slot1)
			slot6 = slot1 + slot7

			if slot2 < slot6 then
				slot4_0("Truncated string.")
			end

			slot4[slot3_1] = slot6_1(slot0, slot1 + 1, slot6)

			return slot6
		end
	end
end

MessageDecoder = function(slot0, slot1, slot2, slot3_1, slot4_1)
	local slot5_1, slot6_1
	slot5_1 = slot9_0
	slot6_1 = slot0_0.sub

	slot2_0(not slot2)

	if slot1 then
		local slot7_1, slot8_1
		slot7_1 = slot7_0.TagBytes(slot0, slot8_0.WIRETYPE_LENGTH_DELIMITED)
		slot8_1 = #slot7_1

		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7, slot8
			slot5 = slot4[slot3_1]

			if slot5 == nil then
				slot5 = slot4_1(slot3)
				slot4[slot3_1] = slot5
			end

			while true do
				slot6, slot7 = nil
				slot8, slot1 = slot5_1(slot0, slot1)
				slot7 = slot1 + slot8

				if slot2 < slot7 then
					slot4_0("Truncated message.")
				end

				if slot5:add():_InternalParse(slot0, slot1, slot7) ~= slot7 then
					slot4_0("Unexpected end-group tag.")
				end

				if slot6_1(slot0, slot7 + 1, slot7 + slot8_1) ~= slot7_1 or slot7 == slot2 then
					return slot7
				end
			end
		end
	else
		return function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot7, slot8
			slot5 = slot4[slot3_1]

			if slot5 == nil then
				slot5 = slot4_1(slot3)
				slot4[slot3_1] = slot5
			end

			slot6, slot7 = nil
			slot8, slot1 = slot5_1(slot0, slot1)
			slot7 = slot1 + slot8

			if slot2 < slot7 then
				slot4_0("Truncated message.")
			end

			if slot5:_InternalParse(slot0, slot1, slot7) ~= slot7 then
				slot4_0("Unexpected end-group tag.")
			end

			return slot7
		end
	end
end

_SkipVarint = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = nil
	slot3, slot5 = slot9_0(slot0, slot1)

	return slot5
end

_SkipFixed64 = function(slot0, slot1, slot2)
	slot1 = slot1 + 8

	if slot2 < slot1 then
		slot4_0("Truncated message.")
	end

	return slot1
end

_SkipLengthDelimited = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = nil
	slot4, slot5 = slot9_0(slot0, slot1)
	slot1 = slot5 + slot4

	if slot2 < slot1 then
		slot4_0("Truncated message.")
	end

	return slot1
end

_SkipFixed32 = function(slot0, slot1, slot2)
	slot1 = slot1 + 4

	if slot2 < slot1 then
		slot4_0("Truncated message.")
	end

	return slot1
end

_RaiseInvalidWireType = function(slot0, slot1, slot2)
	slot4_0("Tag had invalid wire type.")
end

_FieldSkipper = function()
	local slot0_1, slot1_1
	WIRETYPE_TO_SKIPPER = {
		_SkipVarint,
		_SkipFixed64,
		_SkipLengthDelimited,
		_SkipGroup,
		_EndGroup,
		_SkipFixed32,
		_RaiseInvalidWireType,
		_RaiseInvalidWireType
	}
	slot0_1 = slot0_0.byte
	slot1_1 = slot0_0.sub

	return function (slot0, slot1, slot2, slot3)
		return WIRETYPE_TO_SKIPPER[slot0_1(slot1_1(slot3, 1, 1)) % 8 + 1](slot0, slot1, slot2)
	end
end

SkipField = _FieldSkipper()
