local slot11, slot21, slot22, slot25, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot19_0, slot20_0, slot23_0, slot24_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0, slot54_0, slot55_0, slot56_0, slot57_0, slot58_0, slot59_0, slot60_0, slot61_0, slot62_0, slot63_0
slot0_0 = setmetatable
slot1_0 = rawset
slot2_0 = rawget
slot3_0 = error
slot4_0 = ipairs
slot5_0 = pairs
slot6_0 = print
slot7_0 = table
slot8_0 = string
slot9_0 = tostring
slot10_0 = type
slot11 = require("pb")
slot12_0 = require("protobuf.wire_format")
slot13_0 = require("protobuf.type_checkers")
slot14_0 = require("protobuf.encoder")
slot15_0 = require("protobuf.decoder")
slot16_0 = require("protobuf.listener")
slot17_0 = require("protobuf.containers")
slot19_0 = require("protobuf.descriptor").FieldDescriptor
slot20_0 = require("protobuf.text_format")

module("protobuf.protobuf")

slot21 = function(slot0, slot1, slot2_1)
	local slot3_1
	slot3_1 = {}

	slot3_1.__newindex = function(slot0, slot1, slot2)
		if slot2_1[slot1] then
			slot1_0(slot0, slot1, slot2)
		else
			slot3_0("error key: " .. slot1)
		end
	end

	slot3_1.__index = slot3_1

	slot3_1.__call = function()
		return slot0_0({}, slot3_1)
	end

	_M[slot0] = slot0_0(slot1, slot3_1)
end

slot21("Descriptor", {}, {
	full_name = true,
	name = true,
	containing_type = true,
	is_extendable = true,
	extensions = true,
	fields = true,
	extension_ranges = true,
	nested_types = true,
	options = true,
	enum_types = true,
	filename = true
})
slot21("FieldDescriptor", slot19_0, {
	full_name = true,
	name = true,
	containing_type = true,
	type = true,
	index = true,
	label = true,
	default_value = true,
	number = true,
	extension_scope = true,
	is_extension = true,
	enum_type = true,
	has_default_value = true,
	message_type = true,
	cpp_type = true
})
slot21("EnumDescriptor", {}, {
	full_name = true,
	values = true,
	containing_type = true,
	name = true,
	options = true
})
slot21("EnumValueDescriptor", {}, {
	options = true,
	name = true,
	type = true,
	index = true,
	number = true
})

