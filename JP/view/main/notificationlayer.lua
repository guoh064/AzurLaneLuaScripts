local slot0_0
slot0_0 = class("NotificationLayer", import("..base.BaseUI"))
slot0_0.InitCount = 10
slot0_0.MaxCount = 100
slot0_0.FORM_COMMON = 0
slot0_0.FORM_BATTLE = 1
slot0_0.FORM_MAIN = 2
slot0_0.ChannelBits = {
	send = ChatConst.ChannelWorld,
	recv = IndexConst.Flags2Bits({
		ChatConst.ChannelAll
	})
}

slot0_0.getUIName = function(slot0)
	if getProxy(SettingsProxy):IsMellowStyle() then
		return "NotificationUI4Mellow"
	else
		return "NotificationUI"
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setInGuild = function(slot0, slot1)
	slot0.inGuild = slot1
end

slot0_0.setMessages = function(slot0, slot1)
	slot0.messages = slot1
end

slot0_0.init = function(slot0)
	local slot1, slot2, slot3, slot8
	slot0.close = slot0._tf:Find("close")
	slot0.frame = slot0._tf:Find("adapt/frame")
	slot0.contain = slot0.frame:Find("contain")
	slot1 = slot0.contain:Find("ListContainer/list")
	slot0.content = slot1:Find("content")
	slot0.emptySign = slot1:Find("EmptySign")

	setActive(slot0.emptySign, false)

	slot0.prefabSelf = slot1:Find("popo_self").gameObject
	slot0.prefabOthers = slot1:Find("popo_other").gameObject
	slot0.prefabPublic = slot1:Find("popo_public").gameObject
	slot0.prefabWorldBoss = slot1:Find("popo_worldboss").gameObject
	slot0.prefabWorldBossArchives = slot1:Find("popo_worldboss_archives").gameObject
	slot0.input = slot0.frame:Find("contain/ListContainer/inputbg/input"):GetComponent("InputField")

	setText(slot0.frame:Find("contain/ListContainer/inputbg/input/Placeholder"), i18n("notice_input_desc"))

	slot0.send = slot0.frame:Find("send")
	slot0.channelSend = slot0.frame:Find("channel_send")
	slot0.channelSendPop = slot0.frame:Find("channel_pop")
	slot0.scroll = slot1:GetComponent("ScrollRect")
	slot0.topMsg = slot0.contain:Find("topmsg")

	SetActive(slot0.topMsg, false)

	slot0.topPublic = slot0.topMsg:Find("popo_public")
	slot0.emoji = slot0.frame:Find("contain/ListContainer/inputbg/emoji")
	slot0.changeRoomPanel = slot0._tf:Find("change_room_Panel")
	slot0.roomSendBtns = slot0.changeRoomPanel:Find("frame/bg/type_send")
	slot0.roomRecvBtns = slot0.changeRoomPanel:Find("frame/bg/type_recv")
	slot0.enterRoomTip = slot0.frame:Find("enter_room_tip")
	slot0.enterRoomCG = slot0.enterRoomTip:GetComponent(typeof(CanvasGroup))
	slot0.roomBtn = slot0.contain:Find("top/room")
	slot0.typeBtns = slot0.contain:Find("top/type")
	slot0.inputTF = slot0.changeRoomPanel:Find("frame/bg/InputField"):GetComponent(typeof(InputField))
	slot0.switchTpl = slot0.changeRoomPanel:Find("switch_tpl")
	slot0.switchNormalSprite = slot0.changeRoomPanel:Find("switch_normal"):GetComponent(typeof(Image)).sprite
	slot0.switchSelectedSprite = slot0.changeRoomPanel:Find("switch_selected"):GetComponent(typeof(Image)).sprite

	setText(findTF(slot0.changeRoomPanel, "frame/bg/label_send"), i18n("notice_label_send"))
	setText(findTF(slot0.changeRoomPanel, "frame/bg/label_recv"), i18n("notice_label_recv"))
	setText(findTF(slot0.changeRoomPanel, "frame/bg/label_room"), i18n("notice_label_room"))
	setText(findTF(slot0.changeRoomPanel, "frame/bg/label_tip"), i18n("notice_label_tip"))
	setText(findTF(slot0.changeRoomPanel, "frame/bg/InputField/Placeholder"), i18n("please_input_1_99"))
	setText(findTF(slot0.changeRoomPanel, "frame/cancel/Image"), i18n("word_cancel"))
	setText(findTF(slot0.changeRoomPanel, "frame/confirm/Image"), i18n("word_ok"))

	slot0.resource = slot0._tf:Find("resource")
	slot0.typeTpl = slot0.resource:Find("type_tpl")
	slot0.normalSprite = slot0.resource:Find("normal"):GetComponent(typeof(Image)).sprite
	slot0.selectedSprite = slot0.resource:Find("selected"):GetComponent(typeof(Image)).sprite
	slot0.bottomChannelTpl = slot0.resource:Find("channel_tpl")
	slot0.bottomChannelNormalSprite = slot0.resource:Find("channel_normal"):GetComponent(typeof(Image)).sprite
	slot2 = slot0.resource:Find("channel_selected")
	slot0.bottomChannelSelectedSprite = slot2:GetComponent(typeof(Image)).sprite
	slot0.textSprites = {}
	slot0.textSelectedSprites = {}
	slot0.bottomChannelTextSprites = {}
	slot0.switchTextSprites = {}

	for slot6, slot7 in pairs({
		ChatConst.ChannelAll,
		ChatConst.ChannelWorld,
		ChatConst.ChannelPublic,
		ChatConst.ChannelFriend,
		ChatConst.ChannelGuild,
		ChatConst.ChannelWorldBoss
	}) do
		slot8 = ChatConst.GetChannelSprite(slot6)
		slot0.textSprites[slot6] = slot0.resource:Find("text_" .. slot8):GetComponent(typeof(Image)).sprite
		slot0.textSelectedSprites[slot6] = slot0.resource:Find("text_" .. slot8 .. "_selected"):GetComponent(typeof(Image)).sprite
		slot0.switchTextSprites[slot6] = slot0.changeRoomPanel:Find("text_" .. slot8 .. "_switch"):GetComponent(typeof(Image)).sprite

		if table.contains(ChatConst.SendChannels, slot6) then
			slot0.bottomChannelTextSprites[slot6] = slot0.resource:Find("channel_" .. slot8):GetComponent(typeof(Image)).sprite
		end
	end

	slot0.prefabSelf:SetActive(false)
	slot0.prefabOthers:SetActive(false)

	slot3 = slot0.prefabPublic

	slot3:SetActive(false)

	slot0.bubbleCards = {}
	slot0.worldBossCards = {}
	slot0.poolBubble = {
		self = {},
		public = {},
		others = {}
	}
	slot0_0.ChannelBits.recv = getProxy(SettingsProxy):GetChatFlag()

	slot0:BlurPanel(slot0._tf)
