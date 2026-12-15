slot0 = class("YostarAlertView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "YostarAlertView"
end

slot0.OnLoaded = function(slot0)
end

slot0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0.OnInit = function(slot0)
	slot0.yostarAlert = slot0._tf
	slot0.yostarEmailTxt = slot0.yostarAlert:Find("email_input_txt")
	slot0.yostarCodeTxt = slot0.yostarAlert:Find("code_input_txt")
	slot0.yostarGenCodeBtn = slot0.yostarAlert:Find("gen_code_btn")
	slot0.yostarGenTxt = slot0.yostarGenCodeBtn:Find("Text")
	slot0.yostarSureBtn = slot0.yostarAlert:Find("login_btn")
	slot0.email_text = slot0.yostarAlert:Find("title1")
	slot0.emailhold_text = slot0.yostarEmailTxt:Find("Placeholder")
	slot0.code_text = slot0.yostarAlert:Find("title2")
	slot0.codehold_text = slot0.yostarCodeTxt:Find("Placeholder")
	slot0.genBtn_text = slot0.yostarGenCodeBtn:Find("Text")
	slot0.desc_text = slot0.yostarAlert:Find("desc")
	slot0.loginBtn_text = slot0.yostarSureBtn:Find("Image")

	setText(slot0.email_text, i18n("email_text"))
	setText(slot0.emailhold_text, i18n("emailhold_text"))
	setText(slot0.code_text, i18n("code_text"))
	setText(slot0.codehold_text, i18n("codehold_text"))
	setText(slot0.genBtn_text, i18n("genBtn_text"))
	setText(slot0.desc_text, i18n("desc_text"))
	setText(slot0.loginBtn_text, slot0.contextData.isLinkMode == true and i18n("linkBtn_text") or i18n("loginBtn_text"))
	slot0:InitEvent()
end

slot0.InitEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.yostarAlert, function ()
		setActive(slot0_1.yostarAlert, false)

		if slot0_1.contextData.isDestroyOnClose == true then
			slot0_1:Destroy()
		end
	end)
	onButton(slot0_1, slot0_1.yostarGenCodeBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.yostarEmailTxt)

		if slot0 ~= "" then
			pg.SdkMgr.GetInstance():VerificationCodeReq(slot0)
			slot0_1:CheckAiriGenCodeCounter()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("verification_code_req_tip1"))
		end
	end)
	onButton(slot0_1, slot0_1.yostarSureBtn, function ()
		local slot0, slot1
		slot0 = getInputText(slot0_1.yostarEmailTxt)
		slot1 = getInputText(slot0_1.yostarCodeTxt)

		if slot0 ~= "" and slot1 ~= "" then
			if slot0_1.contextData.isLinkMode == true then
				pg.SdkMgr.GetInstance():LinkSocial(AIRI_PLATFORM_YOSTAR, slot0, slot1)
			else
				pg.SdkMgr.GetInstance():LoginWithSocial(AIRI_PLATFORM_YOSTAR, slot0, slot1)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("verification_code_req_tip3"))
		end
	end)
	slot0_1:CheckAiriGenCodeCounter()
end

slot0.CheckAiriGenCodeCounter = function(slot0_1)
	if GetAiriGenCodeTimeRemain() > 0 then
		setButtonEnabled(slot0_1.yostarGenCodeBtn, false)

		if slot0_1.genCodeTimer then
			slot0_1.genCodeTimer:Stop()
		end

		slot0_1.genCodeTimer = Timer.New(function ()
			local slot0
			slot0 = GetAiriGenCodeTimeRemain()

			if slot0 > 0 then
				setText(slot0_1.yostarGenTxt, "(" .. slot0 .. ")")
			else
				setText(slot0_1.yostarGenTxt, i18n("genBtn_text"))
				slot0_1:ClearAiriGenCodeTimer()
			end
		end, 1, -1)

		slot0_1.genCodeTimer:Start()
	end
end

slot0.ClearAiriGenCodeTimer = function(slot0)
	setButtonEnabled(slot0.yostarGenCodeBtn, true)

	if slot0.genCodeTimer then
		slot0.genCodeTimer:Stop()

		slot0.genCodeTimer = nil
	end
end

slot0.OnDestroy = function(slot0)
	slot0:ClearAiriGenCodeTimer()
end

return slot0