slot22 = {
	[slot19_0.TYPE_DOUBLE] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_FLOAT] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_INT64] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_UINT64] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_INT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_FIXED64] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_FIXED32] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_BOOL] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_STRING] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_GROUP] = slot12_0.WIRETYPE_START_GROUP,
	[slot19_0.TYPE_MESSAGE] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_BYTES] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_UINT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_ENUM] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_SFIXED32] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_SFIXED64] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_SINT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_SINT64] = slot12_0.WIRETYPE_VARINT
}
slot23_0 = {
	[slot19_0.TYPE_STRING] = true,
	[slot19_0.TYPE_GROUP] = true,
	[slot19_0.TYPE_MESSAGE] = true,
	[slot19_0.TYPE_BYTES] = true
}
slot24_0 = {
	[slot19_0.CPPTYPE_INT32] = slot13_0.Int32ValueChecker(),
	[slot19_0.CPPTYPE_INT64] = slot13_0.TypeChecker({
		string = true,
		number = true
	}),
	[slot19_0.CPPTYPE_UINT32] = slot13_0.Uint32ValueChecker(),
	[slot19_0.CPPTYPE_UINT64] = slot13_0.TypeChecker({
		string = true,
		number = true
	}),
	[slot19_0.CPPTYPE_DOUBLE] = slot13_0.TypeChecker({
		number = true
	}),
	[slot19_0.CPPTYPE_FLOAT] = slot13_0.TypeChecker({
		number = true
	}),
	[slot19_0.CPPTYPE_BOOL] = slot13_0.TypeChecker({
		boolean = true,
		int = true,
		bool = true
	}),
	[slot19_0.CPPTYPE_ENUM] = slot13_0.Int32ValueChecker(),
	[slot19_0.CPPTYPE_STRING] = slot13_0.TypeChecker({
		string = true
	})
}
slot25 = {
	[slot19_0.TYPE_DOUBLE] = slot12_0.DoubleByteSize,
	[slot19_0.TYPE_FLOAT] = slot12_0.FloatByteSize,
	[slot19_0.TYPE_INT64] = slot12_0.Int64ByteSize,
	[slot19_0.TYPE_UINT64] = slot12_0.UInt64ByteSize,
	[slot19_0.TYPE_INT32] = slot12_0.Int32ByteSize,
	[slot19_0.TYPE_FIXED64] = slot12_0.Fixed64ByteSize,
	[slot19_0.TYPE_FIXED32] = slot12_0.Fixed32ByteSize,
	[slot19_0.TYPE_BOOL] = slot12_0.BoolByteSize,
	[slot19_0.TYPE_STRING] = slot12_0.StringByteSize,
	[slot19_0.TYPE_GROUP] = slot12_0.GroupByteSize,
	[slot19_0.TYPE_MESSAGE] = slot12_0.MessageByteSize,
	[slot19_0.TYPE_BYTES] = slot12_0.BytesByteSize,
	[slot19_0.TYPE_UINT32] = slot12_0.UInt32ByteSize,
	[slot19_0.TYPE_ENUM] = slot12_0.EnumByteSize,
	[slot19_0.TYPE_SFIXED32] = slot12_0.SFixed32ByteSize,
	[slot19_0.TYPE_SFIXED64] = slot12_0.SFixed64ByteSize,
	[slot19_0.TYPE_SINT32] = slot12_0.SInt32ByteSize,
	[slot19_0.TYPE_SINT64] = slot12_0.SInt64ByteSize
}
slot26_0 = {
	[slot19_0.TYPE_DOUBLE] = slot14_0.DoubleEncoder,
	[slot19_0.TYPE_FLOAT] = slot14_0.FloatEncoder,
	[slot19_0.TYPE_INT64] = slot14_0.Int64Encoder,
	[slot19_0.TYPE_UINT64] = slot14_0.UInt64Encoder,
	[slot19_0.TYPE_INT32] = slot14_0.Int32Encoder,
	[slot19_0.TYPE_FIXED64] = slot14_0.Fixed64Encoder,
	[slot19_0.TYPE_FIXED32] = slot14_0.Fixed32Encoder,
	[slot19_0.TYPE_BOOL] = slot14_0.BoolEncoder,
	[slot19_0.TYPE_STRING] = slot14_0.StringEncoder,
	[slot19_0.TYPE_GROUP] = slot14_0.GroupEncoder,
	[slot19_0.TYPE_MESSAGE] = slot14_0.MessageEncoder,
	[slot19_0.TYPE_BYTES] = slot14_0.BytesEncoder,
	[slot19_0.TYPE_UINT32] = slot14_0.UInt32Encoder,
	[slot19_0.TYPE_ENUM] = slot14_0.EnumEncoder,
	[slot19_0.TYPE_SFIXED32] = slot14_0.SFixed32Encoder,
	[slot19_0.TYPE_SFIXED64] = slot14_0.SFixed64Encoder,
	[slot19_0.TYPE_SINT32] = slot14_0.SInt32Encoder,
	[slot19_0.TYPE_SINT64] = slot14_0.SInt64Encoder
}
slot27_0 = {
	[slot19_0.TYPE_DOUBLE] = slot14_0.DoubleSizer,
	[slot19_0.TYPE_FLOAT] = slot14_0.FloatSizer,
	[slot19_0.TYPE_INT64] = slot14_0.Int64Sizer,
	[slot19_0.TYPE_UINT64] = slot14_0.UInt64Sizer,
	[slot19_0.TYPE_INT32] = slot14_0.Int32Sizer,
	[slot19_0.TYPE_FIXED64] = slot14_0.Fixed64Sizer,
	[slot19_0.TYPE_FIXED32] = slot14_0.Fixed32Sizer,
	[slot19_0.TYPE_BOOL] = slot14_0.BoolSizer,
	[slot19_0.TYPE_STRING] = slot14_0.StringSizer,
	[slot19_0.TYPE_GROUP] = slot14_0.GroupSizer,
	[slot19_0.TYPE_MESSAGE] = slot14_0.MessageSizer,
	[slot19_0.TYPE_BYTES] = slot14_0.BytesSizer,
	[slot19_0.TYPE_UINT32] = slot14_0.UInt32Sizer,
	[slot19_0.TYPE_ENUM] = slot14_0.EnumSizer,
	[slot19_0.TYPE_SFIXED32] = slot14_0.SFixed32Sizer,
	[slot19_0.TYPE_SFIXED64] = slot14_0.SFixed64Sizer,
	[slot19_0.TYPE_SINT32] = slot14_0.SInt32Sizer,
	[slot19_0.TYPE_SINT64] = slot14_0.SInt64Sizer
}
slot28_0 = {
	[slot19_0.TYPE_DOUBLE] = slot15_0.DoubleDecoder,
	[slot19_0.TYPE_FLOAT] = slot15_0.FloatDecoder,
	[slot19_0.TYPE_INT64] = slot15_0.Int64Decoder,
	[slot19_0.TYPE_UINT64] = slot15_0.UInt64Decoder,
	[slot19_0.TYPE_INT32] = slot15_0.Int32Decoder,
	[slot19_0.TYPE_FIXED64] = slot15_0.Fixed64Decoder,
	[slot19_0.TYPE_FIXED32] = slot15_0.Fixed32Decoder,
	[slot19_0.TYPE_BOOL] = slot15_0.BoolDecoder,
	[slot19_0.TYPE_STRING] = slot15_0.StringDecoder,
	[slot19_0.TYPE_GROUP] = slot15_0.GroupDecoder,
	[slot19_0.TYPE_MESSAGE] = slot15_0.MessageDecoder,
	[slot19_0.TYPE_BYTES] = slot15_0.BytesDecoder,
	[slot19_0.TYPE_UINT32] = slot15_0.UInt32Decoder,
	[slot19_0.TYPE_ENUM] = slot15_0.EnumDecoder,
	[slot19_0.TYPE_SFIXED32] = slot15_0.SFixed32Decoder,
	[slot19_0.TYPE_SFIXED64] = slot15_0.SFixed64Decoder,
	[slot19_0.TYPE_SINT32] = slot15_0.SInt32Decoder,
	[slot19_0.TYPE_SINT64] = slot15_0.SInt64Decoder
}
slot29_0 = {
	[slot19_0.TYPE_DOUBLE] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_FLOAT] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_INT64] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_UINT64] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_INT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_FIXED64] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_FIXED32] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_BOOL] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_STRING] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_GROUP] = slot12_0.WIRETYPE_START_GROUP,
	[slot19_0.TYPE_MESSAGE] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_BYTES] = slot12_0.WIRETYPE_LENGTH_DELIMITED,
	[slot19_0.TYPE_UINT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_ENUM] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_SFIXED32] = slot12_0.WIRETYPE_FIXED32,
	[slot19_0.TYPE_SFIXED64] = slot12_0.WIRETYPE_FIXED64,
	[slot19_0.TYPE_SINT32] = slot12_0.WIRETYPE_VARINT,
	[slot19_0.TYPE_SINT64] = slot12_0.WIRETYPE_VARINT
}

