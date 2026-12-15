local slot3, slot0_0, slot1_0, slot2_0
slot0_0 = {}
slot1_0 = AiriJPSdkMgr.inst
slot2_0 = AiriJPSdkMgr.AiriSDKInst
slot3 = AiriJPSdkMgr.AiriSdkDataInst
AIRI_PLATFORM_FACEBOOK = "facebook"
AIRI_PLATFORM_TWITTER = "twitter"
AIRI_PLATFORM_YOSTAR = "yostar"
AIRI_PLATFORM_APPLE = "apple"
AIRI_PLATFORM_AMAZON = "amazon"
AIRI_PLATFORM_GPS = "gps"
AIRI_SDK_INITED = false
slot0_0.OnAiriBuying = -1
slot0_0.BuyingLimit = 60
slot0_0.isCache = false

slot0_0.CheckAudit = function()
	return NetConst.getwayType == 1
end

slot0_0.CheckPreAudit = function()
	return NetConst.GATEWAY_PORT == 30001 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp" or NetConst.GATEWAY_PORT == 30101 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp" or NetConst.GATEWAY_PORT == 30201 and NetConst.GATEWAY_HOST == "blhxjpauditapi.azurlane.jp"
end

slot0_0.CheckPretest = function()
	return IsUnityEditor or slot0_0.CheckPreAudit()
end

slot0_0.CheckGoogleSimulator = function()
	return NetConst.GATEWAY_PORT == 4001 and NetConst.GATEWAY_HOST == "business.azurlane.jp"
end

slot0_0.GoSDkLoginScene = function()
	slot1_0:GoLoginScene()
	slot0_0.AiriInit()
end

slot0_0.AiriInit = function(slot0)
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:InitSdk()
	print("CSharpVersion:" .. tostring(CSharpVersion))
end

slot0_0.AiriLogin = function()
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:Login()
end

slot0_0.LoginWithDevice = function()
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:LoginWithDevice()
end

slot0_0.LoginWithSocial = function(slot0, slot1, slot2)
	pg.UIMgr.GetInstance():LoadingOn()

	if slot0 == AIRI_PLATFORM_FACEBOOK then
		slot1_0:LoginWithFB()
	elseif slot0 == AIRI_PLATFORM_TWITTER then
		slot1_0:LoginWithTW()
	elseif slot0 == AIRI_PLATFORM_YOSTAR then
		slot1_0:LoginWithSDKAccount(slot1, slot2)
	elseif slot0 == AIRI_PLATFORM_APPLE then
		slot1_0:LoginWithApple()
	elseif slot0 == AIRI_PLATFORM_AMAZON then
		slot1_0:LoginWithAmazon()
	end
end

slot0_0.LoginWithTranscode = function(slot0, slot1)
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:LoginWithTranscode(slot0, slot1)
end

slot0_0.TranscodeRequest = function()
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:TranscodeRequest()
end

slot0_0.AiriBuy = function(slot0, slot1, slot2)
	slot0_0.OnAiriBuying = Time.realtimeSinceStartup

	if slot1 == "audit" then
		slot1_0:NewBuy(slot0, Airisdk.BuyServerTag.audit, slot2)
	elseif slot1 == "preAudit" then
		slot1_0:NewBuy(slot0, Airisdk.BuyServerTag.preAudit, slot2)
	elseif slot1 == "production" then
		slot1_0:NewBuy(slot0, Airisdk.BuyServerTag.production, slot2)
	elseif slot1 == "test" then
		slot1_0:NewBuy(slot0, Airisdk.BuyServerTag.test, slot2)
	end
end

slot0_0.LinkSocial = function(slot0, slot1, slot2)
	slot0_0.SetAiriTimeout()

	if slot0 == AIRI_PLATFORM_FACEBOOK then
		slot1_0:LinkSocial(Airisdk.LoginPlatform.FACEBOOK)
	elseif slot0 == AIRI_PLATFORM_TWITTER then
		slot1_0:LinkSocial(Airisdk.LoginPlatform.TWITTER)
	elseif slot0 == AIRI_PLATFORM_YOSTAR then
		slot1_0:LinkSocial(Airisdk.LoginPlatform.YOSTAR, slot1, slot2)
	elseif slot0 == AIRI_PLATFORM_APPLE then
		slot1_0:LinkSocial(Airisdk.LoginPlatform.APPLE)
	elseif slot0 == AIRI_PLATFORM_AMAZON then
		slot1_0:LinkSocial(Airisdk.LoginPlatform.AMAZON)
	end
end

