local slot0_0
slot0_0 = class("IslandFriendWhiteListPage", import(".IslandFriendListPage"))

slot0_0.getUIName = function(slot0)
	return "IslandFriendListUI4WhitList"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.titleTxt = slot0._tf:Find("tip/Text"):GetComponent(typeof(Text))

	slot0:InitTitle()
end

slot0_0.InitTitle = function(slot0)
	slot0.titleTxt.text = i18n("island_white_list_tip")
end

slot0_0.GetData = function(slot0, slot1)
	local slot2
	slot2 = getProxy(IslandProxy):GetIsland():GetAccessAgency():GetWhiteList()

	if #slot2 <= 0 then
		slot1(slot2)

		return
	end

	slot0:emit(IslandMediator.BATCH_GET_FRIEND, slot2, slot1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandBlackWhitListCard.New(slot1)

	onButton(slot0_1, slot2_1.removeBtn, function ()
		slot0_1:emit(IslandMediator.REMOVE_WHITE_LIST, slot2_1.player.id)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

return slot0_0
