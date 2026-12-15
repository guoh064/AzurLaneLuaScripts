slot0 = class("AtelierRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1.body
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(26051, {
		act_id = slot2_1
	}, 26052, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy):getActivityById(slot2_1)

			slot1:InitItems(slot0.items)
			slot1:InitFormulaUseCounts(slot0.recipes)
			slot1:UpdateBuffSlots(slot0.slots)
			getProxy(ActivityProxy):updateActivity(slot1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
