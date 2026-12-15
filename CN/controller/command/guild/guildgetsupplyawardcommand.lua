slot0 = class("GuildGetSupplyAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot6, slot7, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(GuildProxy)
	slot4 = slot3_1:getData()

	if not slot4 then
		return
	end

	if not slot4:isOpenedSupply() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_supply_no_open"))

		return
	end

	if slot4:getSupplyCnt() <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_supply_award_got"))

		return
	end

	slot6 = slot4:getMemberById(getProxy(PlayerProxy):getData().id)

	if not slot6 or slot6:isNewMember() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_new_member_get_award_tip"))

		return
	end

	if slot6:IsRecruit() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_duty_is_too_low"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(62009, {
		type = 0
	}, 62010, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = GetZeroTime() - 86400
			slot2 = slot3_1:getData()

			if not slot2:ExistSupply() then
				slot1 = slot2:GetSupplyEndTime()
			end

			slot2:updateSupplyTime(slot1)
			slot3_1:updateGuild(slot2)
			slot0_1:sendNotification(GAME.GUILD_GET_SUPPLY_AWARD_DONE, {
				list = PlayerConst.addTranDrop(slot0.drop_list)
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
