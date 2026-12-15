slot0 = class("BackYardLikeThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.templateId

	slot5_1 = function(slot0)
		local slot1, slot2, slot3
		slot1 = getProxy(DormProxy)
		slot2 = slot1:GetCollectionThemeTemplateById(slot3_1)

		if slot2 then
			slot2:AddLike()
			slot1:UpdateCollectionThemeTemplate(slot2)
		end

		slot3 = slot1:GetShopThemeTemplateById(slot3_1)

		if slot3 then
			slot3:AddLike()
			slot1:UpdateShopThemeTemplate(slot3)
		end

		slot0_1:sendNotification(GAME.BACKYARD_LIKE_THEME_TEMPLATE_DONE)
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(19121, {
		theme_id = slot3_1,
		upload_time = slot2.uploadTime
	}, 19122, function (slot0)
		if slot0.result == 0 then
			slot5_1(slot0)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
