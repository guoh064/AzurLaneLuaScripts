local slot0, slot1_0
slot0 = class("GetAllBackYardThemeTemplateCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = {}
	slot5_1 = {}
	slot6_1 = {}

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:GetCustomThemeTemplate(function (slot0)
				slot5_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:GetShopThemeTemplate(function (slot0)
				slot4_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:GetCollectionThemeTemplate(function (slot0)
				slot6_1 = slot0

				slot0_2()
			end)
		end
	}, function ()
		if slot3_1 then
			slot3_1(slot4_1, slot5_1, slot6_1)
		end
	end)
end

slot1_0 = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = pairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		table.insert(slot2, slot7)
	end

	return slot2
end

slot0.GetCustomThemeTemplate = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = getProxy(DormProxy)
	slot3_1 = slot2_1:GetCustomThemeTemplates()

	if not slot3_1 then
		slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE, {
			type = BackYardConst.THEME_TEMPLATE_TYPE_CUSTOM,
			callback = function ()
				slot3_1 = slot2_1:GetCustomThemeTemplates()

				slot1_1(slot1_0(slot0_1, slot3_1))
			end
		})
	else
		slot1_1(slot1_0(slot0_1, slot3_1))
	end
end

slot0.GetShopThemeTemplate = function(slot0, slot1)
	slot2 = {}

	getProxy(DormProxy):SetShopThemeTemplates(slot2)
	slot1(slot2)
end

slot0.GetCollectionThemeTemplate = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = getProxy(DormProxy)
	slot3_1 = slot2_1:GetCollectionThemeTemplates()

	if not slot3_1 then
		slot0_1:sendNotification(GAME.BACKYARD_GET_THEME_TEMPLATE, {
			type = BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION,
			callback = function ()
				slot3_1 = slot2_1:GetCollectionThemeTemplates()

				slot1_1(slot1_0(slot0_1, slot3_1))
			end
		})
	else
		slot1_1(slot1_0(slot0_1, slot3_1))
	end
end

return slot0
