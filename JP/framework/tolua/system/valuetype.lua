local slot0_0
slot0_0 = {
	[Vector3] = 1,
	[Quaternion] = 2,
	[Vector2] = 3,
	[Color] = 4,
	[Vector4] = 5,
	[Ray] = 6,
	[Bounds] = 7,
	[Touch] = 8,
	[LayerMask] = 9,
	[RaycastHit] = 10,
	[int64] = 11,
	[uint64] = 12
}

AddValueType = function(slot0, slot1)
	slot0_0[slot0] = slot1
end

GetLuaValueType = (function ()
	local slot0_1, slot1_1
	slot0_1 = getmetatable
	slot1_1 = slot0_0

	return function (slot0)
		local slot1
		slot1 = slot0_1(slot0)

		if slot1 == nil then
			return 0
		end

		return slot1_1[slot1] or 0
	end
end)()
