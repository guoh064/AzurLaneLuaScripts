slot0 = class("IslandEvent", import(".BaseVO"))

slot0.bindConfigTable = function(slot0)
	return pg.activity_map_event_data
end

slot0.Ctor = function(slot0, slot1)
	slot0.id = slot1.id
	slot0.configId = slot1.id
end

slot0.CheckTrigger = function(slot0, slot1_1)
	local slot2, slot3
	if slot0:getConfig("type") == 2 then
		slot2 = underscore.detect(slot0:getConfig("params"), function (slot0)
			return slot0[1] == slot1_1
		end)

		assert(slot2, string.format("event_%d without params option_%d", slot0.id, slot1_1))

		if slot2[2] then
			slot3 = {
				type = unpack(slot2[2])
			}

			assert(slot3.type == DROP_TYPE_RESOURCE or slot3.type == DROP_TYPE_ITEM or DROP_TYPE_USE_ACTIVITY_DROP < slot3.type, "error config cosume type")

			if slot3:getOwnedCount() < slot3.count then
				return false, i18n("common_no_item_1")
			end
		end
	end

	return true
end

slot0.AfterTrigger = function(slot0, slot1_1)
	local slot2
	if slot0:getConfig("type") == 2 then
		slot2 = underscore.detect(slot0:getConfig("params"), function (slot0)
			return slot0[1] == slot1_1
		end)

		if slot2[2] then
			local slot3_1, slot4_1, slot5_1
			slot3_1, slot4_1, slot5_1 = unpack(slot2[2])

			switch(slot3_1, {
				[DROP_TYPE_RESOURCE] = function ()
					local slot0, slot1
					slot0 = getProxy(PlayerProxy)
					slot1 = slot0:getData()

					slot1:consume({
						[id2res(slot4_1)] = slot5_1
					})
					slot0:updatePlayer(slot1)
				end,
				[DROP_TYPE_ITEM] = function ()
					getProxy(BagProxy):removeItemById(slot4_1, slot5_1)
				end
			}, function ()
				local slot0, slot1
				assert(DROP_TYPE_USE_ACTIVITY_DROP < slot3_1)

				slot0 = getProxy(ActivityProxy)
				slot1 = slot0:getActivityById(pg.activity_drop_type[slot3_1].activity_id)

				slot1:addVitemNumber(slot4_1, -slot5_1)
				slot0:updateActivity(slot1)
			end)
		end
	end
end

return slot0