slot30_0 = function(slot0)
	return slot23_0[slot0] == nil
end

slot31_0 = function(slot0, slot1)
	if slot0 == slot19_0.CPPTYPE_STRING and slot1 == slot19_0.TYPE_STRING then
		return slot13_0.UnicodeValueChecker()
	end

	return slot24_0[slot0]
end

slot32_0 = function(slot0_1)
	if slot0_1.label == slot19_0.LABEL_REPEATED then
		if slot10_0(slot0_1.default_value) ~= "table" or #slot0_1.default_value ~= 0 then
			slot3_0("Repeated field default value not empty list:" .. slot9_0(slot0_1.default_value))
		end

		if slot0_1.cpp_type == slot19_0.CPPTYPE_MESSAGE then
			local slot1_1
			slot1_1 = slot0_1.message_type

			return function (slot0)
				return slot17_0.RepeatedCompositeFieldContainer(slot0._listener_for_children, slot1_1)
			end
		else
			local slot1_1_1
			slot1_1_1 = slot31_0(slot0_1.cpp_type, slot0_1.type)

			return function (slot0)
				return slot17_0.RepeatedScalarFieldContainer(slot0._listener_for_children, slot1_1_1)
			end
		end
	end

	if slot0_1.cpp_type == slot19_0.CPPTYPE_MESSAGE then
		local slot1_1_2
		slot1_1_2 = slot0_1.message_type

		return function (slot0)
			result = slot1_1_2._concrete_class()

			result._SetListener(slot0._listener_for_children)

			return result
		end
	end

	return function (slot0)
		return slot0_1.default_value
	end
