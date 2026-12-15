slot0 = class("IslandInviteTradeCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot5, slot7, slot3_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.list
	slot4 = slot2.mapId
	slot5 = slot2.price

	if #slot3_1 <= 0 then
		return
	end

	slot6_1 = getProxy(IslandProxy)
	slot6_1 = slot6_1:GetIsland()
	slot6_1 = slot6_1:GetTradeAgency()
	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(21245, {
		friend_list = slot3_1,
		map_id = slot4,
		price = slot5
	}, 21246, function (slot0)
		if slot0.result == 0 then
			slot6_1:UpdateInviteList(slot3_1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_trade_invite_success"))
		end
	end)
end

return slot0
