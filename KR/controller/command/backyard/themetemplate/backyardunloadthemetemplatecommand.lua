slot0 = class("BackYardUnloadThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = getProxy(DormProxy)
	slot5_1 = slot4_1:GetCustomThemeTemplateById(slot1:getBody().templateId)

	slot6_1 = function(slot0_2)
		local slot1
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
		local slot1
		slot5_1:UnLoad()
		slot4_1:UpdateCustomThemeTemplate(slot5_1)

		slot1 = slot5_1.id

		if slot4_1:GetShopThemeTemplateById(slot1) then
			slot4_1:DeleteShopThemeTemplate(slot1)
		end

		if slot4_1:GetCollectionThemeTemplateById(slot1) then
			slot4_1:DeleteCollectionThemeTemplate(slot1)
		end

		slot0_1:sendNotification(GAME.BACKYARD_UNLOAD_THEME_TEMPLATE_DONE)
	end

	(function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(19125, {
			pos = slot5_1.pos
		}, 19126, function (slot0)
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