end

slot33_0 = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot2_1 = slot1_1.label == slot19_0.LABEL_REPEATED
	slot3 = slot1_1.has_options
	slot3 = slot3 and slot1_1.GetOptions().packed

	slot1_0(slot1_1, "_encoder", slot26_0[slot1_1.type](slot1_1.number, slot2_1, slot3))
	slot1_0(slot1_1, "_sizer", slot27_0[slot1_1.type](slot1_1.number, slot2_1, slot3))
	slot1_0(slot1_1, "_default_constructor", slot32_0(slot1_1))

	slot4 = function(slot0, slot1)
		slot0_1._decoders_by_tag[slot14_0.TagBytes(slot1_1.number, slot0)] = slot28_0[slot1_1.type](slot1_1.number, slot2_1, slot1, slot1_1, slot1_1._default_constructor)
	end

	slot4(slot29_0[slot1_1.type], False)

	if slot2_1 and slot30_0(slot1_1.type) then
		slot4(slot12_0.WIRETYPE_LENGTH_DELIMITED, True)
	end
end

slot34_0 = function(slot0, slot1)
	for slot5, slot6 in slot4_0(slot0.enum_types) do
		for slot10, slot11 in slot4_0(slot6.values) do
			slot1._member[slot11.name] = slot11.number
		end
	end
end

slot35_0 = function(slot0_1)
	return function ()
		local slot0
		slot0 = {
			_cached_byte_size = 0,
			_cached_byte_size_dirty = false,
			_fields = {},
			_is_present_in_parent = false,
			_listener = slot16_0.NullMessageListener()
		}
		slot0._listener_for_children = slot16_0.Listener(slot0)

		return slot0_0(slot0, slot0_1)
	end
end

slot36_0 = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.name

	slot1_1._getter[slot2_1] = function (slot0)
		local slot1
		slot1 = slot0._fields[slot0_1]

		if slot1 == nil then
			slot1 = slot0_1._default_constructor(slot0)
			slot0._fields[slot0_1] = slot1

			if not slot0._cached_byte_size_dirty then
				slot1_1._member._Modified(slot0)
			end
		end

		return slot1
	end

	slot1_1._setter[slot2_1] = function (slot0)
		slot3_0("Assignment not allowed to repeated field \"" .. slot2_1 .. "\" in protocol message object.")
	end
end

slot37_0 = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.name
	slot3_1 = slot0_1.message_type

	slot1_1._getter[slot2_1] = function (slot0)
		local slot1
		slot1 = slot0._fields[slot0_1]

		if slot1 == nil then
			slot1 = slot3_1._concrete_class()

			slot1:_SetListener(slot0._listener_for_children)

			slot0._fields[slot0_1] = slot1

			if not slot0._cached_byte_size_dirty then
				slot1_1._member._Modified(slot0)
			end
		end

		return slot1
	end

	slot1_1._setter[slot2_1] = function (slot0, slot1)
		slot3_0("Assignment not allowed to composite field" .. slot2_1 .. "in protocol message object.")
	end
end

slot38_0 = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot4_1
	slot2 = slot0_1.name
	slot3_1 = slot31_0(slot0_1.cpp_type, slot0_1.type)
	slot4_1 = slot0_1.default_value

	slot1_1._getter[slot2] = function (slot0)
		if slot0._fields[slot0_1] ~= nil then
			return slot0._fields[slot0_1]
		else
			return slot4_1
		end
	end

	slot1_1._setter[slot2] = function (slot0, slot1)
		slot3_1(slot1)

		slot0._fields[slot0_1] = slot1

		if not slot0._cached_byte_size_dirty then
			slot1_1._member._Modified(slot0)
		end
	end
end

slot39_0 = function(slot0, slot1)
	constant_name = slot0.name:upper() .. "_FIELD_NUMBER"
	slot1._member[constant_name] = slot0.number

	if slot0.label == slot19_0.LABEL_REPEATED then
		slot36_0(slot0, slot1)
	elseif slot0.cpp_type == slot19_0.CPPTYPE_MESSAGE then
		slot37_0(slot0, slot1)
	else
		slot38_0(slot0, slot1)
	end
