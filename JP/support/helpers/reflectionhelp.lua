local slot1, slot2_0
slot1 = System.Reflection.BindingFlags
slot2_0 = bit.bor(slot1.Instance, slot1.Public, slot1.NonPublic, slot1.FlattenHierarchy, slot1.Static)

return {
	RefCallStaticMethod = function (slot0, slot1, slot2, slot3)
		local slot4, slot5
		slot4, slot5 = nil

		if slot2 then
			slot4 = tolua.gettypemethod(slot0, slot1, slot2_0, Type.DefaultBinder, slot2, {})
			slot5 = slot4:Call(unpack(slot3))
		else
			slot4 = tolua.gettypemethod(slot0, slot1, slot2_0)
			slot5 = slot4:Call()
		end

		slot4:Destroy()

		return slot5
	end,
	RefCallStaticMethodEx = function (slot0, slot1, slot2, slot3)
		local slot5
		slot4, slot5 = nil
		slot4 = tolua.gettypemethod(slot0, slot1, slot2)
		slot5 = slot4:Call(unpack(slot3))

		slot4:Destroy()

		return slot5
	end,
	RefCallMethod = function (slot0, slot1, slot2, slot3, slot4)
		local slot5, slot6
		slot5, slot6 = nil

		if slot3 then
			slot5 = tolua.gettypemethod(slot0, slot1, slot2_0, Type.DefaultBinder, slot3, {})
			slot6 = slot5:Call(slot2, unpack(slot4))
		else
			slot5 = tolua.gettypemethod(slot0, slot1, slot2_0)
			slot6 = slot5:Call(slot2)
		end

		slot5:Destroy()

		return slot6
	end,
	RefCallMethodEx = function (slot0, slot1, slot2, slot3, slot4)
		local slot6
		slot5, slot6 = nil
		slot5 = tolua.gettypemethod(slot0, slot1, slot3)
		slot6 = slot5:Call(slot2, unpack(slot4))

		slot5:Destroy()

		return slot6
	end,
	RefGetField = function (slot0, slot1, slot2)
		local slot3, slot4
		slot3 = tolua.getfield(slot0, slot1, slot2_0)
		slot4 = slot3:Get(slot2)

		slot3:Destroy()

		return slot4
	end,
	RefSetField = function (slot0, slot1, slot2, slot3)
		local slot4
		slot4 = tolua.getfield(slot0, slot1, slot2_0)

		slot4:Set(slot2, slot3)
		slot4:Destroy()
	end,
	RefGetProperty = function (slot0, slot1, slot2)
		local slot3, slot4
		slot3 = tolua.getproperty(slot0, slot1, slot2_0)
		slot4 = slot3:Get(slot2, null)

		slot3:Destroy()

		return slot4
	end,
	RefSetProperty = function (slot0, slot1, slot2, slot3)
		local slot4
		slot4 = tolua.getproperty(slot0, slot1, slot2_0)

		slot4:Set(slot2, slot3, null)
		slot4:Destroy()
	end
}
