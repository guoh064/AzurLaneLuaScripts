slot0 = class("SettingsAccountTwPanle", import(".SettingsBasePanel"))

slot0.GetUIName = function(slot0)
	return "SettingsAccountTW"
end

slot0.InitTitle = function(slot0)
end

slot0.OnInit = function(slot0)
	local slot1, slot4, slot5, slot6, slot7, slot8, slot2_1
	slot0.googleBtn = slot0._tf:Find("page1/bind_google")
	slot0.gamecenterBtn = slot0._tf:Find("page1/bind_gamecenter")
	slot0.faceBookBtn = slot0._tf:Find("page1/bind_facebook")
	slot0.phoneBtn = slot0._tf:Find("page1/bind_phone")
	slot1 = slot0._tf
	slot0.appleBtn = slot1:Find("page1/bind_apple")

	setActive(slot0.appleBtn, true)

	slot2_1 = pg.SdkMgr.GetInstance()
	slot4 = slot2_1:IsBindGoogle()
	slot5 = slot2_1:IsBindPhone()
	slot6 = slot2_1:IsBindGameCenter()
	slot7 = slot2_1:IsBindApple()
	slot8 = {
		slot2_1:IsBindFaceBook(),
		slot4,
		slot5,
		slot6,
		slot7
	}

	for slot12_1, slot13 in ipairs({
		slot0.faceBookBtn,
		slot0.googleBtn,
		slot0.phoneBtn,
		slot0.gamecenterBtn,
		slot0.appleBtn
	}) do
		local slot14_1
		slot14_1 = slot8[slot12_1]

		setActive(slot13:Find("unbind"), not slot14_1)
		setActive(slot13:Find("bind"), slot14_1)
		onButton(slot0, slot13, function ()
			if not slot14_1 then
				slot2_1:BindSocial(slot12_1)
			end
		end, SFX_PANEL)
	end
end

slot0.OnUpdate = function(slot0)
	if PLATFORM == PLATFORM_ANDROID then
		setActive(slot0.googleBtn, true)
		setActive(slot0.gamecenterBtn, false)
	else
		setActive(slot0.googleBtn, true)
		setActive(slot0.gamecenterBtn, false)
	end
end

return slot0
