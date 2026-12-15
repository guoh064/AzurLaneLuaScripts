slot0 = class("BackYardRefreshShopTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot12, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.page
	slot5_1 = slot2.force
	slot6 = slot2.timeType
	slot7_1 = getProxy(DormProxy)
	slot8_1 = false

	if slot4_1 == slot7_1.MAX_PAGE then
		pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_shop_reach_last_page"))

		return
	end

	if slot4_1 == slot7_1.MAX_PAGE then
		pg.TipsMgr.GetInstance():ShowTips("backyard_shop_reach_last_page")

		return
	end

	if slot7_1.lastPages[slot3_1] < slot4_1 then
		slot0_1:sendNotification(GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_ERRO)

		return
	end

	slot9_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot8, slot9
		slot2 = {}
		slot3 = ipairs
		slot4 = slot0.theme_id_list or {}

		for slot6, slot7 in slot3(slot4) do
			slot8 = slot7_1:GetShopThemeTemplateById(slot7)

			if not slot8 then
				slot8_1 = true
				slot9 = BackYardThemeTemplate.New({
					id = slot7
				})

				slot9:SetSortIndex(slot6)

				slot2[slot9.id] = slot9
			else
				slot8:SetSortIndex(slot6)

				slot2[slot8.id] = slot8
			end
		end

		if table.getCount(slot2) > 0 then
			slot7_1:SetShopThemeTemplates(slot2)

			slot7_1.TYPE = slot3_1
			slot7_1.PAGE = slot4_1
		end

		if table.getCount(slot2) < BackYardConst.THEME_TEMPLATE_SHOP_REFRSH_CNT then
			slot7_1.lastPages[slot3_1] = slot4_1

			if not slot5_1 then
				-- Nothing
			end
		end

		if slot1 then
			slot1()
		end
	end

	slot10_1 = function(slot0)
		slot0_1:sendNotification(GAME.BACKYARD_GET_IMG_MD5, {
			type = BackYardConst.THEME_TEMPLATE_TYPE_SHOP,
			callback = slot0
		})
	end

	slot11_1 = function(slot0_2)
		seriesAsync({
			function (slot0)
				slot9_1(slot0_2, slot0)
			end,
			function (slot0)
				slot10_1(slot0)
			end
		}, function ()
			slot0_1:sendNotification(GAME.BACKYARD_REFRESH_SHOP_TEMPLATE_DONE, {
				existNew = slot8_1
			})
		end)
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(19117, {
		typ = slot3_1,
		page = slot4_1,
		num = BackYardConst.THEME_TEMPLATE_SHOP_REFRSH_CNT
	}, 19118, function (slot0)
		if slot0.result == 0 then
			slot11_1(slot0)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
