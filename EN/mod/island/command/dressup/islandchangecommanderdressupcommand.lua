slot0 = class("IslandChangeCommanderDressupCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.dress_List
	slot5_1 = slot2.color_list
	slot6_1 = slot2.callback
	slot7_1 = slot2.hideTip
	slot8_1 = getProxy(IslandProxy)
	slot8_1 = slot8_1:GetIsland()
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(21626, {
		island_id = slot2.island_id,
		dress_list = slot4_1,
		color_list = slot5_1
	}, 21627, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = slot8_1:GetDressUpAgency()

			slot1:ChangeCapState(slot0.cap_list)

			for slot5, slot6 in ipairs(slot5_1) do
				slot1:ChangeDressColor(slot6)
			end

			slot1:ChangeDress(slot4_1)
			slot8_1:DispatchEvent(IslandDressUpAgency.CHANGE_PLAYER_DRESS, slot4_1, slot5_1)
			slot0_1:sendNotification(GAME.ISLAND_CHANGE_COMMANDER_DRESS_DONE)

			if not slot7_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_dress_save1"))
			end

			existCall(slot6_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			existCall(slot6_1)
		end
	end)
end

return slot0
