slot0 = class("Dorm3dInsPhoneLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "Dorm3dInsPhoneUI"
end

slot0.init = function(slot0_1)
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.btnBack = slot0_1.bg:Find("top/back")
	slot0_1.voiceListContainer = slot0_1.bg:Find("main/voice/scroll/mask/list")
	slot0_1.voiceItemList = UIItemList.New(slot0_1.voiceListContainer, slot0_1.voiceListContainer:Find("tpl"))

	slot0_1.voiceItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateVoiceItem(slot1, slot2)
		end
	end)

	slot0_1.data = getProxy(Dorm3dInsProxy):GetPhoneListByGroup(slot0_1.contextData.groupId) or {}
	slot0_1.player = VoiceChatLoader.New(slot0_1._tf)

	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end)
	setText(slot0_1.voiceListContainer:Find("tpl/bg/uncheck/Text"), i18n("dorm3d_privatechat_telephone_noviewed"))
	setText(slot0_1.bg:Find("top/title"), i18n("dorm3d_privatechat_telephone_calllog"))
	setText(slot0_1.bg:Find("main/voice/title/Text"), i18n("dorm3d_privatechat_telephone_call"))
	slot0_1:Flush()
end

slot0.Flush = function(slot0)
	slot0.voiceItemList:align(#slot0.data)
end

slot0.UpdateVoiceItem = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.data[slot1 + 1]
	slot4_1 = slot3_1:IsLock()

	setText(slot2:Find("bg/name"), slot3_1:GetName())
	setActive(slot2:Find("bg/day"), not slot4_1)
	setActive(slot2:Find("bg/lock"), slot4_1)
	setActive(slot2:Find("bg/uncheck"), slot3_1:ShouldTip())

	if slot4_1 then
		setText(slot2:Find("bg/lock/info"), slot3_1:GetDesc())
	else
		setText(slot2:Find("bg/day"), slot3_1:GetDay())
	end

	onButton(slot0_1, slot2, function ()
		if slot4_1 then
			return
		end

		if slot3_1:GetType() == 1 then
			slot0_1:emit(Dorm3dInsPhoneMediator.ON_DORM, slot3_1:GetVideoData())
		elseif slot3_1:GetType() == 2 then
			slot0_1.player:ExecuteAction("Play", slot3_1:GetContent())
		end

		if slot3_1:ShouldTip() then
			slot0_1:emit(Dorm3dInsPhoneMediator.MARK_READ, {
				groupId = slot0_1.contextData.groupId,
				id = slot3_1.id
			})
		end

		pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataPhone(slot0_1.contextData.groupId, slot3_1:GetType(), slot3_1.id))
	end)
end

slot0.willExit = function(slot0)
	slot0.player:Destroy()
end

return slot0
