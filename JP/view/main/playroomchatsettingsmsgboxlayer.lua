slot0 = class("PlayRoomChatSettingsMsgboxLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "IslandPlayRoomChatSettingsMsgBox"
end

slot0.init = function(slot0)
	slot0.titleTxt = slot0.rtPage:Find("title"):GetComponent(typeof(Text))
	slot0.contentTxt = slot0.rtPage:Find("content/Text"):GetComponent("RichText")
	slot0.closeBtn = slot0.rtPage:Find("close")
	slot0.cancelBtn = slot0.rtPage:Find("cancel")
	slot0.confirmBtn = slot0.rtPage:Find("confirm")
	slot0.cancelTxt = slot0.rtPage:Find("cancel/Text"):GetComponent(typeof(Text))
	slot0.confirmTxt = slot0.rtPage:Find("confirm/Text"):GetComponent(typeof(Text))
	slot0.uiSendChanncelList = UIItemList.New(slot0.rtPage:Find("send_channel/list"), slot0.rtPage:Find("send_channel/list/tpl"))
	slot0.uiChanncelList = UIItemList.New(slot0.rtPage:Find("channels/list"), slot0.rtPage:Find("send_channel/list/tpl"))
	slot0.roomInput = slot0.rtPage:Find("room/room")

	setText(slot0.rtPage:Find("send_channel/Text"), i18n("notice_label_send"))
	setText(slot0.rtPage:Find("channels/Text"), i18n("notice_label_recv"))
	setText(slot0.rtPage:Find("room/Text"), i18n("notice_label_room"))
	setText(slot0.rtPage:Find("room/tip"), i18n("notice_label_tip"))
	slot0:InitSendChannel()
	slot0:InitChannels()
	slot0:OverlayPanel(slot0._tf)
end

slot0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
		existCall(slot0_1.onNo)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeView()
		existCall(slot0_1.onNo)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:closeView()
		existCall(slot0_1.onYes)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		existCall(slot0_1.onYes, slot0_1.sendChannelValue, slot0_1.channelValue, tonumber(getInputText(slot0_1.roomInput)))
		slot0_1:closeView()
	end, SFX_PANEL)

	slot1 = slot0_1.contextData.settings

	if slot1.rawIconDic then
		for slot5, slot6 in pairs(slot1.rawIconDic) do
			slot0_1.contentTxt:AddSprite(slot5, slot6)
		end
	end

	slot0_1.titleTxt.text = slot1.title or i18n("island_msg_info")
	slot0_1.contentTxt.text = slot1.content or ""
	slot0_1.onYes = slot1.onYes
	slot0_1.onNo = slot1.onNo
	slot0_1.onHide = slot1.onHide

	slot0_1:FlushBtn(slot1)

	slot0_1.sendChannelValue = slot1.sendChannelValue
	slot0_1.channelValue = slot1.channelValue

	slot0_1:FlushSendChannel()
	slot0_1:FlushChannels()
	slot0_1:FlushRoom()
end

slot0.InitSendChannel = function(slot0_1)
	local slot1_1
	slot1_1 = PlayRoomChatConst.SEND_CHANNELS

	slot0_1.uiSendChanncelList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				if slot3_2 == PlayRoomChatConst.CHANNEL_GUILD and getProxy(GuildProxy):getRawData() == nil then
					return
				end

				slot0_1.sendChannelValue = slot3_2

				slot0_1:FlushSendChannel()
			end, SFX_PANEL)
			setActive(slot2:Find("line"), #slot1_1 ~= slot1 + 1)
		end
	end)
	slot0_1.uiSendChanncelList:align(#slot1_1)
end

slot0.InitChannels = function(slot0_1)
	local slot1_1
	slot1_1 = PlayRoomChatConst.CHANNELS

	slot0_1.uiChanncelList:make(function (slot0, slot1, slot2)
		local slot4
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				slot0_1:UpdatteChannelValue(slot3_2)
				slot0_1:FlushChannels()
			end, SFX_PANEL)

			slot4 = slot1 + 1

			setActive(slot2:Find("line"), not (#slot1_1 == slot4) and not (slot4 % 3 == 0))
		end
	end)
	slot0_1.uiChanncelList:align(#slot1_1)
end

slot0.FlushSendChannel = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = PlayRoomChatConst.SEND_CHANNELS
	slot2 = slot0_1.uiSendChanncelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot2 == slot0_1.sendChannelValue

		setActive(slot1:Find("mark"), slot3)
		setText(slot1:Find("Text"), setColorStr(PlayRoomChatConst.CHANNEL2CN(slot2), slot3 and "#FFFFFF" or "#393a3c"))
	end)
end

slot0.FlushChannels = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = PlayRoomChatConst.CHANNELS
	slot2 = slot0_1.uiChanncelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot0_1.channelValue == PlayRoomChatConst.CHANNEL_ALL
		slot4 = slot2 == PlayRoomChatConst.CHANNEL_ALL
		slot5 = slot4 and slot3 or not slot4 and not slot3 and bit.band(slot0_1.channelValue, slot2) > 0

		setActive(slot1:Find("mark"), slot5)
		setText(slot1:Find("Text"), setColorStr(PlayRoomChatConst.CHANNEL2CN(slot2), slot5 and "#FFFFFF" or "#393a3c"))
	end)
end

slot0.FlushRoom = function(slot0)
	setInputText(slot0.roomInput, getProxy(PlayerProxy):getRawData().chatRoomId)
end

slot0.FlushBtn = function(slot0, slot1)
	setActive(slot0.cancelBtn, not slot1.hideNo)

	slot0.confirmBtn.sizeDelta = Vector2(slot1.hideNo and 880 or 420, slot0.confirmBtn.sizeDelta.y)
	slot0.cancelTxt.text = slot1.noText and slot1.noText or i18n("word_cancel")
	slot0.confirmTxt.text = slot1.yesText and slot1.yesText or i18n("word_ok")
end

slot0.UpdatteChannelValue = function(slot0, slot1)
	if slot1 == PlayRoomChatConst.CHANNEL_ALL then
		slot0.channelValue = PlayRoomChatConst.CHANNEL_ALL
	else
		if bit.band(slot0.channelValue, slot1) > 0 then
			if slot0.channelValue == PlayRoomChatConst.CHANNEL_ALL then
				slot0.channelValue = slot1
			else
				slot0.channelValue = bit.bxor(slot0.channelValue, slot1)
			end
		else
			slot0.channelValue = bit.bor(slot0.channelValue, slot1)
		end

		if slot0.channelValue <= 0 then
			slot0.channelValue = PlayRoomChatConst.CHANNEL_ALL
		end
	end
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.onHide then
		slot0.onHide()

		slot0.onHide = nil
	end
end

return slot0
