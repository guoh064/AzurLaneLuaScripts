slot0 = class("MarkAssultShipRecommandCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot10, slot3_1, slot4_1, slot5_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.cmd
	slot5_1 = getProxy(GuildProxy)
	slot6 = slot5_1:getRawData()

	if not slot6 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_no_exist"))

		return
	end

	if not GuildMember.IsAdministrator(slot6:getSelfDuty()) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("guild_commander_and_sub_op"))

		return
	end

	slot8_1 = GuildAssaultFleet.GetUserId(slot3_1)
	slot9_1 = GuildAssaultFleet.GetRealId(slot3_1)

	print(slot8_1, slot9_1, slot4_1)

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(61033, {
		recommend_uid = slot8_1,
		recommend_shipid = slot9_1,
		cmd = slot4_1
	}, 61034, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = slot5_1:getData()
			slot2 = slot1:getMemberById(slot8_1)

			assert(slot2)

			slot3 = slot2:GetAssaultFleet()

			if slot4_1 == GuildConst.RECOMMAND_SHIP then
				slot3:SetShipBeRecommanded(slot9_1, true)
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_assult_ship_recommend"))
			elseif slot4_1 == GuildConst.CANCEL_RECOMMAND_SHIP then
				slot3:SetShipBeRecommanded(slot9_1, false)
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_cancel_assult_ship_recommend"))
			end

			slot5_1:updateGuild(slot1)
			slot0_1:sendNotification(GAME.GUILD_RECOMMAND_ASSULT_SHIP_DONE, {
				shipId = slot3_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
