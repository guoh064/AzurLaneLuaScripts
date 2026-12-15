slot0 = class("NewEducateUpgradeEntryCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot4_1
	slot2 = slot1:getBody()
	slot4_1 = slot2.entryId
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(29122, {
		id = slot2.id,
		affixid = slot4_1
	}, 29123, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			slot1 = getProxy(NewEducateProxy):GetCurChar():GetFSM()

			slot1:GetPriorityState():MarkFinish()
			slot1:CheckPriorityStystem()

			slot3 = NewEducateDropHelper.HandleDrops(slot0.drop)

			slot0_1:sendNotification(GAME.NEW_EDUCATE_UPGRADE_ENTRY_DONE, {
				entryId = slot4_1,
				drops = slot3
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_UpgradeEntry_Error: " .. slot0.result)
		end
	end)
end

return slot0
