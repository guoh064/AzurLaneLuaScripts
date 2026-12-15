slot0 = class("TrophyClaimCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().trophyID
	slot4_1 = getProxy(CollectionProxy)
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(17301, {
		id = slot3_1
	}, 17302, function (slot0)
		local slot2
		if slot0.result == 0 then
			slot4_1:updateTrophyClaim(slot3_1, slot0.timestamp)

			slot2 = {}

			for slot6, slot7 in ipairs(slot0.next) do
				slot2[#slot2 + 1] = Trophy.New(slot7)
			end

			slot4_1:unlockNewTrophy(slot2)
			slot0_1:sendNotification(GAME.TROPHY_CLAIM_DONE, {
				trophyID = slot3_1
			})
			slot4_1:updateTrophy()
		end
	end)
end

return slot0