end

slot0_0.adjustMsgListPanel = function(slot0)
	slot0.listContainerTF = slot0.contain:Find("ListContainer")
	slot0.listTF = slot0.contain:Find("ListContainer/list")
	GetComponent(slot0.listTF, "LayoutElement").preferredHeight = slot0.listContainerTF.rect.size.y - 69.01791
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:adjustMsgListPanel()

	slot0_1.currentForm = slot0_1.contextData.form
	slot0_1.escFlag = false

	onButton(slot0_1, slot0_1.close, function ()
		local slot0
		if slot0_1.isExitPlay then
			return
		end

		slot0_1.isExitPlay = true
		slot0 = slot0_1

		slot0:PlayUIAnimation(slot0_1._tf, "exit", function ()
			if slot0_1.currentForm == slot0_0.FORM_BATTLE then
				slot0_1:emit(NotificationMediator.BATTLE_CHAT_CLOSE)
			end

			slot0_1:closeView()
		end)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.emoji, function ()
		slot0_1:displayEmojiPanel()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.send, function ()
		local slot0
		slot0 = slot0_1.input.text

		if slot0 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("main_notificationLayer_sendButton"))

			return
		end

		slot0_1.input.text = ""

		slot0_1:emit(NotificationMediator.ON_SEND_PUBLIC, slot0_0.ChannelBits.send, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.roomBtn, function ()
		slot0_1:showChangeRoomPanel()
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1.changeRoomPanel, "frame/cancel"), function ()
		slot0_1:closeChangeRoomPanel()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.changeRoomPanel, "frame/confirm"), function ()
		slot0_1:emit(NotificationMediator.CHANGE_ROOM, tonumber(slot0_1.inputTF.text))
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.channelSend, function ()
		setActive(slot0_1.channelSendPop, not isActive(slot0_1.channelSendPop))

		if isActive(slot0_1.channelSendPop) then
			slot0_1:updateChannelSendPop()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if isActive(slot0_1.channelSendPop) then
			setActive(slot0_1.channelSendPop, false)
		end
	end)
	pg.DelegateInfo.Add(slot0_1, slot0_1.scroll.onValueChanged)

	slot1 = slot0_1.scroll.onValueChanged

	slot1:AddListener(function (slot0)
		local slot1, slot2, slot3, slot4
		if slot0_1.index > 1 and slot0.y >= 1 then
			slot1 = slot0_1.content.sizeDelta.y * slot0.y
			slot2 = slot0_1.scroll.velocity
			slot3 = math.max(1, slot0_1.index - slot0_0.InitCount)
			slot4 = slot0_1.index - 1

			for slot8 = slot4, slot3, -1 do
				slot0_1:append(slot0_1.filteredMessages[slot8], 0)
			end

			Canvas.ForceUpdateCanvases()

			slot0_1.scroll.normalizedPosition = Vector2(0, slot1 / slot0_1.content.sizeDelta.y)

			slot0_1.scroll.onValueChanged:Invoke(slot0_1.scroll.normalizedPosition)

			slot0_1.scroll.velocity = slot2
			slot0_1.index = slot3
		end
	end)
	slot0_1:updateRoom()
	slot0_1:updateChatChannel()
	slot0_1:initFilter()
	slot0_1:updateFilter()
	slot0_1:updateAll()
	LeanTween.delayedCall(go(slot0_1._tf), 0.2, System.Action(function ()
		scrollToBottom(slot0_1.content.parent)
	end))

	rtf(slot0_1._tf).offsetMax = Vector2(0, 0)
	rtf(slot0_1._tf).offsetMin = Vector2(0, 0)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.changeRoomPanel) then
		slot0:closeChangeRoomPanel()
	else
		triggerButton(slot0.close)
	end
