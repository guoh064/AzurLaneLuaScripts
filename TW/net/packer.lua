local slot0_0, slot1_0
pg = pg or {}
slot0_0 = pg
slot0_0.Packer = singletonClass("Packer")
slot1_0 = slot0_0.Packer
slot1_0.ps = nil

slot1_0.Ctor = function(slot0)
	slot0._protocols = {}
	slot1_0.ps = PackStream.New()
	slot0.defaultBuffSize = 8192
end

slot1_0.Pack = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot3:SerializeToString()
	slot5 = ""
	slot6 = slot0.ps

	if #slot4 > slot0.defaultBuffSize - 7 then
		slot6 = PackStream.New(#slot4 + 7)
	end

	if slot6.Length ~= 0 then
		print("### pack string error !!!!!!!!!!!")
	end

	if #slot4 == 0 then
		slot6:WriteUint16(6)
	else
		slot6:WriteUint16(5 + #slot4)
	end

	slot6:WriteUint8(0)
	slot6:WriteUint16(slot2)
	slot6:WriteUint16(slot1)
	slot6:WriteBuffer(slot4)

	return slot6:ToArray()
end

slot1_0.Unpack = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1_0.GetInstance():GetProtocolWithName("sc_" .. slot1)

	if slot3 ~= nil then
		slot4 = slot3._object[slot3._name]()

		slot4:ParseFromString(slot2)

		return slot4
	end
end

slot1_0.GetProtocolWithName = function(slot0, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	if slot0._protocols[slot1] ~= nil then
		return slot0._protocols[slot1]
	end

	slot2 = string.sub(slot1, 4, #slot1)
	slot3_1 = "Net/Protocol/"
	slot4_1 = "p" .. string.sub(slot2, 1, 2) .. "_pb"
	slot5_1 = nil

	pcall(function ()
		slot5_1 = require(slot3_1 .. slot4_1)
	end)

	if slot5_1 then
		slot6 = slot0_0.Protocol.New(slot2, slot1, package.loaded[slot4_1])
		slot0._protocols[slot1] = slot6

		return slot6
	else
		return nil
	end
end