end

slot40_0 = {}

slot40_0.__index = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot2_0(slot0, "_extended_message")
	slot3 = slot2._fields[slot1]

	if slot3 ~= nil then
		return slot3
	end

	if slot1.label == slot19_0.LABEL_REPEATED then
		slot3 = slot1._default_constructor(slot0._extended_message)
	elseif slot1.cpp_type == slot19_0.CPPTYPE_MESSAGE then
		slot3 = slot1.message_type._concrete_class()

		slot3:_SetListener(slot2._listener_for_children)
	else
		return slot1.default_value
	end

	slot2._fields[slot1] = slot3

	return slot3
end

slot40_0.__newindex = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2_0(slot0, "_extended_message")

	if slot1.label == slot19_0.LABEL_REPEATED or slot1.cpp_type == slot19_0.CPPTYPE_MESSAGE then
		slot3_0("Cannot assign to extension \"" .. slot1.full_name .. "\" because it is a repeated or composite type.")
	end

	slot31_0(slot1.cpp_type, slot1.type).CheckValue(slot2)

	slot3._fields[slot1] = slot2

	slot3._Modified()
end

slot41_0 = function(slot0)
	return slot0_0({
		_extended_message = slot0
	}, slot40_0)
end

slot42_0 = function(slot0, slot1)
	for slot5, slot6 in slot4_0(slot0.fields) do
		slot39_0(slot6, slot1)
	end

	if slot0.is_extendable then
		slot1._getter.Extensions = function(slot0)
			return slot41_0(slot0)
		end
	end
end

slot43_0 = function(slot0, slot1)
	for slot6, slot7 in slot5_0(slot0._extensions_by_name) do
		slot1._member[slot8_0.upper(slot6) .. "_FIELD_NUMBER"] = slot7.number
	end
end

slot44_0 = function(slot0_1)
	slot0_1._member.RegisterExtension = function(slot0)
		slot0.containing_type = slot0_1._descriptor

		slot33_0(slot0_1, slot0)

		if slot0_1._extensions_by_number[slot0.number] == nil then
			slot0_1._extensions_by_number[slot0.number] = slot0
		else
			slot3_0(slot8_0.format("Extensions \"%s\" and \"%s\" both try to extend message type \"%s\" with field number %d.", slot0.full_name, actual_handle.full_name, slot0_1._descriptor.full_name, slot0.number))
		end

		slot0_1._extensions_by_name[slot0.full_name] = slot0
	end

	slot0_1._member.FromString = function(slot0)
		local slot1
		slot1 = slot0_1._member.__call()

		slot1.MergeFromString(slot0)

		return slot1
	end
end

slot45_0 = function(slot0, slot1)
	if slot0.label == slot19_0.LABEL_REPEATED then
		return slot1
	elseif slot0.cpp_type == slot19_0.CPPTYPE_MESSAGE then
		return slot1._is_present_in_parent
	else
		return true
	end
end

sortFunc = function(slot0, slot1)
	return slot0.index < slot1.index
end

pairsByKeys = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = {}

	for slot6 in slot5_0(slot0_1) do
		slot7_0.insert(slot2_1, slot6)
	end

	slot7_0.sort(slot2_1, slot1)

	slot3_1 = 0

	return function ()
		slot3_1 = slot3_1 + 1

		if slot2_1[slot3_1] == nil then
			return nil
		else
			return slot2_1[slot3_1], slot0_1[slot2_1[slot3_1]]
		end
	end
end

slot46_0 = function(slot0, slot1)
	slot1._member.ListFields = function(slot0_2)
		return (function (slot0)
			local slot2, slot3, slot1_3
			slot1_3, slot2, slot3 = pairsByKeys(slot0_2._fields, sortFunc)

			return function (slot0, slot1)
				local slot2, slot3
				while true do
					slot2, slot3 = slot1_3(slot0, slot1)

					if slot2 == nil then
						return
					elseif slot45_0(slot2, slot3) then
						return slot2, slot3
					end
				end
			end, slot2, slot3
		end)(slot0_2._fields)
	end
end

