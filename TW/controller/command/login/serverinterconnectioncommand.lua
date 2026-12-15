slot0 = class("ServerInterconnectionCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot8, slot3_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.user
	slot4 = slot2.platform
	slot5_1 = getProxy(UserProxy)

	slot5_1:SetDefaultGateway()
	slot5_1:ActiveGatewaySwitcher()

	slot6_1 = function(slot0)
		NetConst.GATEWAY_HOST = slot0.host
		NetConst.GATEWAY_PORT = slot0.port
		NetConst.PROXY_GATEWAY_HOST = slot0.proxyHost
		NetConst.PROXY_GATEWAY_PORT = slot0.proxyPort

		originalPrint("switch to:", NetConst.GATEWAY_HOST, NetConst.GATEWAY_PORT)
		pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
			user = slot3_1
		})
	end

	slot7_1 = slot5_1:ShouldSwitchGateway(slot4 or PLATFORM, slot3_1.arg2)

	if slot7_1 then
		slot7_1 = slot4 or slot5_1:GetCacheGatewayFlag(slot3_1.arg2)
		slot8 = slot5_1:GetGateWayByPlatform(slot7_1)

		if not slot8 then
			slot0:GetGateWayByServer(slot7_1, function (slot0)
				slot5_1:SetGatewayForPlatform(slot7_1, slot0)
				slot5_1:SetCacheGatewayFlag(slot7_1)
				slot6_1(slot0)
			end)
		else
			slot5_1:SetCacheGatewayFlag(slot7_1)
			slot6_1(slot8)
		end

		return
	end

	pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
		user = slot3_1
	})
end

slot0.GetGateWayByServer = function(slot0, slot1_1, slot2_1)
	local slot3
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Connect(NetConst.GATEWAY_HOST, NetConst.GATEWAY_PORT, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(10802, {
			platform = slot1_1,
			state = NetConst.GatewayState
		}, 10803, function (slot0)
			local slot1, slot2, slot3
			pg.ConnectionMgr.GetInstance():Disconnect()

			slot1 = slot0.gateway_ip
			slot2 = slot0.gateway_port
			slot3 = System.String.IsNullOrEmpty(slot0.proxy_ip)

			slot2_1(GatewayInfo.New(slot1, slot2, slot3 and slot1 or slot0.proxy_ip, slot3 and slot2 or slot0.proxy_port))
		end)
	end)
end

return slot0
