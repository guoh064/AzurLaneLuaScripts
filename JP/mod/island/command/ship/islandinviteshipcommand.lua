slot0 = class("IslandInviteShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().id
	slot4_1 = getProxy(IslandProxy)
	slot4_1 = slot4_1:GetIsland()
	slot4_1 = slot4_1:GetCharacterAgency()
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21609, {
		ship_id = slot3_1
	}, 21610, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot4_1:RemoveInvite(slot3_1)

			slot1 = IslandShip.New(slot0.ship)

			slot4_1:AddShip(slot1)
			slot0_1:sendNotification(GAME.ISLAND_INVITE_SHIP_DONE, {
				ship = slot1
			})
			IslandBookHelper.OnAddNewShip(slot1.id)
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.UNLOCK_SHIP)
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandUnlockShip(slot3_1))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
