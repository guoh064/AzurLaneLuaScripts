local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0_0 = pcall
slot1_0 = pairs
slot2_0 = error
slot3_0 = rawset
slot4_0 = rawget
slot5_0 = string
slot6_0 = tolua_tag
slot7_0 = getmetatable
slot8_0 = nil
slot9_0 = require("Framework.tolua.System.Injection.InjectionBridgeInfo")

slot10_0 = function(slot0)
	local slot1
	slot1 = slot7_0(slot0)

	if slot4_0(slot1, slot6_0) ~= 1 then
		slot2_0("Can't Inject")
	end

	return slot1
end

slot11_0 = function()
	if slot8_0 == nil then
		slot8_0 = LuaInterface.LuaInjectionStation
	end
end

slot12_0 = function(slot0, slot1)
	local slot9, slot10, slot2_1, slot3_1
	slot2_1 = slot0.__index
	slot3_1 = {}

	for slot7, slot8 in slot1_0(slot1) do
		slot9, slot10 = slot8()

		if slot10 == LuaInterface.InjectType.Replace or slot10 == LuaInterface.InjectType.ReplaceWithPostInvokeBase or slot10 == LuaInterface.InjectType.ReplaceWithPreInvokeBase then
			slot3_0(slot3_1, slot7, slot9)
		end
	end

	slot0.__index = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = slot4_0(slot3_1, slot1)

		if slot2 ~= nil then
			return slot2
		end

		slot3, slot4 = slot0_0(slot2_1, slot0, slot1)

		if slot3 then
			return slot4
		else
			slot2_0(slot4)

			return nil
		end
	end
end

InjectByModule = function(slot0, slot1)
	local slot2
	slot2 = slot10_0(slot0)

	InjectByName(slot2[".name"], slot1)
	slot12_0(slot2, slot1)
end

InjectByName = function(slot0, slot1)
	local slot2, slot8, slot9, slot10
	slot11_0()

	slot2 = slot4_0(slot9_0, slot0)

	if slot2 == nil then
		slot2_0(slot5_0.format("Module %s Can't Inject", slot0))
	end

	for slot6, slot7 in slot1_0(slot1) do
		slot8, slot9 = slot7()
		slot10 = slot4_0(slot2, slot6)

		if slot10 == nil then
			slot2_0(slot5_0.format("Function %s Doesn't Exist In Module %s", slot6, slot0))
		end

		slot8_0.CacheInjectFunction(slot10, slot9.ToInt(slot9), slot8)
	end
end

require("Framework.tolua.System.Injection.LuaInjectionBus")
