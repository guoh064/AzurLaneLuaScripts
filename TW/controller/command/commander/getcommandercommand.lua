slot0 = class("GetCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.callback
	slot5_1 = defaultValue(slot2.notify, true)
	slot6_1 = getProxy(CommanderProxy)
	slot7_1 = slot6_1:getBoxById(slot3_1)

	if getProxy(PlayerProxy):getRawData().commanderBagMax <= slot6_1:getCommanderCnt() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_capcity_is_max"))

		if slot4_1 then
			slot4_1()
		end

		return
	end

	if slot7_1:getState() ~= CommanderBox.STATE_FINISHED then
		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(25004, {
		boxid = slot3_1
	}, 25005, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = Commander.New(slot0.commander)

			slot6_1:addCommander(slot1)
			slot7_1:finish()

			if slot5_1 then
				slot0_1:sendNotification(GAME.COMMANDER_ON_OPEN_BOX_DONE, {
					commander = slot1:clone(),
					boxId = slot3_1,
					callback = slot4_1
				})
			elseif slot4_1 then
				slot4_1(slot1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_acquire_erro", slot0.result))

			if slot4_1 then
				slot4_1()
			end
		end
	end)
end

return slot0
