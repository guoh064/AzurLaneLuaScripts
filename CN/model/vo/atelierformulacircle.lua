local slot0_0
slot0_0 = class("AtelierFormulaCircle", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	NONE = 5,
	SAIREN = 3,
	ELEMENT_CATEGORY = 8,
	BASE = 1,
	CATEGORY = 7,
	ELEMENT = 6,
	NORMAL = 2,
	ANY = 4
}
slot0_0.ELEMENT_TYPE = {
	CRYO = 2,
	SAIREN = 5,
	ELECTRO = 3,
	ANEMO = 4,
	PYRO = 1,
	ANY = 0
}
slot0_0.ELEMENT_NAME = {}

for slot4, slot5 in pairs(slot0_0.ELEMENT_TYPE) do
	slot0_0.ELEMENT_NAME[slot5] = slot4
end

slot0_0.ELEMENT_RING_COLOR = {
	[slot0_0.ELEMENT_TYPE.ANY] = "FFFED5",
	[slot0_0.ELEMENT_TYPE.PYRO] = "F74F41",
	[slot0_0.ELEMENT_TYPE.CRYO] = "64CAFF",
	[slot0_0.ELEMENT_TYPE.ELECTRO] = "FFDD3F",
	[slot0_0.ELEMENT_TYPE.ANEMO] = "B0E860",
	[slot0_0.ELEMENT_TYPE.SAIREN] = "AF97FF"
}
slot0_0.ELEMENT_LIGHT_COLOR = {
	[slot0_0.ELEMENT_TYPE.ANY] = "7F96FF",
	[slot0_0.ELEMENT_TYPE.PYRO] = "FF7072",
	[slot0_0.ELEMENT_TYPE.CRYO] = "73E2FF",
	[slot0_0.ELEMENT_TYPE.ELECTRO] = "FFD782",
	[slot0_0.ELEMENT_TYPE.ANEMO] = "75FB8F",
	[slot0_0.ELEMENT_TYPE.SAIREN] = "EB84FF"
}

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_ryza_recipe_circle
end

slot0_0.GetConfigID = function(slot0)
	return slot0.configId
end

slot0_0.GetIconPath = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetProp = function(slot0)
	return slot0:getConfig("prop")
end

slot0_0.GetCategory = function(slot0)
	return slot0:getConfig("prop_type")
end

slot0_0.GetElement = function(slot0)
	if slot0:GetType() == slot0_0.TYPE.SAIREN then
		return slot0_0.ELEMENT_TYPE.SAIREN
	elseif slot0:GetType() == slot0_0.TYPE.ANY then
		return slot0_0.ELEMENT_TYPE.ANY
	end

	return slot0:GetProp()
end

slot0_0.GetElementName = function(slot0)
	return slot0_0.ELEMENT_NAME[slot0:GetElement()]
end

slot0_0.GetRingElement = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetElement()

	if slot0:GetType() == slot0_0.TYPE.ANY and slot1 then
		slot2 = (slot1:GetType() ~= AtelierMaterial.TYPE.SAIREN or slot0_0.ELEMENT_TYPE.SAIREN) and slot1:GetProps()[1]
	end

	return slot2
end

slot0_0.GetElementRingColor = function(slot0, slot1)
	return SummerFeastScene.TransformColor(slot0_0.ELEMENT_RING_COLOR[slot0:GetRingElement(slot1)])
end

slot0_0.GetElementLightColor = function(slot0, slot1)
	return SummerFeastScene.TransformColor(slot0_0.ELEMENT_LIGHT_COLOR[slot0:GetRingElement(slot1)])
end

slot0_0.GetLevel = function(slot0)
	return slot0:getConfig("prop_level")
end

slot0_0.GetLimitItemID = function(slot0)
	return slot0:getConfig("ryza_item_id")
end

slot0_0.GetNeighbors = function(slot0)
	return slot0:getConfig("circle_connect")
end

slot0_0.GetFormulaId = function(slot0)
	return slot0:getConfig("recipe_id")
end

slot0_0.GetStarList = function(slot0)
	return slot0:getConfig("star_list")
end

slot0_0.CanUseMaterial = function(slot0, slot1_1, slot2_1, slot3)
	local slot4, slot6, slot7, slot8, slot5_1
	if slot1_1:GetVersion() ~= (slot3 or 1) then
		return false
	end

	slot4 = slot0:GetType()
	slot5_1 = slot1_1:GetType()
	slot6 = slot1_1:GetCategory()

	slot7 = function()
		local slot0
		if slot2_1:GetProduction()[1] ~= DROP_TYPE_RYZA_DROP then
			return false
		end

		if slot2_1:GetProduction()[2] == slot1_1:GetConfigID() then
			return true
		end

		slot0 = AtelierMaterial.New({
			configId = slot2_1:GetProduction()[2]
		})

		return slot0:GetType() == AtelierMaterial.TYPE.NEUTRALIZER and slot5_1 == AtelierMaterial.TYPE.NEUTRALIZER and slot0:GetLevel() == slot1_1:GetLevel()
	end

	slot8 = slot0:GetLimitItemID()

	if slot8 ~= 0 then
		return slot8 == slot1_1:GetConfigID()
	elseif slot4 == slot0_0.TYPE.NORMAL then
		if slot5_1 ~= AtelierMaterial.TYPE.NORMAL and slot5_1 ~= AtelierMaterial.TYPE.NEUTRALIZER then
			return false
		end

		if not table.contains(slot1_1:GetProps(), slot0:GetElement()) then
			return false
		end

		if slot7() then
			return false
		end

		return slot1_1:GetLevel() == slot0:GetLevel()
	elseif slot4 == slot0_0.TYPE.ANY then
		if slot5_1 ~= AtelierMaterial.TYPE.NORMAL and slot5_1 ~= AtelierMaterial.TYPE.NEUTRALIZER and slot5_1 ~= AtelierMaterial.TYPE.SAIREN then
			return false
		end

		if slot7() then
			return false
		end

		return slot1_1:GetLevel() == slot0:GetLevel()
	elseif slot4 == slot0_0.TYPE.NONE then
		return slot6 ~= 0
	elseif slot4 == slot0_0.TYPE.ELEMENT then
		return table.contains(slot1_1:GetProps(), slot0:GetElement()) and slot6 ~= 0
	elseif slot4 == slot0_0.TYPE.CATEGORY then
		return slot6 == slot0:GetCategory()
	elseif slot4 == slot0_0.TYPE.ELEMENT_CATEGORY then
		return table.contains(slot1_1:GetProps(), slot0:GetElement()) and slot6 == slot0:GetCategory()
	end
end

return slot0_0
