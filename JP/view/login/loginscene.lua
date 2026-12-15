local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("LoginScene", import("..base.BaseUI"))
slot1_0 = 1

slot0_0.getUIName = function(slot0)
	return "LoginUI2"
end

slot0_0.getBGM = function(slot0)
	if slot0.bgmName and slot0.bgmName ~= "" then
		return slot0.bgmName
	end

	return slot0_0.super.getBGM(slot0)
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2_1
	slot0_1.iconSpries = {
		"reources/statu_green",
		"reources/statu_gray",
		"reources/statu_red",
		"reources/statu_org"
	}
	slot2_1 = LOGIN_HX
	slot2_1 = slot2_1 and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value

	seriesAsync({
		function (slot0_2)
			slot0_1.isCriBg, slot0_1.bgPath, slot0_1.bgmName, slot0_1.isOpPlay, slot0_1.opVersion = getLoginConfig()

			if slot0_1.isCriBg then
				LoadAndInstantiateAsync("effect", slot0_1.bgPath, function (slot0)
					slot0_1.criBgGo = slot0

					slot0_2()
				end)
			else
				LoadSpriteAsync((slot2_1 and "loadingbg_hx/" or "loadingbg/") .. slot0_1.bgPath, function (slot0)
					slot0_1.staticBgSprite = slot0

					slot0_2()
				end)
			end
		end
	}, slot1)
end

