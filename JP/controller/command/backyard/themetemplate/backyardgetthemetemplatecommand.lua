slot0 = class("BackYardGetThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.callback
	slot5_1 = getProxy(DormProxy)

	slot6_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot8
		if slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
			slot2 = {}
			slot3 = ipairs
			slot4 = slot0.theme_id_list or {}

			for slot6, slot7 in slot3(slot4) do
				slot8 = nil
				slot8 = BackYardThemeTemplate.New({
					id = slot7
				})

				slot8:SetSortIndex(slot6)

				slot2[slot8.id] = slot8
			end

			slot5_1:SetShopThemeTemplates(slot2)
		elseif slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
			slot2 = {}
			slot3 = ipairs
			slot4 = slot0.theme_list or {}

			for slot6, slot7 in slot3(slot4) do
				slot8 = nil
				slot8 = BackYardSelfThemeTemplate.New(slot7)
				slot2[slot8.id] = slot8
			end

			slot5_1:SetCustomThemeTemplates(slot2)
		elseif slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
			slot2 = {}
			slot3 = ipairs
			slot4 = slot0.theme_profile_list or {}

			for slot6, slot7 in slot3(slot4) do
				slot8 = nil
				slot8 = BackYardThemeTemplate.New({
					id = slot7.id,
					upload_time = slot7.upload_time
				})
				slot2[slot8.id] = slot8
			end

			slot5_1:SetCollectionThemeTemplates(slot2)
		end

		if slot1 then
			slot1()
		end
	end

	slot7_1 = function(slot0)
		slot0_1:sendNotification(GAME.BACKYARD_GET_IMG_MD5, {
			type = slot3_1,
			callback = slot0
		})
	end

	slot8_1 = function(slot0_2)
		seriesAsync({
			function (slot0)
				slot6_1(slot0_2, slot0)
			end,
			function (slot0)
				slot7_1(slot0)
			end
		}, function ()
			slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE_DONE)

			if slot4_1 then
				slot4_1()
			end
		end)
	end

	if slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM then
		slot9 = pg.ConnectionMgr.GetInstance()

		slot9:Send(19105, {
			typ = slot3_1
		}, 19106, function (slot0)
			if slot0.result == 0 then
				slot6_1(slot0)
				slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE_DONE)

				if slot4_1 then
					slot4_1()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot9 = pg.ConnectionMgr.GetInstance()

		slot9:Send(19117, {
			typ = slot5_1.TYPE,
			page = slot5_1.PAGE,
			num = BackYardConst.THEME_TEMPLATE_SHOP_REFRSH_CNT
		}, 19118, function (slot0)
			if slot0.result == 0 then
				slot8_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	elseif slot3_1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		slot9 = pg.ConnectionMgr.GetInstance()

		slot9:Send(19115, {
			typ = 3
		}, 19116, function (slot0)
			if slot0.result == 0 then
				slot8_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end
end

return slot0
