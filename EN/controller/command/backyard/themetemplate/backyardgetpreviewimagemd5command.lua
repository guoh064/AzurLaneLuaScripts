slot0 = class("BackYardGetPreviewImageMd5Command", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot8, slot3_1, slot4_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.type
	slot4_1 = slot2.callback
	slot5 = getProxy(DormProxy)
	slot6_1 = slot0_1:GetListByType(slot3_1)

	if table.getCount(slot6_1) == 0 then
		if slot4_1 then
			slot4_1()
		end

		return
	end

	slot7 = {}

	for slot11, slot12 in pairs(slot6_1) do
		table.insert(slot7, slot12.id)
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(19131, {
		id_list = slot7
	}, 19132, function (slot0)
		local slot1
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.list) do
			slot1[slot6.id] = slot6.md5
		end

		for slot5, slot6 in pairs(slot6_1) do
			if not slot1[slot6.id] then
				slot0_1:DeleteByType(slot3_1, slot6.id)
			else
				slot0_1:UpdateMd5ByType(slot3_1, slot6.id, slot1[slot6.id])
			end
		end

		if slot4_1 then
			slot4_1()
		end
	end)
end

slot0.GetListByType = function(slot0, slot1)
	local slot2
	slot2 = getProxy(DormProxy)

	if slot1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		return slot2:GetShopThemeTemplates()
	elseif slot1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		return slot2:GetCollectionThemeTemplates()
	end

	assert(false)
end

slot0.DeleteByType = function(slot0, slot1, slot2)
	local slot3
	slot3 = getProxy(DormProxy)

	if slot1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot3:DeleteShopThemeTemplate(slot2)
	elseif slot1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		slot3:DeleteCollectionThemeTemplate(slot2)
	end
end

slot0.UpdateMd5ByType = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = getProxy(DormProxy)
	slot5 = nil

	if slot1 == BackYardConst.THEME_TEMPLATE_TYPE_SHOP then
		slot5 = slot4:GetShopThemeTemplateById(slot2)
	elseif slot1 == BackYardConst.THEME_TEMPLATE_TYPE_COLLECTION then
		slot5 = slot4:GetCollectionThemeTemplateById(slot2)
	end

	if slot5 then
		slot5:UpdateIconMd5(slot3)
	end
end

return slot0
