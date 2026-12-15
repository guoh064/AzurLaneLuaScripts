local slot0_0
slot0_0 = class("IslandFriendRequestPage", import(".IslandFriendListPage"))

slot0_0.getUIName = function(slot0)
	return "IslandFriendRequestUI"
end

slot0_0.CreateCard = function(slot0, slot1)
	return IslandFriendRequestCard.New(slot1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot0_0.super.OnInitItem(slot0_1, slot1)

	slot2_1 = slot0_1.cards[slot1]

	onButton(slot0_1, slot2_1.agreeBtn, function ()
		slot0_1:emit(IslandMediator.ACCEPT_REQUEST, slot2_1.player.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.refuseBtn, function ()
		slot0_1:emit(IslandMediator.REFUSE_REQUEST, slot2_1.player.id, false)
	end, SFX_PANEL)
end

slot0_0.GetData = function(slot0, slot1)
	local slot2
	slot2 = getProxy(NotificationProxy):getRequests()

	if #slot2 <= 0 then
		return slot1({})
	end

	slot1(slot2)
end

return slot0_0
