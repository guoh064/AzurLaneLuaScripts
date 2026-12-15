slot0 = class("ResetCommanderTalentsCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot11, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1, slot10_1
	slot3 = slot1:getBody().id
	slot4_1 = getProxy(CommanderProxy)
	slot5_1 = slot4_1:getCommanderById(slot3)

	if not slot5_1 then
		return
	end

	if pg.TimeMgr.GetInstance():GetServerTime() < slot5_1:GetNextResetAbilityTime() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_time_no_rearch"))

		return
	end

	slot6 = slot5_1:getTalentOrigins()
	slot7_1 = slot5_1:getTalents()

	if #slot6 == #slot7_1 and _.all(slot6, function (slot0_2)
		return _.any(slot7_1, function (slot0)
			return slot0.id == slot0_2.id
		end)
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_is_not_need"))

		return
	end

	slot8_1 = getProxy(PlayerProxy)
	slot9_1 = slot8_1:getData()
	slot10_1 = slot5_1:getResetTalentConsume()

	if slot9_1.gold < slot10_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(25014, {
		commanderid = slot3
	}, 25015, function (slot0)
		if slot0.result == 0 then
			slot9_1:consume({
				gold = slot10_1
			})
			slot8_1:updatePlayer(slot9_1)
			slot5_1:resetTalents()
			slot5_1:updatePt(0)
			slot5_1:updateNotLearnedList({})
			slot4_1:updateCommander(slot5_1)
			slot5_1:updateAbilityTime(pg.TimeMgr.GetInstance():GetServerTime())
			slot0_1:sendNotification(GAME.COMMANDER_RESET_TALENTS_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_reset_talent_erro", slot0.result))
		end
	end)
end

return slot0
