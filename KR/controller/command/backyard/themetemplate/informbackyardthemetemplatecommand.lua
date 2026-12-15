slot0 = class("InformBackYardThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot10, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.playerName

	if getProxy(PlayerProxy):getRawData().level < 20 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("inform_level_limit"))

		return
	end

	slot5_1 = slot2.uid
	slot6_1 = slot2.tid
	slot7 = 0

	for slot11, slot12 in ipairs(slot2.content) do
		slot7 = slot12 + slot7
	end

	slot8 = getProxy(DormProxy)
	slot9 = slot8:GetShopThemeTemplateById(slot6_1)
	slot9 = slot9 or slot8:GetCollectionThemeTemplateById(slot6_1)

	if not slot9 or not slot9.name then
		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(19129, {
		target_id = slot5_1,
		target_name = slot3,
		theme_id = slot6_1,
		theme_name = slot9.name,
		reason = slot7
	}, 19130, function (slot0)
		if slot0.result == 0 then
			table.insert(getProxy(ChatProxy).informs, slot5_1 .. slot6_1)
			slot0_1:sendNotification(GAME.INFORM_THEME_TEMPLATE_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("inform_sueecss"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
