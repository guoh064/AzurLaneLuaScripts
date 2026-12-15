local slot6, slot0_0
slot0_0 = class("WorldCollectionProxy", import("....BaseEntity"))
slot0_0.Fields = {
	storyGroup = "table",
	data = "table",
	placeGroup = "table"
}
slot0_0.EventPlaceUnlock = "WorldCollectionProxy.EventPlaceUnlock"
slot0_0.WorldCollectionType = {
	FILE = 1,
	RECORD = 2
}
slot0_0.WorldCollectionTemplate = {}
slot0_0.WorldCollectionTemplateExtend = {}

for slot4, slot5 in ipairs(pg.world_collection_file_template.all) do
	slot6 = pg.world_collection_file_template[slot5]

	if slot0_0.WorldCollectionTemplate[slot5] ~= nil then
		assert(false, "Repeat Collection UID " .. slot5)
	end

	slot0_0.WorldCollectionTemplate[slot5] = slot6
	slot0_0.WorldCollectionTemplateExtend[slot5] = slot0_0.WorldCollectionTemplateExtend[slot5] or {}
	slot0_0.WorldCollectionTemplateExtend[slot5].type = slot0_0.WorldCollectionType.FILE
end

for slot4, slot5 in ipairs(pg.world_collection_file_group.all) do
	slot6 = pg.world_collection_file_group[slot5]

	for slot10, slot11 in ipairs(slot6.child) do
		if slot0_0.WorldCollectionTemplate[slot11] ~= nil then
			slot0_0.WorldCollectionTemplateExtend[slot11].group = slot6.id
		else
			assert(false, "Missing Collection FILE UID " .. slot11)
		end
	end
end

for slot4, slot5 in ipairs(pg.world_collection_record_template.all) do
	slot6 = pg.world_collection_record_template[slot5]

	if slot0_0.WorldCollectionTemplate[slot5] ~= nil then
		assert(false, "Repeat Collection UID " .. slot5)
	end

	slot0_0.WorldCollectionTemplate[slot5] = slot6
	slot0_0.WorldCollectionTemplateExtend[slot5] = slot0_0.WorldCollectionTemplateExtend[slot5] or {}
	slot0_0.WorldCollectionTemplateExtend[slot5].type = slot0_0.WorldCollectionType.RECORD
end

for slot4, slot5 in ipairs(pg.world_collection_record_group.all) do
	slot6 = pg.world_collection_record_group[slot5]

	for slot10, slot11 in ipairs(slot6.child) do
		if slot0_0.WorldCollectionTemplate[slot11] ~= nil then
			slot0_0.WorldCollectionTemplateExtend[slot11].group = slot6.id
		else
			assert(false, "Missing Collection RECORD UID " .. slot11)
		end
	end
end

slot0_0.GetCollectionTemplate = function(slot0)
	local slot1
	slot1 = slot0_0.WorldCollectionTemplate[slot0]

	assert(slot1, "Missing WorldCollection Config ID: " .. (slot0 or "NIL"))

	return slot1
end

slot0_0.GetCollectionType = function(slot0)
	local slot1
	slot1 = slot0_0.WorldCollectionTemplateExtend[slot0]

	assert(slot1 and slot1.type, "Missing WorldCollection Type ID: " .. (slot0 or "NIL"))

	return slot1.type
end

slot0_0.GetCollectionGroup = function(slot0)
	local slot1
	slot1 = slot0_0.WorldCollectionTemplateExtend[slot0]

	assert(slot1 and slot1.group, "Missing WorldCollection Type ID: " .. (slot0 or "NIL"))

	return slot1.group
end

slot0_0.GetCollectionFileGroupTemplate = function(slot0)
	local slot1
	slot1 = pg.world_collection_file_group[slot0]

	assert(slot1, "Missing world_collection_file_group Config ID: " .. (slot0 or "NIL"))

	return slot1
end

slot0_0.GetCollectionFileTemplate = function(slot0)
	local slot1
	slot1 = pg.world_collection_file_template[slot0]

	assert(slot1, "Missing world_collection_file_template Config ID: " .. (slot0 or "NIL"))

	return slot1
end

slot0_0.GetCollectionRecordGroupTemplate = function(slot0)
	local slot1
	slot1 = pg.world_collection_record_group[slot0]

	assert(slot1, "Missing world_collection_record_group Config ID: " .. (slot0 or "NIL"))

	return slot1
end

slot0_0.GetCollectionRecordTemplate = function(slot0)
	local slot1
	slot1 = pg.world_collection_record_template[slot0]

	assert(slot1, "Missing world_collection_record_template Config ID: " .. (slot0 or "NIL"))

	return slot1
end

slot0_0.Setup = function(slot0, slot1)
	slot0.data = {}

	for slot5, slot6 in ipairs(slot1) do
		slot0.data[slot6] = true
	end
end

slot0_0.Unlock = function(slot0, slot1)
	if not slot0.data[slot1] then
		slot0.data[slot1] = true
	end
end

slot0_0.IsUnlock = function(slot0, slot1)
	return tobool(slot0.data[slot1])
end

return slot0_0
