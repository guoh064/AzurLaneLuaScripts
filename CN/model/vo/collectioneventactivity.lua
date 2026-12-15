local slot0_0
slot0_0 = class("CollectionEventActivity", import(".Activity"))

slot0_0.Ctor = function(slot0, slot1)
	local slot7
	slot0_0.super.Ctor(slot0, slot1)

	slot0.collections = {}

	for slot5, slot6 in ipairs(slot1.collection_list) do
		slot7 = EventInfo.New(slot6)

		slot7:SetActivityId(slot0.id)
		table.insert(slot0.collections, slot7)
	end
end

slot0_0.getDayIndex = function(slot0)
	slot2 = pg.TimeMgr.GetInstance()

	return slot2:DiffDay(slot0.data1, slot2:GetServerTime()) + 1
end

slot0_0.GetCollectionList = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1:getConfig("config_data")
	slot2_1 = slot0_1:getDayIndex()
	slot0_1.collections = underscore.filter(slot0_1.collections, function (slot0)
		if table.contains(slot0_1:getData1List(), slot0.id) then
			return false
		end

		if table.indexof(slot1_1, slot0.id) < slot2_1 and slot0:GetState() < EventInfo.StateActive then
			return false
		end

		return true
	end)

	if #slot0_1.collections == 0 and slot1_1[slot2_1] and not table.contains(slot0_1:getData1List(), slot1_1[slot2_1]) then
		table.insert(slot0_1.collections, EventInfo.New({
			finish_time = 0,
			over_time = 0,
			id = slot1_1[slot2_1],
			ship_id_list = {},
			activity_id = slot0_1.id
		}))
	end

	return slot0_1.collections
end

return slot0_0
