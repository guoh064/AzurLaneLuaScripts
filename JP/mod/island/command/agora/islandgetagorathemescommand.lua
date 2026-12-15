slot0 = class("IslandGetAgoraThemesCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = getProxy(IslandProxy):GetIsland()

	if slot4_1:GetAgoraAgency():IsUpdateThemes() then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(21321, {
		id = slot4_1.id
	}, 21322, function (slot0)
		local slot1
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.theme_list) do
			table.insert(slot1, IslandTheme.New(slot6))
		end

		slot4_1:GetAgoraAgency():SetThemes(slot1)

		if slot3_1 then
			slot3_1()
		end

		slot0_1:sendNotification(GAME.ISLAND_GET_AGORA_THEME_DONE)
	end)
end

return slot0
