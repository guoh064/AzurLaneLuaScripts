slot0 = class("IslandSyncDataMonitor", import(".IslandBaseMonitor"))

slot0.register = function(slot0_1)
	slot0_1:on(21212, function (slot0)
		local slot1
		if not slot0_1:GetIsland() then
			return
		end

		slot1 = {}

		for slot5, slot6 in ipairs(slot0.sync_ob_list) do
			table.insert(slot1, SyncUnitData.New(slot6))
		end

		slot0_1:GetIsland():DispatchEvent(IslandSyncMgr.ISLAND_SYNC_DATA_UPDATE, slot1)
	end)
	slot0_1:on(21207, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot9
		if not slot0_1:GetIsland() then
			return
		end

		slot1 = slot0_1:GetIsland()
		slot2 = slot1:GetInteractSyncAgency()
		slot3 = slot1:GetVisitorAgency():GetMapVisitorList()
		slot4 = ipairs
		slot5 = slot0.object_list or {}

		for slot7, slot8 in slot4(slot5) do
			slot9 = slot2:ApplyServerSlots(slot8.id, slot8.slots, slot8.status, IslandInteractSyncAgency.PHASE_SYNC)

			if slot9 then
				slot0_1:RecordLastInteract(slot2, slot3, slot8, slot9)
			end
		end
	end)
	slot0_1:on(21304, function (slot0)
		local slot2_2
		slot2_2 = getProxy(IslandProxy):GetIsland()

		pg.m02:sendNotification(GAME.ISLAND_EXIT, {
			id = slot0_1:GetIsland().id,
			callback = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_visit_tip4"))
				pg.m02:sendNotification(GAME.ISLAND_ENTER, {
					id = slot2_2.id
				})
			end
		})
	end)
end

slot0.RecordLastInteract = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot1:GetLocalPlayerId()

	for slot9, slot10 in ipairs(slot4.removed) do
		if slot10.ownerId ~= slot5 and slot2[slot10.ownerId] then
			slot1:ClearLastInteract(slot10.ownerId)
		end
	end

	for slot9, slot10 in ipairs(slot4.added) do
		if slot10.ownerId ~= slot5 and slot2[slot10.ownerId] then
			slot1:RecordLastInteract(slot10.ownerId, slot3.id, slot3.type)
		end
	end
end

return slot0
