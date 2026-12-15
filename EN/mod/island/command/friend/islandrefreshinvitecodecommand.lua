slot0 = class("IslandRefreshInviteCodeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().auto
	slot4_1 = getProxy(IslandProxy):GetIsland():GetAccessAgency()

	if slot4_1:isFreshInviteCode() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_inviteCode_refresh"))

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21008, {
		type = 0
	}, 21009, function (slot0)
		if slot0.result == 0 then
			slot4_1:SetInviteCode(slot0.invite_code)

			if not slot3_1 then
				slot4_1:MarkFreshInviteCodeFlag()
			end

			slot0_1:sendNotification(GAME.ISLAND_REFRESH_INVITECODE_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_flash_success"))
		end
	end)
end

return slot0
