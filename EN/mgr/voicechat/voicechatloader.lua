local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("VoiceChatLoader", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4

slot0.getUIName = function(slot0)
	return "VoiceChatUI"
end

slot0.OnLoaded = function(slot0)
	slot0.stateTxt = slot0._tf:Find("front/label"):GetComponent(typeof(Text))
	slot0.stateEnTxt = slot0._tf:Find("front/label/en"):GetComponent(typeof(Text))
	slot0.timeTxt = slot0._tf:Find("front/label/time"):GetComponent(typeof(Text))
	slot0.respondBtn = slot0._tf:Find("front/btns/respond")
	slot0.closeBtn = slot0._tf:Find("front/btns/close_btn")
	slot0.optionPanel = slot0._tf:Find("front/options_panel")
	slot0.bg = slot0._tf:Find("back")
	slot0.bgImg = slot0._tf:Find("back/bg"):GetComponent(typeof(Image))
	slot0.player = VoiceChatPlayer.New(slot0._go)
	slot0.state = slot1_0
end

slot5_0 = {
	"",
	"JP",
	"KR",
	"US",
	""
}

slot0.LoadScript = function(slot0, slot1)
	local slot2, slot4, slot5, slot3_1
	slot2 = slot5_0[PLATFORM_CODE]

	if slot1 == "index" then
		slot1 = slot1 .. slot2
	end

	slot3_1 = nil
	slot3_1 = PLATFORM_CODE == PLATFORM_JP and "GameCfg.story" .. slot2 .. "." .. slot1 or "GameCfg.story" .. "." .. slot1
	slot4, slot5 = pcall(function ()
		return require(slot3_1)
	end)

	assert(slot5, "load script failed:" .. slot1)

	return VoiceChat.New(slot5)
end

slot0.Play = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1:LoadScript(slot1)
	slot4 = {}

	table.insert(slot4, function (slot0)
		slot0_1:WaitForRespond(slot3_1, slot0, slot2_1)
	end)
	table.insert(slot4, function (slot0)
		slot0_1:StartAction(slot3_1)
		slot0()
	end)

	for slot8_1, slot9 in ipairs(slot3_1.steps) do
		table.insert(slot4, function (slot0)
			slot0_1.player:Play(slot3_1, slot8_1, slot0)
		end)
	end

	table.insert(slot4, function (slot0)
		slot0_1:WaitForHangUp(slot0)
	end)

	slot0_1.script = slot3_1

	slot0_1:InitAction(slot3_1)
	seriesAsync(slot4, function ()
		slot0_1:EndAction()

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0.InitAction = function(slot0, slot1)
	slot0.state = slot2_0

	removeOnButton(slot0.respondBtn)
	removeOnButton(slot0.closeBtn)
	setActive(slot0.optionPanel, false)
	setActive(slot0.bg, slot1:HasBg())
	slot0:Show()

	if slot1:HasBg() then
		slot0.bgImg.sprite = LoadSprite("bg/" .. slot1:GetBgName())

		slot0.bgImg:SetNativeSize()
	end

	slot0.player:OnStart()
end

slot0.WaitForRespond = function(slot0_1, slot1, slot2, slot3_1)
	setActive(slot0_1.respondBtn, true)
	setActive(slot0_1.closeBtn, true)

	slot0_1.stateTxt.text = i18n(slot1:GetLabel(), slot1:GetShipName())
	slot0_1.stateEnTxt.text = "P R I V A T E C H A T"

	onButton(slot0_1, slot0_1.respondBtn, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.closeBtn
		slot0 = slot0:GetComponent(typeof(Animation))

		slot0:Play("anim_close_btn_hang")

		slot1 = slot0_1.closeBtn
		slot1 = slot1:GetComponent(typeof(DftAniEvent))

		slot1:SetEndEvent(function ()
			slot0_1:Stop()
			existCall(slot3_1)
		end)
	end, SFX_PANEL)
end

slot6_0 = function(slot0)
	return string.format("%02d:%02d", math.floor(slot0 / 60), slot0 % 60)
end

slot0.StartAction = function(slot0_1, slot1)
	local slot2_1
	slot0_1.state = slot3_0
	slot0_1.stateEnTxt.text = "V I D E O  I N V I T E"
	slot2_1 = 0

	slot0_1:AddTimer(1, function ()
		slot2_1 = slot2_1 + 1
		slot0_1.timeTxt.text = slot6_0(slot2_1)
	end)
	setActive(slot0_1.respondBtn, false)

	if slot1:ShouldStopBgm() then
		pg.BgmMgr.GetInstance():StopPlay()
	end
end

slot0.WaitForHangUp = function(slot0, slot1)
	slot0:RemoveTimer()

	slot0.timeTxt.text = ""

	slot0:AddWaitTimer(2, slot1)
end

slot0.EndAction = function(slot0)
	slot0:RemoveWaitTimer()
	slot0:RemoveTimer()
	slot0:Hide()

	if slot0.script:ShouldStopBgm() then
		pg.BgmMgr.GetInstance():ContinuePlay()
	end

	slot0.player:OnEnd()

	slot0.script = nil
	slot0.state = slot4_0

	removeOnButton(slot0.respondBtn)
	removeOnButton(slot0.closeBtn)
end

slot0.IsRunning = function(slot0)
	return slot0.state == slot3_0 or slot0.state == slot2_0
end

slot0.Stop = function(slot0)
	if not slot0:IsRunning() then
		return
	end

	if slot0.state == slot3_0 then
		slot0.script:MarkSkip()
		slot0.player:OnStop()
	elseif slot0.state == slot2_0 then
		slot0:EndAction()
	end
end

slot0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	slot0:RemoveWaitTimer()
	slot0:RemoveTimer()

	if slot0.player then
		slot0.player:Clear()
	end
end

slot0.AddTimer = function(slot0, slot1, slot2)
	slot0:RemoveTimer()

	slot0.timer = Timer.New(slot2, slot1, -1)

	slot0.timer.func()
	slot0.timer:Start()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.AddWaitTimer = function(slot0, slot1, slot2)
	slot0:RemoveWaitTimer()

	slot0.waitTimer = Timer.New(slot2, slot1, 1)

	slot0.waitTimer:Start()
end

slot0.RemoveWaitTimer = function(slot0)
	if slot0.waitTimer then
		slot0.waitTimer:Stop()

		slot0.waitTimer = nil
	end
end

return slot0
