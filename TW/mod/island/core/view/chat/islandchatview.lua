local slot0_0
slot0_0 = class("IslandChatView", import("..IslandASynLoadSubView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.parent = slot2
end

slot0_0.GetUIName = function(slot0)
	return "IslandChatUI"
end

slot0_0.GetUIParent = function(slot0, slot1)
	return slot0.parent
end

slot0_0.FirstFlush = function(slot0)
	slot0.settingsBtn = slot0._tf:Find("top/settings")
	slot0.uiChannelList = UIItemList.New(slot0._tf:Find("top/channels"), slot0._tf:Find("top/channels/tpl"))
	slot0.sendChanncelBtn = slot0._tf:Find("send_panel/channel_btn")
	slot0.sendChanncelTxt = slot0._tf:Find("send_panel/channel_btn/Text"):GetComponent(typeof(Text))
	slot0.roomNumTxt = slot0._tf:Find("top/settings/Text"):GetComponent(typeof(Text))
	slot0.scrollrect = slot0._tf:Find("list"):GetComponent("LScrollRect")
	slot0.emojiBtn = slot0._tf:Find("send_panel/input_panel/emoji")
	slot0.sendBtn = slot0._tf:Find("send_panel/send_btn")
	slot0.inputField = slot0._tf:Find("send_panel/input_panel/input"):GetComponent(typeof(InputField))
	slot0.uiSendChanncelList = UIItemList.New(slot0._tf:Find("send_panel/channel_sel_panel"), slot0._tf:Find("send_panel/channel_sel_panel/tpl"))
	slot0.channelValue = IslandChatConst.CHANNEL_ALL
	slot0.sendChannelValue = IslandChatConst.CHANNEL_ISLAND
	slot0.cards = {}
	slot0.emojiAdaptor = IslandEmojiAdaptor.New(slot0)

	slot0:InitChanncelToggles()
	slot0:InitSendChannelName()
	slot0:RegisterEvent()
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.settingsBtn, function ()
		slot0_1:ShowMsgbox({
			type = IslandMsgBox.TYPE_CHAT_SETTINGS,
			sendChannelValue = slot0_1.sendChannelValue,
			channelValue = slot0_1.channelValue,
			title = i18n("island_chat_settings"),
			onYes = function (slot0, slot1, slot2)
				slot0_1:OnSettingEnd(slot0, slot1, slot2)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.emojiBtn, function ()
		slot0_1.emojiAdaptor:Init({
			emojiIconCallback = function (slot0)
				slot0_1.inputField.text = slot0_1.inputField.text .. string.gsub(ChatConst.EmojiIconCode, "code", slot0)
			end,
			callback = function (slot0)
				setInputText(slot0_1.inputField, "")
				slot0_1:NotifiyMeditor(IslandBaseMediator.SEND_CHAT, slot0_1.sendChannelValue, string.gsub(ChatConst.EmojiCode, "code", slot0))
			end,
			pos = slot0_1.emojiBtn.position
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sendBtn, function ()
		setInputText(slot0_1.inputField, "")
		slot0_1:NotifiyMeditor(IslandBaseMediator.SEND_CHAT, slot0_1.sendChannelValue, slot0_1.inputField.text)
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

slot0_0.OnSettingEnd = function(slot0, slot1, slot2, slot3)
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
		slot0:NotifiyMeditor(IslandBaseMediator.CHANGE_CHAT_ROOM, slot3)
	end
end

slot0_0.InitRoomNum = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy):getRawData().chatRoomId
	slot0.roomNumTxt.text = slot1 == 0 and i18n("common_not_enter_room") or slot1
	slot0.chatRoomId = slot1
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

				slot0_1:InitSendChannelName()
				triggerToggle(slot0_1.sendChanncelBtn, false)
			end, SFX_PANEL)
			setText(slot2:Find("Text"), setColorStr(IslandChatConst.CHANNEL2CN(slot3_2), slot3_2 == slot0_1.sendChannelValue and "#5ccaff" or "#ffffff"))
		end
	end)
	slot0_1.uiSendChanncelList:align(#slot1_1)
end

slot0_0.InitSendChannelName = function(slot0)
	slot0.sendChanncelTxt.text = IslandChatConst.CHANNEL2CN(slot0.sendChannelValue)
end

slot0_0.InitChanncelToggles = function(slot0_1)
	local slot1_1
	slot1_1 = IslandChatConst.CHANNELS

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
	slot0_1:UpdatteChannelValue(slot0_1.channelValue)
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

	slot0:UpdateChannelToggles()
end

slot0_0.UpdateChannelToggles = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = IslandChatConst.CHANNELS
	slot2 = slot0_1.uiChannelList

	slot2:eachActive(function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot1_1[slot0 + 1]
		slot3 = slot0_1.channelValue == IslandChatConst.CHANNEL_ALL
		slot4 = slot2 == IslandChatConst.CHANNEL_ALL
		slot5 = slot4 and slot3 or not slot4 and not slot3 and bit.band(slot0_1.channelValue, slot2) > 0

		setActive(slot1:Find("sel"), slot5)
		setText(slot1:Find("Text"), setColorStr(IslandChatConst.CHANNEL2CN(slot2), slot5 and "#393a3c" or "#FFFFFF"))
	end)
end

slot0_0.Flush = function(slot0, slot1)
	slot0:InitChatMsg(slot1)
	slot0:InitRoomNum()
end

slot0_0.InsertMsg = function(slot0, slot1, slot2)
	if getProxy(FriendProxy):isInBlackList(slot2.playerId) then
		return
	end

	if slot2.player and slot2.content then
		table.insert(slot1, slot2)
	end
end

slot0_0.MatchChannel = function(slot0, slot1)
	return bit.band(slot0.channelValue, slot1) > 0
end

slot0_0.InitChatMsg = function(slot0_1, slot1)
	local slot2, slot4
	slot0_1.displays = {}

	if slot0_1:MatchChannel(IslandChatConst.CHANNEL_WORLD) then
		slot2 = getProxy(ChatProxy)

		_.each(slot2:getRawData(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	if slot0_1:MatchChannel(IslandChatConst.CHANNEL_GUILD) then
		slot2 = getProxy(GuildProxy)

		if slot2:getRawData() then
			_.each(slot2:getChatMsgs(), function (slot0)
				slot0_1:InsertMsg(slot0_1.displays, slot0)
			end)
		end
	end

	if slot0_1:MatchChannel(IslandChatConst.CHANNEL_FRIEND) then
		slot2 = getProxy(FriendProxy)

		_.each(slot2:getCacheMsgList(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	if slot0_1:MatchChannel(IslandChatConst.CHANNEL_ISLAND) then
		slot2 = slot0_1:GetView()
		slot4 = getProxy(IslandProxy)

		_.each(slot4:GetChatMsgList(slot2:GetIsland().id), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0.timestamp < slot1.timestamp
	end)
	slot0_1.scrollrect:SetTotalCount(#slot0_1.displays, slot1 and 1 or -1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot5, slot2_1
	slot2_1 = IslandChatCard.New(slot1)

	onButton(slot0_1, slot2_1.otherBubble.tf, function ()
		slot0_1:NotifiyMeditor(IslandBaseMediator.OPEN_FRIEND_INFO, slot2_1.sender.id, slot2_1.otherBubble.circle.position, slot2_1.data.content)
	end)

	slot5 = slot2_1.otherBubble.tf

	onButton(slot0_1, slot5:Find("chat_fram"), function ()
		local slot0
		slot0 = slot2_1.sender.id

		if slot2_1:IsTradeLink() then
			slot0_1:NotifiyMeditor(IslandMediator.ENTER_ISLAND, slot0)
		else
			triggerButton(slot2_1.otherBubble.tf)
		end
	end)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.OnDispose = function(slot0)
	slot0_0.super.OnDispose(slot0)
	ClearLScrollrect(slot0.scrollrect)

	if slot0.emojiAdaptor then
		slot0.emojiAdaptor:Dispose()

		slot0.emojiAdaptor = nil
	end
end

return slot0_0