slot0_0.UnlinkSocial = function(slot0)
	slot0_0.SetAiriTimeout()

	if slot0 == AIRI_PLATFORM_FACEBOOK then
		slot1_0:UnlinkSocial(Airisdk.LoginPlatform.FACEBOOK)
	elseif slot0 == AIRI_PLATFORM_TWITTER then
		slot1_0:UnlinkSocial(Airisdk.LoginPlatform.TWITTER)
	elseif slot0 == AIRI_PLATFORM_APPLE then
		slot1_0:UnlinkSocial(Airisdk.LoginPlatform.APPLE)
	elseif slot0 == AIRI_PLATFORM_AMAZON then
		slot1_0:UnlinkSocial(Airisdk.LoginPlatform.AMAZON)
	elseif slot0 == AIRI_PLATFORM_GPS then
		slot1_0:UnlinkSocial(Airisdk.LoginPlatform.GOOGLEPLAY)
	end
end

slot0_0.IsSocialLink = function(slot0)
	if not slot0_0.GetIsPlatform() then
		return false
	end

	if slot0 == AIRI_PLATFORM_FACEBOOK then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.FACEBOOK)
	elseif slot0 == AIRI_PLATFORM_TWITTER then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.TWITTER)
	elseif slot0 == AIRI_PLATFORM_YOSTAR then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.YOSTAR)
	elseif slot0 == AIRI_PLATFORM_APPLE then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.APPLE)
	elseif slot0 == AIRI_PLATFORM_AMAZON then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.AMAZON)
	elseif slot0 == AIRI_PLATFORM_GPS then
		return slot1_0:CheckPlatformLink(Airisdk.LoginPlatform.GOOGLEPLAY)
	end

	return false
end

slot0_0.GetSocialName = function(slot0)
	if slot0 == AIRI_PLATFORM_FACEBOOK then
		return slot1_0.loginRet.FACEBOOK_NAME
	elseif slot0 == AIRI_PLATFORM_TWITTER then
		return slot1_0.loginRet.TWITTER_NAME
	elseif slot0 == AIRI_PLATFORM_YOSTAR then
		return slot1_0.loginRet.SDK_NAME
	elseif slot0 == AIRI_PLATFORM_APPLE then
		return slot1_0.loginRet.APPLE_ID
	elseif slot0 == AIRI_PLATFORM_AMAZON then
		return slot1_0.loginRet.AMAZON_NAME
	elseif slot0 == AIRI_PLATFORM_GPS then
		return slot1_0.loginRet.GOOGLE_PLAY_GAME_NAME
	end

	return ""
end

slot0_0.SetBirth = function(slot0)
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:SetBirth(slot0)
end

slot0_0.GetIsBirthSet = function()
	return slot1_0:IsBirthSet()
end

slot0_0.ClearAccountCache = function()
	slot1_0:ClearAccountCache()
end

slot0_0.GameShare = function(slot0, slot1)
	slot1_0:SystemShare(slot0, slot1)
end

slot0_0.VerificationCodeReq = function(slot0)
	slot1_0:VerificationCodeReq(slot0)

	AIRI_LAST_GEN_TIME = Time.realtimeSinceStartup
end

slot0_0.OpenYostarHelp = function()
	slot2_0:OpenHelpShift()
end

slot0_0.GetYostarUid = function()
	return slot1_0.loginRet.UID
end

slot0_0.GetDeviceId = function()
	return slot2_0:GetDeviceID()
end

slot0_0.GetLoginType = function()
	return slot1_0.loginType
end

slot0_0.GetIsPlatform = function()
	return slot1_0.isPlatform
end

slot0_0.GetChannelUID = function()
	local slot0
	slot0 = slot1_0.channelUID

	originalPrint("channelUID : " .. slot0)

	return slot0
end

slot0_0.GetTransCode = function()
	if IsUnityEditor then
		return "NULL"
	else
		return slot1_0.loginRet.MIGRATIONCODE
	end
end

slot0_0.UserEventUpload = function(slot0)
	if slot0_0.GetIsPlatform() then
		slot1_0:UserEventUpload(slot0)
	end
end

slot0_0.ShowSurvey = function(slot0, slot1)
	if slot0_0.GetIsPlatform() then
		slot2_0:ShowSurvey(slot0, tostring(getProxy(PlayerProxy):getData().id), slot1)
	end
end

slot0_0.Survey = function(slot0)
	Application.OpenURL(slot0)
end

slot0_0.OnAndoridBackPress = function()
	PressBack()
end

slot0_0.BindCPU = function()
end

slot0_0.CheckAiriCanBuy = function()
	if slot0_0.OnAiriBuying == -1 or slot0_0.BuyingLimit < Time.realtimeSinceStartup - slot0_0.OnAiriBuying then
		return true
	else
		return false
	end
end

slot0_0.CheckHadAccountCache = function()
	if slot0_0.GetIsPlatform() then
		return slot1_0:CheckHadAccountCache() or slot0_0.isCache
	else
		return true
	end
