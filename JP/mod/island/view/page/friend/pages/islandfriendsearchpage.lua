local slot0_0, slot1_0
slot0_0 = class("IslandFriendSearchPage", import(".IslandFriendListPage"))
slot1_0 = 10

slot0_0.getUIName = function(slot0)
	return "IslandFriendSearchUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.idTxt = slot0._tf:Find("top/id/Text"):GetComponent(typeof(Text))
	slot0.copyBtn = slot0._tf:Find("top/id/copy")
	slot0.saerchBtn = slot0._tf:Find("top/search/copy")
	slot0.refreshBtn = slot0._tf:Find("top/refresh")
	slot0.searchBar = slot0._tf:Find("top/search/input")
	slot0.displays = {}

	setText(slot0._tf:Find("top/id/copy/Text"), i18n("island_btn_label_copy"))
	setText(slot0._tf:Find("top/search/copy/Text"), i18n("island_search"))
	setText(slot0._tf:Find("top/search/input/Text"), i18n("island_input_my_id"))
	setText(slot0._tf:Find("top/id/label"), i18n("island_my_id"))
	setText(slot0._tf:Find("top/refresh/Text"), i18n("island_visit_set_refresh"))

	slot0.requestFriendBox = IslandRequestFriendBox.New(slot0._tf, slot0.event)
end

slot0_0.OnSearch = function(slot0, slot1)
	if not slot1.list then
		return
	end

	slot0.displays = slot1.list

	slot0:InitList()
end

slot0_0.CreateCard = function(slot0, slot1)
	return IslandFriendSearchCard.New(slot1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot0_0.super.OnInitItem(slot0_1, slot1)

	slot2_1 = slot0_1.cards[slot1]

	onButton(slot0_1, slot2_1.addBtn, function ()
		slot0_1.requestFriendBox:ExecuteAction("Show", slot2_1.player.id)
	end, SFX_PANEL)
end

slot0_0.InitMoreBtns = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.whiteBtn, function ()
		slot0_1:emit(IslandMediator.ADD_WHITE_LIST, slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.blackBtn, function ()
		slot0_1:emit(IslandMediator.ADD_BLACK_LIST, slot1_1.id)
	end, SFX_PANEL)
end

slot0_0.GetData = function(slot0, slot1)
	slot1(slot0.displays)
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)

	slot0_1.player = getProxy(PlayerProxy):getRawData()
	slot0_1.idTxt.text = slot0_1.player.id

	onButton(slot0_1, slot0_1.copyBtn, function ()
		UniPasteBoard.SetClipBoardString(slot0_1.player.id)
		pg.TipsMgr.GetInstance():ShowTips(i18n("friend_id_copy_ok"))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.saerchBtn, function ()
		local slot0, slot1
		slot0 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot0_1.waitTimer and slot0_1.waitTimer - slot0 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_searchFriend_wait_time", slot0_1.waitTimer - slot0))

			return
		end

		slot0_1.waitTimer = slot0 + slot1_0
		slot1 = getInputText(slot0_1.searchBar)

		if not slot1 or slot1 == "" then
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_inpout_key_tip"))

			return
		end

		slot0_1:emit(IslandMediator.SEARCH_FRIEND, SearchFriendCommand.SEARCH_TYPE_FRIEND, slot1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot0
		slot0 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot0_1.waitTimer and slot0_1.waitTimer - slot0 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("friend_searchFriend_wait_time", slot0_1.waitTimer - slot0))

			return
		end

		slot0_1.waitTimer = slot0 + slot1_0

		slot0_1:emit(IslandMediator.SEARCH_FRIEND, SearchFriendCommand.SEARCH_TYPE_LIST, "")
	end, SFX_PANEL)
	slot0_1:emit(IslandMediator.SEARCH_FRIEND, SearchFriendCommand.SEARCH_TYPE_LIST, "")
end

slot0_0.HideRequestBox = function(slot0)
	slot0.requestFriendBox:ExecuteAction("Hide")
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.requestFriendBox then
		slot0.requestFriendBox:Destroy()

		slot0.requestFriendBox = nil
	end
end

return slot0_0
