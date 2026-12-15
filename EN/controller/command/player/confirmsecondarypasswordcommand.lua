slot0 = class("ConfirmSecondaryPasswordCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot1:getBody()
	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11609, {
		password = slot2.pwd
	}, 11610, function (slot0)
		local slot2
		pg.UIMgr.GetInstance():LoadingOff()

		if slot0.result == 0 then
			slot2 = getProxy(SecondaryPWDProxy):getRawData()
			slot2.state = 2
			slot2.fail_cd = nil
			slot2.fail_count = 0
		end

		slot0_1:sendNotification(GAME.CONFIRM_PASSWORD_DONE, slot0)
	end)
end

return slot0