slot0_0.getResource = function(slot0)
	local slot2, slot1_1, slot3_1
	slot1_1 = {
		"ui/loginui2",
		"ui/opening",
		"ui/useragreementui"
	}
	slot2, slot3_1 = getLoginConfig()

	table.insert(slot1_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot3_1))
	_.each(ResPathSupport.ConstPath.BG.LoadingBGList, function (slot0)
		table.insert(slot1_1, ResPathSupport.CombinePath(slot0, slot3_1))
	end)

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = BundleWizard.Inst:GetGroupMgr("DEFAULT_RES")

	slot0_1:setBg()

	slot0_1.adapt = slot0_1._tf:Find("adapt")
	slot0_1.version = slot0_1.adapt:Find("version")
	slot0_1.version:GetComponent("Text").text = "ver " .. slot1.CurrentVersion:ToString()
	slot0_1.bgLay = slot0_1.adapt:Find("bg_lay")
	slot0_1.accountBtn = slot0_1.adapt:Find("bg_lay/buttons/account_button")
	slot0_1.repairBtn = slot0_1.adapt:Find("btns/repair_button")
	slot0_1.privateBtn = slot0_1.adapt:Find("btns/private_btn")
	slot0_1.licenceBtn = slot0_1.adapt:Find("btns/Licence_btn")
	slot0_1.chInfo = slot0_1._tf:Find("background/info")

	setActive(slot0_1.chInfo, PLATFORM_CODE == PLATFORM_CH)

	if PLATFORM_CODE == PLATFORM_CH then
		slot2 = slot0_1.chInfo
		slot0_1.urlClick = slot2:Find("urlClick")

		onButton(slot0_1, slot0_1.urlClick, function ()
			Application.OpenURL("https://beian.miit.gov.cn/#/home")
		end)
	end

	slot0_1.pressToLogin = GetOrAddComponent(slot0_1._tf:Find("background/press_to_login"), "CanvasGroup")

	LeanTween.alphaCanvas(slot0_1.pressToLogin, 0.25, slot1_0):setFrom(1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong()

	slot0_1.currentServer = slot0_1.adapt:Find("current_server")
	slot0_1.serviceBtn = slot0_1.adapt:Find("bg_lay/buttons/service_button")
	slot0_1.filingBtn = slot0_1.adapt:Find("filingBtn")

	setActive(slot0_1.filingBtn, PLATFORM_CODE == PLATFORM_CH)

	slot0_1.serversPanel = slot0_1.adapt:Find("servers")
	slot0_1.servers = slot0_1.serversPanel:Find("panel/panel/servers/content/server_list")
	slot0_1.serverTpl = slot0_1:getTpl("server_tpl")
	slot0_1.recentTF = slot0_1.serversPanel:Find("panel/panel/servers/content/advice_panel/recent")
	slot0_1.adviceTF = slot0_1.serversPanel:Find("panel/panel/servers/content/advice_panel/advice")
	slot0_1.userAgreenTF = slot0_1.adapt:Find("UserAgreement")
	slot0_1.userAgreenMainTF = slot0_1.adapt:Find("UserAgreement/window")
	slot0_1.closeUserAgreenTF = slot0_1.userAgreenTF:Find("window/close_btn")
	slot0_1.userAgreenConfirmTF = slot0_1.adapt:Find("UserAgreement/window/accept_btn")
	slot0_1.userDisagreeConfirmTF = slot0_1.adapt:Find("UserAgreement/window/disagree_btn")
	slot0_1.switchGatewayBtn = SwitchGatewayBtn.New(slot0_1.adapt:Find("servers/panel/panel/switch_platform"))

	if PLATFORM == PLATFORM_OPENHARMONY then
		slot0_1.switchGatewayBtn4Oh = SwitchGatewayBtn4OpenHarmony.New(slot0_1.adapt:Find("servers/panel/panel/switch_platform"))
	end

	setActive(slot0_1.userAgreenTF, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.userAgreenTF, slot0_1._tf)

	slot0_1.opBtn = slot0_1.adapt:Find("bg_lay/buttons/opBtn")

	if slot0_1.opBtn then
		setActive(slot0_1.opBtn, slot0_1.isOpPlay)
	end

	slot0_1.airiUidTxt = slot0_1.adapt:Find("airi_uid")
	slot0_1.shareData = {}
	slot0_1.searchAccount = slot0_1.serversPanel:Find("panel/panel/searchAccount")

	setText(findTF(slot0_1.searchAccount, "text"), i18n("query_role_button"))

	slot0_1.serverPanelCanvas = GetComponent(slot0_1.adapt:Find("servers/panel/panel/servers"), typeof(CanvasGroup))

	onButton(slot0_1, slot0_1.searchAccount, function ()
		if not slot0_1.serversDic or slot0_1.searching then
			return
		end

		slot0_1:searchAountState(true)

		slot0_1.serverPanelCanvas.interactable = false

		slot0_1.event:emit(LoginMediator.ON_SEARCH_ACCOUNT, {
			callback = function ()
				slot0_1.serverPanelCanvas.interactable = true

				slot0_1:searchAountState(false)
			end,
			update = function (slot0)
				slot0_1:setServerAccountData(slot0)
			end
		})
	end, SFX_CONFIRM)

	slot0_1.subViewList = {}
	slot0_1.loginPanelView = LoginPanelView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.registerPanelView = RegisterPanelView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.tencentLoginPanelView = TencentLoginPanelView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.airiLoginPanelView = AiriLoginPanelView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.transcodeAlertView = TranscodeAlertView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.yostarAlertView = YostarAlertView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.loginPanelView:SetShareData(slot0_1.shareData)

	slot0_1.subViewList[LoginSceneConst.DEFINE.LOGIN_PANEL_VIEW] = slot0_1.loginPanelView
	slot0_1.subViewList[LoginSceneConst.DEFINE.REGISTER_PANEL_VIEW] = slot0_1.registerPanelView
	slot0_1.subViewList[LoginSceneConst.DEFINE.TENCENT_LOGIN_VIEW] = slot0_1.tencentLoginPanelView
	slot0_1.subViewList[LoginSceneConst.DEFINE.AIRI_LOGIN_PANEL_VIEW] = slot0_1.airiLoginPanelView
	slot0_1.subViewList[LoginSceneConst.DEFINE.TRANSCODE_ALERT_VIEW] = slot0_1.transcodeAlertView
	slot0_1.subViewList[LoginSceneConst.DEFINE.YOSTAR_ALERT_VIEW] = slot0_1.yostarAlertView
	slot0_1.subViewList[LoginSceneConst.DEFINE.PRESS_TO_LOGIN] = slot0_1.pressToLogin
	slot0_1.subViewList[LoginSceneConst.DEFINE.BG_LAY] = slot0_1.bgLay
	slot0_1.subViewList[LoginSceneConst.DEFINE.SERVER_PANEL] = slot0_1.serversPanel
	slot0_1.subViewList[LoginSceneConst.DEFINE.ACCOUNT_BTN] = slot0_1.accountBtn
	slot0_1.subViewList[LoginSceneConst.DEFINE.CURRENT_SERVER] = slot0_1.currentServer
	slot0_1.age = slot0_1.adapt:Find("age")

	if PLATFORM_CODE == PLATFORM_CH then
		onButton(slot0_1, slot0_1.age, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.cadpa_help.tip,
				title = pg.MsgboxMgr.TITLE_CADPA
			})
		end)
		SetActive(slot0_1.age, true)
	end

	SetActive(slot0_1.age, PLATFORM_CODE == PLATFORM_CH)
	setText(findTF(slot0_1.currentServer, "server_name"), "")
	slot0_1:switchToServer()
	slot0_1:initEvents()