end

slot0_0.initFilter = function(slot0_1)
	local slot1_1
	slot1_1 = ChatConst.RecvChannels
	slot0_1.recvTypes = UIItemList.New(slot0_1.typeBtns, slot0_1.typeTpl)

	slot0_1.recvTypes:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setImageSprite(slot2:Find("text"), slot0_1.textSprites[slot3_2], true)
			setImageSprite(slot2:Find("text_selected"), slot0_1.textSelectedSprites[slot3_2], true)
			onButton(slot0_1, slot2, function ()
				local slot1
				slot1 = IndexConst.ToggleBits(slot0_0.ChannelBits.recv, _.filter(slot1_1, function (slot0)
					return slot0 ~= ChatConst.ChannelGuild or slot0_1.inGuild
				end), ChatConst.ChannelAll, slot3_2)

				if slot0_0.ChannelBits.recv == slot1 then
					return
				end

				slot0_0.ChannelBits.recv = slot1

				slot0_1:updateFilter()
				slot0_1:updateAll()
				getProxy(SettingsProxy):SetChatFlag(slot0_0.ChannelBits.recv)
			end, SFX_UI_TAG)
		end
	end)
	slot0_1.recvTypes:align(#slot1_1)
end

slot0_0.updateFilter = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = ChatConst.RecvChannels
	slot2_1 = slot0_1.recvTypes

	slot2_1:each(function (slot0, slot1)
		local slot2
		slot2 = slot1_1[slot0 + 1]

		if slot2 == ChatConst.ChannelGuild and not slot0_1.inGuild then
			setButtonEnabled(slot1, false)
		end

		if bit.band(slot0_0.ChannelBits.recv, bit.lshift(1, slot2)) > 0 then
			setImageSprite(slot1, slot0_1.selectedSprite)
			setActive(slot1:Find("text_selected"), true)
		else
			setImageSprite(slot1, slot0_1.normalSprite)
			setActive(slot1:Find("text_selected"), false)
		end
	end)

	slot2_1 = slot0_0.ChannelBits.recv
	slot3_1 = bit.lshift(1, ChatConst.ChannelAll)
	slot0_1.filteredMessages = _.filter(slot0_1.messages, function (slot0)
		return slot2_1 == slot3_1 or bit.band(slot2_1, bit.lshift(1, slot0.type)) > 0
	end)
	slot0_1.filteredMessages = _.slice(slot0_1.filteredMessages, #slot0_1.filteredMessages - slot0_0.MaxCount + 1, slot0_0.MaxCount)
end

slot0_0.updateChatChannel = function(slot0)
	setImageSprite(slot0.channelSend:Find("Text"), slot0.bottomChannelTextSprites[slot0_0.ChannelBits.send], true)
end

slot0_0.updateChannelSendPop = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = ChatConst.SendChannels
	slot2_1 = UIItemList.New(slot0_1.channelSendPop:Find("type_send"), slot0_1.bottomChannelTpl)

	slot3_1 = function()
		slot2_1:each(function (slot0, slot1)
			local slot2, slot3
			slot2 = slot1_1[slot0 + 1]

			if slot2 == ChatConst.ChannelGuild and not slot0_1.inGuild then
				setButtonEnabled(slot1, false)
			end

			slot3 = slot0_0.ChannelBits.send == slot2

			if slot3 then
				setImageSprite(slot1:Find("bottom"), slot0_1.bottomChannelSelectedSprite, true)
			else
				setImageSprite(slot1:Find("bottom"), slot0_1.bottomChannelNormalSprite, true)
			end

			setActive(slot1:Find("selected"), slot3)
			setActive(slot1:Find("text"), not slot3)
		end)
	end

	slot2_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setImageSprite(slot2:Find("text"), slot0_1.bottomChannelTextSprites[slot3_2], true)
			setImageSprite(slot2:Find("selected"), slot0_1.bottomChannelTextSprites[slot3_2], true)
			onButton(slot0_1, slot2, function ()
				setActive(slot0_1.channelSendPop, false)

				slot0_0.ChannelBits.send = slot3_2

				slot3_1()
				slot0_1:updateChatChannel()
			end, SFX_UI_TAG)
		end
	end)
	slot2_1:align(#slot1_1)
	slot3_1()
end

slot0_0.updateRoom = function(slot0)
	setText(slot0.enterRoomTip:Find("text"), i18n("main_notificationLayer_enter_room", slot0.player.chatRoomId == 0 and "" or slot0.player.chatRoomId))
	setText(slot0.roomBtn:Find("Text"), slot0.player.chatRoomId == 0 and i18n("common_not_enter_room") or slot0.player.chatRoomId)
	slot0:showEnterRommTip()
end

slot0_0.showChangeRoomPanel = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.changeRoomPanel)

	slot0_1.inputTF.text = tostring(slot0_1.player.chatRoomId)
	slot0_1.tempRoomSendBits = slot0_0.ChannelBits.send
	slot1_1 = ChatConst.SendChannels
	slot2_1 = UIItemList.New(slot0_1.roomSendBtns, slot0_1.switchTpl)

	slot3_1 = function()
		slot2_1:each(function (slot0, slot1)
			local slot2
			slot2 = slot1_1[slot0 + 1]

			if slot2 == ChatConst.ChannelGuild and not slot0_1.inGuild then
				setButtonEnabled(slot1, false)
			end

			if slot0_1.tempRoomSendBits == slot2 then
				setImageSprite(slot1, slot0_1.switchSelectedSprite)
			else
				setImageSprite(slot1, slot0_1.switchNormalSprite)
			end
		end)
	end

	slot2_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			setImageSprite(slot2:Find("text"), slot0_1.switchTextSprites[slot3_2], true)
			onButton(slot0_1, slot2, function ()
				slot0_1.tempRoomSendBits = slot3_2

				slot3_1()
			end, SFX_UI_TAG)
		end
	end)
	slot2_1:align(#slot1_1)
	slot3_1()

	slot0_1.tempRoomRecvBits = slot0_0.ChannelBits.recv
	slot4_1 = ChatConst.RecvChannels
	slot5_1 = UIItemList.New(slot0_1.roomRecvBtns, slot0_1.switchTpl)

	slot6_1 = function()
		slot5_1:each(function (slot0, slot1)
			local slot2
			slot2 = slot4_1[slot0 + 1]

			if slot2 == ChatConst.ChannelGuild and not slot0_1.inGuild then
				setButtonEnabled(slot1, false)
			end

			if bit.band(slot0_1.tempRoomRecvBits, bit.lshift(1, slot2)) > 0 then
				setImageSprite(slot1, slot0_1.switchSelectedSprite)
			else
				setImageSprite(slot1, slot0_1.switchNormalSprite)
			end
		end)
	end

	slot5_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot4_1[slot1 + 1]

			setImageSprite(slot2:Find("text"), slot0_1.switchTextSprites[slot3_2], true)
			onButton(slot0_1, slot2, function ()
				slot0_1.tempRoomRecvBits = IndexConst.ToggleBits(slot0_1.tempRoomRecvBits, _.filter(slot4_1, function (slot0)
					return slot0 ~= ChatConst.ChannelGuild or slot0_1.inGuild
				end), ChatConst.ChannelAll, slot3_2)

				slot6_1()
			end, SFX_UI_TAG)
		end
	end)
	slot5_1:align(#slot4_1)
	slot6_1()
	setActive(slot0_1.changeRoomPanel, true)
end

slot0_0.closeChangeRoomPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.changeRoomPanel, slot0._tf)
	setActive(slot0.changeRoomPanel, false)
