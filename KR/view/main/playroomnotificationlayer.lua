slot0 = class("PlayRoomNotificationLayer", import("..base.BaseUI"))
slot0.InitCount = 10
slot0.MaxCount = 100
slot0.FORM_COMMON = 0
slot0.FORM_BATTLE = 1
slot0.FORM_MAIN = 2
slot0.ChannelBits = {
	send = ChatConst.ChannelWorld,
	recv = IndexConst.Flags2Bits({
		ChatConst.ChannelAll
	})
}

slot0.getUIName = function(slot0)
	return "IslandPlayRoomChatUI"
end

slot0.init = function(slot0)
	slot0.settingsBtn = slot0.rtWindow:Find("top/settings")
	slot0.uiChannelList = UIItemList.New(slot0.rtWindow:Find("top/channels"), slot0.rtWindow:Find("top/channels/tpl"))
	slot0.sendChanncelBtn = slot0.rtWindow:Find("send_panel/channel_btn")
	slot0.sendChanncelTxt = slot0.rtWindow:Find("send_panel/channel_btn/Text"):GetComponent(typeof(Text))
	slot0.roomNumTxt = slot0.rtWindow:Find("top/settings/Text"):GetComponent(typeof(Text))
	slot0.scrollrect = slot0.rtWindow:Find("list/content"):GetComponent("LScrollRect")
	slot0.emojiBtn = slot0.rtWindow:Find("send_panel/input_panel/emoji")
	slot0.sendBtn = slot0.rtWindow:Find("send_panel/send_btn")
	slot0.inputField = slot0.rtWindow:Find("send_panel/input_panel/input"):GetComponent(typeof(InputField))
	slot0.uiSendChanncelList = UIItemList.New(slot0.rtWindow:Find("send_panel/channel_sel_panel"), slot0.rtWindow:Find("send_panel/channel_sel_panel/tpl"))
	slot0.channelValue = PlayRoomChatConst.CHANNEL_ALL
	slot0.sendChannelValue = PlayRoomChatConst.CHANNEL_PLAYROOM
	slot0.cards = {}

	slot0:InitChanncelToggles()
	slot0:InitSendChannelName()
	slot0:RegisterEvent()
	slot0:BlurPanel(slot0._tf)
end