end

slot0_0.FlushGateWaySwitchBtn = function(slot0)
	slot0.switchGatewayBtn:Flush()

	if PLATFORM == PLATFORM_OPENHARMONY then
		slot0.switchGatewayBtn4Oh:Flush()
	end
end

slot0_0.setServerAccountData = function(slot0, slot1)
	local slot3, slot4
	slot2 = slot1.id
	slot3 = nil

	for slot7 = 1, #slot0.serversDic do
		if slot0.serversDic[slot7].id == slot2 then
			slot3 = slot0.serversDic[slot7]

			break
		end
	end

	if not slot3 then
		return
	end

	slot4 = slot3.tf

	if slot1 and slot1.level then
		setActive(findTF(slot4, "mark/charactor"), true)
		setActive(findTF(slot4, "mark/level"), true)
		setActive(findTF(slot4, "mark/searching"), false)
		setText(findTF(slot4, "mark/level"), "lv." .. slot1.level)
		setText(findTF(slot4, "mark/level"), setColorStr("lv." .. slot1.level, "#ffffffff"))

		slot3.level = slot1.level
	elseif slot1 and slot1.isFail then
		setActive(findTF(slot4, "mark/level"), true)
		setActive(findTF(slot4, "mark/searching"), false)
		setActive(findTF(slot4, "mark/charactor"), false)

		slot3.level = 0

		setText(findTF(slot4, "mark/level"), setColorStr(i18n("query_role_fail"), "#ff9c00ff"))
	else
		setActive(findTF(slot4, "mark/level"), true)
		setActive(findTF(slot4, "mark/searching"), false)
		setActive(findTF(slot4, "mark/charactor"), false)

		slot3.level = 0

		setText(findTF(slot4, "mark/level"), setColorStr(i18n("query_role_none"), "#d0d0d0FF"))
	end
end

slot0_0.searchAountState = function(slot0, slot1)
	local slot6
	slot0.searching = slot1

	for slot5 = 1, #slot0.serversDic do
		slot6 = slot0.serversDic[slot5].tf
		slot7 = slot0.serversDic[slot5].level

		setActive(findTF(slot6, "mark"), true)

		if slot1 then
			setActive(findTF(slot6, "mark/charactor"), false)
			setActive(findTF(slot6, "mark/level"), true)
			setText(findTF(slot6, "mark/level"), setColorStr(i18n("query_role"), "#d0d0d0FF"))
			setActive(findTF(slot6, "mark/searching"), true)
		else
			if not slot7 then
				setText(findTF(slot6, "mark/level"), setColorStr(i18n("query_role_fail"), "#d0d0d0FF"))
			end

			setActive(findTF(slot6, "mark/searching"), false)
		end
	end
end

slot0_0.initEvents = function(slot0_1)
	slot0_1:bind(LoginSceneConst.SWITCH_SUB_VIEW, function (slot0, slot1)
		slot0_1:switchSubView(slot1)
	end)
	slot0_1:bind(LoginSceneConst.CLEAR_REGISTER_VIEW, function (slot0)
		slot0_1.registerPanelView:ActionInvoke("Clear")
	end)
end

