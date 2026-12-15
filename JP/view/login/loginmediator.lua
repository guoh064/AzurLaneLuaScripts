local slot0_0
slot0_0 = class("LoginMediator", import("..base.ContextMediator"))
slot0_0.ON_LOGIN = "LoginMediator:ON_LOGIN"
slot0_0.ON_REGISTER = "LoginMediator:ON_REGISTER"
slot0_0.ON_SERVER = "LoginMediator:ON_SERVER"
slot0_0.ON_LOGIN_PROCESS = "LoginMediator:ON_LOGIN_PROCESS"
slot0_0.ON_SEARCH_ACCOUNT = "LoginMediator:ON_SEARCH_ACCOUNT"
slot0_0.CHECK_RES = "LoginMediator:CHECK_RES"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_LOGIN, function (slot0, slot1)
		slot0_1:sendNotification(GAME.USER_LOGIN, slot1)
	end)
	slot0_1:bind(slot0_0.ON_REGISTER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.USER_REGISTER, slot1)
	end)
	slot0_1:bind(slot0_0.ON_SERVER, function (slot0, slot1)
		slot0_1:sendNotification(GAME.SERVER_LOGIN, slot1)
	end)
	slot0_1:bind(slot0_0.ON_LOGIN_PROCESS, function (slot0)
		local slot1
		if PLATFORM_CODE == PLATFORM_CHT and (CSharpVersion == 31 or CSharpVersion == 32 or CSharpVersion == 33 or CSharpVersion == 34) then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				modal = true,
				hideNo = true,
				content = "檢測到版本更新，需要手動下載更新包，是否前往下載？",
				hideClose = true,
				onYes = function ()
					local slot0
					slot0 = YongshiSdkMgr.inst.channelUID

					if slot0 == "0" then
						Application.OpenURL("https://play.google.com/store/apps/details?id=com.hkmanjuu.azurlane.gp")
					elseif slot0 == "1" then
						Application.OpenURL("https://apps.apple.com/app/id1479022429")
					elseif slot0 == "2" then
						Application.OpenURL("http://www.mygame.com.tw/MyGameAD/Accept.aspx?P=YAS3ZA2RSR&S=QUNRMMN7HY")
					end

					Application.Quit()
				end,
				onClose = function ()
					Application.Quit()
				end
			})
		else
			slot0_1:loginProcessHandler()
		end
	end)
	slot0_1:bind(slot0_0.ON_SEARCH_ACCOUNT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.ACCOUNT_SEARCH, slot1)
	end)
	slot0_1:bind(slot0_0.CHECK_RES, function (slot0)
		slot0_1:checkPaintingRes()
	end)
	pg.SdkMgr.GetInstance():EnterLoginScene()
end

slot0_0.remove = function(slot0)
	pg.SdkMgr.GetInstance():ExitLoginScene()
end

slot0_0.loginProcessHandler = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = getProxy(SettingsProxy)
	slot2_1 = pg.SdkMgr.GetInstance()
	slot2_1 = slot2_1:GetLoginType()

	assert(slot2_1)

	slot0_1.process = coroutine.wrap(function ()
		local slot0, slot1
		slot0_1.viewComponent:switchSubView({})

		if slot1_1:CheckNeedUserAgreement() then
			slot0_1.viewComponent:showUserAgreement(slot0_1.process)
			coroutine.yield()
			slot1_1:SetUserAgreement()
		end

		slot0 = nil

		if slot2_1 == LoginType.PLATFORM then
			slot0_1.viewComponent:switchToServer()
		elseif slot2_1 == LoginType.PLATFORM_TENCENT then
			slot0_1.viewComponent:switchToTencentLogin()
		elseif slot2_1 == LoginType.PLATFORM_INNER then
			slot0_1.viewComponent:switchToLogin()

			slot0 = getProxy(UserProxy):getLastLoginUser()

			slot0_1.viewComponent:setLastLogin(slot0)
		elseif slot2_1 == LoginType.PLATFORM_YOSTARJP or slot2_1 == LoginType.PLATFORM_YOSTARUS then
			slot0_1.viewComponent:switchToAiriLogin()
		end

		slot0_1:CheckMaintain()

		if slot0_1.contextData.code then
			if slot0_1.contextData.code ~= 0 then
				if slot0_1.contextData.code ~= SDK_EXIT_CODE then
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						modal = true,
						hideNo = true,
						content = ({
							i18n("login_loginMediator_kickOtherLogin"),
							i18n("login_loginMediator_kickServerClose"),
							i18n("login_loginMediator_kickIntError"),
							i18n("login_loginMediator_kickTimeError"),
							i18n("login_loginMediator_kickLoginOut"),
							i18n("login_loginMediator_serverLoginErro"),
							i18n("login_loginMediator_vertifyFail"),
							[199] = i18n("login_loginMediator_dataExpired")
						})[slot0_1.contextData.code] or i18n("login_loginMediator_kickUndefined", slot0_1.contextData.code),
						onYes = function ()
							slot0_1.process()
						end
					})
					coroutine.yield()
				end
			end

			if slot0 then
				if slot0.type == 1 then
					slot0.arg3 = ""
				elseif slot0.type == 2 then
					slot0.arg2 = ""
				end

				slot0_1.viewComponent:setLastLogin(slot0)
			end
		else
			slot0_1.viewComponent:setAutoLogin()
		end

		if slot2_1 == LoginType.PLATFORM then
			pg.SdkMgr.GetInstance():LoginSdk()
		elseif slot2_1 == LoginType.PLATFORM_TENCENT then
			pg.SdkMgr.GetInstance():TryLoginSdk()
		elseif slot2_1 == LoginType.PLATFORM_INNER then
			-- Nothing
		end

		slot0_1.viewComponent:autoLogin()
	end)

	slot0_1.process()
