local slot0_0, slot1_0
slot0_0 = {}
slot1_0 = YoStarSDKMgr.inst
slot0_0.YOSTAR_SDK_INITED = false
slot0_0.OnYoStarPaying = -1
slot0_0.BuyingLimit = 60
slot0_0.isCache = false
slot0_0.DeviceID = "-1"
slot0_0.isAudit = false
slot0_0.isPreAudit = false
slot0_0.isPretest = false
slot0_0.isGoogleSimulator = false
slot0_0.isRelease = false
slot0_0.LoginPlatform = PLATFORM_YOSTARJP
slot0_0.SDK_PID_TEST = "JP-AZURLANE-TEST"
slot0_0.SDK_PID_RELEASE = "JP-AZURLANE"
slot0_0.SDK_SERVER_URL = "https://jp-sdk-api.yostarplat.com"
slot0_0.SDK_TRANS_URL = "https://migration.yostar.co.jp?pid=JP-AZURLANE"
slot0_0.LOGIN_RET = nil

slot0_0.InitJP = function()
	slot0_0.isAudit = NetConst.GATEWAY_PORT == 20001 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp"
	slot0_0.isPreAudit = NetConst.GATEWAY_PORT == 30001 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp" or NetConst.GATEWAY_PORT == 30101 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp" or NetConst.GATEWAY_PORT == 30201 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp"
	slot0_0.isPretest = IsUnityEditor or slot0_0.isPreAudit
	slot0_0.isGoogleSimulator = NetConst.GATEWAY_PORT == 4001 and NetConst.GATEWAY_HOST == "business.azurlane.jp"
	slot0_0.isRelease = NetConst.GATEWAY_PORT == 80 and NetConst.GATEWAY_HOST == "blhxjploginapi.azurlane.jp"
	slot0_0.LoginPlatform = PLATFORM_YOSTARJP
	slot0_0.SDK_PID_TEST = "JP-AZURLANE-TEST"
	slot0_0.SDK_PID_RELEASE = "JP-AZURLANE"
	slot0_0.SDK_SERVER_URL = "https://jp-sdk-api.yostarplat.com"
	slot0_0.SDK_TRANS_URL = "https://migration.yostar.co.jp?pid=JP-AZURLANE"
end

slot0_0.InitUS = function()
	slot0_0.isAudit = NetConst.GATEWAY_PORT == 20001 and NetConst.GATEWAY_HOST == "audit.us.yo-star.com"
	slot0_0.isPreAudit = NetConst.GATEWAY_PORT == 30001 and NetConst.GATEWAY_HOST == "audit.us.yo-star.com" or NetConst.GATEWAY_PORT == 41001 and NetConst.GATEWAY_HOST == "audit.us.yo-star.com"
	slot0_0.isPretest = IsUnityEditor or slot0_0.isPreAudit
	slot0_0.isGoogleSimulator = NetConst.GATEWAY_PORT == 50001 and NetConst.GATEWAY_HOST == "audit.us.yo-star.com"
	slot0_0.isRelease = NetConst.GATEWAY_PORT == 80 and NetConst.GATEWAY_HOST == "blhxusgate.yo-star.com"
	slot0_0.LoginPlatform = PLATFORM_YOSTARUS
	slot0_0.SDK_PID_TEST = "US-AZURLANE-TEST"
	slot0_0.SDK_PID_RELEASE = "US-AZURLANE"
	slot0_0.SDK_SERVER_URL = "http://en-sdk-api.yostarplat.com"
	slot0_0.SDK_TRANS_URL = "https://migration.yo-star.com/?pid=US-AZURLANE"
end

slot0_0.CheckAudit = function()
	return NetConst.getwayType == 1
end

slot0_0.CheckPreAudit = function()
	return slot0_0.isPreAudit
end

slot0_0.CheckPretest = function()
	return NetConst.getwayType == 2 or IsUnityEditor
end

slot0_0.CheckGoogleSimulator = function()
	return NetConst.getwayType == 2
end

slot0_0.CheckRelease = function()
	return NetConst.getwayType == 0
end

slot0_0.CheckBiz = function()
	return NetConst.getwayType == 3
end

slot0_0.GetLoginType = function()
	return slot1_0.loginType
end

slot0_0.GetIsPlatform = function()
	return slot1_0.isPlatform
end

slot0_0.GetChannelUID = function()
	return slot1_0.channelUID
end

slot0_0.GoSDkLoginScene = function()
	slot1_0:GoLoginScene()
	slot0_0.Init()
end

GoLoginScene = function()
	if IsUnityEditor then
		onInit_YoStar({
			R_CODE = 0
		})
	end
end

slot0_0.EnterServer = function()
	slot0_0.RoleInfoUpload()
end

slot0_0.Survey = function(slot0)
	Application.OpenURL(slot0)
end

slot0_0.OnAndoridBackPress = function()
	PressBack()