slot0_0.switchSubView = function(slot0_1, slot1)
	for slot5, slot6 in ipairs(slot0_1.subViewList) do
		if isa(slot6, BaseSubView) then
			if table.contains(slot1, slot5) then
				slot6:CallbackInvoke(function ()
					slot0_1.repairBtn:SetAsLastSibling()
				end)
				slot6:Load()
				slot6:ActionInvoke("Show")
			else
				slot6:ActionInvoke("Hide")
			end
		else
			setActive(slot6, table.contains(slot1, slot5))
		end
	end

	if not table.contains(slot1, LoginSceneConst.DEFINE.SERVER_PANEL) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.serversPanel, slot0_1._tf)
	end

	if table.contains(slot1, LoginSceneConst.DEFINE.AIRI_LOGIN_PANEL_VIEW) then
		setActive(slot0_1.airiUidTxt, false)
	end

	slot0_1.userAgreenTF:SetAsLastSibling()
	slot0_1.repairBtn:SetAsLastSibling()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.searching then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.serversPanel) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.serversPanel, slot0._tf)
		setActive(slot0.serversPanel, false)

		return
	end

	if isActive(slot0.userAgreenTF) then
		setActive(slot0.userAgreenTF, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.userAgreenTF, slot0._tf)

		return
	end

	pg.SdkMgr.GetInstance():OnAndoridBackPress()
end

slot0_0.setUserData = function(slot0, slot1)
	setActive(slot0.airiUidTxt, true)
	setText(slot0.airiUidTxt, "SDKUID: " .. slot1.arg2)
end

slot0_0.showUserAgreement = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6, slot2_1
	slot2_1 = nil

	if PLATFORM_CODE == PLATFORM_CH then
		slot0_1.userAgreenConfirmTF:GetComponent(typeof(Image)).color = Color.New(0.7843137254901961, 0.7843137254901961, 0.7843137254901961, 0.5019607843137255)
	else
		slot2_1 = true
	end

	slot3 = require("ShareCfg.UserAgreement")

	setActive(slot0_1.userAgreenTF, true)

	slot4 = pg.UIMgr.GetInstance()

	slot4:BlurPanel(slot0_1.userAgreenTF)

	slot5 = slot0_1.userAgreenTF

	setText(slot5:Find("window/container/scrollrect/content/Text"), slot3.content)
	onButton(slot0_1, slot0_1.userAgreenConfirmTF, function ()
		if slot2_1 then
			setActive(slot0_1.userAgreenTF, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.userAgreenTF, slot0_1._tf)

			if slot1_1 then
				slot1_1()
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("read_the_user_agreement"))
		end
	end)

	slot6 = slot0_1.userAgreenTF

	onScroll(slot0_1, slot6:Find("window/container/scrollrect"), function (slot0)
		if slot0.y <= 0.01 and not slot2_1 then
			slot2_1 = true

			if PLATFORM_CODE == PLATFORM_CH then
				slot0_1.userAgreenConfirmTF:GetComponent(typeof(Image)).color = Color.New(1, 1, 1, 1)
			end
		end
	end)
end

slot0_0.setBg = function(slot0)
	local slot2
	slot0.bgImg = slot0._tf:Find("background/bg"):GetComponent(typeof(Image))

	if not slot0.isCriBg then
		setImageSprite(slot0.bgImg, slot0.staticBgSprite)
	else
		slot0.bgImg.enabled = false
		slot1 = slot0.criBgGo.transform

		slot1:SetParent(slot0.bgImg.transform, false)
		slot1:SetAsFirstSibling()

		slot2 = slot0.criBgGo:GetComponent("AspectRatioFitter")

		if slot2 then
			slot2.enabled = true
		end
	end
end

slot0_0.setLastLogin = function(slot0, slot1)
	slot0.shareData.lastLoginUser = slot1
end

slot0_0.setAutoLogin = function(slot0)
	slot0.shareData.autoLoginEnabled = true
end

