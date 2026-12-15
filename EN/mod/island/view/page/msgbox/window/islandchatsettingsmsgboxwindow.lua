local slot0_0
slot0_0 = class("IslandChatSettingsMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandChatSettingsMsgBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.uiSendChanncelList = UIItemList.New(slot0._tf:Find("send_channel/list"), slot0._tf:Find("send_channel/list/tpl"))
	slot0.uiChanncelList = UIItemList.New(slot0._tf:Find("channels/list"), slot0._tf:Find("send_channel/list/tpl"))
	slot0.roomInput = slot0._tf:Find("room/room")

	setText(slot0._tf:Find("send_channel/Text"), i18n("notice_label_send"))
	setText(slot0._tf:Find("channels/Text"), i18n("notice_label_recv"))
	setText(slot0._tf:Find("room/Text"), i18n("notice_label_room"))
	setText(slot0._tf:Find("room/tip"), i18n("notice_label_tip"))
	slot0:InitSendChannel()
	slot0:InitChannels()
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.onYes then
			slot0_1.onYes(slot0_1.sendChannelValue, slot0_1.channelValue, tonumber(getInputText(slot0_1.roomInput)))
		end

		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	local slot1
	slot0_0.super.OnShow(slot0)

	slot1 = slot0.settings
	slot0.sendChannelValue = slot1.sendChannelValue
	slot0.channelValue = slot1.channelValue

	slot0:FlushSendChannel()
	slot0:FlushChannels()
	slot0:FlushRoom()
end

slot0_0.InitSendChannel = function(slot0_1)
	local slot1_1
	slot1_1 = IslandChatConst.SEND_CHANNELS

	slot0_1.uiSendChanncelList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				if slot3_2 == IslandChatConst.CHANNEL_GUILD and getProxy(GuildProxy):getRawData() == nil then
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

slot0_0.InitChannels = function(slot0_1)
	local slot1_1
	slot1_1 = IslandChatConst.CHANNELS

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

slot0_0.FlushSendChannel = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = IslandChatConst.SEND_CHANNELS
	slot2 = slot0_1.uiSendChanncelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot2 == slot0_1.sendChannelValue

		setActive(slot1:Find("mark"), slot3)
		setText(slot1:Find("Text"), setColorStr(IslandChatConst.CHANNEL2CN(slot2), slot3 and "#FFFFFF" or "#393a3c"))
	end)
end

slot0_0.FlushChannels = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = IslandChatConst.CHANNELS
	slot2 = slot0_1.uiChanncelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot0_1.channelValue == IslandChatConst.CHANNEL_ALL
		slot4 = slot2 == IslandChatConst.CHANNEL_ALL
		slot5 = slot4 and slot3 or not slot4 and not slot3 and bit.band(slot0_1.channelValue, slot2) > 0

		setActive(slot1:Find("mark"), slot5)
		setText(slot1:Find("Text"), setColorStr(IslandChatConst.CHANNEL2CN(slot2), slot5 and "#FFFFFF" or "#393a3c"))
	end)
end

slot0_0.FlushRoom = function(slot0)
	setInputText(slot0.roomInput, getProxy(PlayerProxy):getRawData().chatRoomId)
end

slot0_0.UpdatteChannelValue = function(slot0, slot1)
	if slot1 == IslandChatConst.CHANNEL_ALL then
		slot0.channelValue = IslandChatConst.CHANNEL_ALL
	else
		if bit.band(slot0.channelValue, slot1) > 0 then
			if slot0.channelValue == IslandChatConst.CHANNEL_ALL then
				slot0.channelValue = slot1
			else
				slot0.channelValue = bit.bxor(slot0.channelValue, slot1)
			end
		else
			slot0.channelValue = bit.bor(slot0.channelValue, slot1)
		end

		if slot0.channelValue <= 0 then
			slot0.channelValue = IslandChatConst.CHANNEL_ALL
		end
	end
end

return slot0_0
