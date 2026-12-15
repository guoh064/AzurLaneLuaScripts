slot0 = class("IslandShipAttrUpgradeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot8, slot9, slot10, slot2_1, slot6_1, slot7_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1.id
	slot6_1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot3)

	if not slot6_1 then
		return
	end

	slot7_1 = slot2_1.attrKy
	slot8 = {}
	slot9 = pairs
	slot10 = slot2_1.list or {}

	for slot12, slot13 in slot9(slot10) do
		table.insert(slot8, {
			id = slot12,
			num = slot13
		})
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(21605, {
		ship_id = slot3,
		type = slot7_1,
		item_list = slot8
	}, 21606, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = Clone(slot6_1)
			slot2 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
			slot3 = 0
			slot4 = pairs
			slot5 = slot2_1.list or {}

			for slot7, slot8 in slot4(slot5) do
				slot3 = slot3 + tonumber(IslandItem.New({
					id = slot7
				}):GetUseArg()) * slot8

				slot2:RemoveItem(slot7, slot8)
			end

			slot6_1:AddExtraAttr(IslandShipAttr.GetAtrrName(slot7_1), slot3)
			slot0_1:sendNotification(GAME.ISLNAD_SHIP_ATTR_UPGRADE_DONE)
			IslandAchievementHelper.OnShipAttrUpgrade(slot1, slot6_1)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShipAttrUpgrade(slot1, slot6_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
