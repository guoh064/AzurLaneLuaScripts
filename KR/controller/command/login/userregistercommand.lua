slot0 = class("UserRegisterCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()

	assert(isa(slot2_1, User), "should be an instance of User")

	if slot2_1.type ~= 2 then
		originalPrint("用户类型错误")

		return
	end

	originalPrint("connect to gateway - " .. NetConst.GATEWAY_HOST .. ":" .. NetConst.GATEWAY_PORT)

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Connect(NetConst.GATEWAY_HOST, NetConst.GATEWAY_PORT, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(10001, {
			account = slot2_1.arg1,
			password = slot2_1.arg2,
			mail_box = slot2_1.arg3
		}, 10002, function (slot0)
			originalPrint("disconnect from gateway...")
			pg.ConnectionMgr.GetInstance():Disconnect()

			if slot0.result == 0 then
				slot0_1.facade:sendNotification(GAME.USER_REGISTER_SUCCESS, slot2_1)
			else
				slot0_1.facade:sendNotification(GAME.USER_REGISTER_FAILED, slot0.result)
			end
		end, false)
	end)
end

return slot0
