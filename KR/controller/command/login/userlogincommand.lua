slot0 = class("UserLoginCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = slot1:getBody()

	assert(isa(slot2_1, User), "should be an instance of User")
	originalPrint("connect to gateway - " .. NetConst.GATEWAY_HOST .. ":" .. NetConst.GATEWAY_PORT)

	slot3_1 = pg.SdkMgr.GetInstance():GetChannelUID()

	if slot3_1 == "" then
		slot3_1 = PLATFORM_LOCAL
	end

	if not slot2_1.arg4 then
		slot2_1.arg4 = "0"
	end

	print("sessionid -- : " .. slot2_1.arg4)

	if slot2_1.arg4 == "0" then
		slot4_1 = slot2_1.arg3

		if not slot4_1 then
			slot4_1 = slot2_1.arg4
		end
	end

	originalPrint("login_type:", slot2_1.type, "arg1:", slot2_1.arg1, "arg2:", slot2_1.arg2, "arg3:", slot4_1, "arg4:", slot3_1, "check_key:", HashUtil.CalcMD5(slot2_1.arg1 .. AABBUDUD), "device:", PLATFORM)

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Connect(NetConst.GATEWAY_HOST, NetConst.GATEWAY_PORT, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(10020, {
			login_type = slot2_1.type,
			arg1 = slot2_1.arg1,
			arg2 = slot2_1.arg2,
			arg3 = slot4_1,
			arg4 = slot3_1,
			check_key = HashUtil.CalcMD5(slot2_1.arg1 .. AABBUDUD),
			device = PLATFORM
		}, 10021, function (slot0)
			local slot1, slot2, slot3, slot4, slot9
			originalPrint("disconnect from gateway...")
			pg.ConnectionMgr.GetInstance():Disconnect()

			if slot0.result == 0 then
				slot2_1.id = slot0.account_id
				slot2_1.uid = slot0.account_id
				slot2_1.token = slot0.server_ticket
				slot2_1.limitServerIds = slot0.limit_server_ids
				slot1 = getProxy(UserProxy)

				slot1:setLastLogin(slot2_1)
				slot1:SetLoginedFlag(true)

				slot2 = {}
				slot3 = {
					"*all gate info :"
				}

				for slot7, slot8 in ipairs(slot0.serverlist) do
					slot9 = Server.New({
						id = slot8.ids[1],
						host = slot8.ip,
						port = slot8.port,
						proxy_host = slot8.proxy_ip,
						proxy_port = slot8.proxy_port,
						status = slot8.state,
						name = slot8.name,
						tag_state = slot8.tag_state,
						sort = slot8.sort,
						ids = slot8.ids
					})
					slot3[#slot3 + 1] = slot8.proxy_ip .. ":" .. slot8.proxy_port
					slot3[#slot3 + 1] = slot8.ip .. ":" .. slot8.port

					slot9:display()
					table.insert(slot2, slot9)
				end

				originalPrint(table.concat(slot3, "\n"))

				slot4 = getProxy(ServerProxy)

				slot4:setServers(slot2, slot2_1.uid)

				if slot0.limit_server_ids and #slot0.limit_server_ids > 0 then
					slot4.firstServer = nil
				end

				getProxy(GatewayNoticeProxy):setGatewayNotices(slot0.notice_list)
				slot0_1.facade:sendNotification(GAME.USER_LOGIN_SUCCESS, slot2_1)
				pg.PushNotificationMgr.GetInstance():cancelAll()
				originalPrint("user logined............", #slot2)
				pg.SdkMgr.GetInstance():SdkGateWayLogined()
			else
				pg.SdkMgr.GetInstance():SdkLoginGetaWayFailed()
				originalPrint("user login failed ............")

				if slot0.result == 13 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("login_gate_not_ready"))
				elseif slot0.result == 15 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_rigister_full"))
				elseif slot0.result == 18 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("system_database_busy"))
				elseif slot0.result == 6 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("login_game_login_full"))
				else
					slot0_1.facade:sendNotification(GAME.USER_LOGIN_FAILED, slot0.result)
				end
			end
		end, false)
	end)
end

return slot0