end

slot0_0.BindCPU = function()
end

slot0_0.CheckYoStarCanBuy = function()
	if slot0_0.OnYoStarPaying == -1 or slot0_0.BuyingLimit < Time.realtimeSinceStartup - slot0_0.OnYoStarPaying then
		return true
	else
		return false
	end
end

slot0_0.OnAppPauseForSDK = function(slot0)
	if not slot0_0.YOSTAR_SDK_INITED then
		return
	end

	if slot0 then
		slot1_0:OnPause()
	else
		slot1_0:OnResume()
	end
end

slot0_0.YoStarGoLogin = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LOGIN, {
		loginPlatform = slot0
	})
	gcAll()
end

slot0_0.GetDeviceId = function()
	return slot0_0.DeviceID
end

slot0_0.CheckHadAccountCache = function()
	if slot0_0.GetIsPlatform() then
		return slot0_0.CheckUserCacheExist() or slot0_0.isCache
	else
		return true
	end
end

(function ()
	slot0_0.Init = function(slot0)
		pg.UIMgr.GetInstance():LoadingOn()

		if slot0_0.GetIsPlatform() then
			slot1_0.pid = (slot0_0.CheckRelease() or slot0_0.CheckAudit()) and slot0_0.SDK_PID_RELEASE or slot0_0.SDK_PID_TEST
			slot1_0.gameServerUrl = slot0_0.SDK_SERVER_URL

			slot1_0:Init()
		end
	end

	slot0_0.Login = function()
		if slot0_0.GetIsPlatform() then
			if slot0_0.LoginPlatform == PLATFORM_YOSTARUS and slot0_0.LOGIN_RET ~= nil and slot0_0.YoStarRetCodeHandler(slot0_0.LOGIN_RET) then
				pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
					user = User.New({
						type = 1,
						arg1 = slot0_0.LoginPlatform,
						arg2 = slot0_0.LOGIN_RET.LOGIN_UID,
						arg3 = slot0_0.LOGIN_RET.LOGIN_TOKEN
					})
				})

				slot0_0.LOGIN_RET = nil

				return
			end

			pg.UIMgr.GetInstance():LoadingOn()
			slot1_0:Login()
		end
	end

	slot0_0.SetBirthday = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:SetBirthday()
		end
	end

	slot0_0.ShowUserCenter = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowUserCenter()
		end
	end

	slot0_0.Pay = function(slot0, slot1, slot2)
		if slot0_0.GetIsPlatform() then
			pg.UIMgr.GetInstance():LoadingOn()

			slot0_0.OnYoStarPaying = Time.realtimeSinceStartup

			slot1_0:Pay(slot0, slot1, slot2)
		end
	end

	slot0_0.ShowAihelp = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowAihelp()
		end
	end

	slot0_0.UserEventUpload = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:UserEventUpload(slot0)
		end
	end

	slot0_0.RoleInfoUpload = function()
		local slot1, slot5, slot6, slot7
		if slot0_0.GetIsPlatform() then
			slot1 = getProxy(PlayerProxy):getData()
			slot5 = getProxy(ServerProxy):getLastServer(getProxy(UserProxy):getData().uid)
			slot6 = tostring(slot5.id .. " - " .. slot5.name)
			slot7 = tostring(slot1.id)

			slot1_0:RoleInfoUpload(YoStarRoleInfo.New(slot6, slot7, slot1.name, {
				tostring(slot1.rmb)
			}))
		end
	end

	slot0_0.ShowSurvey = function(slot0, slot1)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowSurvey(slot0, tostring(getProxy(PlayerProxy):getData().id), slot1)
		end
	end

	slot0_0.ShowAgreement = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowSurvey(slot0)
		end
	end

	slot0_0.ShowSwitchAccount = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowSwitchAccount()
		end
	end

	slot0_0.SystemShare = function(slot0, slot1)
		if slot0_0.GetIsPlatform() then
			slot1_0:SystemShare(slot0, slot1)
		end
	end

	slot0_0.ShareImage = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShareImage(slot0)
		end
	end

	slot0_0.ShareUrl = function(slot0, slot1)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShareUrl(slot0, slot1)
		end
	end

	slot0_0.ShowNetworkTest = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowNetworkTest(slot0)
		end
	end

	slot0_0.ShowWebView = function(slot0, slot1)
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowWebView(0, slot0, slot1)
		end
	end

	slot0_0.RequestStoreReview = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:RequestStoreReview()
		end
	end

	slot0_0.QueryErrorMsg = function(slot0)
		if slot0_0.GetIsPlatform() then
			return slot1_0:QueryErrorMsg(slot0)
		end
	end

	slot0_0.QuerySkuDetails = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:QuerySkuDetails()
		end
	end

	slot0_0.QueryTextLegality = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:QueryTextLegality(slot0)
		end
	end

	slot0_0.ShowAccountCenter = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowAccountCenter()
		end
	end

	slot0_0.FetchDeviceTrackingID = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:FetchDeviceTrackingID()
		end
	end

	slot0_0.CheckUserCacheExist = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:CheckUserCacheExist()
		end
	end

	slot0_0.BuildLocalNotification = function(slot0, slot1, slot2, slot3)
		if slot0_0.GetIsPlatform() then
			slot1_0:BuildLocalNotification(slot0, slot1, slot2, slot3)
		end
	end

	slot0_0.DeleteLocalNotification = function(slot0)
		if slot0_0.GetIsPlatform() then
			slot1_0:DeleteLocalNotification(slot0)
		end
	end

	slot0_0.QueryEmailBindState = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:QueryEmailBindState()
		end
	end

	slot0_0.ShowBindEmail = function()
		if slot0_0.GetIsPlatform() then
			slot1_0:ShowBindEmail()
		end
	end
