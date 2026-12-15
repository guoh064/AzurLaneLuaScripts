local slot0_0
slot0_0 = class("NewEducateBenefitCounter")
slot0_0.TYPE = {
	GAIN = 1,
	COST = 2
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.group = slot1.group

	slot0:InitData(slot1.change)
end

slot0_0.InitData = function(slot0, slot1)
	slot0.data = {}

	for slot5, slot6 in ipairs(slot1) do
		if not slot0.data[slot6.drop_type] then
			slot0.data[slot6.drop_type] = {}
		end

		slot0.data[slot6.drop_type][slot6.drop_id] = {
			[slot0_0.TYPE.GAIN] = slot6.positive_counter,
			[slot0_0.TYPE.COST] = slot6.negative_counter
		}
	end
end

slot0_0.UpdateData = function(slot0, slot1)
	local slot7, slot10
	for slot5, slot6 in ipairs(slot1) do
		if not slot0.data[slot6.drop_type] then
			slot0.data[slot6.drop_type] = {}
		end

		slot7 = slot0.data[slot6.drop_type][slot6.drop_id]
		slot10 = {
			[slot0_0.TYPE.GAIN] = (slot7 and slot7[slot0_0.TYPE.GAIN] or 0) + slot6.positive_counter,
			[slot0_0.TYPE.COST] = (slot7 and slot7[slot0_0.TYPE.COST] or 0) + slot6.negative_counter
		}
		slot0.data[slot6.drop_type][slot6.drop_id] = slot10
	end
end

slot0_0.GetValue = function(slot0, slot1, slot2, slot3)
	if not slot0.data[slot2] or not slot0.data[slot2][slot3] then
		return 0
	end

	return slot0.data[slot2][slot3][slot1]
end

return slot0_0
