slot0 = class("BackYardDeleteThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot1:getBody().templateId
	slot4_1 = getProxy(DormProxy)
	slot5_1 = slot4_1:GetCustomThemeTemplateById(slot3_1)

	slot6_1 = function(slot0_2)
		local slot1
		if not slot5_1:IsPushed() then
			if slot0_2 then
				slot0_2()
			end

			return
		end

		slot1 = pg.UIMgr.GetInstance()

		slot1:LoadingOn()
		seriesAsync({
			function (slot0_3)
				local slot2
				slot2 = slot5_1

				BackYardThemeTempalteUtil.DeleteTexture(slot2:GetTextureName(), function (slot0)
					if slot0 then
						slot0_3()
					end
				end)
			end,
			function (slot0_3)
				local slot2
				slot2 = slot5_1

				BackYardThemeTempalteUtil.DeleteTexture(slot2:GetTextureIconName(), function (slot0)
					if slot0 then
						slot0_3()
					end
				end)
			end
		}, function ()
			pg.UIMgr.GetInstance():LoadingOff()

			if slot0_2 then
				slot0_2()
			end
		end)
	end

	slot7_1 = function(slot0)
		BackYardThemeTempalteUtil.ClearCaches({
			slot5_1:GetTextureName(),
			slot5_1:GetTextureIconName()
		})
		slot4_1:DeleteCustomThemeTemplate(slot3_1)

		if slot4_1:IsInitShopThemeTemplates() then
			if slot4_1:GetShopThemeTemplateById(slot3_1) then
				slot4_1:DeleteShopThemeTemplate(slot3_1)
			end

			if slot4_1:GetCollectionThemeTemplateById(slot3_1) then
				slot4_1:DeleteCollectionThemeTemplate(slot3_1)
			end
		end

		slot0_1:sendNotification(GAME.BACKYARD_DELETE_THEME_TEMPLATE_DONE)
	end

	(function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(19123, {
			pos = slot5_1.pos
		}, 19124, function (slot0)
			if slot0.result == 0 then
				slot7_1(slot0)
				slot6_1()
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end)()
end

return slot0
