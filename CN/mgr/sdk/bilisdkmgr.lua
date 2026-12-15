local slot2, slot0_0, slot1_0, slot3_0
slot0_0 = {}
slot1_0 = BilibiliSdkMgr.inst
slot2 = "BLHX24V20210713"
slot3_0 = "FTBLHX20190524WW"
PACKAGE_TYPE_BILI = 1
PACKAGE_TYPE_SHAJOY = 2
PACKAGE_TYPE_UNION = 3
PACKAGE_TYPE_YYX = 4

slot0_0.CheckPretest = function()
	return NetConst.GATEWAY_HOST == "line1-test-login-ios-blhx.bilibiligame.net" and (NetConst.GATEWAY_PORT == 80 or NetConst.GATEWAY_PORT == 10080) or NetConst.GATEWAY_HOST == "line1-test-login-bili-blhx.bilibiligame.net" and (NetConst.GATEWAY_PORT == 80 or NetConst.GATEWAY_PORT == 10080) or NetConst.GATEWAY_HOST == "blhx-test3-cp-login3.bilibiligame.net" and (NetConst.GATEWAY_PORT == 30001 or NetConst.GATEWAY_PORT == 31001) or IsUnityEditor
end

slot0_0.CheckWorldTest = function()
	return NetConst.GATEWAY_PORT == 10080 and NetConst.GATEWAY_HOST == "blhx-test-world-ios-game.bilibiligame.net"
end

slot0_0.InitSDK = function()
	if PLATFORM_CHT == PLATFORM_CODE then
		slot1_0.sandboxKey = slot3_0
	end

	slot1_0:Init()
end

slot0_0.GoSDkLoginScene = function()
	slot1_0:GoLoginScene()
end

slot0_0.LoginQQ = function()
	slot1_0:Login(1)
end

slot0_0.LoginWX = function()
	slot1_0:Login(2)
end

slot0_0.LoginSdk = function(slot0)
	if slot0 == 1 then
		slot0_0.LoginQQ()
	elseif slot0 == 2 then
		slot0_0.LoginWX()
	else
		slot1_0:Login(0)
	end
end

slot0_0.TryLoginSdk = function()
	slot1_0:TryLogin()
end

slot0_0.CreateRole = function(slot0, slot1, slot2, slot3, slot4)
	slot1_0:CreateRole(slot0, slot1, slot2, 1000 * slot3, "vip0", slot4)
end

slot0_0.EnterServer = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	slot1_0:EnterServer(slot0, slot1, slot2, slot3, slot4 * 1000, slot5, "vip0", slot6)
end

slot0_0.ChooseServer = function(slot0, slot1)
	slot1_0:ChooseServer(slot0, slot1)
end

slot0_0.SdkGateWayLogined = function()
	slot1_0:OnGatewayLogined()
end

slot0_0.SdkLoginGetaWayFailed = function()
	slot1_0:OnLoginGatewayFailed()
end

slot0_0.SdkLevelUp = function()
	slot1_0:LevelUp()
end

slot0_0.SdkPay = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9)
	slot1_0:Pay(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9)
end

slot0_0.LogoutSDK = function(slot0)
	if slot0 ~= 0 and CSharpVersion >= 44 then
		slot1_0:ClearLoginData()
	else
		slot1_0:LocalLogout()
	end
end

slot0_0.BindCPU = function()
end

slot0_0.DeleteAccount = function()
	local slot1, slot2, slot4
	if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_UNION then
		slot1 = getProxy(UserProxy):getRawData()
		slot2 = getProxy(ServerProxy):getRawData()[slot1 and slot1.server or 0]
		slot4 = getProxy(PlayerProxy):getRawData()

		slot1_0:DeleteAccountForUO(slot4 and slot4:GetName() or "", slot2 and slot2.name or "", slot4 and tostring(slot4.level) or "0", pg.TimeMgr.GetInstance():STimeDescS(slot4 and slot4:GetRegisterTime() or 0, "%Y/%m/%d"))
	else
		slot1_0:DeleteAccount()
	end
end

slot0_0.OnAndoridBackPress = function()
	local slot0, slot1
	slot0 = LuaHelper.GetCHPackageType()

	if slot0 == PACKAGE_TYPE_BILI or slot0 == PACKAGE_TYPE_SHAJOY then
		if not IsNil(pg.MsgboxMgr.GetInstance()._go) then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("confirm_app_exit"),
				onYes = function ()
					slot1_0:onBackPressed()
				end
			})
		else
			slot1_0:onBackPressed()
		end
	else
		slot1_0:onBackPressed()
	end
end