slot0_0.setLastLoginServer = function(slot0, slot1)
	if not slot1 then
		setText(findTF(slot0.currentServer, "server_name"), "")

		slot0.shareData.lastLoginServer = nil

		slot0:updateAdviceServer()

		return
	end

	setText(findTF(slot0.currentServer, "server_name"), slot1.name)

	slot0.shareData.lastLoginServer = slot1
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1.closeUserAgreenTF, function ()
		if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
			setActive(slot0_1.userAgreenTF, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.userAgreenTF, slot0_1._tf)
		else
			setActive(slot0_1.userAgreenMainTF, false)
			onNextTick(function ()
				setActive(slot0_1.userAgreenMainTF, true)
			end)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.privateBtn, function ()
		pg.SdkMgr.GetInstance():ShowPrivate()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.licenceBtn, function ()
		pg.SdkMgr.GetInstance():ShowLicence()
	end, SFX_PANEL)
	setActive(slot0_1.privateBtn, PLATFORM_CODE == PLATFORM_CH)
	setActive(slot0_1.licenceBtn, PLATFORM_CODE == PLATFORM_CH)

	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_US then
		onButton(slot0_1, slot0_1.userDisagreeConfirmTF, function ()
			setActive(slot0_1.userAgreenTF, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.userAgreenTF, slot0_1._tf)
		end)
	end

	setActive(slot0_1.serviceBtn, PLATFORM_CODE == PLATFORM_KR)
	onButton(slot0_1, slot0_1.serviceBtn, function ()
		if PLATFORM_CODE == PLATFORM_KR then
			pg.SdkMgr.GetInstance():UserCenter()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_systemClose"))
		end
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1.accountBtn, function ()
		local slot1
		slot1 = pg.SdkMgr.GetInstance():GetLoginType() ~= LoginType.PLATFORM_INNER

		if not slot1 then
			slot0_1:switchToLogin()
		elseif slot1 and PLATFORM_KR == PLATFORM_CODE then
			pg.SdkMgr.GetInstance():SwitchAccount()
		end
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1.repairBtn, function ()
		pg.RepairResMgr.GetInstance():Repair()
	end)

	slot1_1 = function()
		local slot0
		slot0 = pg.SdkMgr.GetInstance():GetLoginType()

		if slot0 == LoginType.PLATFORM then
			pg.SdkMgr.GetInstance():LoginSdk()
		elseif slot0 == LoginType.PLATFORM_TENCENT then
			slot0_1:switchToTencentLogin()
		elseif slot0 == LoginType.PLATFORM_INNER then
			slot0_1:switchToLogin()
		end
	end

	onButton(slot0_1, slot0_1.filingBtn, function ()
		Application.OpenURL("http://sq.ccm.gov.cn:80/ccnt/sczr/service/business/emark/gameNetTag/4028c08b58bd467b0158bd8bd80d062a")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.currentServer, function ()
		if table.getCount(slot0_1.serverList or {}) == 0 then
			slot1_1()
		else
			pg.UIMgr.GetInstance():BlurPanel(slot0_1.serversPanel)
			setActive(slot0_1.serversPanel, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.serversPanel, function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.serversPanel, slot0_1._tf)
		setActive(slot0_1.serversPanel, false)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("background"), function ()
		if pg.CpkPlayMgr.GetInstance():OnPlaying() then
			return
		end

		if not slot0_1.initFinished then
			return
		end

		if slot0_1.isNeedResCheck then
			slot0_1.event:emit(LoginMediator.CHECK_RES)

			return
		end

		if getProxy(SettingsProxy):CheckNeedUserAgreement() then
			slot0_1.event:emit(LoginMediator.ON_LOGIN_PROCESS)

			return
		end

		if go(slot0_1.pressToLogin).activeSelf then
			if table.getCount(slot0_1.serverList or {}) == 0 then
				slot1_1()

				return
			end

			if not slot0_1.shareData.lastLoginServer then
				pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginScene_choiseServer"))

				return
			end

			if slot0_1.shareData.lastLoginServer.status == Server.STATUS.VINDICATE or slot0_1.shareData.lastLoginServer.status == Server.STATUS.FULL then
				ServerStateChecker.New():Execute(function (slot0)
					if slot0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginScene_server_disabled"))
					else
						slot0_1.event:emit(LoginMediator.ON_SERVER, slot0_1.shareData.lastLoginServer)
						pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CONFIRM)
					end
				end)

				return
			end

			slot0_1.event:emit(LoginMediator.ON_SERVER, slot0_1.shareData.lastLoginServer)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CONFIRM)
		end
	end)

	if slot0_1.isOpPlay then
		onButton(slot0_1, slot0_1.opBtn, function ()
			if slot0_1.initFinished and not pg.CpkPlayMgr.GetInstance():OnPlaying() then
				slot0_1:playOpening()
			end
		end)

		if PLATFORM_CODE ~= PLATFORM_JP and PlayerPrefs.GetString("op_ver", "") ~= slot0_1.opVersion then
			slot0_1:playOpening(function ()
				PlayerPrefs.SetString("op_ver", slot0_1.opVersion)
				slot0_1:playExtraVoice()

				slot0_1.initFinished = true

				slot0_1.event:emit(LoginMediator.ON_LOGIN_PROCESS)
			end)

			return
		end

		slot0_1.event:emit(LoginMediator.ON_LOGIN_PROCESS)
	else
		slot0_1.event:emit(LoginMediator.ON_LOGIN_PROCESS)
	end

	slot0_1:playExtraVoice()

	slot0_1.initFinished = true

	slot0_1:InitPrivateAndLicence()
