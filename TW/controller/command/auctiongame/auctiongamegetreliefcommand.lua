slot0 = class("AuctionGameGetReliefCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	slot2 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(23426, {
		arg = 1
	}, 23427, function (slot0)
		local slot2, slot4
		if slot0.result == 0 then
			slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_AUCTION_GAME)
			slot4 = PlayerConst.GetTranAwards({}, {
				award_list = {
					{
						type = DROP_TYPE_VITEM,
						id = slot2:getConfig("config_client").itemID,
						number = pg.gameset.auction_relief_payment.key_value
					}
				}
			})

			getProxy(AuctionGameBaseProxy):AddReliefCnt()
			pg.m02:sendNotification(GAME.AUCTION_GAME_GET_RELIEF_DONE, slot4)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