slot0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.settingsBtn, function ()
		local slot6
		slot6 = slot0_1

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			mediator = PlayRoomChatSettingsMsgboxMediator,
			viewComponent = PlayRoomChatSettingsMsgboxLayer,
			data = {
				groupName = slot6:getGroupName(),
				settings = {
					sendChannelValue = slot0_1.sendChannelValue,
					channelValue = slot0_1.channelValue,
					title = i18n("island_chat_settings"),
					onYes = function (slot0, slot1, slot2)
						slot0_1:OnSettingEnd(slot0, slot1, slot2)
					end
				}
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.emojiBtn, function ()
		slot0_1:emit(PlayRoomNotificationMediator.OPEN_EMOJI, {
			emojiIconCallback = function (slot0)
				slot0_1.inputField.text = slot0_1.inputField.text .. string.gsub(ChatConst.EmojiIconCode, "code", slot0)
			end,
			callback = function (slot0)
				setInputText(slot0_1.inputField, "")
				slot0_1:emit(PlayRoomNotificationMediator.SEND_CHAT, slot0_1.sendChannelValue, string.gsub(ChatConst.EmojiCode, "code", slot0))
			end,
			pos = slot0_1.emojiBtn.position,
			groupName = slot0_1:getGroupName()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sendBtn, function ()
		setInputText(slot0_1.inputField, "")
		slot0_1:emit(PlayRoomNotificationMediator.SEND_CHAT, slot0_1.sendChannelValue, slot0_1.inputField.text)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.sendChanncelBtn, function (slot0)
		if slot0 then
			slot0_1:InitSendChannel()
		end
	end, SFX_PANEL)

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.OnSettingEnd = function(slot0, slot1, slot2, slot3)
	if slot0.sendChannelValue ~= slot1 then
		slot0.sendChannelValue = slot1

		slot0:InitSendChannelName()
	end

	if slot0.channelValue ~= slot2 then
		slot0.channelValue = slot2

		slot0:UpdateChannelToggles()
		slot0:Flush(false)
	end

	if slot0.chatRoomId ~= slot3 then
		slot0:emit(PlayRoomNotificationMediator.CHANGE_CHAT_ROOM, slot3)
	end
end

slot0.InitRoomNum = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy):getRawData().chatRoomId
	slot0.roomNumTxt.text = slot1 == 0 and i18n("common_not_enter_room") or slot1
	slot0.chatRoomId = slot1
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

				slot0_1:InitSendChannelName()
				triggerToggle(slot0_1.sendChanncelBtn, false)
			end, SFX_PANEL)
			setText(slot2:Find("Text"), setColorStr(PlayRoomChatConst.CHANNEL2CN(slot3_2), slot3_2 == slot0_1.sendChannelValue and "#5ccaff" or "#ffffff"))
		end
	end)
	slot0_1.uiSendChanncelList:align(#slot1_1)
end

slot0.InitSendChannelName = function(slot0)
	slot0.sendChanncelTxt.text = PlayRoomChatConst.CHANNEL2CN(slot0.sendChannelValue)
end

slot0.InitChanncelToggles = function(slot0_1)
	local slot1_1
	slot1_1 = PlayRoomChatConst.CHANNELS

	slot0_1.uiChannelList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				slot0_1:UpdatteChannelValue(slot3_2)
				slot0_1:Flush(false)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiChannelList:align(#slot1_1)
	slot0_1:UpdatteChannelValue(PlayRoomChatConst.CHANNEL_PLAYROOM)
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

	slot0:UpdateChannelToggles()
end

slot0.UpdateChannelToggles = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = PlayRoomChatConst.CHANNELS
	slot2 = slot0_1.uiChannelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot0_1.channelValue == PlayRoomChatConst.CHANNEL_ALL
		slot4 = slot2 == PlayRoomChatConst.CHANNEL_ALL
		slot5 = slot4 and slot3 or not slot4 and not slot3 and bit.band(slot0_1.channelValue, slot2) > 0

		setActive(slot1:Find("sel"), slot5)
		setText(slot1:Find("Text"), setColorStr(PlayRoomChatConst.CHANNEL2CN(slot2), slot5 and "#393a3c" or "#FFFFFF"))
	end)
end

slot0.Flush = function(slot0, slot1)
	slot0:InitChatMsg(slot1)
	slot0:InitRoomNum()
end

slot0.InsertMsg = function(slot0, slot1, slot2)
	if getProxy(FriendProxy):isInBlackList(slot2.playerId) then
		return
	end

	if slot2.player and slot2.content then
		table.insert(slot1, slot2)
	end
end

slot0.MatchChannel = function(slot0, slot1)
	return bit.band(slot0.channelValue, slot1) > 0
end

slot0.InitChatMsg = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_1.displays = {}

	if slot0_1:MatchChannel(PlayRoomChatConst.CHANNEL_WORLD) then
		slot2 = getProxy(ChatProxy)

		_.each(slot2:getRawData(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	if slot0_1:MatchChannel(PlayRoomChatConst.CHANNEL_GUILD) then
		slot2 = getProxy(GuildProxy)

		if slot2:getRawData() then
			_.each(slot2:getChatMsgs(), function (slot0)
				slot0_1:InsertMsg(slot0_1.displays, slot0)
			end)
		end
	end

	if slot0_1:MatchChannel(PlayRoomChatConst.CHANNEL_FRIEND) then
		slot2 = getProxy(FriendProxy)

		_.each(slot2:getCacheMsgList(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	if slot0_1:MatchChannel(PlayRoomChatConst.CHANNEL_PLAYROOM) then
		slot3 = getProxy(PlayRoomProxy)

		_.each(slot3:GetChatMsgs(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0.timestamp < slot1.timestamp
	end)
	onNextTick(function ()
		slot0_1.scrollrect:SetTotalCount(#slot0_1.displays, slot1_1 and 1 or -1)
	end)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandChatCard.New(slot1)

	onButton(slot0_1, slot2_1.otherBubble.tf, function ()
		slot0_1:emit(PlayRoomNotificationMediator.OPEN_FRIEND_INFO, slot2_1.sender.id, slot2_1.otherBubble.circle.position, slot2_1.data.content)
	end)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0.didEnter = function(slot0)
	slot0:Flush()
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	ClearLScrollrect(slot0.scrollrect)
end

return slot0
