slot0 = class("SetSecondaryPasswordCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.UIMgr.GetInstance()

	slot3:LoadingOn()

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11605, {
		password = slot2_1.pwd,
		notice = slot2_1.tip,
		system_list = slot2_1.settings
	}, 11606, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		if slot0.result == 0 then
			getProxy(SecondaryPWDProxy):OnFirstSet(slot2_1)
		end

		slot0_1:sendNotification(GAME.SET_PASSWORD_DONE, slot0)
	end)
end

return slot0
