local slot0_0
slot0_0 = class("CgSkin", import(".BaseVO"))

slot0_0.GetCgShopList = function()
	local slot0, slot1, slot2, slot6
	slot0 = {}
	slot1 = ipairs
	slot2 = pg.ship_skin_illustration.all or {}

	for slot4, slot5 in slot1(slot2) do
		slot6 = pg.ship_skin_illustration[slot5]

		if slot0_0.GetCgSkinShopInTime(slot5) then
			table.insert(slot0, slot6)
		end
	end

	return slot0
end

slot0_0.GetCgSkinShopInTime = function(slot0)
	local slot1, slot2
	slot1 = pg.ship_skin_illustration[slot0]

	if slot1 and slot1.pay_id > 0 then
		slot2 = pg.pay_data_display[slot1.pay_id]

		if slot2 then
			slot3, slot4 = pg.TimeMgr.GetInstance():inTime(slot2.time)

			if slot3 then
				return true
			end
		end
	end

	return false
end

slot0_0.GetCgConfigList = function()
	local slot0, slot6
	slot0 = {}

	for slot4, slot5 in ipairs(pg.ship_skin_illustration.all) do
		slot6 = pg.ship_skin_illustration[slot5]

		if slot6 and slot6.show == 1 then
			table.insert(slot0, slot6)
		end
	end

	return slot0
end

slot0_0.GetCgPrint = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0) do
		table.insert(slot1, "painting/" .. pg.ship_skin_illustration[slot6].prefab)
	end

	return slot1
end

slot0_0.IsPayedCgSkin = function(slot0)
	local slot2
	slot1 = false
	slot2 = pg.pay_data_display[slot0].drop_item

	if slot2 and #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			if slot7[1] == DROP_TYPE_CG then
				slot8 = getProxy(PlayerProxy):getRawData()

				table.insert(slot8.cgList, slot7[2])
				getProxy(PlayerProxy):updatePlayer(slot8)

				slot1 = true
			end
		end
	end

	return slot1
end

return slot0_0
