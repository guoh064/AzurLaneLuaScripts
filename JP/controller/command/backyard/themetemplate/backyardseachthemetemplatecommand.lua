slot0 = class("BackYardSeachThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot1:getBody().str

	if not slot3 or slot3 == "" then
		slot0_1:sendNotification(GAME.BACKYARD_SEARCH_THEME_TEMPLATE_ERRO)

		return
	end

	slot4_1 = function(slot0)
		local slot1
		slot1 = slot0.theme

		slot0_1:sendNotification(GAME.BACKYARD_SEARCH_THEME_TEMPLATE_DONE, {
			template = BackYardThemeTemplate.New({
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
		})
	end

	slot5_1 = function(slot0)
		slot0_1:sendNotification(GAME.BACKYARD_SEARCH_THEME_TEMPLATE_ERRO)
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(19113, {
		theme_id = slot3
	}, 19114, function (slot0)
		if slot0.result == 0 then
			slot4_1(slot0)
		else
			slot5_1(slot0)

			if slot0.result == 20 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_not_found_theme_template"))
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end
	end)
end

return slot0
