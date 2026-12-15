slot0 = class("PlayRoomInfoScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "IslandPlayRoomInfoUI"
end

slot0.init = function(slot0_1)
	local slot2
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:OnClickCloseBtn()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiViewerBtn, function ()
		slot0_1:emit(PlayRoomInfoMediator.ON_CLICK_VIEWER)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiReadyBtn, function ()
		slot0_1:emit(PlayRoomInfoMediator.ON_CLICK_READY, {
			arg = 1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCancelReadyBtn, function ()
		slot0_1:emit(PlayRoomInfoMediator.ON_CLICK_READY, {
			arg = 0
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiStartBtn, function ()
		local slot0
		if not PlayRoomTools.CanStartGame() then
			return
		end

		slot0 = {}

		if not PlayRoomTools.IsPlayerFull() then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("island_bar_quick_addbot"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(PlayRoomInfoMediator.ON_CLICK_START_GAME)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiRoomSwitchBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("play_room_switch_tip"),
			onYes = function ()
				slot0_1:emit(PlayRoomInfoMediator.ON_SWITCH_ROOM_TYPE)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSenderPanel, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = PlayRoomNotificationLayer,
			mediator = PlayRoomNotificationMediator,
			data = {
				inRoom = true
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiAcceptBtn, function ()
		slot0_1:emit(PlayRoomInfoMediator.ON_MATCH_CLICK_READY, {
			arg = 1
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCopyBtn, function ()
		UniPasteBoard.SetClipBoardString(slot0_1.playRoomProxy:GetRoomData().teamList[1])
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_id_copy_ok"))
	end, SFX_PANEL)

	slot0_1.playerItemList = {}
	slot2 = getProxy(PlayRoomProxy):GetRoomData()

	if slot2 then
		for slot6 = 1, PlayRoomTools.GetMaxTeamCnt(slot2.gameType) do
			slot0_1.playerItemList[slot6] = PlayRoomInfoPlayerItem.New(Object.Instantiate(slot0_1.uiPlayerItem, slot0_1.uiPlayerPanel), slot0_1)
		end
	end

	setText(slot0_1.uiReadyText, i18n("match_ui_room_ready1"))
	setText(slot0_1.uiCancelReadyText, i18n("match_ui_room_ready2"))
	setText(slot0_1.uiStartText, i18n("match_ui_room_startgame"))
	setText(slot0_1.uiAcceptText, i18n("match_ui_accept"))
	setText(slot0_1.uiMatchText, i18n("match_ui_matching"))
	setText(slot0_1.uiLoadText, i18n("match_ui_matching_loading"))
end

slot0.InitData = function(slot0)
	slot0.sceneRoomType = slot0.contextData.sceneRoomType
end

slot0.didEnter = function(slot0)
	slot0.playRoomProxy = getProxy(PlayRoomProxy)

	if slot0.playRoomProxy:GetRoomData() == nil then
		slot0.uiCloseBtn.onClick:Invoke()

		return
	end

	slot0:InitUIDisplay()

	if slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.CustomRoom then
		slot0:RefreshUI()
	elseif slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.MatchInfoRoom then
		slot0:RefreshMatchInfoUI()
	else
		slot0:RefreshLoadInfoUI()
	end

	slot0:RefreshMessage()
end

slot0.InitUIDisplay = function(slot0)
	local slot1
	slot1 = slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.CustomRoom

	setActive(slot0.uiImage_2, slot1)
	setActive(slot0.uiAcceptPanel, not slot1)
	setActive(slot0.uiSenderPanel, slot1)
	setActive(slot0.uiBtnList, slot1)
	setActive(slot0.uiViewerBtn, false)
	setActive(slot0.uiloadPanel, false)

	slot0.isLoading = false

	if slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.CustomRoom then
		-- Nothing
	elseif slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.MatchInfoRoom then
		setText(slot0.uiTitleText, i18n("match_ui_point_match"))
	end
end

slot0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.playerItemList) do
		slot5:willExit()
	end

	slot0.playerItemList = nil

	slot0:StopLeanTween()
	slot0:StopLoadLeanTween()
end

slot0.RefreshUI = function(slot0)
	local slot2, slot7, slot8, slot10, slot13
	slot2 = slot0.playRoomProxy:GetRoomData()
	slot4 = slot2.playerDataList
	slot5 = slot2.teamList
	slot6 = PlayRoomTools.GetHostID()

	if slot2.roomType == PlayRoomConst.PLAY_ROOM_TYPE.PERSON then
		setText(slot0.uiTitleText, i18n("match_ui_room_filter6"))
	else
		setText(slot0.uiTitleText, i18n("match_ui_room_filter5"))
	end

	setText(slot0.uiIdText, slot6)
	setText(slot0.uiViewerText, i18n("play_room_viewer_tip", #slot2.viewerList, PlayRoomTools.GetMaxViewerCnt(slot2.gameType)))

	slot7 = getProxy(PlayerProxy):getPlayerId()
	slot8 = slot6 == slot7

	setActive(slot0.uiStartBtn, slot8)
	setActive(slot0.uiRoomSwitchBtn, slot8)

	slot9 = PlayRoomTools.IsViewer()

	setActive(slot0.uiBtnList, not slot9)

	if not slot9 then
		slot10 = table.contains(slot2.readyList, slot7)
		slot13 = not slot10 and not slot8

		setActive(slot0.uiReadyBtn, slot13)
		setActive(slot0.uiCancelReadyBtn, slot10 and not slot8)
	end

	slot0:RefreshPlayerList()
	setGray(slot0.uiStartBtn, not PlayRoomTools.CanStartGame(), true)
end

slot0.RefreshPlayerList = function(slot0)
	local slot2, slot3
	slot2 = slot0.playRoomProxy:GetRoomData()
	slot3 = slot2.teamPosList
	slot4 = getProxy(PlayerProxy):getPlayerId()

	for slot8, slot9 in ipairs(slot0.playerItemList) do
		if slot3[slot8] then
			slot9:didEnter(slot2.playerDataList[slot3[slot8][1]], PlayRoomTools.GetHostID(), slot0.sceneRoomType, table.contains(slot2.readyList, slot4))
		end
	end
end

slot0.OnClickCloseBtn = function(slot0)
	if slot0.isLoading then
		return
	end

	if slot0.sceneRoomType == IslandCheaterTavernConst.SceneRoomType.MatchInfoRoom then
		slot0:emit(PlayRoomInfoMediator.ON_MATCH_CLICK_READY, {
			arg = 0
		})
	end

	slot0:emit(PlayRoomInfoMediator.ON_CLICK_CLOSE, {
		sceneRoomType = slot0.sceneRoomType
	})
end

slot0.closeView = function(slot0)
	slot0.contextData.onClose()
end

slot0.RefreshMatchInfoUI = function(slot0)
	local slot2
	slot0:RefreshMatchInfoPlayerList()

	slot2 = slot0.playRoomProxy:GetMatchRoomData()

	if not slot2 then
		return
	end

	if table.contains(slot2.readyList, getProxy(PlayerProxy):getPlayerId()) then
		slot0:StopLeanTween()
		slot0:ShowTimePanel(false)
	else
		slot0:ShowTimePanel(true)
		slot0:StartLeanTween(pg.TimeMgr.GetInstance():GetServerTime(), slot0.playRoomProxy:GetMatchRoomData().endTimestamp)
	end

	setActive(slot0.uiRoomSwitchBtn, false)
end

slot0.RefreshMatchInfoPlayerList = function(slot0)
	local slot2
	slot2 = slot0.playRoomProxy:GetMatchRoomData()

	if not slot2 then
		return
	end

	slot3 = slot2.teamPosList
	slot4 = getProxy(PlayerProxy):getPlayerId()

	for slot8, slot9 in ipairs(slot0.playerItemList) do
		slot9:didEnter(slot2.playerDataList[slot3[slot8][1]], nil, slot0.sceneRoomType, table.contains(slot2.readyList, slot4))
	end
end

slot0.StartLeanTween = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1:StopLeanTween()

	if slot2_1 <= slot1 then
		return
	end

	slot3 = LeanTween.value(slot0_1._go, (slot2_1 - slot1) / pg.gameset.match_refuseCD.key_value, 0, slot2_1 - slot1)
	slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
		local slot2
		slot0_1.uiSlider.value = slot0
		slot2 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot0_1.uiTimeText, string.format("%02d:%02d", math.floor(slot2 / 60), slot2 % 60))
	end))

	slot3:setOnComplete(System.Action(function ()
		slot0_1:OnClickCloseBtn()
		slot0_1:StopLeanTween()
	end))
end

slot0.StopLeanTween = function(slot0)
	LeanTween.cancel(slot0._go)
end

slot0.StartLoadLeanTween = function(slot0_1, slot1)
	local slot2
	slot0_1:StopLoadLeanTween()

	slot2 = LeanTween.value(slot0_1._go, 0, 1, slot1)
	slot2 = slot2:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.uiLoadSlider.value = slot0

		for slot4, slot5 in ipairs(slot0_1.playerItemList) do
			slot5:RefreshSelfLoad(slot0 * 100)
		end
	end))

	slot2:setOnComplete(System.Action(function ()
		slot0_1:StopLoadLeanTween()
	end))
end

slot0.StopLoadLeanTween = function(slot0)
	LeanTween.cancel(slot0._go)
end

slot0.ShowTimePanel = function(slot0, slot1)
	setActive(slot0.uiAcceptPanel, slot1)
end

slot0.RefreshLoadInfoUI = function(slot0)
	local slot2
	slot2 = slot0.playRoomProxy:GetGameLoadData()

	if not slot2 then
		return
	end

	slot3 = slot2.teamPosList
	slot5 = table.contains(slot2.readyList, getProxy(PlayerProxy):getPlayerId())

	for slot9, slot10 in ipairs(slot0.playerItemList) do
		slot11 = slot3[slot9][1]

		slot10:didEnter(slot2.playerDataList[slot11], nil, slot0.sceneRoomType, slot5, slot2.loadList[slot11])
	end

	setActive(slot0.uiSenderPanel, false)
	setActive(slot0.uiBtnList, false)
	slot0:StartLoadLeanTween(2)
end

slot0.EnterLoadInfoUI = function(slot0)
	slot0.uiLoadSlider.value = 0

	setActive(slot0.uiloadPanel, true)

	slot0.isLoading = true

	slot0:RefreshLoadInfoUI()
end

slot0.RefreshMessage = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot7
	slot0:GetMessages()

	slot1 = slot0.displays

	setActive(slot0.uiChatItemGo, #slot1 > 0)

	if #slot1 <= 0 then
		return
	end

	slot2 = slot1[#slot1]
	slot0.uiChannelImage.sprite = GetSpriteFromAtlas("channel", ChatConst.GetChannelSprite(slot2.type) .. "_mel")
	slot3 = slot0.uiChatText:GetComponent("RichText")

	if slot2.type == ChatConst.ChannelPublic then
		slot3.supportRichText = true

		ChatProxy.InjectPublic(slot3, slot2, true)
	elseif slot2:IsWorldBossNotify() then
		slot3.supportRichText = true
		slot4 = slot2.args.playerName
		slot5 = slot2.args.bossName
		slot7 = GetPerceptualSize(slot4 .. slot5) - 18

		if slot7 > 0 then
			slot5 = shortenString(slot5, GetPerceptualSize(slot5) - slot7)
		end

		slot3.text = i18n("ad_4", slot2.args.supportType, slot4, slot5, slot2.args.level)
	else
		slot3.supportRichText = slot2.emojiId ~= nil
		slot3.text = slot0:MatchEmoji(slot3, slot2)
	end
end

slot0.MatchEmoji = function(slot0, slot1, slot2)
	local slot4, slot6
	slot3 = false
	slot4 = slot2.player.name .. ": " .. slot2.content
	slot5 = false
	slot6 = string.gmatch(slot4, ChatConst.EmojiIconCodeMatch)

	for slot10 in slot6, nil, nil do
		if table.contains(pg.emoji_small_template.all, tonumber(slot10)) then
			slot5 = true

			slot1:AddSprite(slot10, LoadSprite("emoji/" .. pg.emoji_small_template[tonumber(slot10)].pic .. "_small", nil))
		end
	end

	if not slot2.emojiId then
		slot4 = slot5 and shortenString(slot4, 16) or shortenString(slot4, 20)
	end

	return string.gsub(slot4, ChatConst.EmojiIconCodeMatch, function (slot0)
		if table.contains(pg.emoji_small_template.all, tonumber(slot0)) then
			return string.format("<icon name=%s w=0.7 h=0.7/>", slot0)
		end
	end)
end

slot0.GetMessages = function(slot0_1)
	local slot2, slot3, slot5
	slot0_1.displays = {}

	_.each(getProxy(ChatProxy):getRawData(), function (slot0)
		slot0_1:InsertMsg(slot0_1.displays, slot0)
	end)

	slot2 = getProxy(GuildProxy)

	if slot2:getRawData() then
		_.each(slot2:getChatMsgs(), function (slot0)
			slot0_1:InsertMsg(slot0_1.displays, slot0)
		end)
	end

	slot3 = getProxy(FriendProxy)

	_.each(slot3:getCacheMsgList(), function (slot0)
		slot0_1:InsertMsg(slot0_1.displays, slot0)
	end)

	slot5 = getProxy(PlayRoomProxy)

	_.each(slot5:GetChatMsgs(), function (slot0)
		slot0_1:InsertMsg(slot0_1.displays, slot0)
	end)
	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot0.timestamp < slot1.timestamp
	end)
end

slot0.InsertMsg = function(slot0, slot1, slot2)
	if getProxy(FriendProxy):isInBlackList(slot2.playerId) then
		return
	end

	if slot2.player and slot2.content then
		table.insert(slot1, slot2)
	end
end

slot0.onBackPressed = function(slot0)
	slot0:OnClickCloseBtn()
end

return slot0
