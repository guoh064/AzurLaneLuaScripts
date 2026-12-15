slot0 = class("GetOpeningUpShopCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback
	slot0_1.shopsProxy = getProxy(ShopsProxy)
	slot0_1.shopList = {}

	parallelAsync({
		function (slot0)
			slot0_1:GetStressShop(slot0)
		end,
		function (slot0)
			slot0_1:GetMilitaryShop(slot0)
		end,
		function (slot0)
			slot0_1:GetShamShop(slot0)
		end,
		function (slot0)
			slot0_1:GetFragmentShop(slot0)
		end,
		function (slot0)
			slot0_1:GetActivityShops(slot0)
		end,
		function (slot0)
			slot0_1:GetGuildShop(slot0)
		end,
		function (slot0)
			slot0_1:GetMedalShops(slot0)
		end,
		function (slot0)
			slot0_1:GetMetaShops(slot0)
		end,
		function (slot0)
			slot0_1:GetMiniShops(slot0)
		end,
		function (slot0)
			slot0_1:GetQuotaShop(slot0)
		end
	}, function ()
		if slot3_1 then
			slot3_1(slot0_1.shopList)
		end
	end)
end

slot0.GetMilitaryShop = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getMeritorousShop()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			slot0_1:sendNotification(GAME.GET_MILITARY_SHOP, {
				callback = slot0
			})
		end)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		slot0_1.shopList[ShopConst.TYPE_MILITARY_SHOP] = {}

		table.insert(slot0_1.shopList[ShopConst.TYPE_MILITARY_SHOP], slot1)
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetStressShop = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getShopStreet()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			slot0_1:sendNotification(GAME.GET_SHOPSTREET, {
				callback = slot0
			})
		end)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		slot0_1.shopList[ShopConst.TYPE_SHOP_STREET] = {}

		table.insert(slot0_1.shopList[ShopConst.TYPE_SHOP_STREET], slot1)
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetGuildShop = function(slot0_1, slot1)
	local slot2, slot3_1
	if LOCK_GUILD_SHOP then
		slot1()

		return
	end

	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getGuildShop()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			slot0_1:sendNotification(GAME.GET_GUILD_SHOP, {
				type = GuildConst.GET_SHOP,
				callback = slot0
			})
		end)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		slot0_1.shopList[ShopConst.TYPE_GUILD] = {}

		table.insert(slot0_1.shopList[ShopConst.TYPE_GUILD], slot1)
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetShamShop = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getShamShop()

	if not LOCK_SHAM_CHAPTER and slot3_1 and slot3_1:isOpen() then
		table.insert(slot2, function (slot0)
			slot0_1.shopList[ShopConst.TYPE_SHAM_SHOP] = {}

			table.insert(slot0_1.shopList[ShopConst.TYPE_SHAM_SHOP], slot3_1)
			slot0()
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0.GetFragmentShop = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getFragmentShop()

	if not LOCK_FRAGMENT_SHOP and slot3_1 and slot3_1:isOpen() then
		table.insert(slot2, function (slot0)
			slot0_1.shopList[ShopConst.TYPE_FRAGMENT] = {}

			table.insert(slot0_1.shopList[ShopConst.TYPE_FRAGMENT], slot3_1)
			slot0()
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0.GetActivityShops = function(slot0, slot1)
	local slot2, slot4, slot7, slot3_1
	slot2 = {}
	slot3_1 = {}
	slot7 = ActivityConst.ACTIVITY_TYPE_SHOP

	for slot7, slot8 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot7)) do
		table.insert(slot2, slot0.shopsProxy:getActivityShopById(slot8.id))

		slot3_1[slot8.id] = slot8:getStartTime()
	end

	if #slot2 > 0 then
		slot0.shopList[ShopConst.TYPE_ACTIVITY] = {}

		for slot7, slot8 in ipairs(slot2) do
			table.insert(slot0.shopList[ShopConst.TYPE_ACTIVITY], slot8)
		end

		slot4 = getProxy(ActivityProxy)
		slot4 = slot4:getRawData()

		table.sort(slot0.shopList[ShopConst.TYPE_ACTIVITY], CompareFuncs({
			function (slot0)
				return slot3_1[slot0.activityId]
			end
		}))
	end

	slot1()
end

slot0.GetMetaShops = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:GetMetaShop()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			for slot5, slot6 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP_SELECTABLE)) do
				if slot6 and not slot6:isEnd() and slot6:getConfig("config_id") == 1 then
					slot0_1.shopsProxy:AddMetaShop(MetaShop.New(slot6))

					break
				end
			end

			slot0(slot0_1.shopsProxy:GetMetaShop())
		end)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		if slot1 then
			slot0_1.shopList[ShopConst.TYPE_META] = {}

			table.insert(slot0_1.shopList[ShopConst.TYPE_META], slot1)
		end

		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetMedalShops = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:GetMedalShop()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			slot0_1:sendNotification(GAME.GET_MEDALSHOP, {
				callback = slot0
			})
		end)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		if slot1 then
			slot0_1.shopList[ShopConst.TYPE_MEDAL] = {}

			table.insert(slot0_1.shopList[ShopConst.TYPE_MEDAL], slot1)
		end

		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetMiniShops = function(slot0_1, slot1)
	local slot2, slot3_1
	if LOCK_MINIGAME_HALL then
		if slot1 then
			slot1()
		end

		return
	end

	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getMiniShop()

	if not slot3_1 then
		table.insert(slot2, function (slot0)
			slot0_1:sendNotification(GAME.GET_MINI_GAME_SHOP, {
				callback = slot0
			})
		end)
	else
		table.insert(slot2, function (slot0)
			if slot3_1:checkShopFlash() then
				slot0_1:sendNotification(GAME.MINI_GAME_SHOP_FLUSH, {
					callback = slot0
				})
			else
				slot0(slot3_1)
			end
		end)
	end

	table.insert(slot2, function (slot0, slot1)
		slot0_1.shopList[ShopConst.TYPE_MINI_GAME] = {}

		table.insert(slot0_1.shopList[ShopConst.TYPE_MINI_GAME], slot1)
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

slot0.GetQuotaShop = function(slot0_1, slot1)
	local slot2, slot3_1
	if LOCK_QUOTA_SHOP then
		slot1()

		return
	end

	slot2 = {}
	slot3_1 = slot0_1.shopsProxy:getQuotaShop()

	if not slot3_1 then
		slot3_1 = QuotaShop.New()

		slot0_1.shopsProxy:setQuotaShop(slot3_1)
	else
		table.insert(slot2, function (slot0)
			slot0(slot3_1)
		end)
	end

	table.insert(slot2, function (slot0)
		slot0_1.shopList[ShopConst.TYPE_QUOTA] = {}

		table.insert(slot0_1.shopList[ShopConst.TYPE_QUOTA], slot3_1)
		slot0()
	end)
	seriesAsync(slot2, slot1)
end

return slot0