end

slot0_0.AccountDelete = function()
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:AccountDeleteReq()
end

slot0_0.AccountReborn = function()
	pg.UIMgr.GetInstance():LoadingOn()
	slot1_0:AccountRebornReq()
end

slot0_0.ConfirmLinkGooglePlayGame = function()
	slot1_0:ConfirmLinkGooglePlayGame()
end

slot0_0.ConfirmUnLinkGooglePlayGame = function()
	slot1_0:ConfirmUnLinkGooglePlayGame()
end

slot0_0.BindYostarPass = function()
	slot1_0:BindYostarPassReq()
end

GoLoginScene = function()
	print("JP do nothing")
end

AiriInitResult = function(slot0)
	pg.UIMgr.GetInstance():LoadingOff()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		AIRI_SDK_INITED = true

		OnAppPauseForSDK(false)
		AiriGoLogin()
	end
end

AiriGoLogin = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LOGIN, {
		loginPlatform = slot0
	})
	gcAll()
end

AiriLogin = function(slot0_1)
	local slot6, slot8, slot1_1
	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:LoadingOff()

	slot1_1 = function()
		pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
			user = User.New({
				type = 1,
				arg1 = PLATFORM_YOSTARJP,
				arg2 = slot0_1.UID,
				arg3 = slot0_1.ACCESS_TOKEN
			})
		})
	end

	if slot0_0.AiriYoStarPassMigrateHandler(slot0_1) then
		return
	end

	if slot0_0.AiriResultCodeHandler(slot0_1.R_CODE) then
		slot1_1()

		slot0_0.isCache = true
	else
		if slot0_0.AiriPGSResultCodeHandler(slot0_1.R_CODE, function ()
			slot1_1()

			slot0_0.isCache = true
		end) then
			return
		end

		if slot0_1.R_CODE:ToInt() == 100233 then
			slot6 = tonumber(string.sub(slot0_1.R_DELETETIME, 1, string.len(slot0_1.R_DELETETIME) - 3))

			if pg.TimeMgr.GetInstance():GetServerTime() < slot6 then
				slot8 = pg.MsgboxMgr.GetInstance()

				slot8:ShowMsgBox({
					modal = true,
					content = i18n("box_account_reborn_content", pg.TimeMgr.GetInstance():CTimeDescC(slot6, "%Y-%m-%d %H:%M:%S")),
					onYes = function ()
						slot0_0.AccountReborn()
					end
				})
			end
		else
			originalPrint("AiriLogin failed")
		end
	end
end

AiriTranscodeResult = function(slot0)
	pg.UIMgr.GetInstance():LoadingOff()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		pg.m02:sendNotification(GAME.ON_GET_TRANSCODE, {
			transcode = slot0.MIGRATIONCODE
		})
	end
end

AiriBuyResult = function(slot0)
	slot0_0.OnAiriBuying = -1

	pg.UIMgr.GetInstance():LoadingOff()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		getProxy(ShopsProxy):removeWaitTimer()
		pg.m02:sendNotification(GAME.CHARGE_CONFIRM, {
			payId = slot0.EXTRADATA,
			bsId = slot0.ORDERID
		})
	else
		getProxy(ShopsProxy):removeWaitTimer()
		pg.m02:sendNotification(GAME.CHARGE_FAILED, {
			payId = slot0.EXTRADATA
		})
	end
end

SetBirthResult = function(slot0)
	pg.UIMgr.GetInstance():LoadingOff()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("set_birth_success"))
	end
end

LinkSocialResult = function(slot0)
	slot0_0.EndAiriTimeout()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		pg.m02:sendNotification(GAME.ON_SOCIAL_LINKED)
	end
end

UnlinkSocialResult = function(slot0)
	slot0_0.EndAiriTimeout()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		pg.m02:sendNotification(GAME.ON_SOCIAL_UNLINKED)
	elseif slot0_0.AiriPGSResultCodeHandler(slot0.R_CODE) then
		return
	end
end

VerificationCodeResult = function(slot0)
	local slot1
	pg.UIMgr.GetInstance():LoadingOff()

	if slot0_0.AiriResultCodeHandler(slot0.R_CODE) then
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			content = i18n("verification_code_req_tip2")
		})
	end
end

OnAppPauseForSDK = function(slot0)
	if not AIRI_SDK_INITED then
		return
	end

	if slot0 then
		slot2_0:OnPause()
	else
		slot2_0:OnResume()
	end
end