slot47_0 = function(slot0, slot1)
	local slot2_1
	slot2_1 = {}

	for slot6, slot7 in slot4_0(slot0.fields) do
		if slot7.label ~= slot19_0.LABEL_REPEATED then
			slot2_1[slot7.name] = slot7
		end
	end

	slot1._member.HasField = function(slot0, slot1)
		field = slot2_1[slot1]

		if field == nil then
			slot3_0("Protocol message has no singular \"" .. slot1 .. "\" field.")
		end

		if field.cpp_type == slot19_0.CPPTYPE_MESSAGE then
			value = slot0._fields[field]

			return value ~= nil and value._is_present_in_parent
		else
			return slot0._fields[field] ~= nil
		end
	end
end

slot48_0 = function(slot0, slot1_1)
	local slot2_1
	slot2_1 = {}

	for slot6, slot7 in slot4_0(slot0.fields) do
		if slot7.label ~= slot19_0.LABEL_REPEATED then
			slot2_1[slot7.name] = slot7
		end
	end

	slot1_1._member.ClearField = function(slot0, slot1)
		field = slot2_1[slot1]

		if field == nil then
			slot3_0("Protocol message has no singular \"" .. slot1 .. "\" field.")
		end

		if slot0._fields[field] then
			slot0._fields[field] = nil
		end

		slot1_1._member._Modified(slot0)
	end
end

slot49_0 = function(slot0_1)
	slot0_1._member.ClearExtension = function(slot0, slot1)
		if slot0._fields[slot1] == nil then
			slot0._fields[slot1] = nil
		end

		slot0_1._member._Modified(slot0)
	end
end

slot50_0 = function(slot0, slot1_1)
	slot1_1._member.Clear = function(slot0)
		slot0._fields = {}

		slot1_1._member._Modified(slot0)
	end
end

slot51_0 = function(slot0)
	local slot1_1
	slot1_1 = slot20_0.msg_format

	slot0.__tostring = function(slot0)
		return slot1_1(slot0)
	end
end

slot52_0 = function(slot0)
	slot0._member.HasExtension = function(slot0, slot1)
		if slot1.label == slot19_0.LABEL_REPEATED then
			slot3_0(slot1.full_name .. " is repeated.")
		end

		if slot1.cpp_type == slot19_0.CPPTYPE_MESSAGE then
			value = slot0._fields[slot1]

			return value ~= nil and value._is_present_in_parent
		else
			return slot0._fields[slot1]
		end
	end
end

slot53_0 = function(slot0)
	slot0._member._SetListener = function(slot0, slot1)
		if slot1 ~= nil then
			slot0._listener = slot16_0.NullMessageListener()
		else
			slot0._listener = slot1
		end
	end
end

slot54_0 = function(slot0, slot1_1)
	slot1_1._member.ByteSize = function(slot0)
		local slot1
		if not slot0._cached_byte_size_dirty and slot0._cached_byte_size > 0 then
			return slot0._cached_byte_size
		end

		slot1 = 0

		for slot5, slot6 in slot1_1._member.ListFields(slot0) do
			slot1 = slot5._sizer(slot6) + slot1
		end

		slot0._cached_byte_size = slot1
		slot0._cached_byte_size_dirty = false
		slot0._listener_for_children.dirty = false

		return slot1
	end
end

slot55_0 = function(slot0, slot1_1)
	slot1_1._member.SerializeToString = function(slot0)
		if not slot1_1._member.IsInitialized(slot0) then
			slot3_0("Message is missing required fields: " .. slot7_0.concat(slot1_1._member.FindInitializationErrors(slot0), ","))
		end

		return slot1_1._member.SerializePartialToString(slot0)
	end

	slot1_1._member.SerializeToIOString = function(slot0, slot1)
		if not slot1_1._member.IsInitialized(slot0) then
			slot3_0("Message is missing required fields: " .. slot7_0.concat(slot1_1._member.FindInitializationErrors(slot0), ","))
		end

		return slot1_1._member.SerializePartialToIOString(slot0, slot1)
	end
end

