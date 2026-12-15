local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("VoiceChatPlayer", import("Mgr.Story.model.animation.StoryAnimtion"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0._tf = slot1.transform
	slot0.content = slot0._tf:Find("front/Text"):GetComponent(typeof(Text))
	slot0.optionPanel = slot0._tf:Find("front/options_panel")
	slot0.optionUIList = UIItemList.New(slot0.optionPanel:Find("options_c"), slot0.optionPanel:Find("options_c/option_tpl"))
	slot0.closeBtn = slot0._tf:Find("front/btns/close_btn")
end

slot0_0.Play = function(slot0_1, slot1_1, slot2, slot3)
	local slot4_1
	if not slot1_1 then
		slot3()

		return
	end

	slot4_1 = slot1_1:GetStepByIndex(slot2)

	if not slot4_1 then
		slot3()

		return
	end

	slot0_1.callback = slot3

	slot0_1:Reset(slot4_1)
	seriesAsync({
		function (slot0)
			if not slot0_1:EnterPhase(slot2_0) then
				return
			end

			slot0_1:PlayVoice(slot4_1)
			slot0_1:DispatcherEvent(slot4_1)
			slot0_1:ReigsetEvent(slot4_1, slot0)
		end,
		function (slot0)
			if not slot0_1:EnterPhase(slot3_0) then
				return
			end

			slot0_1:ClearEvent()
			slot0_1:ClearChatTimer()
			slot0_1:DelayCall(0.2, slot0)
		end,
		function (slot0)
			if not slot0_1:EnterPhase(slot4_0) then
				return
			end

			slot0_1:StopVoice()
			slot0_1:InitOptionIfNeed(slot1_1, slot4_1, slot0)
		end,
		function (slot0)
			if not slot0_1:EnterPhase(slot5_0) then
				return
			end

			slot0_1:Clear(slot4_1, slot0)
		end
	}, slot3)
end

slot0_0.EnterPhase = function(slot0, slot1)
	if slot1 - 1 ~= slot0.phase then
		return false
	end

	slot0.phase = slot1

	return true
end

slot0_0.Reset = function(slot0, slot1)
	slot0.phase = slot1_0

	setActive(slot0.optionPanel, false)
	slot0:ClearEvent()
end

slot0_0.StopVoice = function(slot0)
	if slot0.currentVoice then
		slot0.currentVoice:Stop(true)

		slot0.currentVoice = nil
	end
end

slot0_0.PlayVoice = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot0_1:StopVoice()

	slot0_1.content.text = slot1_1:GetSay()
	slot2_1 = slot1_1:GetVoice()
	slot3 = pg.CriMgr.GetInstance()

	slot3:PlaySoundEffect_V3(slot2_1, function (slot0)
		local slot1, slot2
		if slot0 then
			slot0_1.currentVoice = slot0.playback
		end

		slot1 = slot0:GetLength() * 0.001
		slot2 = slot1_1:GetWaitForClickTime()

		assert(slot2 < slot1, string.format("chatShowTime must > wait time voice:%s voiceLenth:%f wait:%f", slot2_1, slot1, slot2))
		slot0_1:AddTimeTriggerNextOne(slot1)
	end)
end

slot0_0.AddTimeTriggerNextOne = function(slot0_1, slot1)
	slot0_1.chatTimer = slot0_1:CreateDelayTimer(slot1, function ()
		slot0_1:ClearChatTimer()
		triggerButton(slot0_1._tf)
	end)
end

slot0_0.ClearChatTimer = function(slot0)
	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end
end

slot0_0.ReigsetEvent = function(slot0_1, slot1, slot2_1)
	slot0_1:DelayCall(slot1:GetWaitForClickTime(), function ()
		onButton(slot0_1, slot0_1._tf, slot2_1, SFX_PANEL)
	end)
end

slot0_0.ClearEvent = function(slot0)
	removeOnButton(slot0._tf)
end

slot0_0.InitOptionIfNeed = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4_1
	setActive(slot0_1.optionPanel, slot2:ExistOption())

	if not slot2:ExistOption() then
		slot3_1()

		return
	end

	setActive(slot0_1.closeBtn, false)

	slot4_1 = slot2:GetOptions()

	slot0_1.optionUIList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1[slot1 + 1]
			slot2_2:Find("content/Text"):GetComponent(typeof(Text)).text = slot3_2[1]

			onButton(slot0_1, slot2_2, function ()
				local slot1, slot0_3
				if optionBlockOther then
					return
				end

				slot0_3 = slot2_2:Find("selectAni")
				slot1 = slot0_3:GetComponent(typeof(Animation))

				setActive(slot0_3, true)
				slot1:Play("anim_selectAni_loop")

				slot0_1.optionBlockOther = true

				slot0_3:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
					slot0_1.optionBlockOther = false

					setActive(slot0_3, false)
					slot1_1:SetBranchCode(slot3_2[2])
					slot3_1(slot3_2[2])
					setActive(slot0_1.closeBtn, true)
				end)
			end)
		end
	end)
	slot0_1.optionUIList:align(#slot4_1)
end

slot0_0.DispatcherEvent = function(slot0, slot1)
	local slot2
	if not slot1:ExistDispatcher() then
		return
	end

	slot2 = slot1:GetDispatcher()

	pg.NewStoryMgr.GetInstance():ClearStoryEvent()
	pg.m02:sendNotification(slot2.name, {
		data = slot2.data,
		callbackData = slot2.callbackData
	})

	if slot1:ShouldHideUI() then
		setActive(slot0._tf, false)
	end

	if slot1:IsRecallDispatcher() then
		slot0:CheckDispatcher(slot1)
	end

	return slot2.nextOne
end

slot0_0.CheckDispatcher = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot1_1:GetDispatcherRecallName()

	slot0_1:ClearCheckDispatcher()

	slot0_1.checkTimer = Timer.New(function ()
		local slot0
		if pg.NewStoryMgr.GetInstance():CheckStoryEvent(slot2_1) then
			slot0 = pg.NewStoryMgr.GetInstance():GetStoryEventArg(slot2_1)

			if slot0 then
				existCall(slot0.notifiCallback)
			end

			if slot0 and slot0.optionIndex then
				slot0_1.skipOption = true
			end

			if slot1_1:ShouldHideUI() then
				setActive(slot0_1._tf, true)
			end

			slot0_1:ClearCheckDispatcher()
		end
	end, 1, -1)

	slot0_1.checkTimer:Start()
	slot0_1.checkTimer.func()
end

slot0_0.ClearCheckDispatcher = function(slot0)
	if slot0.checkTimer then
		slot0.checkTimer:Stop()

		slot0.checkTimer = nil
	end
end

slot0_0.Clear = function(slot0, slot1, slot2)
	slot0:ClearAnimation()
	slot0:StopVoice()
	slot0:ClearChatTimer()
	slot0:ClearCheckDispatcher()
	setActive(slot0.optionPanel, false)

	slot0.callback = nil

	existCall(slot2)
end

slot0_0.OnPause = function(slot0)
end

slot0_0.OnResume = function(slot0)
end

slot0_0.OnStop = function(slot0)
	slot0:Reset()
	slot0:ClearAnimation()
	slot0:StopVoice()

	if slot0.callback then
		slot0.callback()

		slot0.callback = nil
	end
end

slot0_0.OnStart = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)
end

slot0_0.OnEnd = function(slot0, slot1)
	pg.DelegateInfo.Dispose(slot0)
	slot0:ClearChatTimer()
	slot0:ClearCheckDispatcher()
end

return slot0_0