AccountDeleteResult = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot8
	slot5 = pg.UIMgr.GetInstance()

	slot5:LoadingOff()

	if slot0_0.AiriResultCodeHandler({
		ToInt = function ()
			return slot0_1
		end
	}) then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			modal = true,
			hideNo = true,
			content = i18n("box_account_del_success_content", pg.TimeMgr.GetInstance():CTimeDescC(tonumber(string.sub(slot3, 1, string.len(slot3) - 3)), "%Y-%m-%d %H:%M:%S")),
			onYes = function ()
				pg.m02:sendNotification(GAME.LOGOUT, {
					code = 0
				})
			end,
			onClose = function ()
				pg.m02:sendNotification(GAME.LOGOUT, {
					code = 0
				})
			end
		})
	end
end

AccountRebornResult = function(slot0_1, slot1)
	local slot2
	slot2 = pg.UIMgr.GetInstance()

	slot2:LoadingOff()

	if slot0_0.AiriResultCodeHandler({
		ToInt = function ()
			return slot0_1
		end
	}) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("tip_account_del_reborn"))
	end
end

BindYostarPassResult = function(slot0_1, slot1)
	if slot0_0.AiriResultCodeHandler({
		ToInt = function ()
			return slot0_1
		end
	}) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("new_airi_error_code_0"))
	end
end

OnYoStarMessageReceivedRespone = function(slot0, slot1, slot2, slot3)
	warning("OnYoStarMessageReceivedRespone")
end

slot0_0.AiriResultCodeHandler = function(slot0)
	local slot1, slot2, slot4, slot5
	slot1 = slot0:ToInt()
	slot2 = ":" .. slot1

	if slot1 == 0 then
		return true
	else
		if table.contains({
			100233,
			100201,
			100202,
			100203,
			100204,
			100205,
			100206,
			100214
		}, slot1) then
			return false
		end

		if slot1 == 100110 then
			slot0_0.ClearAccountCache()
		end

		originalPrint("SDK Error Code:" .. slot1)

		slot4 = slot2_0:GetSDKRecommendedErrorMsg(slot1, Airisdk.LanguageType.MSG_JP)

		if slot4 and string.len(slot4) > 0 then
			pg.TipsMgr.GetInstance():ShowTips(slot4)
		else
			slot5 = i18n("new_airi_error_code_" .. slot1)

			if string.find(slot5, "UndefinedLanguage") then
				pg.TipsMgr.GetInstance():ShowTips(i18n("new_airi_error_code_other") .. slot2)
			else
				pg.TipsMgr.GetInstance():ShowTips(slot5 .. slot2)
			end
		end
	end

	return false
end

slot0_0.AiriPGSResultCodeHandler = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:ToInt()

	originalPrint("AiriPGSResultCodeHandler", tostring(slot2))

	if slot2 == 100201 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("pgs_login_binding_exist2"),
			onYes = function ()
				slot0_0.ConfirmLinkGooglePlayGame()
			end
		})

		return true
	elseif slot2 == 100202 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("pgs_login_binding_exist1"),
			onYes = function ()
				slot0_0.ConfirmLinkGooglePlayGame()
			end
		})

		return true
	elseif slot2 == 100203 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("pgs_login_binding_exist3"),
			onYes = function ()
				slot0_0.ConfirmLinkGooglePlayGame()
			end
		})

		return true
	elseif slot2 == 100204 then
		slot1()

		return true
	elseif slot2 == 100205 then
		return true
	elseif slot2 == 100206 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			hideNo = true,
			content = i18n("pgs_login_tip"),
			onYes = function ()
				pg.m02:sendNotification(GAME.ON_SOCIAL_LINKED)
			end,
			onClose = function ()
				pg.m02:sendNotification(GAME.ON_SOCIAL_LINKED)
			end
		})

		return true
	elseif slot2 == 100214 then
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("pgs_unbind_tip2"),
			onYes = function ()
				slot0_0.ConfirmUnLinkGooglePlayGame()
			end
		})

		return true
	else
		return false
	end
end

slot0_0.AiriYoStarPassMigrateHandler = function(slot0)
	if table.contains({
		0,
		100204,
		100206
	}, slot0.R_CODE:ToInt()) and slot0.SHOW_MIGRATE_PAGE == 1 then
		slot0_0.BindYostarPass()

		return true
	else
		return false
	end
end

slot0_0.ON_AIRI_LOADING = false

slot0_0.SetAiriTimeout = function()
	local slot0
	slot0 = pg.UIMgr.GetInstance()

	slot0:LoadingOn()

	slot0_0.ON_AIRI_LOADING = true

	onDelayTick(function ()
		if slot0_0.ON_AIRI_LOADING then
			pg.UIMgr.GetInstance():LoadingOff()

			slot0_0.ON_AIRI_LOADING = false
		end
	end, 15)
end

slot0_0.EndAiriTimeout = function()
	slot0_0.ON_AIRI_LOADING = false

	pg.UIMgr.GetInstance():LoadingOff()
end

return slot0_0
