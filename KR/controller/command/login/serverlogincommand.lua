local slot0_0
slot0_0 = class("ServerLoginCommand", pm.SimpleCommand)
slot0_0.LoginLastTime = 0
slot0_0.LoginSafeLock = 0

slot0_0.execute = function(slot0_1, slot1)
	local slot3, slot4, slot9, slot10, slot2_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2_1 = slot1:getBody()

	assert(isa(slot2_1, Server), "should be an instance of Server")

	slot3 = slot2_1:getHost()
	slot4 = slot2_1:getPort()

	originalPrint("connect to game server - " .. slot3 .. ":" .. slot4)

	slot5_1 = getProxy(UserProxy)
	slot6_1 = slot5_1:getData()
	slot7_1 = pg.SdkMgr.GetInstance():GetChannelUID()

	if slot7_1 == "" then
		slot7_1 = PLATFORM_LOCAL
	end

	slot8_1 = function(slot0)
		local slot1
		slot1 = pg.ConnectionMgr.GetInstance()

		slot1:Send(10022, {
			platform = slot7_1,
			account_id = slot6_1.uid,
			server_ticket = slot0 or slot6_1.token,
			serverid = slot2_1.id,
			check_key = HashUtil.CalcMD5(slot6_1.token .. AABBUDUD),
			device_id = pg.SdkMgr.GetInstance():GetDeviceId()
		}, 10023, function (slot0)
			if slot0.result == 0 then
				originalPrint("connect success: " .. slot0.user_id)

				if slot2_1.status == Server.STATUS.REGISTER_FULL and slot0.user_id == 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("login_register_full"))
					pg.ConnectionMgr.GetInstance():onDisconnected(true)
				else
					slot6_1.token = slot0.server_ticket
					slot6_1.server = slot2_1.id

					slot5_1:setLastLogin(slot6_1)
					slot5_1:SaveCacheGatewayFlag(slot6_1.arg2)
					getProxy(ServerProxy):setLastServer(slot2_1.id, slot6_1.uid)
					slot0_1:sendNotification(GAME.SERVER_LOGIN_SUCCESS, {
						uid = slot0.user_id
					})
					pg.TrackerMgr.GetInstance():Tracking(TRACKING_ROLE_LOGIN, nil, slot0.user_id)

					if slot0.user_id == 0 then
						pg.SdkMgr.GetInstance():ChooseServer(tostring(slot2_1.id), slot2_1.name)
					end
				end
			elseif slot0.result == 13 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_not_ready"))
			elseif slot0.result == 15 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_rigister_full"))
			elseif slot0.result == 17 then
				slot0_1:sendNotification(GAME.SERVER_LOGIN_FAILED_USER_BANNED, slot0.user_id)
			elseif slot0.result == 6 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_login_full"))
			elseif slot0.result == 18 then
				slot0_1:sendNotification(GAME.SERVER_LOGIN_WAIT, math.floor(slot0.db_load / 100 + slot0.server_load / 1000 + 1))
			elseif slot0.result == 1050 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_midnightpressure"))
			else
				slot0_1:sendNotification(GAME.SERVER_LOGIN_FAILED, slot0.result)
			end
		end, false)
	end

	slot9 = os.time()
	slot0_0.LoginSafeLock = slot0_0.LoginSafeLock + 1

	if math.abs(slot9 - slot0_0.LoginLastTime) > 1 or slot0_0.LoginSafeLock >= 5 then
		slot0_0.LoginLastTime = slot9
		slot0_0.LoginSafeLock = 0

		if pg.ConnectionMgr.GetInstance():getConnection() and pg.ConnectionMgr.GetInstance():isConnected() then
			slot8_1()
		else
			slot10 = pg.ConnectionMgr.GetInstance()

			slot10:SetProxyHost(slot2_1.proxyHost, slot2_1.proxyPort)

			slot10 = pg.ConnectionMgr.GetInstance()

			slot10:Connect(slot3, slot4, function ()
				originalPrint("server: " .. slot2_1.id .. " uid: " .. slot6_1.uid)
				slot8_1()
			end, 6)
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_frequence"))
	end
end

return slot0_0
