slot0 = class("GetDormThemeListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = 0
	slot4_1 = nil

	if slot2 and type(slot2) == "table" then
		slot4_1 = slot2.callback
	else
		slot3_1 = slot2 or 0
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(19018, {
		id = slot3_1
	}, 19019, function (slot0)
		local slot1
		slot1 = getProxy(DormProxy)

		if slot3_1 == 0 then
			slot1:initThemes(slot0.theme_list or {})
		else
			for slot5, slot6 in ipairs(slot0.theme_list) do
				slot1:updateTheme(slot6)
			end
		end

		slot0_1:sendNotification(GAME.GET_DORMTHEME_DONE)

		if slot4_1 then
			slot4_1()
		end
	end)
end

return slot0
