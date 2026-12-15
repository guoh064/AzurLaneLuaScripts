local slot0_0
slot0_0 = class("WorldInventoryProxy", import("...BaseEntity"))
slot0_0.Fields = {
	data = "table"
}
slot0_0.EventUpdateItem = "WorldInventoryProxy.EventUpdateItem"

slot0_0.Build = function(slot0)
	slot0.data = {}
end

slot0_0.Setup = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot1) do
		slot7 = WorldItem.New(slot6)
		slot0.data[slot7.id] = slot7

		slot0:DispatchEvent(slot0_0.EventUpdateItem, slot7:clone())
	end
end

slot0_0.GetItem = function(slot0, slot1)
	return slot0.data[slot1]
end

slot0_0.GetItemCount = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetItem(slot1)

	return slot2 and slot2.count or 0
end

slot0_0.AddItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetItem(slot1)

	if slot3 then
		slot3.count = slot3.count + slot2
	else
		slot3 = WorldItem.New({
			id = slot1,
			count = slot2
		})
		slot0.data[slot1] = slot3
	end

	slot0:DispatchEvent(slot0_0.EventUpdateItem, slot3:clone())
end

slot0_0.RemoveItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetItem(slot1)

	if slot3 then
		slot2 = slot2 or slot3.count

		assert(slot2 <= slot3.count, "item count not enough: " .. slot3.id)

		slot3.count = slot3.count - slot2

		if slot3.count == 0 then
			slot0.data[slot1] = nil
		end

		slot0:DispatchEvent(slot0_0.EventUpdateItem, slot3:clone())
	end
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:GetItem(slot1)

	if slot3 then
		slot3.count = slot2

		slot0:DispatchEvent(slot0_0.EventUpdateItem, slot3:clone())
	end
end

slot0_0.GetItemList = function(slot0)
	return _(slot0.data):chain():values():filter(function (slot0)
		return slot0.count > 0
	end):value()
end

slot0_0.CalcResetExchangeResource = function(slot0)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in pairs(slot0.data) do
		slot7 = {
			type = slot6:getConfig("item_transform_item_type"),
			id = slot6:getConfig("item_transform_item_id"),
			count = slot6:getConfig("item_transform_item_number")
		}

		if slot7.type > 0 then
			slot1[slot7.type] = slot1[slot7.type] or {}
			slot1[slot7.type][slot7.id] = defaultValue(slot1[slot7.type][slot7.id], 0) + math.floor(slot6.count / slot6:getConfig("item_transform_num")) * slot7.count
		end
	end

	return slot1
end

slot0_0.GetItemsByType = function(slot0, slot1_1)
	return underscore.filter(slot0:GetItemList(), function (slot0)
		return slot0:getWorldItemType() == slot1_1
	end)
end

return slot0_0