end

slot0_0.InitPrivateAndLicence = function(slot0)
	local slot1
	slot1 = PLATFORM_CODE == PLATFORM_CH or IsUnityEditor

	setActive(slot0.privateBtn, slot1)
	setActive(slot0.licenceBtn, slot1)

	if slot1 then
		onButton(slot0, slot0.privateBtn, function ()
			pg.SdkMgr.GetInstance():ShowPrivate()
		end, SFX_PANEL)
		onButton(slot0, slot0.licenceBtn, function ()
			pg.SdkMgr.GetInstance():ShowLicence()
		end, SFX_PANEL)
	end
end

slot2_0 = function()
	local slot0
	slot0 = pg.gameset.login_extra_voice.description

	if slot0 and #slot0 > 0 then
		return "cv-" .. slot0[math.clamp(math.floor(math.random() * #slot0) + 1, 1, #slot0)], "extra"
	end

	return nil, nil
end

slot3_0 = function(slot0)
	slot1 = slot0.description[1]
	slot3 = slot0.description[3]

	if pg.TimeMgr.GetInstance():inTime(slot0.description[2]) then
		return slot1, "extra" .. math.random(1, slot3)
	end

	return nil, nil
end

slot0_0.GetExtraVoiceSheetAndCue = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = nil
	slot3 = pg.gameset.new_login_extra_voice

	if slot3 then
		slot1, slot2 = slot3_0(slot3)
	end

	if not slot1 or not slot2 then
		slot1, slot2 = slot2_0()
	end

	return slot1, slot2
end

slot0_0.playExtraVoice = function(slot0)
	slot1, slot2 = slot0:GetExtraVoiceSheetAndCue()

	if slot1 and slot2 then
		slot0.loginCueSheet = slot1

		pg.CriMgr.GetInstance():PlayCV_V3(slot1, slot2)
	end
end

slot0_0.unloadExtraVoice = function(slot0)
	if slot0.loginCueSheet then
		pg.CriMgr.GetInstance():UnloadCueSheet(slot0.loginCueSheet)

		slot0.loginCueSheet = nil
	end
end

slot0_0.autoLogin = function(slot0)
	if slot0.shareData.lastLoginUser then
		if slot0.shareData.autoLoginEnabled then
			slot0.event:emit(LoginMediator.ON_LOGIN, slot0.shareData.lastLoginUser)
		end

		if slot0.loginPanelView:GetLoaded() then
			if slot0.shareData.lastLoginUser.type == 1 then
				slot0.loginPanelView:ActionInvoke("SetContent", slot0.shareData.lastLoginUser.arg2, slot0.shareData.lastLoginUser.arg3)
			elseif slot0.shareData.lastLoginUser.type == 2 then
				slot0.loginPanelView:ActionInvoke("SetContent", slot0.shareData.lastLoginUser.arg1, slot0.shareData.lastLoginUser.arg2)
			end
		end
	end
end

slot4_0 = {
	{
		0.403921568627451,
		1,
		0.2196078431372549,
		0.6274509803921569
	},
	{
		0.6078431372549019,
		0.6078431372549019,
		0.6078431372549019,
		0.6274509803921569
	},
	{
		1,
		0.3607843137254902,
		0.2196078431372549,
		0.6274509803921569
	},
	{
		1,
		0.6588235294117647,
		0.2196078431372549,
		0.6274509803921569
	}
}

slot0_0.updateServerTF = function(slot0_1, slot1, slot2_1)
	local slot3
	setText(findTF(slot1, "name"), "-  " .. slot2_1.name .. "  -")
	slot0_1:setSpriteTo(slot0_1.iconSpries[slot2_1.status + 1], findTF(slot1, "statu"), true)

	slot3 = findTF(slot1, "statu_1")
	slot3:GetComponent("Image").color = Color.New(slot4_0[slot2_1.status + 1][1], slot4_0[slot2_1.status + 1][2], slot4_0[slot2_1.status + 1][3], slot4_0[slot2_1.status + 1][4])

	setActive(findTF(slot1, "mark"), slot2_1.isLogined)
	setActive(slot1:Find("tag_new"), slot2_1.isNew)
	setActive(slot1:Find("tag_hot"), slot2_1.isHot)
	onButton(slot0_1, slot1, function ()
		if slot2_1.status == Server.STATUS.VINDICATE then
			pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginScene_server_vindicate"))

			return
		end

		if slot2_1.status == Server.STATUS.FULL then
			pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginScene_server_full"))

			return
		end

		slot0_1:setLastLoginServer(slot2_1)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.serversPanel, slot0_1._tf)
		setActive(slot0_1.serversPanel, false)
	end, SFX_CONFIRM)
end

slot0_0.updateAdviceServer = function(slot0)
	local slot1
	if not slot0.recentTF or not slot0.adviceTF then
		return
	end

	setActive(slot0.recentTF, slot0.shareData.lastLoginServer)

	if slot0.shareData.lastLoginServer then
		slot0:updateServerTF(findTF(slot0.recentTF, "server"), slot0.shareData.lastLoginServer)
	end

	slot1 = getProxy(ServerProxy).firstServer

	setActive(slot0.adviceTF, slot1)

	if slot1 then
		slot0:updateServerTF(findTF(slot0.adviceTF, "server"), slot1)
	end
end

slot0_0.updateServerList = function(slot0, slot1)
	local slot2
	slot0.serverList = slot1
	slot2 = _.sort(_.values(slot1), function (slot0, slot1)
		return slot0.sortIndex < slot1.sortIndex
	end)

	removeAllChildren(slot0.servers)

	if IsUnityEditor then
		table.sort(slot2, function (slot0, slot1)
			return string.byte(string.lower(slot1.name), 1) < string.byte(string.lower(slot0.name), 1)
		end)
	end

	slot0.serversDic = {}

	for slot6, slot7 in pairs(slot2) do
		slot8 = cloneTplTo(slot0.serverTpl, slot0.servers)

		slot0:updateServerTF(slot8, slot7)
		table.insert(slot0.serversDic, {
			server = slot7,
			tf = slot8,
			id = slot7.id
		})
	end
end

slot0_0.fillterRefundServer = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = getProxy(UserProxy)
	slot2 = {}

	if slot1.data.limitServerIds and #slot1.data.limitServerIds > 0 and slot0.serverList and #slot0.serverList > 0 then
		slot3 = slot1.data.limitServerIds
		slot4 = nil

		for slot8, slot9 in pairs(slot0.serverList) do
			slot10 = slot9.id
			slot11 = false

			for slot15, slot16 in pairs(slot3) do
				if slot3[slot15] == slot10 and not slot11 then
					slot4 = not slot4 and "\n" .. slot9.name or slot4 .. "," .. slot9.name

					table.insert(slot2, slot9)

					slot11 = true
				end
			end
		end

		slot0:updateServerList(slot2)

		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			modal = true,
			hideNo = true,
			hideClose = true,
			content = i18n("login_arrears_tips", slot4),
			onYes = function ()
			end
		})
	end
