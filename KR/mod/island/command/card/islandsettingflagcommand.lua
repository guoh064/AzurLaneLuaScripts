slot0 = class("IslandSettingFlagCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot6, slot4_1, slot5_1
	slot4_1 = getProxy(IslandProxy):GetIsland():GetSettingsAgency()
	slot5_1 = {}

	for slot9, slot10 in ipairs(slot1:getBody().flags) do
		if slot4_1:GetFlagByType(slot10.type) ~= slot10.flag then
			table.insert(slot5_1, slot10)
		end
	end

	if #slot5_1 == 0 then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21332, {
		flag_list = slot5_1
	}, 21333, function (slot0)
		if slot0.result == 0 then
			slot4_1:SetFlags(slot5_1)
			slot0_1:sendNotification(GAME.ISLAND_SETTING_FLAG_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
