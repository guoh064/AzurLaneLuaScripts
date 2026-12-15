local slot0_0
slot0_0 = class("BeachGuardAsset")
slot0_0.card_asset_path = "beachguardgameassets/char_icon"
slot0_0.cardQ_asset_path = "beachguardgameassets/char_Qicon"
slot0_0.map_asset_path = "beachguardgameassets/map"
slot0_0.char_asset_path = "beachguardgameassets/char"
slot0_0.bullet_asset_path = "beachguardgameassets/bullet"
slot0_0.effect_asset_path = "beachguardgameassets/effect"

slot0_0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
end

slot0_0.getCardIcon = function(slot0)
	return GetSpriteFromAtlas(BeachGuardAsset.card_asset_path, slot0)
end

slot0_0.getCardQIcon = function(slot0)
	return GetSpriteFromAtlas(BeachGuardAsset.cardQ_asset_path, slot0)
end

slot0_0.getBeachMap = function(slot0)
	return GetSpriteFromAtlas(BeachGuardAsset.map_asset_path, slot0)
end

slot0_0.clearName = {}

slot0_0.getChar = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = nil
	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab(BeachGuardAsset.char_asset_path, slot0_1, false, function (slot0)
		slot1_1 = slot0

		if not table.contains(slot0_0.clearName, slot0_1) then
			table.insert(slot0_0.clearName, slot0_1)
		end
	end)

	return tf(slot1_1)
end

slot0_0.getBullet = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = nil
	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab(BeachGuardAsset.bullet_asset_path, slot0_1, false, function (slot0)
		slot1_1 = slot0

		if not table.contains(slot0_0.clearName, slot0_1) then
			table.insert(slot0_0.clearName, slot0_1)
		end

		GetOrAddComponent(slot1_1, typeof(CanvasGroup)).blocksRaycasts = false
	end)

	return tf(slot1_1)
end

slot0_0.getEffect = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = nil
	slot2 = PoolMgr.GetInstance()

	slot2:GetPrefab(BeachGuardAsset.effect_asset_path, slot0_1, false, function (slot0)
		slot1_1 = slot0

		if not table.contains(slot0_0.clearName, slot0_1) then
			table.insert(slot0_0.clearName, slot0_1)
		end

		GetOrAddComponent(slot1_1, typeof(CanvasGroup)).blocksRaycasts = false
	end)

	return tf(slot1_1)
end

slot0_0.clear = function()
	for slot3 = 1, #slot0_0.clearName do
		PoolMgr.GetInstance():DestroyPrefab(BeachGuardAsset.char_asset_path, slot0_0.clearName[slot3])
	end

	slot0_0.clearName = {}
end

return slot0_0
