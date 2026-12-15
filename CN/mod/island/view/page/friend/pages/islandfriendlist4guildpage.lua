slot0 = class("IslandFriendList4GuildPage", import(".IslandFriendListPage"))

slot0.GetData = function(slot0, slot1_1)
	local slot2, slot4, slot3_1
	slot2 = getProxy(GuildProxy):getRawData()

	if slot2 then
		slot3_1 = slot2:getSortMemberWithoutSelf()

		if not slot3_1 then
			slot3_1 = {}
		end
	end

	if #slot3_1 <= 0 then
		return slot1_1({})
	end

	slot4 = {}

	for slot8, slot9 in pairs(slot3_1) do
		table.insert(slot4, slot9.id)
	end

	slot0:emit(IslandMediator.GET_GIFT_TAG, slot4, function ()
		slot1_1(slot3_1)
	end)
end

return slot0
