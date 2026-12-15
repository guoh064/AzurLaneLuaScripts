local slot0_0
slot0_0 = class("ChatRoomLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ChatRoomUI"
end

slot0_0.setFriendVO = function(slot0, slot1)
	slot0.friendVO = slot1
end

slot0_0.setFriends = function(slot0, slot1)
	slot0.friendVOs = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.setCacheMsgs = function(slot0, slot1)
	slot0.cacheMsgsVOs = slot1
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.friendView = slot0.frame:Find("left_length/scrollView")
	slot0.chatPanel = slot0.frame:Find("notification_panel")
	slot0.chatPanelTitle = slot0.frame:Find("notification_panel/frame/top/name")
	slot0.sendBtn = slot0.chatPanel:Find("frame/bottom/send")
	slot0.inputTF = slot0.chatPanel:Find("frame/bottom/input")
	slot0.chatsRect = slot0.chatPanel:Find("frame/list")
	slot0.chatsContainer = slot0.chatPanel:Find("frame/list/content")
	slot0.closeBtn = slot0._tf:Find("frame/notification_panel/frame/top/close_btn")
	slot0.otherPopTpl = slot0:getTpl("frame/list/popo_other", slot0.chatPanel)
	slot0.selfPopTpl = slot0:getTpl("frame/list/popo_self", slot0.chatPanel)

	slot0:BlurPanel(slot0.frame)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.chatPanel:Find("frame/bottom/emoji")

	onButton(slot0_1, slot1_1, function ()
		local slot0
		slot0 = slot1_1.position

		slot0_1:emit(ChatRoomMediator.OPEN_EMOJI, Vector3(slot0.x, slot0.y, 0), function (slot0)
			slot0_1:sendMessage(string.gsub(ChatConst.EmojiCode, "code", slot0))
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	slot0_1:initFriends()
end

slot0_0.initFriends = function(slot0_1)
	slot0_1.friendItems = {}
	slot0_1.friendRect = slot0_1.friendView:GetComponent("LScrollRect")

	slot0_1.friendRect.onInitItem = function(slot0)
		slot0_1:initFriend(slot0)
	end

	slot0_1.friendRect.onUpdateItem = function(slot0, slot1)
		slot0_1:updateFriend(slot0, slot1)
	end

	slot0_1:sortFriend()
end

slot0_0.createFriendItem = function(slot0, slot1)
	local slot2_1, slot3_1
	slot2_1 = {
		tf = tf(slot1)
	}
	slot3_1 = slot2_1.tf
	slot3_1 = slot3_1:Find("name")
	slot2_1.nameTF = slot3_1:GetComponent(typeof(Text))
	slot3_1 = slot2_1.tf
	slot3_1 = slot3_1:Find("shipicon/icon")
	slot2_1.iconTF = slot3_1:GetComponent(typeof(Image))
	slot3_1 = slot2_1.tf
	slot2_1.circle = slot3_1:Find("shipicon/frame")
	slot3_1 = slot2_1.tf
	slot2_1.toggle = slot3_1:GetComponent(typeof(Toggle))
	slot3_1 = slot2_1.tf
	slot2_1.tipTF = slot3_1:Find("tip")
	slot3_1 = slot2_1.tf
	slot3_1 = slot3_1:Find("lv_bg/date")
	slot2_1.dateTF = slot3_1:GetComponent(typeof(Text))
	slot3_1 = slot2_1.tf
	slot2_1.onlineTF = slot3_1:Find("lv_bg/online")
	slot3_1 = slot2_1.tf
	slot3_1 = slot3_1:Find("lv_bg/Text")
	slot2_1.levelTF = slot3_1:GetComponent(typeof(Text))
	slot3_1 = slot0.friendVO

	slot2_1.update = function(slot0_2, slot1, slot2)
		local slot4, slot5_2
		slot0_2:clear()
		setActive(slot2_1.tipTF, false)

		slot0_2.friendVO = slot1
		slot2_1.nameTF.text = slot1.name
		slot2_1.levelTF.text = "LV." .. slot1.level
		slot4 = Ship.New({
			configId = slot1.icon,
			skin_id = slot1.skinId
		})

		assert(pg.ship_data_statistics[slot1.icon], "shipCfg is nil >> id ==" .. slot1.icon)
		LoadSpriteAsync("qicon/" .. slot4:getPainting(), function (slot0)
			if not slot0 then
				slot2_1.iconTF.sprite = GetSpriteFromAtlas("heroicon/unknown", "")
			else
				slot2_1.iconTF.sprite = slot0
			end
		end)

		slot5_2 = AttireFrame.attireFrameRes(slot1, slot1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot1.propose)

		PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot5_2, slot5_2, true, function (slot0)
			if slot0_2.circle then
				slot0.name = slot5_2
				findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

				setParent(slot0, slot0_2.circle, false)
			else
				PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot5_2, slot5_2, slot0)
			end
		end)

		if slot3_1.id == slot1.id and slot2_1.toggle.isOn == false then
			triggerToggle(slot2_1.tf, true)
		end

		setActive(slot0_2.onlineTF, slot1.online == Friend.ONLINE)
		setActive(slot2_1.dateTF, slot1.online == Friend.OFFLINE)

		slot2_1.dateTF.text = pg.TimeMgr.GetInstance():STimeDescC(slot1.preOnLineTime, "%Y/%m/%d")
	end

	slot2_1.clear = function(slot0)
		if slot0.circle.childCount > 0 then
			slot1 = slot0.circle:GetChild(0).gameObject

			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
		end
	end

	slot2_1.dispose = function(slot0)
		slot0:clear()
	end

	return slot2_1
end

slot0_0.updateFriend = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.friendItems[slot2]

	if not slot3 then
		slot0:initFriend(slot2)

		slot3 = slot0.friendItems[slot2]
	end

	slot3:update(slot0.friendVOs[slot1 + 1])
end

slot0_0.initFriend = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:createFriendItem(slot1)

	onToggle(slot0_1, slot2_1.tf, function (slot0)
		if slot0 and slot2_1.friendVO then
			slot0_1:openChatPanel(slot2_1.friendVO)

			slot0_1.contextData.friendVO = slot2_1.friendVO

			slot0_1:setFriendVO(slot2_1.friendVO)
			slot0_1:emit(ChatRoomMediator.CLEAR_UNREADCOUNT, slot2_1.friendVO.id)
		end
	end)

	slot0_1.friendItems[slot1] = slot2_1
end

slot0_0.updateFriendVO = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.friendVOs) do
		if slot6.id == slot1.id then
			slot0.friendVOs[slot5] = slot1

			break
		end
	end

	if slot1.id == slot0.friendVO.id then
		slot0.friendVO = slot1
	end

	slot0:sortFriend()
