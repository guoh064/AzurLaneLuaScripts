slot0 = class("BackYardGetThemeTemplateDataCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.templateId
	slot4_1 = slot2.callback
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(19113, {
		theme_id = slot3_1
	}, 19114, function (slot0)
		local slot1, slot4, slot5
		if slot0.result == 0 then
			slot1 = slot0.theme
			slot4 = BackYardThemeTemplate.New({
				is_fetch = true,
				id = slot1.id,
				name = slot1.name,
				furniture_put_list = slot1.furniture_put_list,
				user_id = slot1.user_id,
				pos = slot1.pos,
				like_count = slot1.like_count,
				fav_count = slot1.fav_count,
				upload_time = slot1.upload_time,
				is_collection = slot0.has_fav and 1 or 0,
				is_like = slot0.has_like and 1 or 0,
				image_md5 = slot1.image_md5,
				icon_image_md5 = slot1.icon_image_md5
			})
			slot5 = getProxy(DormProxy)

			if slot5:GetShopThemeTemplateById(slot3_1) then
				slot5:UpdateShopThemeTemplate(slot4)
			end

			if slot5:GetCollectionThemeTemplateById(slot3_1) then
				slot5:UpdateCollectionThemeTemplate(slot4)
			end

			if slot4_1 then
				slot4_1(slot4)
			end

			slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE_DATA_DONE, {
				template = slot4
			})
		elseif slot0.result == 20 then
			slot1 = getProxy(DormProxy)

			if slot1:GetShopThemeTemplateById(slot3_1) then
				slot1:DeleteShopThemeTemplate(slot3_1)
			end

			if slot1:GetCollectionThemeTemplateById(slot3_1) then
				slot1:DeleteCollectionThemeTemplate(slot3_1)
			end

			pg.TipsMgr.GetInstance():ShowTips(i18n("Backyard_theme_template_be_delete_tip"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
