slot0 = class("BackYardUploadThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4_1, slot5_1, slot7_1, slot8_1
	slot4_1 = getProxy(DormProxy)
	slot5_1 = slot4_1:GetCustomThemeTemplateById(slot1:getBody().templateId)

	slot7_1 = function(slot0)
		slot5_1:Upload()
		slot4_1:UpdateCustomThemeTemplate(slot5_1)
		slot0_1:sendNotification(GAME.BACKYARD_UPLOAD_THEME_TEMPLATE_DONE)
	end

	slot8_1 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(19111, {
			pos = slot5_1.pos
		}, 19112, function (slot0)
			if slot0.result == 0 then
				slot7_1(slot0)
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end

	(function (slot0_2)
		local slot1
		slot1 = pg.UIMgr.GetInstance()

		slot1:LoadingOn()
		seriesAsync({
			function (slot0_3)
				local slot2
				slot2 = slot5_1

				BackYardThemeTempalteUtil.UploadTexture(slot2:GetTextureName(), function (slot0)
					if slot0 then
						slot0_3()
					end
				end)
			end,
			function (slot0_3)
				local slot2
				slot2 = slot5_1

				BackYardThemeTempalteUtil.UploadTexture(slot2:GetTextureIconName(), function (slot0)
					if slot0 then
						slot0_3()
					end
				end)
			end
		}, function ()
			pg.UIMgr.GetInstance():LoadingOff()
			slot0_2()
		end)
	end)(function ()
		slot8_1()
	end)
end

return slot0