end

slot0_0.removeAllBubble = function(slot0)
	slot1 = ipairs
	slot2 = slot0.bubbleCards or {}

	for slot4, slot5 in slot1(slot2) do
		setActive(slot5.tf, false)

		slot6 = slot0.poolBubble.others

		if slot5.__cname == "ChatBubblePublic" then
			slot6 = slot0.poolBubble.public
		elseif slot5.__cname == "ChatBubble" and slot5.data.player and slot5.data.player.id == slot0.player.id then
			slot6 = slot0.poolBubble.self
		end

		slot5:dispose()
		table.insert(slot6, slot5)
	end

	slot0.bubbleCards = {}

	for slot4, slot5 in pairs(slot0.worldBossCards) do
		if not IsNil(slot5.tf) then
			Destroy(slot5.tf)
		end
	end

	slot0.worldBossCards = {}
end

slot0_0.updateAll = function(slot0)
	local slot4
	slot0:removeAllBubble()

	slot4 = slot0_0.InitCount
	slot0.index = math.max(1, #slot0.filteredMessages - slot4)

	for slot4 = slot0.index, #slot0.filteredMessages do
		slot0:append(slot0.filteredMessages[slot4], -1)
	end

	scrollToBottom(slot0.content.parent)
	setActive(slot0.emptySign, PLATFORM_CODE == PLATFORM_JP and #slot0.filteredMessages <= 0)
end

slot0_0.append = function(slot0, slot1, slot2, slot3)
	if #slot0.filteredMessages >= slot0_0.MaxCount * 2 then
		slot0:updateFilter()
		slot0:updateAll()
	else
		slot3 = slot3 and slot0.scroll.normalizedPosition.y < 0.1

		if slot1.type == ChatConst.ChannelPublic then
			if slot1.id == 0 then
				slot0:appendTopPublic(slot1)
			else
				slot0:appendPublic(slot1, slot2)
			end
		elseif slot1:IsWorldBossNotify() then
			slot0:appendPublic(slot1, slot2)
		else
			slot0:appendOthers(slot1, slot2)
		end

		if slot3 then
			scrollToBottom(slot0.content.parent)
		end
	end

	setActive(slot0.emptySign, PLATFORM_CODE == PLATFORM_JP and #slot0.filteredMessages <= 0)
end

slot0_0.appendOthers = function(slot0_1, slot1_1, slot2)
	local slot4, slot5, slot7, slot3_1, slot6_1
	slot3_1 = slot1_1.player
	slot4 = slot0_1.poolBubble.others
	slot5 = slot0_1.prefabOthers

	if slot3_1.id == slot0_1.player.id then
		slot4 = slot0_1.poolBubble.self
		slot5 = slot0_1.prefabSelf
		slot1_1.isSelf = true
		slot7 = Clone(slot0_1.player)
		slot1_1.player = setmetatable(slot7, {
			__index = slot1_1.player.__index
		})
	end

	slot6_1 = nil

	if #slot4 > 0 then
		slot6_1 = slot4[1]

		setActive(slot6_1.tf, true)
		table.remove(slot4, 1)
	else
		slot6_1 = ChatBubble.New(cloneTplTo(slot5, slot0_1.content))
	end

	slot7 = slot6_1.tf

	slot7:SetSiblingIndex(slot2)
	table.insert(slot0_1.bubbleCards, slot6_1)
	slot6_1:update(slot1_1)
	removeOnButton(slot6_1.headTF)
	onButton(slot0_1, slot6_1.headTF, function ()
		slot0_1:emit(NotificationMediator.OPEN_INFO, slot3_1, slot6_1.tf:Find("shipicon/icon").position, slot1_1.content)
	end, SFX_PANEL)
end

slot0_0.appendPublic = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = nil

	if slot1.id == 4 then
		slot3 = ChatBubbleWorldBoss.New(cloneTplTo(WorldBossConst.__IsCurrBoss(slot1.args.wordBossConfigId) and slot0.prefabWorldBoss or slot0.prefabWorldBossArchives, slot0.content), slot0.currentForm ~= slot0_0.FORM_BATTLE)

		table.insert(slot0.worldBossCards, slot3)
	else
		slot4 = slot0.poolBubble.public

		if #slot4 > 0 then
			slot3 = slot4[1]

			setActive(slot3.tf, true)
			table.remove(slot4, 1)
		else
			slot3 = ChatBubblePublic.New(cloneTplTo(slot0.prefabPublic, slot0.content))
		end

		table.insert(slot0.bubbleCards, slot3)
	end

	slot3.tf:SetSiblingIndex(slot2)
	slot3:update(slot1)
end

slot0_0.appendTopPublic = function(slot0_1, slot1)
	local slot2
	slot2 = 120 - (pg.TimeMgr.GetInstance():GetServerTime() - slot1.timestamp)

	if slot2 <= 0 then
		return
	end

	SetActive(slot0_1.topMsg, true)
	ChatProxy.InjectPublic(findTF(slot0_1.topPublic, "text"):GetComponent("RichText"), slot1)

	findTF(slot0_1.topPublic, "channel"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot1.type) .. "_1920")

	if slot0_1._topTimer then
		slot0_1._topTimer:Stop()

		slot0_1._topTimer = nil
	end

	slot0_1._topTimer = Timer.New(function ()
		SetActive(slot0_1.topMsg, false)

		slot0_1._topTimer = nil
	end, slot2, 1)

	slot0_1._topTimer:Start()
end

slot0_0.showEnterRommTip = function(slot0_1)
	if slot0_1.player.chatRoomId == 0 then
		return
	end

	if not LeanTween.isTweening(go(slot0_1.enterRoomTip)) then
		LeanTween.value(go(slot0_1.enterRoomTip), 1, 0, 2):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.enterRoomCG.alpha = slot0
		end)):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(function ()
			slot0_1.enterRoomCG.alpha = 0

			LeanTween.cancel(go(slot0_1.enterRoomTip))
		end)):setDelay(0.5)
	end