slot56_0 = function(slot0, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = slot7_0.concat

	slot3_1 = function(slot0, slot1)
		for slot5, slot6 in slot1_1._member.ListFields(slot0) do
			slot5._encoder(slot1, slot6)
		end
	end

	slot1_1._member._InternalSerialize = slot3_1

	slot1_1._member.SerializePartialToIOString = function(slot0, slot1_2)
		local slot2_2
		slot2_2 = slot1_2.write

		slot3_1(slot0, function (slot0)
			slot2_2(slot1_2, slot0)
		end)
	end

	slot1_1._member.SerializePartialToString = function(slot0)
		local slot1_2
		slot1_2 = {}

		slot3_1(slot0, function (slot0)
			slot1_2[#slot1_2 + 1] = slot0
		end)

		return slot2_1(slot1_2)
	end
end

slot57_0 = function(slot0, slot1_1)
	local slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot15_0.ReadTag
	slot3_1 = slot15_0.SkipField
	slot4_1 = slot1_1._decoders_by_tag

	slot5_1 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7
		slot1_1._member._Modified(slot0)

		slot4 = slot0._fields
		slot5, slot6, slot7 = nil

		while slot2 ~= slot3 do
			slot5, slot6 = slot2_1(slot1, slot2)
			slot7 = slot4_1[slot5]

			slot6_0("===========================", slot5)

			if slot7 == nil then
				slot6 = slot3_1(slot1, slot6, slot3, slot5)

				if slot6 == -1 then
					return slot2
				end

				slot2 = slot6
			else
				slot2 = slot7(slot1, slot6, slot3, slot0, slot4)
			end
		end

		return slot2
	end

	slot1_1._member._InternalParse = slot5_1

	slot6_1 = function(slot0, slot1)
		local slot2
		slot2 = #slot1

		if slot5_1(slot0, slot1, 0, slot2) ~= slot2 then
			slot3_0("Unexpected end-group tag.")
		end

		return slot2
	end

	slot1_1._member.MergeFromString = slot6_1

	slot1_1._member.ParseFromString = function(slot0, slot1)
		slot1_1._member.Clear(slot0)
		slot6_0("------------------------------")
		slot6_1(slot0, slot1)
	end
end

slot58_0 = function(slot0, slot1_1)
	local slot2_1
	slot2_1 = {}

	for slot6, slot7 in slot4_0(slot0.fields) do
		if slot7.label == slot19_0.LABEL_REQUIRED then
			slot2_1[#slot2_1 + 1] = slot7
		end
	end

	slot1_1._member.IsInitialized = function(slot0, slot1)
		for slot5, slot6 in slot4_0(slot2_1) do
			if slot0._fields[slot6] == nil or slot6.cpp_type == slot19_0.CPPTYPE_MESSAGE and not slot0._fields[slot6]._is_present_in_parent then
				if slot1 ~= nil then
					slot1[#slot1 + 1] = slot1_1._member.FindInitializationErrors(slot0)
				end

				return false
			end
		end

		for slot5, slot6 in slot5_0(slot0._fields) do
			if slot5.cpp_type == slot19_0.CPPTYPE_MESSAGE then
				if slot5.label == slot19_0.LABEL_REPEATED then
					for slot10, slot11 in slot4_0(slot6) do
						if not slot11:IsInitialized() then
							if slot1 ~= nil then
								slot1[#slot1 + 1] = slot1_1._member.FindInitializationErrors(slot0)
							end

							return false
						end
					end
				elseif slot6._is_present_in_parent and not slot6:IsInitialized() then
					if slot1 ~= nil then
						slot1[#slot1 + 1] = slot1_1._member.FindInitializationErrors(slot0)
					end

					return false
				end
			end
		end

		return true
	end

	slot1_1._member.FindInitializationErrors = function(slot0)
		local slot1, slot15
		slot1 = {}

		for slot5, slot6 in slot4_0(slot2_1) do
			if not slot1_1._member.HasField(slot0, slot6.name) then
				slot1[#slot1 + 1] = slot6.name
			end
		end

		for slot5, slot6 in slot1_1._member.ListFields(slot0) do
			if slot5.cpp_type == slot19_0.CPPTYPE_MESSAGE then
				if slot5.is_extension then
					name = slot8_0.format("(%s)", slot5.full_name)
				else
					name = slot5.name
				end

				if slot5.label == slot19_0.LABEL_REPEATED then
					for slot10, slot11 in slot4_0(slot6) do
						slot15 = slot10
						prefix = slot8_0.format("%s[%d].", name, slot15)
						sub_errors = slot11:FindInitializationErrors()

						for slot15, slot16 in slot4_0(sub_errors) do
							slot1[#slot1 + 1] = prefix .. slot16
						end
					end
				else
					prefix = name .. "."
					sub_errors = slot6:FindInitializationErrors()

					for slot10, slot11 in slot4_0(sub_errors) do
						slot1[#slot1 + 1] = prefix .. slot11
					end
				end
			end
		end

		return slot1
	end
end

slot59_0 = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot19_0.LABEL_REPEATED
	slot2_1 = slot19_0.CPPTYPE_MESSAGE

	slot0_1._member.MergeFrom = function(slot0, slot1)
		local slot2
		assert(slot1 ~= slot0)
		slot0_1._member._Modified(slot0)

		slot2 = slot0._fields

		for slot6, slot7 in slot5_0(slot1._fields) do
			if slot6.label == slot1_1 or slot6.cpp_type == slot2_1 then
				field_value = slot2[slot6]

				if field_value == nil then
					field_value = slot6._default_constructor(slot0)
					slot2[slot6] = field_value
				end

				field_value:MergeFrom(slot7)
			else
				slot0._fields[slot6] = slot7
			end
		end
	end
end

slot60_0 = function(slot0, slot1)
	slot46_0(slot0, slot1)
	slot47_0(slot0, slot1)
	slot48_0(slot0, slot1)

	if slot0.is_extendable then
		slot49_0(slot1)
		slot52_0(slot1)
	end

	slot50_0(slot0, slot1)
	slot51_0(slot1)
	slot53_0(slot1)
	slot54_0(slot0, slot1)
	slot55_0(slot0, slot1)
	slot56_0(slot0, slot1)
	slot57_0(slot0, slot1)
	slot58_0(slot0, slot1)
	slot59_0(slot1)
end

slot61_0 = function(slot0)
	slot1 = function(slot0)
		if not slot0._cached_byte_size_dirty then
			slot0._cached_byte_size_dirty = true
			slot0._listener_for_children.dirty = true
			slot0._is_present_in_parent = true

			slot0._listener:Modified()
		end
	end

	slot0._member._Modified = slot1
	slot0._member.SetInParent = slot1
end

slot62_0 = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = slot0._getter
	slot2_1 = slot0._member

	return function (slot0, slot1)
		local slot2
		slot2 = slot1_1[slot1]

		if slot2 then
			return slot2(slot0)
		else
			return slot2_1[slot1]
		end
	end
end

slot63_0 = function(slot0)
	local slot1_1
	slot1_1 = slot0._setter

	return function (slot0, slot1, slot2)
		local slot3
		slot3 = slot1_1[slot1]

		if slot3 then
			slot3(slot0, slot2)
		else
			slot3_0(slot1 .. " not found")
		end
	end
end

_AddClassAttributesForNestedExtensions = function(slot0, slot1)
	for slot6, slot7 in slot5_0(slot0._extensions_by_name) do
		slot1._member[slot6] = slot7
	end
end

_M.Message = function(slot0)
	local slot1, slot2, slot5, slot6
	slot1 = {
		_decoders_by_tag = {}
	}
	slot5 = {}

	slot1_0(slot0, "_extensions_by_name", slot5)

	for slot5, slot6 in slot4_0(slot0.extensions) do
		slot0._extensions_by_name[slot6.name] = slot6
	end

	slot5 = {}

	slot1_0(slot0, "_extensions_by_number", slot5)

	for slot5, slot6 in slot4_0(slot0.extensions) do
		slot0._extensions_by_number[slot6.number] = slot6
	end

	slot1._descriptor = slot0
	slot1._extensions_by_name = {}
	slot1._extensions_by_number = {}
	slot1._getter = {}
	slot1._setter = {}
	slot1._member = {}
	slot2 = slot0_0({}, slot1._member)
	slot1._member.__call = slot35_0(slot1)
	slot1._member.__index = slot1._member
	slot1._member.type = slot2

	if slot2_0(slot0, "_concrete_class") == nil then
		slot6 = slot2

		slot1_0(slot0, "_concrete_class", slot6)

		for slot6, slot7 in slot4_0(slot0.fields) do
			slot33_0(slot1, slot7)
		end
	end

	slot34_0(slot0, slot1)
	_AddClassAttributesForNestedExtensions(slot0, slot1)
	slot42_0(slot0, slot1)
	slot43_0(slot0, slot1)
	slot44_0(slot1)
	slot60_0(slot0, slot1)
	slot61_0(slot1)

	slot1.__index = slot62_0(slot1)
	slot1.__newindex = slot63_0(slot1)

	return slot2
end
