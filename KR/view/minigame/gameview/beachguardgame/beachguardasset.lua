local slot0_0
slot0_0 = class("BeachGuardAsset")
slot0_0.card_asset_path = "beachguardgameassets/char_icon"
slot0_0.cardQ_asset_path = "beachguardgameassets/char_Qicon"
slot0_0.map_asset_path = "beachguardgameassets/map"
slot0_0.char_asset_path = "beachguardgameassets/char"
slot0_0.bullet_asset_path = "beachguardgameassets/bullet"
slot0_0.effect_asset_path = "beachguardgameassets/effect"

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
end

slot0_0.getCardIcon = function(slot0)
	return LoadSprite(BeachGuardAsset.card_asset_path, slot0)
end

slot0_0.getCardQIcon = function(slot0)
	return LoadSprite(BeachGuardAsset.cardQ_asset_path, slot0)
end

slot0_0.getBeachMap = function(slot0)
	return LoadSprite(BeachGuardAsset.map_asset_path, slot0)
end

slot0_0.requestList = {}

slot0_0.getChar = function(slot0)
	local slot4, slot1_1
	slot1_1 = nil
	slot4 = self
	slot4 = slot4:GetLoader()

	table.insert(slot0_0.requestList, slot4:GetPrefab(BeachGuardAsset.char_asset_path, slot0, false, function (slot0)
		slot1_1 = slot0
	end))

	return tf(slot1_1)
end

slot0_0.getBullet = function(slot0)
	local slot4, slot1_1
	slot1_1 = nil
	slot4 = self
	slot4 = slot4:GetLoader()

	table.insert(slot0_0.requestList, slot4:GetPrefab(BeachGuardAsset.bullet_asset_path, slot0, false, function (slot0)
		slot1_1 = slot0
		GetOrAddComponent(slot1_1, typeof(CanvasGroup)).blocksRaycasts = false
	end))

	return tf(slot1_1)
end

slot0_0.getEffect = function(slot0)
	local slot4, slot1_1
	slot1_1 = nil
	slot4 = self
	slot4 = slot4:GetLoader()

	table.insert(slot0_0.requestList, slot4:GetPrefab(BeachGuardAsset.effect_asset_path, slot0, false, function (slot0)
		slot1_1 = slot0
		GetOrAddComponent(slot1_1, typeof(CanvasGroup)).blocksRaycasts = false
	end))

	return tf(slot1_1)
end

slot0_0.clear = function()
	for slot3, slot4 in ipairs(slot0_0.requestList) do
		self:GetLoader():CancelRequest(slot4)
	end

	slot0_0.requestList = {}
end

return slot0_0
