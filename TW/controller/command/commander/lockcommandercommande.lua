slot0 = class("LockCommanderCommande", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.commanderId
	slot4_1 = slot2.flag
	slot5_1 = getProxy(CommanderProxy)
	slot6_1 = slot5_1:getCommanderById(slot3_1)

	if not slot6_1 or slot6_1:getLock() == slot4_1 then
		return
	end

	slot7 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(25016, {
			commanderid = slot3_1,
			flag = slot4_1
		}, 25017, function (slot0)
			if slot0.result == 0 then
				slot6_1:setLock(slot4_1)
				slot5_1:updateCommander(slot6_1)
				slot0_1:sendNotification(GAME.COMMANDER_LOCK_DONE, {
					commander = slot6_1,
					flag = slot4_1
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_lock_erro", slot0.result))
			end
		end)
	end

	if slot4_1 == 0 then
		slot8 = pg.SecondaryPWDMgr.GetInstance()

		slot8:LimitedOperation(slot8.UNLOCK_COMMANDER, slot3_1, slot7)
	else
		slot7()
	end
end

return slot0