end

slot0_0.getPos = function(slot0, slot1)
end

slot0_0.displayEmojiPanel = function(slot0_1)
	local slot1
	slot1 = slot0_1.emoji.position

	slot0_1:emit(NotificationMediator.OPEN_EMOJI, function (slot0)
		slot0_1:emit(NotificationMediator.ON_SEND_PUBLIC, slot0_0.ChannelBits.send, string.gsub(ChatConst.EmojiCode, "code", slot0))
	end, Vector3(slot1.x, slot1.y, 0))
end

slot0_0.willExit = function(slot0)
	if isActive(slot0.changeRoomPanel) then
		slot0:closeChangeRoomPanel()
	end

	slot0:UnOverlayPanel(slot0._tf)
	LeanTween.cancel(slot0._go)
	LeanTween.cancel(go(slot0.enterRoomTip))

	if slot0._topTimer then
		slot0._topTimer:Stop()

		slot0._topTimer = nil
	end

	slot1 = ipairs
	slot2 = slot0.bubbleCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:dispose()
	end

	slot1 = ipairs
	slot2 = slot0.worldBossCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:dispose()
	end

	slot0.worldBossCards = nil

	for slot4, slot5 in pairs(slot0.poolBubble) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:dispose()
		end
	end

	slot0:removeLateUpdateListener()
	getProxy(GuildProxy):ClearNewChatMsgCnt()
end

slot0_0.insertEmojiToInputText = function(slot0, slot1)
	slot0.input.text = slot0.input.text .. string.gsub(ChatConst.EmojiIconCode, "code", slot1)
end

slot0_0.addLateUpdateListener = function(slot0)
end

slot0_0.removeLateUpdateListener = function(slot0)
end

return slot0_0
