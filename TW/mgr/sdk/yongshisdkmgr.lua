local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = {}
slot1_0 = YongshiSdkMgr.inst
slot2_0 = "com.hkmanjuu.azurlane.gp.mc"
slot3_0 = "com.hkmanjuu.azurlane.gp"
slot4_0 = "com.hkmanjuu.azurlane.ios1"

slot0_0.CheckPretest = function()
	return NetConst.getwayType == 2 or IsUnityEditor
end

slot0_0.InitSDK = function()
	slot1_0:Init()
end

slot0_0.GoSDkLoginScene = function()
	slot1_0:GoLoginScene()
end

slot0_0.LoginSdk = function(slot0)
	slot1_0:Login(0)
end

slot0_0.TryLoginSdk = function()
	slot1_0:TryLogin()
end

slot0_0.SdkGateWayLogined = function()
	slot1_0:OnGatewayLogined()
end

slot0_0.SdkLoginGetaWayFailed = function()
	slot1_0:OnLoginGatewayFailed()
end

slot0_0.IsBindApple = function()
	return slot1_0.bindInfo:IsBindApple()
end

slot0_0.IsBindFaceBook = function()
	return slot1_0.bindInfo:IsBindFaceBook()
end

slot0_0.IsBindGoogle = function()
	return slot1_0.bindInfo:IsBindGoogle()
end

slot0_0.IsBindPhone = function()
	return slot1_0.bindInfo:IsBindPhone()
end

slot0_0.BindApple = function()
	slot1_0:BindApple()
end

slot0_0.BindFaceBook = function()
	slot1_0:BindFaceBook()
end

slot0_0.BindGoogle = function()
	slot1_0:BindGoogle()
end

slot0_0.BindPhone = function()
	slot1_0:BindPhone()
end

slot0_0.UnBindPhone = function()
	slot1_0:UnBindPhone()
end

slot0_0.UnBindApple = function()
	slot1_0:UnBindApple()
end

slot0_0.UnBindFaceBook = function()
	slot1_0:UnBindFaceBook()
end

slot0_0.UnBindGoogle = function()
	slot1_0:UnBindGoogle()
end

slot0_0.CanTriggerDeepLinking = function()
	return slot1_0:CanTriggerDeepLinking()
end

slot0_0.TriggerDeepLinking = function()
	slot1_0:TriggerDeepLinking()
end

slot0_0.SdkPay = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9)
	local slot14, slot15, slot17
	slot14 = getProxy(ServerProxy):getLastServer(getProxy(UserProxy):getData().uid)
	slot15 = slot14.id
	slot17 = getProxy(PlayerProxy):getRawData()

	slot1_0:Pay(slot0, slot2, slot5, slot1, "1", slot3, "1", slot15, slot14.name, slot15, slot17.id, slot17.name, slot17.level, slot8, "1", slot4, slot6, slot9)
end

slot0_0.UserEventUpload = function(slot0)
	slot1_0:UserEventUpload(slot0)
end

slot0_0.LogoutSDK = function()
	slot1_0:LocalLogout()
end

slot0_0.BindCPU = function()
	slot1_0:callSdkApi("bindCpu", nil)
end

slot0_0.DeleteAccount = function()
	slot1_0:Delete()
end

slot0_0.OnAndoridBackPress = function()
	PressBack()
end

slot0_0.ShareImg = function(slot0, slot1)
	slot1_0:Share(slot0)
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

slot0_0.GetPackageCode = function(slot0)
	if slot0 == slot2_0 then
		return "2"
	elseif slot0 == slot3_0 then
		return "1"
	elseif slot0 == slot4_0 then
		return "3"
	end

	return "0"
end

slot0_0.QueryWithProduct = function()
	local slot0, slot1
	if slot2_0 == Application.identifier then
		return
	end

	slot0 = {}
	slot1 = pg.pay_data_display

	for slot5, slot6 in pairs(slot1.all) do
		table.insert(slot0, slot1[slot6].id_str)
	end

	slot1_0:Query(slot0)
end

slot0_0.GetProduct = function(slot0)
	return slot1_0:GetProduct(slot0)
end

StartSdkLogin = function()
	Timer.New(function ()
		slot1_0:OnLoginTimeOut()
	end, 30, 1):Start()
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
	local slot4
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	slot4 = User.New({
		type = 1,
		arg1 = slot0,
		arg2 = slot1,
		arg3 = slot2,
		arg4 = slot3
	})
	pg.SdkMgr.GetInstance().airi_uid = slot1 or "test"

	pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
		user = slot4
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
	originalPrint(slot0 + " - " + slot1)
	pg.m02:sendNotification(GAME.CHARGE_CONFIRM, {
		payId = slot0,
		bsId = slot1
	})
end

PayFailed = function(slot0, slot1)
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	getProxy(ShopsProxy):removeWaitTimer()

	slot1 = tonumber(slot1)

	if not slot1 then
		return
	end

	if PLATFORM_CODE == PLATFORM_CHT and slot0_0.GetChannelUID() == "2" then
		return
	end

	pg.m02:sendNotification(GAME.CHARGE_FAILED, {
		payId = slot0,
		code = slot1
	})
end

GetUserInfoSuccess = function()
end

GetUserInfoFailed = function()
end

slot5_0 = function(slot0, slot1, slot2)
	if slot0 == YongshiSdkUserBindInfo.FACEBOOK then
		pg.TipsMgr.GetInstance():ShowTips(slot1 .. "facebook" .. slot2)
	elseif slot0 == YongshiSdkUserBindInfo.APPLE then
		pg.TipsMgr.GetInstance():ShowTips(slot1 .. "Apple Id" .. slot2)
	elseif slot0 == YongshiSdkUserBindInfo.GOOGLE then
		pg.TipsMgr.GetInstance():ShowTips(slot1 .. "google" .. slot2)
	elseif slot0 == YongshiSdkUserBindInfo.PHONE then
		if slot1 == "解綁" then
			slot1 = "换绑"
		end

		pg.TipsMgr.GetInstance():ShowTips(slot1 .. "手機" .. slot2)
	else
		print("this platform is not supported")
	end
end

BindSuccess = function(slot0)
	slot5_0(slot0, "綁定", "成功")
	pg.m02:sendNotification(GAME.CHT_SOCIAL_LINK_STATE_CHANGE, slot0)
end

BindFailed = function(slot0, slot1)
	if slot1 and slot1 ~= "" then
		pg.TipsMgr.GetInstance():ShowTips(slot1)
	else
		slot5_0(slot0, "綁定", "失敗")
	end
end

UnBindSuccess = function(slot0)
	slot5_0(slot0, "解綁", "成功")
	pg.m02:sendNotification(GAME.CHT_SOCIAL_LINK_STATE_CHANGE)
end

UnBindFailed = function(slot0, slot1)
	if slot1 and slot1 ~= "" then
		pg.TipsMgr.GetInstance():ShowTips(slot1)
	else
		slot5_0(slot0, "解綁", "失敗")
	end
end

OnDeepLinking = function(slot0)
	pg.YongshiDeepLinkingMgr.GetInstance():SetData(slot0)
end

return slot0_0
