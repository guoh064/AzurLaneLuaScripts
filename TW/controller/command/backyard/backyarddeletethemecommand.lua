slot0 = class("BackYardDeleteThemeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(DormProxy)

	if not slot3_1:getThemeById(slot2_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_no_exist"))

		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(19022, {
		id = slot2_1
	}, 19023, function (slot0)
		if slot0.result == 0 then
			slot3_1:deleteTheme(slot2_1)
			slot0_1:sendNotification(GAME.DELETE_BACKYARD_THEME_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("backayrd_theme_delete_sucess"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("backayrd_theme_delete_erro"))
		end
	end)
end

return slot0