end

slot0_0.sortFriend = function(slot0_1)
	table.sort(slot0_1.friendVOs, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0.id == slot0_1.friendVO.id and 1 or 0
		slot3 = slot1.id == slot0_1.friendVO.id and 1 or 0

		if slot2 == slot3 then
			if slot0.online == slot1.online then
				if slot0.level == slot1.level then
					return slot0.id < slot1.id
				else
					return slot1.level < slot0.level
				end
			else
				return slot1.online < slot0.online
			end
		else
			return slot3 < slot2
		end
	end)
	slot0_1.friendRect:SetTotalCount(#slot0_1.friendVOs, -1)
end

slot0_0.openChatPanel = function(slot0_1, slot1)
	local slot3, slot4
	slot0_1.friendVO = slot1

	removeAllChildren(slot0_1.chatsContainer)

	slot3 = pairs
	slot4 = slot0_1.cacheMsgsVOs[slot1.id] or {}

	for slot6, slot7 in slot3(slot4) do
		slot0_1:appendMsg(slot7)
	end

	setText(slot0_1.chatPanelTitle, slot0_1.friendVO.name)
	setActive(slot0_1.chatPanel, true)
	onButton(slot0_1, slot0_1.sendBtn, function ()
		local slot0
		slot0 = getInputText(slot0_1.inputTF)

		setInputText(slot0_1.inputTF, "")
		slot0_1:sendMessage(slot0)
	end)
end

slot0_0.sendMessage = function(slot0, slot1)
	if slot1 == "" then
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_send_msg_null_tip"))

		return
	end

	slot0:emit(ChatRoomMediator.SEND_FRIEND_MSG, slot0.friendVO.id, slot1)
end

slot0_0.getPlayer = function(slot0, slot1)
	if slot1 == slot0.playerVO.id then
		return slot0.playerVO
	end

	for slot5, slot6 in ipairs(slot0.friendVOs) do
		if slot6.id == slot1 then
			return slot6
		end
	end
end

slot0_0.appendMsg = function(slot0, slot1)
	local slot5
	if slot1.playerId ~= slot0.playerVO.id and slot1.playerId ~= slot0.friendVO.id then
		return
	end

	slot0:emit(ChatRoomMediator.CLEAR_UNREADCOUNT, slot0.friendVO.id)

	slot2 = slot0.otherPopTpl
	slot3 = slot0:getPlayer(slot1.playerId)

	if slot1.playerId == slot0.playerVO.id then
		slot2 = slot0.selfPopTpl
		slot5 = Clone(slot0.playerVO)
		slot1.player = setmetatable(slot5, {
			__index = slot3
		})
		slot1.isSelf = true
	end

	ChatRoomBubble.New(cloneTplTo(slot2, slot0.chatsContainer)):update(slot1)
	scrollToBottom(slot0.chatsRect)
end

slot0_0.closeChatPanel = function(slot0)
	setActive(slot0.chatPanel, false)
end

slot0_0.willExit = function(slot0)
	slot4 = slot0._tf

	slot0:UnOverlayPanel(slot0.frame, slot4)
	eachChild(slot0.chatsContainer, function (slot0)
		local slot1
		slot1 = slot0:Find("face")

		if slot1.childCount > 0 then
			slot2 = slot1:GetChild(0).gameObject

			PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot2.name, slot2.name, slot2)
		end
	end)

	for slot4, slot5 in pairs(slot0.friendItems) do
		slot5:dispose()
	end
end

slot0_0.insertEmojiToInputText = function(slot0, slot1)
	setInputText(slot0.inputTF, getInputText(slot0.inputTF) .. string.gsub(ChatConst.EmojiIconCode, "code", slot1))
end

return slot0_0
