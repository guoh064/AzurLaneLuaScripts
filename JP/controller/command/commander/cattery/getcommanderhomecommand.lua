slot0 = class("GetCommanderHomeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(CommanderProxy)

	if slot3_1:GetCommanderHome() then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(25026, {
		type = 0
	}, 25027, function (slot0)
		slot3_1:AddCommanderHome(CommanderHome.New(slot0))

		for slot5, slot6 in ipairs(slot0.slots) do
			if slot6.commander_id ~= 0 and slot6.commander_level and slot6.commander_level ~= 0 and slot6.commander_exp then
				slot0_1:UpdateCommanderLevelAndExp(slot6.commander_id, slot6.commander_level, slot6.commander_exp)
			end
		end
	end)
end

slot0.UpdateCommanderLevelAndExp = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = getProxy(CommanderProxy)
	slot5 = slot4:getCommanderById(slot1)

	if slot5 then
		slot5:UpdateLevelAndExp(slot2, slot3)
		slot4:updateCommander(slot5)
	end
end

return slot0
