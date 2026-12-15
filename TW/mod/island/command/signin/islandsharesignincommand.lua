slot0 = class("IslandShareSignInCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot4_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot4_1 = getProxy(IslandProxy):GetIsland():GetAccessAgency()
	slot7_1 = {}
	slot8_1 = {}

	if not slot4_1:HasOpenFlag(IslandConst.OPEN_SIGNIN) then
		table.insert(slot7_1, IslandConst.OPEN_SIGNIN)
	else
		table.insert(slot8_1, IslandConst.OPEN_SIGNIN)
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(21002, {
		open_flag = slot7_1,
		close_flag = slot8_1
	}, 21003, function (slot0)
		if slot0.result == 0 then
			for slot4, slot5 in ipairs(slot7_1) do
				slot4_1:AddOpenFlag(IslandConst.OPEN_SIGNIN)
			end

			for slot4, slot5 in ipairs(slot8_1) do
				slot4_1:RemoveOpenFlag(IslandConst.OPEN_SIGNIN)
			end

			slot0_1:sendNotification(GAME.ISLAND_SIGN_SHARE_SIGNIN_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_share_gift_success"))
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandShareSignIn())
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