end

slot0_0.switchToTencentLogin = function(slot0)
	slot0:switchSubView({
		LoginSceneConst.DEFINE.TENCENT_LOGIN_VIEW
	})
end

slot0_0.switchToAiriLogin = function(slot0)
	slot0:switchSubView({
		LoginSceneConst.DEFINE.AIRI_LOGIN_PANEL_VIEW,
		LoginSceneConst.DEFINE.PRESS_TO_LOGIN
	})
end

slot0_0.switchToLogin = function(slot0)
	slot0:switchSubView({
		LoginSceneConst.DEFINE.LOGIN_PANEL_VIEW
	})
end

slot0_0.switchToRegister = function(slot0)
	slot0:switchSubView({
		LoginSceneConst.DEFINE.REGISTER_PANEL_VIEW
	})
end

slot0_0.switchToServer = function(slot0)
	slot0:updateAdviceServer()

	if pg.SdkMgr.GetInstance():GetLoginType() ~= LoginType.PLATFORM_INNER and PLATFORM_CODE ~= PLATFORM_KR then
		slot0:switchSubView({
			LoginSceneConst.DEFINE.PRESS_TO_LOGIN,
			LoginSceneConst.DEFINE.CURRENT_SERVER,
			LoginSceneConst.DEFINE.BG_LAY
		})
	else
		slot0:switchSubView({
			LoginSceneConst.DEFINE.ACCOUNT_BTN,
			LoginSceneConst.DEFINE.PRESS_TO_LOGIN,
			LoginSceneConst.DEFINE.CURRENT_SERVER,
			LoginSceneConst.DEFINE.BG_LAY
		})
	end
