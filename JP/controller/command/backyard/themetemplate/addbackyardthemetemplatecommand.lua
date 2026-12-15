slot0 = class("AddBackYardThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot9, slot13, slot2_1, slot8_1
	slot2_1 = slot1:getBody()
	slot3 = getProxy(DormProxy):getRawData()
	slot4 = slot3.level
	slot5, slot6 = CourtYardRawDataChecker.Check(slot2_1.furnitureputList, slot3:GetMapSize())

	if not slot5 then
		pg.TipsMgr.GetInstance():ShowTips(slot6)

		return
	end

	slot7 = {}

	for slot11, slot12 in pairs(slot2_1.furnitureputList) do
		slot13 = {}

		for slot17, slot18 in pairs(slot12.child) do
			table.insert(slot13, {
				id = tostring(slot17),
				x = slot18.x,
				y = slot18.y
			})
		end

		table.insert(slot7, {
			shipId = 1,
			id = tostring(slot12.configId),
			x = slot12.x,
			y = slot12.y,
			dir = slot12.dir,
			child = slot13,
			parent = slot12.parent
		})
	end

	slot8_1 = {
		pos = slot2_1.id,
		name = slot2_1.name,
		furniture_put_list = slot7,
		icon_image_md5 = slot2_1.iconMd5,
		image_md5 = slot2_1.imageMd5
	}
	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(19109, slot8_1, 19110, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(DormProxy)
			slot8_1.id = BackYardBaseThemeTemplate.BuildId(slot2_1.id)

			slot1:AddCustomThemeTemplate(BackYardSelfThemeTemplate.New(slot8_1))
			slot0_1:sendNotification(GAME.BACKYARD_SAVE_THEME_TEMPLATE_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
