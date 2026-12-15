local slot0_0, slot1_0
slot0_0 = class("AtelierMaterial", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	MOD = 3,
	SAIREN = 4,
	STRENGTHEN = 5,
	NEUTRALIZER = 2,
	TOOL = 6,
	NORMAL = 1
}
slot0_0.ELEMENT_TYPE = {
	PYRO = 1,
	SAIREN = 5,
	ELECTRO = 3,
	ANEMO = 4,
	CRYO = 2
}

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.count = slot0.count or 0
end

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_ryza_item
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetRarity = function(slot0)
	return slot0:getConfig("rarity")
end

slot0_0.GetIconPath = function(slot0)
	return "props/" .. slot0:getConfig("icon")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("display")
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetProps = function(slot0)
	return slot0:getConfig("prop")
end

slot0_0.GetLevel = function(slot0)
	return slot0:getConfig("prop_level")
end

slot0_0.GetSource = function(slot0)
	return slot0:getConfig("get_access")
end

slot0_0.GetBuffs = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("benefit_buff")
	slot2 = type(slot1)

	return slot2 == "table" and slot1 or nil
end

slot0_0.GetVoices = function(slot0)
	return slot0:getConfig("got_voice")
end

slot0_0.GetCategory = function(slot0)
	return slot0:getConfig("prop_type")
end

slot0_0.GetVersion = function(slot0)
	return slot0:getConfig("version")
end

slot0_0.IsShow = function(slot0)
	return slot0:getConfig("is_show")
end

slot1_0 = {
	1,
	1,
	1,
	0,
	0
}

slot0_0.GetBaseCircleTransform = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("base_circle")
	slot2 = type(slot1)

	return slot2 == "table" and slot1 or slot1_0
end

slot0_0.GetNormalCircleTransform = function(slot0)
	local slot1, slot2
	slot1 = slot0:getConfig("normal_circle")
	slot2 = type(slot1)

	return slot2 == "table" and slot1 or slot1_0
end

slot0_0.IsNormal = function(slot0)
	local slot1
	slot1 = slot0:GetType()

	return slot1 == slot0_0.TYPE.NORMAL or slot1 == slot0_0.TYPE.MOD or slot1 == slot0_0.TYPE.SAIREN
end

slot0_0.UpdateRyzaItem = function(slot0, slot1, slot2)
	slot2 = slot2 or {}
	slot3 = ItemRarity.Rarity2Print(slot1:GetRarity())

	setImageSprite(findTF(slot0, "icon_bg"), GetSpriteFromAtlas("weaponframes", "bg" .. slot3))
	setFrame(findTF(slot0, "icon_bg/frame"), slot3)
	GetImageSpriteFromAtlasAsync(slot1:GetIconPath(), "", findTF(slot0, "icon_bg/icon"))
	setIconStars(slot0, false)
	setIconName(slot0, slot1:GetName(), slot2)
	setIconColorful(slot0, slot1:GetRarity(), slot2)
end

return slot0_0