end

slot0_0.SwitchToWaitPanel = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1, slot5_1
	slot2 = slot0_1.adapt:Find("Msgbox")
	slot3_1 = slot2:Find("window/content")
	slot0_1.waitTimer = nil
	slot4 = 0
	slot5_1 = slot1_1
	slot0_1.waitTimer = Timer.New(function ()
		setText(slot3_1, i18n("login_wait_tip", slot5_1))

		slot1_1 = slot1_1 - 1

		if math.random(0, 1) == 1 then
			slot5_1 = slot1_1
		end

		if slot1_1 <= 0 then
			triggerButton(slot0_1._tf:Find("background"))
			slot0_1.waitTimer:Stop()

			slot0_1.waitTimer = nil
		end
	end, 1, -1)

	slot0_1.waitTimer:Start()
	slot0_1.waitTimer.func()
	setActive(slot2, true)
end

slot0_0.willExit = function(slot0)
	if slot0.waitTimer then
		slot0.waitTimer:Stop()

		slot0.waitTimer = nil
	end

	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()
	slot0.loginPanelView:Destroy()
	slot0.registerPanelView:Destroy()
	slot0.tencentLoginPanelView:Destroy()
	slot0.airiLoginPanelView:Destroy()
	slot0.transcodeAlertView:Destroy()
	slot0.yostarAlertView:Destroy()
	slot0.switchGatewayBtn:Dispose()

	if PLATFORM == PLATFORM_OPENHARMONY then
		slot0.switchGatewayBtn4Oh:Dispose()
	end

	slot0.iconSpries = nil
end

slot0_0.playOpening = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.CpkPlayMgr.GetInstance()

	slot2:PlayCpkMovie(function ()
		if not slot0_1.cg then
			slot0_1.cg = GetOrAddComponent(slot0_1._tf, "CanvasGroup")
		end

		slot0_1.cg.alpha = 0
	end, function ()
		slot0_1.cg.alpha = 1

		if slot1_1 then
			slot1_1()
		end
	end, "ui", "opening", true, false)

	slot0_1.onPlayingOP = true
end

slot0_0.closeYostarAlertView = function(slot0)
	if slot0.yostarAlertView and slot0.yostarAlertView:CheckState(BaseSubView.STATES.INITED) then
		slot0.yostarAlertView:Destroy()
	end
end

slot0_0.onLoadDataDone = function(slot0)
	slot0:unloadExtraVoice()

	if getProxy(PlayerProxy) then
		getProxy(PlayerProxy):setFlag("login", true)
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MAINUI, {
			isFromLogin = true
		})
	end
end

slot0_0.onLoginWait = function(slot0, slot1)
	slot0.subViewList[LoginSceneConst.DEFINE.AIRI_LOGIN_PANEL_VIEW]:RefreshUI(slot1)
end

return slot0_0
