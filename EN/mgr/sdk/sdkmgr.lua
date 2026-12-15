local slot1, slot0_0
pg = pg or {}
pg.SdkMgr = singletonClass("SdkMgr")
slot0_0 = pg.SdkMgr

slot0_0.Ctor = function(slot0)
	if PLATFORM_CODE == PLATFORM_CH then
		slot0.instance = require("Mgr.Sdk.BiliSDKMgr")
	elseif PLATFORM_CODE == PLATFORM_JP then
		slot0.instance = require("Mgr.Sdk.YoStarMgr")

		slot0.instance.InitJP()
	elseif PLATFORM_CODE == PLATFORM_KR then
		slot0.instance = require("Mgr.Sdk.TxwyKrSDKMgr")
	elseif PLATFORM_CODE == PLATFORM_US then
		slot0.instance = require("Mgr.Sdk.YoStarMgr")

		slot0.instance.InitUS()
	elseif PLATFORM_CODE == PLATFORM_CHT then
		slot0.instance = require("Mgr.Sdk.YongshiSdkMgr")
	end

	slot0.pcode = slot0:GetPlatformCode(Application.identifier)
end

slot0_0.Call = function(slot0, slot1, ...)
	assert(slot0.instance)

	if slot0.instance[slot1] then
		slot0.instance[slot1](...)
	end
end

slot0_0.Get = function(slot0, slot1, ...)
	assert(slot0.instance)
	assert(slot0.instance[slot1], "func should exist " .. slot1)

	return slot0.instance[slot1](...)
end

EnterMultiWindow = function(slot0)
	originalPrint(".......EnterMultiWindow")
end

ExitMultiWindow = function(slot0)
	originalPrint(".......ExitMultiWindow")
end

slot0_0.InitSDK = function(slot0)
	slot0:Call("InitSDK")
end

slot0_0.GoSDkLoginScene = function(slot0)
	slot0:Call("GoSDkLoginScene")
end

slot0_0.LoginSdk = function(slot0, slot1)
	slot0:Call("LoginSdk", slot1)
end

slot0_0.TryLoginSdk = function(slot0)
	slot0:Call("TryLoginSdk")
end

slot0_0.CreateRole = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0:Call("CreateRole", slot1, slot2, slot3, slot4, slot5)
end

slot0_0.EnterServer = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7)
	slot0:Call("EnterServer", slot1, slot2, slot3, slot4, slot5, slot6, slot7)
end

slot0_0.ChooseServer = function(slot0, slot1, slot2)
	slot0:Call("ChooseServer", slot1, slot2)
end

slot0_0.SdkGateWayLogined = function(slot0)
	slot0:Call("SdkGateWayLogined")
end

slot0_0.SdkLoginGetaWayFailed = function(slot0)
	slot0:Call("SdkLoginGetaWayFailed")
end

slot0_0.SdkLevelUp = function(slot0)
	slot0:Call("SdkLevelUp")
end

slot0_0.SdkPay = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10)
	slot0:Call("SdkPay", slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10)
end

slot0_0.LogoutSDK = function(slot0, slot1)
	slot0:Call("LogoutSDK", slot1)
end

slot0_0.BindCPU = function(slot0)
	slot0:Call("BindCPU")
end

slot0_0.OnAndoridBackPress = function(slot0)
	slot0:Call("OnAndoridBackPress")
end

slot0_0.DeleteAccount = function(slot0)
	slot0:Call("DeleteAccount")
end

slot0_0.GetChannelUID = function(slot0)
	local slot1
	slot1 = slot0:Get("GetChannelUID")

	if slot1 == "" then
		slot1 = PLATFORM_LOCAL
	end

	return slot1
end

slot0_0.IsTestServer = function(slot0)
	return NetConst.getwayType == 2
end

slot0_0.GetChannelUIDIncludeHarmony = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = function()
		local slot0, slot1, slot2
		slot0 = slot0_1:GetChannelUID()

		if slot0 == "harmony" then
			return 9999
		else
			slot2 = slot0
			slot1 = tonumber(slot2)

			if slot1 then
				return slot1
			else
				return slot0 or 0
			end
		end
	end

	if slot0_1:IsTestServer() or IsUnityEditor then
		slot2 = nil
		slot2 = (not IsUnityEditor or PathMgr.getAssetBundle("../localization.txt")) and Application.persistentDataPath .. "/localization.txt"

		if not PathMgr.FileExists(slot2) then
			return slot1()
		end

		slot3 = PathMgr.ReadAllLines(slot2)
		slot4 = slot3.Length > 2 and slot3[2]
		slot4 = slot4 or ""

		if not slot4 or slot4 == "" then
			return slot1()
		end

		slot5 = tonumber(slot4:match("^%s*ChannelUID%s*=%s*(%d+)"))

		if slot5 then
			return slot5
		else
			return slot1()
		end
	else
		return slot1()
	end