end)();
(function ()
	onInit_YoStar = function(slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		if slot0_0.YoStarRetCodeHandler(slot0) then
			slot0_0.YOSTAR_SDK_INITED = true

			slot0_0.FetchDeviceTrackingID()
			slot0_0.YoStarGoLogin()
		end
	end

	onLogin_YoStar = function(slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		if slot0_0.LoginPlatform == PLATFORM_YOSTARJP then
			if slot0_0.YoStarRetCodeHandler(slot0) then
				pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
					user = User.New({
						type = 1,
						arg1 = slot0_0.LoginPlatform,
						arg2 = slot0.LOGIN_UID,
						arg3 = slot0.LOGIN_TOKEN
					})
				})
			end
		elseif slot0_0.LoginPlatform == PLATFORM_YOSTARUS then
			if slot0_0.LOGIN_RET == nil then
				slot0_0.LOGIN_RET = slot0

				pg.m02:sendNotification(GAME.PLATFORM_LOGIN_WAIT_DONE, {
					isLoginSuccess = slot0_0.YoStarRetCodeHandler(slot0)
				})
			else
				slot0_0.LOGIN_RET = slot0

				if slot0_0.YoStarRetCodeHandler(slot0) then
					pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
						user = User.New({
							type = 1,
							arg1 = slot0_0.LoginPlatform,
							arg2 = slot0.LOGIN_UID,
							arg3 = slot0.LOGIN_TOKEN
						})
					})

					slot0_0.LOGIN_RET = nil
				end
			end
		end
	end

	onLogout_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			slot0_0.LOGIN_RET = nil

			if not pg.proxyRegister then
				pg.m02:sendNotification(GAME.PLATFORM_LOGIN_WAIT_DONE, {
					isLoginSuccess = false
				})

				return
			end

			pg.m02:sendNotification(GAME.LOGOUT, {
				code = 0
			})
		end
	end

	onPay_YoStar = function(slot0)
		slot0_0.OnYoStarPaying = -1

		pg.UIMgr.GetInstance():LoadingOff()

		if slot0_0.YoStarRetCodeHandler(slot0) then
			getProxy(ShopsProxy):removeWaitTimer()
			pg.m02:sendNotification(GAME.CHARGE_CONFIRM, {
				payId = slot0.EXTRA_DATA,
				bsId = slot0.ORDER_ID
			})
		else
			getProxy(ShopsProxy):removeWaitTimer()
			pg.m02:sendNotification(GAME.CHARGE_FAILED, {
				payId = slot0.EXTRA_DATA
			})
		end
	end

	onSystemShare_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onDeleteAccount_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			pg.m02:sendNotification(GAME.LOGOUT, {
				code = 0
			})
		end
	end

	onClearSDKCache_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			pg.m02:sendNotification(GAME.LOGOUT, {
				code = 0
			})
		end
	end

	onQuerySkuDetails_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onQuerySkuDetailsWithDiscount_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onUserSurvey_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onSwitchServer_YoStar = function(slot0)
	end

	onQueryTextLegality_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onPushMsgReceive_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onUniversalLink_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onDeviceTrackingID_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			slot0_0.DeviceID = slot0.DATA
		end
	end

	onLocalNotification_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onSetBirthday_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onQueryEmailBindState_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end

	onBindEmail_YoStar = function(slot0)
		if slot0_0.YoStarRetCodeHandler(slot0) then
			-- Nothing
		end
	end
end)()

slot0_0.YoStarRetCodeHandler = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.R_CODE

	if slot1 == 0 then
		return true
	else
		slot2 = "SDK Error Code:" .. slot1

		originalPrint(slot2)

		slot3 = slot0_0.QueryErrorMsg(slot1)

		if slot3 and string.len(slot3) > 0 then
			pg.TipsMgr.GetInstance():ShowTips(slot3)
		else
			pg.TipsMgr.GetInstance():ShowTips(slot2)
		end
	end

	return false
end

return slot0_0
