slot0 = class("IslandUseShipExpBookCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot8, slot9, slot2_1, slot3_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.id
	slot6_1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot3_1)

	if not slot6_1 then
		return
	end

	slot7 = {}
	slot8 = pairs
	slot9 = slot2_1.list or {}

	for slot11, slot12 in slot8(slot9) do
		table.insert(slot7, {
			id = slot11,
			num = slot12
		})
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(21607, {
		ship_id = slot3_1,
		item_list = slot7
	}, 21608, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = slot6_1:GetLevel()

			slot6_1:AddExp(slot0.add_exp)

			slot2 = slot6_1:GetLevel()

			if slot1 < slot2 then
				IslandAchievementHelper.OnShipUpgrade(slot1, slot2)
				IslandBookHelper.OnShipUpgradeOrBreakOut(slot3_1)
				pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipUpgrade(slot6_1.id, slot2))
			end

			slot3 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
			slot4 = pairs
			slot5 = slot2_1.list or {}

			for slot7, slot8 in slot4(slot5) do
				slot3:RemoveItem(slot7, slot8)
			end

			slot0_1:sendNotification(GAME.ISLAND_USE_SHIP_EXP_BOOK_DONE)
		end
	end)
end

return slot0
