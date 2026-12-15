local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0_0 = class("IslandFriendPage", import("...base.IslandBasePage"))
slot0_0.EVENT_MSG = "IslandFriendPage:EVENT_MSG"
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = 8

slot9_0 = function(slot0)
	return ({
		i18n("island_friend"),
		i18n("island_guild"),
		i18n("island_code"),
		i18n("island_search"),
		i18n("island_request"),
		i18n("island_whiteList"),
		i18n("island_blackList"),
		i18n("island_settings")
	})[slot0]
end

slot10_0 = function(slot0)
	return ({
		"tag_friend",
		"tag_guild",
		"tag_code",
		"tag_search",
		"tag_request",
		"tag_white",
		"tag_black",
		"tag_settings"
	})[slot0]
end

slot0_0.getUIName = function(slot0)
	return "IslandFriendUI"
end

slot0_0.OnLoaded = function(slot0)
	local slot1
	slot0.backBtn = slot0._tf:Find("adapt/top/back")
	slot0.giftTipTxt = slot0._tf:Find("adapt/top/gift_tip/Text"):GetComponent(typeof(Text))
	slot0.uiToggleList = UIItemList.New(slot0._tf:Find("adapt/toggles/content"), slot0._tf:Find("adapt/toggles/content/tpl"))
	slot1 = slot0._tf
	slot0.mainTr = slot1:Find("adapt/main")
	slot0.pages = {
		[slot1_0] = IslandFriendListPage.New(slot0.mainTr, slot0.event),
		[slot2_0] = IslandFriendList4GuildPage.New(slot0.mainTr, slot0.event),
		[slot3_0] = IslandFriendCodePage.New(slot0.mainTr, slot0.event),
		[slot4_0] = IslandFriendSearchPage.New(slot0.mainTr, slot0.event),
		[slot5_0] = IslandFriendRequestPage.New(slot0.mainTr, slot0.event),
		[slot6_0] = IslandFriendWhiteListPage.New(slot0.mainTr, slot0.event),
		[slot7_0] = IslandFriendBlackListPage.New(slot0.mainTr, slot0.event),
		[slot8_0] = IslandFriendSettingPage.New(slot0.mainTr, slot0.event)
	}

	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_btn_label_visit"))
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.FRIEND_SEARCH_DONE, slot0.OnSearch)
	slot0:AddListener(GAME.ISLAND_REFRESH_INVITECODE_DONE, slot0.OnRefreshInviteCode)
	slot0:AddListener(GAME.ISLAND_ACCESS_OP_DONE, slot0.OnAccessOp)
	slot0:AddListener(GAME.FRIEND_DELETE_DONE, slot0.OnDelFriend)
	slot0:AddListener(slot0_0.EVENT_MSG, slot0.OnShowMsg)
	slot0:AddListener(IslandSignInAgency.OTHER_FETCH_CNT_UPDATE, slot0.OnOtherFetchCntUpdate)
	slot0:AddListener(NotificationProxy.FRIEND_REQUEST_REMOVED, slot0.OnRequestChange)
	slot0:AddListener(NotificationProxy.FRIEND_REQUEST_ADDED, slot0.OnRequestChange)
	slot0:AddListener(GAME.FRIEND_SEND_REQUEST_DONE, slot0.OnAddFriendDone)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.FRIEND_SEARCH_DONE, slot0.OnSearch)
	slot0:RemoveListener(GAME.ISLAND_REFRESH_INVITECODE_DONE, slot0.OnRefreshInviteCode)
	slot0:RemoveListener(GAME.ISLAND_ACCESS_OP_DONE, slot0.OnAccessOp)
	slot0:RemoveListener(GAME.FRIEND_DELETE_DONE, slot0.OnDelFriend)
	slot0:RemoveListener(slot0_0.EVENT_MSG, slot0.OnShowMsg)
	slot0:RemoveListener(IslandSignInAgency.OTHER_FETCH_CNT_UPDATE, slot0.OnOtherFetchCntUpdate)
	slot0:RemoveListener(NotificationProxy.FRIEND_REQUEST_REMOVED, slot0.OnRequestChange)
	slot0:RemoveListener(NotificationProxy.FRIEND_REQUEST_ADDED, slot0.OnRequestChange)
	slot0:RemoveListener(GAME.FRIEND_SEND_REQUEST_DONE, slot0.OnAddFriendDone)
