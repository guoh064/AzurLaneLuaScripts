slot0 = class("LoginPanelView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "LoginPanelView"
end

slot0.OnLoaded = function(slot0)
end

slot0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0.OnInit = function(slot0)
	slot0.loginPanel = slot0._tf
	slot0.loginUsername = slot0.loginPanel:Find("account/username")
	slot0.loginPassword = slot0.loginPanel:Find("password/password")
	slot0.loginButton = slot0.loginPanel:Find("login_button")
	slot0.registerButton = slot0.loginPanel:Find("register_button")

	slot0:InitEvent()
end

slot0.InitEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.loginButton, function ()
		local slot0, slot2
		if slot0_1.shareData.autoLoginEnabled and slot0_1.shareData.lastLoginUser then
			slot0_1.event:emit(LoginMediator.ON_LOGIN, slot0_1.shareData.lastLoginUser)

			return
		end

		slot0 = getInputText(slot0_1.loginUsername)

		if slot0 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("login_loginScene_error_noUserName"))
			ActivateInputField(slot0_1.loginUsername)

			return
		end

		slot2 = User.New({
			type = 2,
			arg1 = slot0,
			arg2 = getInputText(slot0_1.loginPassword) or ""
		})

		if slot2 then
			slot0_1.event:emit(LoginMediator.ON_LOGIN, slot2)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.registerButton, function ()
		slot0_1:emit(LoginSceneConst.SWITCH_SUB_VIEW, {
			LoginSceneConst.DEFINE.REGISTER_PANEL_VIEW
		})
		slot0_1:emit(LoginSceneConst.CLEAR_REGISTER_VIEW)
	end, SFX_MAIN)
	onInputChanged(slot0_1, slot0_1.loginUsername, function ()
		slot0_1.shareData.autoLoginEnabled = false
	end)
	onInputChanged(slot0_1, slot0_1.loginPassword, function ()
		slot0_1.shareData.autoLoginEnabled = false
	end)
end

slot0.SetContent = function(slot0, slot1, slot2)
	setInputText(slot0.loginUsername, slot1)
	setInputText(slot0.loginPassword, slot2)
end

slot0.OnDestroy = function(slot0)
end

return slot0
