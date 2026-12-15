local slot0_0
slot0_0 = class("SearchFriendCommand", pm.SimpleCommand)
slot0_0.SEARCH_TYPE_LIST = 1
slot0_0.SEARCH_TYPE_RESUME = 2
slot0_0.SEARCH_TYPE_FRIEND = 3

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4 = slot2.keyword
	slot4 = slot4 and string.gsub(slot4, "^%s*(.-)%s*$", "%1")
	slot5 = nil
	slot5 = tonumber(slot4) and 0 or 1

	if slot3_1 == slot0_0.SEARCH_TYPE_LIST then
		slot6 = pg.ConnectionMgr.GetInstance()

		slot6:Send(50014, {
			type = 0
		}, 50015, function (slot0)
			local slot1
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.player_list) do
				table.insert(slot1, Friend.New(slot6))
			end

			slot0_1:sendNotification(GAME.FRIEND_SEARCH_DONE, {
				type = slot3_1,
				list = slot1
			})
		end)
	elseif slot3_1 == slot0_0.SEARCH_TYPE_RESUME or slot3_1 == slot0_0.SEARCH_TYPE_FRIEND then
		slot6 = pg.ConnectionMgr.GetInstance()

		slot6:Send(50001, {
			type = slot5,
			keyword = tostring(slot4)
		}, 50002, function (slot0)
			local slot1
			slot1 = {}

			if slot0.result == 0 then
				table.insert(slot1, Friend.New(slot0.player))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("friend_searchFriend_noPlayer"))
			end

			slot0_1:sendNotification(GAME.FRIEND_SEARCH_DONE, {
				type = slot3_1,
				list = slot1
			})
		end)
	end
end

return slot0_0
