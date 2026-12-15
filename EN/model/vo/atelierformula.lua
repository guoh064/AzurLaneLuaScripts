local slot0_0
slot0_0 = class("AtelierFormula", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	TOOL = 3,
	OTHER = 4,
	EQUIP = 1,
	ITEM = 2
}

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_ryza_recipe
end

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.times = slot0.times or 0
end

slot0_0.GetConfigID = function(slot0)
	return slot0.configId
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetIconPath = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("display")
end

slot0_0.GetMaxLimit = function(slot0)
	return slot0:getConfig("item_num")
end

slot0_0.SetUsedCount = function(slot0, slot1)
	slot0.times = slot1
end

slot0_0.GetUsedCount = function(slot0)
	return slot0.times
end

slot0_0.IsAvaliable = function(slot0)
	return slot0:GetMaxLimit() < 0 or slot0:GetUsedCount() < slot0:GetMaxLimit()
end

slot0_0.GetProduction = function(slot0)
	return slot0:getConfig("item_id")
end

slot0_0.GetCircleList = function(slot0)
	return slot0:getConfig("recipe_circle")
end

slot0_0.GetShapeID = function(slot0)
	return slot0:getConfig("shape")
end

slot0_0.IsFormualCanComposite = function(slot0_1, slot1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1
	slot3_1 = {}
	slot4_1 = slot1:GetItems()

	slot5_1 = function(slot0)
		local slot1
		slot1 = slot3_1[slot0:GetConfigID()]
		slot1 = slot1 or Clone(slot4_1[slot0:GetConfigID()])

		assert(slot1, "Using Unexist material")

		slot1.count = slot1.count - 1
		slot3_1[slot0:GetConfigID()] = slot1
	end

	slot6 = _.map(slot0_1:GetCircleList(), function (slot0)
		return AtelierFormulaCircle.New({
			configId = slot0
		})
	end)

	if _.any(slot6, function (slot0)
		local slot1, slot2
		slot1 = slot0:GetLimitItemID()

		if slot1 ~= 0 then
			slot2 = slot3_1[slot1]
			slot2 = slot2 or slot4_1[slot1]

			if slot2 and slot2.count > 0 then
				slot5_1(slot2)
			else
				return true
			end
		end
	end) then
		return false
	end

	slot7_1 = AtelierMaterial.bindConfigTable()

	slot8_1 = function(slot0)
		local slot6
		for slot4, slot5 in ipairs(slot7_1.all) do
			slot6 = slot3_1[slot5]
			slot6 = slot6 or slot4_1[slot5]

			if slot6 and slot6.count > 0 and slot0:CanUseMaterial(slot6, slot0_1, slot2_1) then
				slot5_1(slot6)

				return
			end
		end

		return true
	end

	for slot13, slot14_1 in ipairs({
		AtelierFormulaCircle.TYPE.NORMAL,
		AtelierFormulaCircle.TYPE.ANY,
		AtelierFormulaCircle.TYPE.ELEMENT_CATEGORY,
		AtelierFormulaCircle.TYPE.CATEGORY,
		AtelierFormulaCircle.TYPE.ELEMENT,
		AtelierFormulaCircle.TYPE.NONE
	}) do
		if _.any(slot6, function (slot0)
			if slot0:GetLimitItemID() == 0 then
				if slot0:GetType() == slot14_1 then
					return slot8_1(slot0)
				end
			else
				return false
			end
		end) then
			return false
		end
	end

	return true
end

return slot0_0
