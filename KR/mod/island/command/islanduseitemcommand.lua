slot0 = class("IslandUseItemCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot4_1 = slot4_1 or 1
	slot5_1 = slot2.arg
	slot5_1 = slot5_1 or {}
	slot6_1 = getProxy(IslandProxy):GetIsland()
	slot7_1 = slot6_1:GetInventoryAgency()

	if slot7_1:GetOwnCount(slot3_1) < slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(21026, {
		id = slot3_1,
		count = slot4_1,
		arg = slot5_1
	}, 21027, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = IslandDropHelper.AddItems(slot0)

			for slot5, slot6 in ipairs(slot0.ship_list) do
				slot6_1:GetCharacterAgency():AddShip(IslandShip.New(slot6))
			end

			slot7_1:RemoveItem(slot3_1, slot4_1)
			slot0_1:HandleUsageEffect(slot3_1, slot5_1)
			slot0_1:sendNotification(GAME.ISLAND_USE_ITEM_DONE, {
				dropData = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.HandleUsageEffect = function(slot0, slot1, slot2)
	slot3 = IslandItem.StaticGetUsageType(slot1)
end

return slot0
