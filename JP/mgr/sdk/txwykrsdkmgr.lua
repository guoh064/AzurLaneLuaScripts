local slot0_0, slot1_0
slot0_0 = {}
slot1_0 = TxwyKrSdkMgr.inst

slot0_0.CheckPretest = function()
	return NetConst.getwayType == 2 or IsUnityEditor
end

slot0_0.GetPNInfo = function()
	local slot0, slot1, slot3, slot6
	slot0 = "null"
	slot1 = "null"
	slot2 = "not logged in"
	slot3 = getProxy(PlayerProxy)

	if slot3 then
		slot0 = slot3:getData().id
		slot1 = slot3:getData().level
		slot2 = slot3:getData().name
	end

	slot4 = "none"
	slot6 = getProxy(UserProxy):getData()

	if slot6 then
		slot4 = getProxy(ServerProxy):getLastServer(slot6.uid).id
	end

	slot7 = PNInfo.New(slot0, slot1)

	return {
		info = PNInfo.New(slot0, slot1),
		playerID = slot0,
		playerName = slot2,
		playerLevel = slot1,
		serverID = slot4
	}
end

slot0_0.GetClientVer = function()
	return BundleWizard.Inst:GetGroupMgr(GroupMainHelper.DefaultGroupName).CurrentVersion:ToString()
end

slot0_0.GetSDKServerID = function()
	slot1 = ({
		[0] = "1",
		"2001",
		"1001",
		"not_define"
	})[NetConst.getwayType]

	originalPrint("SDK ServerID:" .. tostring(slot1))

	return slot1
end

slot0_0.GoSDkLoginScene = function()
	slot1_0:GoLoginScene()
end

slot0_0.LoginSdk = function(slot0)
	slot1_0:Login()
end

slot0_0.SdkGateWayLogined = function()
	slot1_0:OnGatewayLogined()
end

slot0_0.SdkLoginGetaWayFailed = function()
	slot1_0:OnLoginGatewayFailed()
end

slot0_0.LogoutSDK = function()
	slot1_0:LocalLogout()
end

slot0_0.EnterServer = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
end

slot0_0.SdkLevelUp = function(slot0, slot1)
end

slot0_0.UserCenter = function()
	local slot0
	slot0 = slot0_0.GetPNInfo()

	slot1_0:UserCenter(slot0.playerName, slot0_0.GetClientVer(), slot0.serverID, slot0.info)
end

slot0_0.BugReport = function()
	local slot0
	slot0 = slot0_0.GetPNInfo()

	slot1_0:BugReport(slot0.playerName, slot0_0.GetClientVer(), slot0.serverID, slot0.info)
end

slot0_0.StoreReview = function()
	local slot0
	if slot0_0.GetIsPlatform() then
		slot0 = slot0_0.GetPNInfo()

		slot1_0:StoreReview(slot0.playerName, slot0_0.GetClientVer(), slot0.serverID, slot0.info)
	end
end

slot0_0.ShareImg = function(slot0)
	slot1_0:ShareImg(slot0, "")
end

slot0_0.CompletedTutorial = function()
end

slot0_0.UnlockAchievement = function()
end

slot0_0.OnAndoridBackPress = function()
	PressBack()
end

slot0_0.QueryWithProduct = function()
end

slot0_0.QueryPendingTransaction = function()
	if slot0_0.GetIsPlatform() then
		slot1_0:SDK_QueryPendingTransaction()
	end
end

slot0_0.SdkPay = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9)
	local slot10, slot11
	slot10 = slot0_0.GetPNInfo()
	slot11 = slot10.serverID .. "-" .. slot10.playerID .. "-" .. slot4

	originalPrint("SdkPay nonce", tostring(slot11))
	slot1_0:SDK_PayWithProductID(slot0, slot0_0.GetSDKServerID(), slot11, slot10.info:GetJson())
end

slot0_0.BindCPU = function()
	slot1_0:callSdkApi("bindCpu", nil)
end

slot0_0.SwitchAccount = function()
	local slot0
	slot0 = slot1_0

	slot0:LocalLogout()
	onDelayTick(function ()
		slot1_0:Login()
	end, 0.1)
end

slot0_0.EventTrack = function(slot0)
	slot1_0:SDK_EvtTrack(slot0)
end

slot0_0.GetBiliServerId = function()
	local slot0
	slot0 = slot1_0.serverId

	originalPrint("serverId : " .. slot0)

	return slot0
end

slot0_0.GetChannelUID = function()
	local slot0
	slot0 = slot1_0.channelUID

	originalPrint("channelUID : " .. slot0)

	return slot0
end

slot0_0.GetLoginType = function()
	return slot1_0.loginType
end

slot0_0.GetIsPlatform = function()
	return slot1_0.isPlatform
end

slot0_0.GetDeviceModel = function()
	return slot1_0:GetDeviceModel()
end

slot0_0.OnAndoridBackPress = function()
	PressBack()
end

GoLoginScene = function()
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LOGIN)
	gcAll()
end

SDKLogined = function(slot0, slot1, slot2, slot3)
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
		user = User.New({
			type = 1,
			arg1 = slot0,
			arg2 = slot1,
			arg3 = slot2,
			arg4 = slot3
		})
	})
end

SDKLogouted = function(slot0)
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	pg.m02:sendNotification(GAME.LOGOUT, {
		code = slot0
	})
end

PaySuccess = function(slot0, slot1)
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	getProxy(ShopsProxy):removeWaitTimer()
end

PayFailed = function(slot0, slot1)
	getProxy(ShopsProxy):removeWaitTimer()

	slot1 = tonumber(slot1)

	if not slot1 then
		return
	end

	pg.m02:sendNotification(GAME.CHARGE_FAILED, {
		payId = slot0,
		code = slot1
	})

	if slot1 == -202 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("pay_cancel") .. slot1)
	end
end

slot0_0.Survey = function(slot0)
	Application.OpenURL(slot0)
end

OnQueryProductsSucess = function(slot0)
	slot1 = function(slot0, slot1)
		local slot7
		for slot5, slot6 in ipairs(pg.pay_data_display.all) do
			slot7 = pg.pay_data_display[slot6]

			if slot7.id_str == slot0 and slot7.money ~= slot1 then
				-- Nothing
			end
		end
	end

	for slot6 = 0, slot0.Count - 1 do
		slot7 = slot0[slot6]

		slot1(slot7.ProductID, slot7.Price)
	end
end

OnAdRewards = function(slot0)
end

OnQuerySubscriptionSuccess = function(slot0)
end

OnRequestPayment = function(slot0)
	local slot1
	slot1 = slot0_0.GetPNInfo()

	originalPrint("SdkPay OnRequestPayment")
	slot1_0:SDK_PayWithProductID(slot0, slot0_0.GetSDKServerID(), "", slot1.info:GetJson())
end

OnQuerySuccess = function(slot0, slot1)
end

return slot0_0
