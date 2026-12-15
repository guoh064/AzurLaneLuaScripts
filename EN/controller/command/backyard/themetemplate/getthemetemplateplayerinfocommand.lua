slot0 = class("GetThemeTemplatePlayerInfoCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3, slot5, slot8, slot9, slot4_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3 = slot2.type
	slot4_1 = slot2.templateId
	slot5 = slot2.userId
	slot6_1 = slot2.callback
	slot7_1 = getProxy(DormProxy)

	if slot3 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP or slot3 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		local slot8_1
		slot8_1 = function(slot0)
			local slot1, slot2, slot3
			slot1 = CourtYardThemeOwner.New(slot0.player)
			slot2 = slot7_1:GetShopThemeTemplateById(slot4_1)

			if slot2 then
				slot2:SetPlayerInfo(slot1)
				slot7_1:UpdateShopThemeTemplate(slot2)
			end

			slot3 = slot7_1:GetCollectionThemeTemplateById(slot4_1)

			if slot3 then
				slot3:SetPlayerInfo(slot1)
				slot7_1:UpdateCollectionThemeTemplate(slot3)
			end

			if slot6_1 then
				slot6_1(slot1)
			end
		end

		slot9 = pg.ConnectionMgr.GetInstance()

		slot9:Send(50113, {
			user_id = slot5
		}, 50114, function (slot0)
			if slot0.result == 0 then
				slot8_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)

		return
	end

	if slot3 == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
		slot8 = getProxy(PlayerProxy):getData()
		slot9 = slot7_1:GetCustomThemeTemplateById(slot4_1)

		if slot9 then
			slot9:SetPlayerInfo(slot8)
			slot7_1:UpdateCustomThemeTemplate(slot9)
		end

		if slot6_1 then
			slot6_1(slot8)
		end
	end
end

return slot0