end

slot0_0.CheckMaintain = function(slot0_1)
	local slot1
	slot1 = ServerStateChecker.New()

	slot1:Execute(function (slot0)
		local slot1
		if slot0 then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("login_loginMediator_kickServerClose"),
				onNo = function ()
					slot0_1.process()
				end,
				onYes = function ()
					slot0_1.process()
				end
			})
		else
			slot0_1.process()
		end
	end)
	coroutine.yield()
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.USER_LOGIN_SUCCESS,
		GAME.USER_LOGIN_FAILED,
		GAME.USER_REGISTER_SUCCESS,
		GAME.USER_REGISTER_FAILED,
		GAME.SERVER_LOGIN_SUCCESS,
		GAME.SERVER_LOGIN_FAILED,
		GAME.LOAD_PLAYER_DATA_DONE,
		ServerProxy.SERVERS_UPDATED,
		GAME.PLATFORM_LOGIN_DONE,
		GAME.SERVER_LOGIN_WAIT,
		GAME.BEGIN_STAGE_DONE,
		GAME.SERVER_LOGIN_FAILED_USER_BANNED,
		GAME.ON_SOCIAL_LINKED,
		GAME.PLATFORM_LOGIN_WAIT_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot9, slot3_1
	slot2 = slot1:getName()
	slot3_1 = slot1:getBody()

	if slot2 == ServerProxy.SERVERS_UPDATED then
		slot0_1.viewComponent:updateServerList(slot3_1)
	elseif slot2 == GAME.USER_LOGIN_SUCCESS then
		pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginMediator_loginSuccess"))
		slot0_1.viewComponent:setLastLoginServer(getProxy(ServerProxy):getLastServer(slot3_1.id))
		slot0_1.viewComponent:switchToServer()

		slot6 = getProxy(UserProxy)

		if PLATFORM_CODE == PLATFORM_JP then
			slot0_1.viewComponent:setUserData(slot6.getLastLoginUser())
		end

		if #getProxy(GatewayNoticeProxy):getGatewayNotices(false) > 0 then
			slot0_1:addSubLayers(Context.New({
				mediator = GatewayNoticeMediator,
				viewComponent = GatewayNoticeLayer
			}))
		end

		slot9 = getProxy(UserProxy)

		if slot9.data.limitServerIds and #slot9.data.limitServerIds > 0 then
			slot0_1.viewComponent:fillterRefundServer()
			slot0_1.viewComponent:setLastLoginServer(nil)
		end

		slot0_1.viewComponent.switchGatewayBtn:Flush()
	elseif slot2 == GAME.USER_REGISTER_SUCCESS then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			modal = true,
			hideNo = true,
			content = i18n("login_loginMediator_quest_RegisterSuccess"),
			onYes = function ()
				slot0_1:sendNotification(GAME.USER_LOGIN, slot3_1)
			end
		})
	elseif slot2 == GAME.SERVER_LOGIN_SUCCESS then
		if slot3_1.uid == 0 then
			if EPILOGUE_SKIPPABLE then
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CREATE_PLAYER)
			else
				slot0_1:sendNotification(GAME.BEGIN_STAGE, {
					system = SYSTEM_PROLOGUE
				})
			end
		else
			slot0_1.facade:sendNotification(GAME.LOAD_PLAYER_DATA, {
				id = slot3_1.uid
			})
		end
	elseif slot2 == GAME.USER_REGISTER_FAILED then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			modal = true,
			hideNo = true,
			content = errorTip("login_loginMediator_registerFail", slot3_1)
		})
	elseif slot2 == GAME.USER_LOGIN_FAILED then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			modal = true,
			hideNo = true,
			content = errorTip("login_loginMediator_userLoginFail_error", slot3_1),
			onYes = function ()
				local slot0
				slot0 = pg.SdkMgr.GetInstance():GetLoginType()

				if slot3_1 == 20 then
					slot0_1.viewComponent:switchToRegister()
				elseif slot3_1 == 3 or slot3_1 == 6 then
					slot0_1.viewComponent:switchToServer()
				elseif slot3_1 == 1 or slot3_1 == 9 or slot3_1 == 11 or slot3_1 == 12 then
					if slot0 == LoginType.PLATFORM_YOSTARJP or slot0 == LoginType.PLATFORM_YOSTARUS then
						slot0_1.viewComponent:switchToAiriLogin()
					else
						slot0_1.viewComponent:switchToLogin()
					end
				elseif slot0 == LoginType.PLATFORM or slot0 == LoginType.PLATFORM_TENCENT then
					slot0_1.viewComponent:switchToServer()
				elseif slot0 == LoginType.PLATFORM_YOSTARJP or slot0 == LoginType.PLATFORM_YOSTARUS then
					slot0_1.viewComponent:switchToAiriLogin()
				else
					slot0_1.viewComponent:switchToLogin()
				end
			end
		})
	elseif slot2 == GAME.SERVER_LOGIN_FAILED then
		slot4 = pg.MsgboxMgr.GetInstance()

		slot4:ShowMsgBox({
			modal = true,
			hideNo = true,
			content = errorTip("login_loginMediator_serverLoginFail", slot3_1),
			onYes = function ()
				local slot0
				slot0 = pg.SdkMgr.GetInstance():GetLoginType()

				if slot0 == LoginType.PLATFORM or LoginType.PLATFORM_TENCENT then
					slot0_1.viewComponent:switchToServer()
				elseif slot0 == LoginType.PLATFORM_YOSTARJP or slot0 == LoginType.PLATFORM_YOSTARUS then
					slot0_1.viewComponent:switchToAiriLogin()
				else
					slot0_1.viewComponent:switchToLogin()
				end
			end
		})
	elseif slot2 == GAME.LOAD_PLAYER_DATA_DONE then
		slot0_1:checkPaintingRes()
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:checkLoadingPicRes(function ()
			slot0_1.viewComponent:unloadExtraVoice()
			slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3_1)
		end)
	elseif slot2 == GAME.PLATFORM_LOGIN_DONE then
		slot0_1:sendNotification(GAME.USER_LOGIN, slot3_1.user)
	elseif slot2 == GAME.SERVER_LOGIN_WAIT then
		slot0_1.viewComponent:SwitchToWaitPanel(slot3_1)
	elseif slot2 == GAME.SERVER_LOGIN_FAILED_USER_BANNED then
		if slot3_1 == 0 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = true,
				content = i18n("user_is_forever_banned")
			})
		else
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				hideNo = true,
				content = i18n("user_is_banned", pg.TimeMgr.GetInstance():STimeDescS(slot3_1, "%Y-%m-%d %H:%M"))
			})
		end
	elseif slot2 == GAME.ON_SOCIAL_LINKED then
		slot0_1.viewComponent:closeYostarAlertView()
	elseif slot2 == GAME.PLATFORM_LOGIN_WAIT_DONE then
		slot0_1.viewComponent:onLoginWait(slot3_1.isLoginSuccess)
	end
end

slot0_0.checkPaintingRes = function(slot0_1)
	local slot2, slot4, slot1_1
	slot1_1 = function()
		slot0_1.viewComponent:onLoadDataDone()
	end

	slot2 = function()
		slot0_1.viewComponent.isNeedResCheck = true
	end

	slot4 = pg.FileDownloadMgr.GetInstance()

	slot4:SetRemind(false)
	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = PaintingGroupConst.GetPaintingNameListInLogin(),
		finishFunc = function ()
			AppreciatePicConst.checkDownloadMissingPic(slot1_1)
		end,
		onNo = slot2,
		onClose = slot2
	})
end

slot0_0.checkLoadingPicRes = function(slot0, slot1_1)
	AppreciatePicConst.checkDownloadMissingPic(function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

return slot0_0