end

slot0_0.GetLoginType = function(slot0)
	if PathMgr.FileExists(Application.persistentDataPath .. "/server_config.txt") then
		return LoginType.PLATFORM_INNER
	end

	if string.match(NetConst.GATEWAY_HOST, "^10%.0") then
		return LoginType.PLATFORM_INNER
	end

	return slot0:Get("GetLoginType")
end

slot0_0.GetIsPlatform = function(slot0)
	return slot0:Get("GetIsPlatform")
end

slot0_0.EnterLoginScene = function(slot0)
	slot0.inLoginScene = true
end

slot0_0.ExitLoginScene = function(slot0)
	slot0.inLoginScene = false
end

slot0_0.IsInLoginScene = function(slot0)
	return slot0.inLoginScene
end

slot0_0.IsYunPackage = function(slot0)
	return PLATFORM_CODE == PLATFORM_CH and slot0:GetChannelUID() == "yun"
end

slot0_0.Service = function(slot0)
	slot0:Call("Service")
end

slot0_0.Survey = function(slot0, slot1)
	slot0:Call("Survey", slot1)
end

slot0_0.IsHuaweiPackage = function(slot0)
	return PLATFORM_CODE == PLATFORM_CH and slot0:Get("IsHuaweiPackage")
end

slot0_0.CheckAudit = function(slot0)
	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
		return slot0:Get("CheckAudit")
	else
		return false
	end
end

slot0_0.CheckPreAudit = function(slot0)
	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
		return slot0:Get("CheckPreAudit")
	else
		return false
	end
end

slot0_0.CheckPretest = function(slot0)
	return slot0:Get("CheckPretest")
end

slot0_0.CheckGoogleSimulator = function(slot0)
	return slot0:Get("CheckGoogleSimulator")
end

slot0_0.CheckWorldTest = function(slot0)
	if PLATFORM_CODE == PLATFORM_CH then
		return slot0:Get("CheckWorldTest")
	else
		return false
	end
end

slot0_0.OnAppPauseForSDK = function(slot0, slot1)
	slot0:Call("OnAppPauseForSDK", slot1)
end

slot0_0.UserEventUpload = function(slot0, slot1)
	slot0:Call("UserEventUpload", slot1)
end

slot0_0.GameShare = function(slot0, slot1, slot2)
	slot0:Call("GameShare", slot1, slot2)
end

slot1 = function()
	slot0_0.YoStarLoginSDK = function(slot0)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			slot0:Call("Login")
		end
	end

	slot0_0.YoStarPay = function(slot0, slot1, slot2, slot3)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			slot0:Call("Pay", slot1, slot2, slot3)
		end
	end

	slot0_0.GameShare = function(slot0, slot1, slot2)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			slot0:Call("SystemShare", slot1, slot2)
		end
	end

	slot0_0.YostarOpenAiHelp = function(slot0)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			slot0:Call("ShowAihelp")
		end
	end

	slot0_0.OnAppPauseForSDK = function(slot0, slot1)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			slot0:Call("OnAppPauseForSDK", slot1)
		end
	end

	slot0_0.YoStarShowSurvey = function(slot0, slot1, slot2)
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			return slot0:Call("ShowSurvey", slot1, slot2)
		end
	end

	slot0_0.YoStarCheckCanBuy = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("CheckYoStarCanBuy")
		end
	end

	slot0_0.YoStarCheckHadAccountCache = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("CheckHadAccountCache")
		end
	end

	slot0_0.YoStarShowUserCenter = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("ShowUserCenter")
		end
	end

	slot0_0.YoStarRoleInfoUpload = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("RoleInfoUpload")
		end
	end

	slot0_0.YoStarShowSwitchAccount = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("ShowSwitchAccount")
		end
	end

	slot0_0.YoStarShowAccountCenter = function(slot0)
		if PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP then
			return slot0:Get("ShowAccountCenter")
		end
	end

	slot0_0.UserEventUpload = function(slot0, slot1)
		slot0:Call("UserEventUpload", slot1)
	end
end

if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
	slot1()