end

slot0_0.OnAddFriendDone = function(slot0)
	local slot1
	slot1 = slot0.pages[slot4_0]

	if slot1 and slot1:GetLoaded() and slot1:isShowing() then
		slot1:HideRequestBox()
	end
end

slot0_0.OnRequestChange = function(slot0)
	local slot1
	slot1 = slot0.pages[slot5_0]

	if slot1 and slot1:GetLoaded() and slot1:isShowing() then
		slot1:Flush()
	end

	slot0:UpdateTip()
end

slot0_0.OnOtherFetchCntUpdate = function(slot0)
	slot0:UpdateGiftTxt()
end

slot0_0.OnDelFriend = function(slot0)
	local slot1
	slot1 = slot0.pages[slot1_0]

	if slot1 and slot1:GetLoaded() and slot1:isShowing() then
		slot1:Flush()
	end
end

slot0_0.OnAccessOp = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.pages[slot6_0]

	if slot1 and slot1:GetLoaded() and slot1:isShowing() then
		slot1:Flush()
	end

	slot2 = slot0.pages[slot7_0]

	if slot2 and slot2:GetLoaded() and slot2:isShowing() then
		slot2:Flush()
	end

	slot3 = slot0.pages[slot4_0]

	if slot3 and slot3:GetLoaded() and slot3:isShowing() then
		slot3:Flush()
	end
end

slot0_0.OnRefreshInviteCode = function(slot0)
	local slot1
	slot1 = slot0.pages[slot8_0]

	if slot1 and slot1:GetLoaded() and slot1:isShowing() then
		slot1:OnRefreshInviteCode()
	end
end

slot0_0.OnSearch = function(slot0, slot1)
	local slot2
	slot2 = slot0.pages[slot4_0]

	if slot2 and slot2:GetLoaded() and slot2:isShowing() then
		slot2:OnSearch(slot1)
	end
end

slot0_0.OnShowMsg = function(slot0, slot1)
	slot0:ShowMsgBox({
		content = slot1,
		type = IslandMsgBox.TYPE_WHITOUT_BTN
	})
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("adapt/top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_friends.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.toggles = {}

	slot0_1.uiToggleList:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1:SwitchPage(slot1_2 + 1)
				end
			end, SF_PANEL)
			setText(slot2:Find("unsel"), slot9_0(slot1_2 + 1))
			setText(slot2:Find("sel/content/Text"), slot9_0(slot1_2 + 1))
			setImageSprite(slot2:Find("sel/content/Image"), GetSpriteFromAtlas("ui/IslandFriendUI_atlas", slot10_0(slot1_2 + 1)), true)
			table.insert(slot0_1.toggles, slot2)
		end
	end)
	slot0_1.uiToggleList:align(#slot0_1.pages)
	slot0_1:UpdateTip()
end

slot0_0.UpdateTip = function(slot0)
	setActive(slot0.toggles[slot5_0]:Find("tip"), getProxy(NotificationProxy):getRequestCount() > 0)
end

slot0_0.SwitchPage = function(slot0, slot1)
	if slot0.page then
		slot0.page:ExecuteAction("Hide")

		slot0.page = nil
	end

	slot2 = slot0.pages[slot1]

	slot2:ExecuteAction("Show")

	slot0.page = slot2
end

slot0_0.OnShow = function(slot0)
	slot0:UpdateGiftTxt()
	triggerToggle(slot0.toggles[slot1_0], true)
	slot0:BlurPanel()
end

slot0_0.UpdateGiftTxt = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland():GetSignInAgency()
	slot0.giftTipTxt.text = i18n("island_git_cnt_tip") .. slot1:GetLeftOtherFetchCnt() .. "/" .. slot1:GetMaxOtheFetchcnt()
end

slot0_0.OnHide = function(slot0)
	slot0:UnBlurPanel()
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnDestroy = function(slot0)
	slot0:UnBlurPanel()

	for slot4, slot5 in ipairs(slot0.pages) do
		slot5:Destroy()
	end

	slot0.pages = nil
end

return slot0_0