slot0_0.ShowPrivate = function()
	local slot0
	slot0 = LuaHelper.GetCHPackageType()

	if slot0 == PACKAGE_TYPE_UNION or IsUnityEditor then
		pg.UserAgreementMgr.GetInstance():ShowForBiliPrivate()
	elseif slot0 == PACKAGE_TYPE_SHAJOY then
		Application.OpenURL("https://game.bilibili.com/uosdk_privacy/h5?game_id=209&privacyProtocol=1")
	elseif slot0 ~= PACKAGE_TYPE_YYX then
		slot1_0:ShowPrivate()
	end
end

slot0_0.ShowLicence = function()
	local slot0
	slot0 = LuaHelper.GetCHPackageType()

	if slot0 == PACKAGE_TYPE_UNION or IsUnityEditor then
		pg.UserAgreementMgr.GetInstance():ShowForBiliLicence()
	elseif slot0 == PACKAGE_TYPE_SHAJOY then
		Application.OpenURL("https://game.bilibili.com/uosdk_privacy/h5?game_id=209&userProtocol=1")
	elseif slot0 ~= PACKAGE_TYPE_YYX then
		slot1_0:ShowLicence()
	end
end

slot0_0.OpenMiniProgram = function()
	if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI and not IsUnityEditor then
		slot1_0:OpenMiniProgram("gh_dae6f3c76e13", "pages/home/index")
	end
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

slot0_0.GameShare = function(slot0, slot1)
	slot1_0:ShareWithImage("Azur Lane", slot0, slot1)
end

slot0_0.Service = function()
	local slot0, slot1, slot5
	slot0 = getProxy(PlayerProxy)

	if not slot0 then
		return
	end

	slot1 = slot0:getRawData()
	slot5 = ""

	slot1_0:Service(slot1.id, slot1:GetName(), "", PLATFORM == PLATFORM_IPHONEPLAYER and "portrai" or "portrait")
end

slot0_0.Survey = function(slot0)
	slot1_0:OpenWeb(slot0)
end

slot0_0.IsHuaweiPackage = function()
	return slot1_0:isHuawei()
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

	if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_UNION then
		pg.m02:sendNotification(GAME.PLATFORM_LOGIN_DONE, {
			user = slot4
		})
	else
		pg.m02:sendNotification(GAME.SERVER_INTERCOMMECTION, {
			user = slot4
		})
	end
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

	if slot0_0.GetChannelUID() == "21" then
		return
	end

	pg.m02:sendNotification(GAME.CHARGE_FAILED, {
		payId = slot0,
		code = slot1
	})

	if PLATFORM == PLATFORM_IPHONEPLAYER then
		pg.TipsMgr.GetInstance():ShowTips(i18n1("支付失败" .. slot1))
	elseif slot1 == -5 then
		pg.TipsMgr.GetInstance():ShowTips(i18n1("订单签名异常" .. slot1))
	elseif slot1 > 0 then
		if slot1 > 1000 and slot1 < 2000 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("数据格式验证错误" .. slot1))
		elseif slot1 >= 2000 and slot1 < 3000 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("服务器返回异常" .. slot1))
		elseif slot1 >= 3000 and slot1 < 4000 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("未登录或者会话已超时" .. slot1))
		elseif slot1 == 4000 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("系统错误" .. slot1))
		elseif slot1 == 6001 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("用户中途取消" .. slot1))
		elseif slot1 == 7005 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("支付失败" .. slot1))
		elseif slot1 == 7004 then
			pg.TipsMgr.GetInstance():ShowTips(i18n1("支付失败" .. slot1))
		end
	elseif slot1 == -201 then
		pg.TipsMgr.GetInstance():ShowTips(i18n1("生成订单失败" .. slot1))
	elseif slot1 == -202 then
		pg.TipsMgr.GetInstance():ShowTips(i18n1("支付取消" .. slot1))
	elseif slot1 == -203 then
		pg.TipsMgr.GetInstance():ShowTips(i18n1("支付失败" .. slot1))
	end
end

OnSDKInitFailed = function(slot0)
	local slot1
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		hideNo = true,
		content = slot0,
		onYes = slot0_0.InitSDK
	})
end

ShowMsgBox = function(slot0)
	local slot1
	if not pg.m02 then
		originalPrint("game is not start")

		return
	end

	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		hideNo = true,
		content = slot0
	})
end

OnShowLicenceFailed = function()
end

OnShowPrivateFailed = function()
end

OnShareSuccess = function()
end

OnShareFailed = function()
end

CloseAgreementView = function()
end

OnDeleteAccountSuccess = function()
	pg.m02:sendNotification(GAME.LOGOUT, {
		code = 0
	})
end

OnDeleteAccountDisable = function()
	pg.TipsMgr.GetInstance():ShowTips("功能未开启")
end

OnDeleteAccountFailed = function()
	pg.TipsMgr.GetInstance():ShowTips("注销失败")
end

return slot0_0