end

slot0_0.UserCenter = function(slot0)
	slot0:Call("UserCenter")
end

slot0_0.BugReport = function(slot0)
	slot0:Call("BugReport")
end

slot0_0.StoreReview = function(slot0)
	slot0:Call("StoreReview")
end

slot0_0.QueryWithProduct = function(slot0)
	slot0:Call("QueryWithProduct")
end

slot0_0.QueryPendingTransaction = function(slot0)
	slot0:Call("QueryPendingTransaction")
end

slot0_0.ShareImg = function(slot0, slot1, slot2)
	slot0:Call("ShareImg", slot1, slot2)
end

slot0_0.SwitchAccount = function(slot0)
	slot0:Call("SwitchAccount")
end

slot0_0.EventTrack = function(slot0, slot1)
	slot0:Call("EventTrack", slot1)
end

slot0_0.EventTrack = function(slot0, slot1)
	slot0:Call("EventTrack", slot1)
end

slot0_0.IsBindFaceBook = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("IsBindFaceBook")
	end
end

slot0_0.IsBindApple = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("IsBindApple")
	end
end

slot0_0.IsBindGoogle = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("IsBindGoogle")
	end
end

slot0_0.IsBindPhone = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("IsBindPhone")
	end
end

slot0_0.IsBindGameCenter = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return false
	end
end

slot0_0.CanTriggerDeepLinking = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("CanTriggerDeepLinking")
	else
		return false
	end
end

slot0_0.TriggerDeepLinking = function(slot0)
	slot0:Call("TriggerDeepLinking")
end

slot0_0.BindSocial = function(slot0, slot1)
	if slot1 == 1 then
		slot0:BindFaceBook()
	elseif slot1 == 2 then
		slot0:BindGoogle()
	elseif slot1 == 3 then
		slot0:BindPhone()
	elseif slot1 == 4 then
		-- Nothing
	elseif slot1 == 5 then
		slot0:BindApple()
	end
end

slot0_0.UnbindSocial = function(slot0, slot1)
	if slot1 == 1 then
		slot0:UnBindFaceBook()
	elseif slot1 == 2 then
		slot0:UnBindGoogle()
	elseif slot1 == 3 then
		slot0:UnBindPhone()
	elseif slot1 == 4 then
		-- Nothing
	end
end

slot0_0.BindFaceBook = function(slot0)
	slot0:Call("BindFaceBook")
end

slot0_0.BindApple = function(slot0)
	slot0:Call("BindApple")
end

slot0_0.BindGoogle = function(slot0)
	slot0:Call("BindGoogle")
end

slot0_0.BindPhone = function(slot0)
	slot0:Call("BindPhone")
end

slot0_0.UnBindFaceBook = function(slot0)
	slot0:Call("UnBindFaceBook")
end

slot0_0.UnBindGoogle = function(slot0)
	slot0:Call("UnBindGoogle")
end

slot0_0.UnBindPhone = function(slot0)
	slot0:Call("UnBindPhone")
end

slot0_0.ShowLicence = function(slot0)
	slot0:Call("ShowLicence")
end

slot0_0.ShowPrivate = function(slot0)
	slot0:Call("ShowPrivate")
end

slot0_0.OpenMiniProgram = function(slot0)
	slot0:Call("OpenMiniProgram")
end

slot0_0.GetProduct = function(slot0, slot1)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("GetProduct", slot1)
	end
end

slot0_0.GetDeviceId = function(slot0)
	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
		return slot0:Get("GetDeviceId")
	elseif PLATFORM_CODE == PLATFORM_KR then
		return slot0:Get("GetDeviceModel")
	elseif PLATFORM_CODE == PLATFORM_CHT then
		return SystemInfo.deviceUniqueIdentifier
	else
		return ""
	end
end

InLoginScene = function()
	slot0 = function()
		return getProxy(UserProxy):GetLoginedFlag()
	end

	if pg.SdkMgr.GetInstance():IsInLoginScene() and not slot0() then
		return true
	end

	return false
end

slot0_0.GetPlatformCode = function(slot0, slot1)
	if PLATFORM_CODE == PLATFORM_CHT then
		return slot0:Get("GetPackageCode", slot1)
	else
		return nil
	end
end

slot0_0.IgnorePlatform = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot0.pcode

	if slot2_1 and slot1 and #slot1 > 0 and _.any(slot1, function (slot0)
		return tostring(slot0) == slot2_1
	end) then
		return true
	end

	return false
end
