slot0 = class("BackYardCollectThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot3_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.templateId
	slot4 = slot2.uploadTime
	slot5_1 = slot2.isCancel

	slot6_1 = function(slot0)
		local slot1, slot2, slot3
		slot1 = getProxy(DormProxy)
		slot2 = slot1:GetCollectionThemeTemplateById(slot3_1)

		if slot2 and slot5_1 then
			slot1:DeleteCollectionThemeTemplate(slot2.id)
		elseif slot2 and not slot5_1 then
			slot2:AddCollection()
			slot1:UpdateCollectionThemeTemplate(slot2)
		end

		slot3 = slot1:GetShopThemeTemplateById(slot3_1)

		if slot3 and slot5_1 then
			slot3:CancelCollection()
		elseif slot3 and not slot5_1 then
			slot3:AddCollection()
			slot1:AddCollectionThemeTemplate(slot3)
		end

		if slot3 then
			slot1:UpdateShopThemeTemplate(slot3)
		end

		slot0_1:sendNotification(GAME.BACKYARD_COLLECT_THEME_TEMPLATE_DONE)
	end

	if slot5_1 then
		slot7 = pg.ConnectionMgr.GetInstance()

		slot7:Send(19127, {
			theme_id = slot3_1
		}, 19128, function (slot0)
			if slot0.result == 0 then
				slot6_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	else
		if BackYardConst.MAX_COLLECTION_CNT <= getProxy(DormProxy):GetThemeTemplateCollectionCnt() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_theme_template_collection_cnt_max"))

			return
		end

		slot7 = pg.ConnectionMgr.GetInstance()

		slot7:Send(19119, {
			theme_id = slot3_1,
			upload_time = slot4
		}, 19120, function (slot0)
			if slot0.result == 0 then
				slot6_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
