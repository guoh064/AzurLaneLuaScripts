local slot0_0
slot0_0 = class("AtelierActivity", import(".VirtualBagActivity"))

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.items = {}
	slot0.completeAllTools = {}
	slot0.slots = _.map({
		1,
		2,
		3,
		4,
		5
	}, function ()
		return {
			0,
			0
		}
	end)

	slot0:InitAllFormulas()
end

slot0_0.GetItems = function(slot0)
	return slot0.items
end

slot0_0.InitItems = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		local slot1
		slot1 = slot0.key
		slot0_1.items[slot1] = slot0_1.items[slot1] or AtelierMaterial.New({
			configId = slot1
		})
		slot0_1.items[slot1].count = slot0_1.items[slot1].count + slot0.value
	end)
end

slot0_0.GetSlots = function(slot0)
	return slot0.slots
end

slot0_0.UpdateBuffSlots = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		slot0_1.slots[slot0.pos] = {
			slot0.itemid,
			slot0.itemnum
		}
	end)
end

slot0_0.AddItem = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetConfigID()
	slot0.items[slot2] = slot0.items[slot2] or AtelierMaterial.New({
		configId = slot2
	})
	slot0.items[slot2].count = slot0.items[slot2].count + slot1.count
end

slot0_0.GetItemById = function(slot0, slot1)
	return slot0.items[slot1]
end

slot0_0.subItemCount = function(slot0, slot1, slot2)
	if not slot0.items[slot1] then
		return
	end

	slot0.items[slot1].count = math.max(0, slot0.items[slot1].count - slot2)
end

slot0_0.GetAllVitems = function(slot0)
	return table.map(slot0:GetItems(), function (slot0)
		return slot0.count
	end)
end

slot0_0.getVitemNumber = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetItemById(slot1)

	return slot2 and slot2.count or 0
end

slot0_0.addVitemNumber = function(slot0, slot1, slot2)
	slot0:AddItem(AtelierMaterial.New({
		configId = slot1,
		count = slot2
	}))
end

slot0_0.subVitemNumber = function(slot0, slot1, slot2)
	slot0:subItemCount(slot1, slot2)
end

slot0_0.GetFormulas = function(slot0)
	return slot0.formulas
end

slot0_0.GetFormulasByVersion = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot0.formulas) do
		if slot7:getConfig("version") == slot1 then
			table.insert(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.InitAllFormulas = function(slot0_1)
	slot0_1.formulas = {}

	_.each(pg.activity_ryza_recipe.all, function (slot0)
		slot0_1.formulas[slot0] = AtelierFormula.New({
			configId = slot0
		})
	end)
end

slot0_0.InitFormulaUseCounts = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		slot0_1.formulas[slot0.key]:SetUsedCount(slot0.value)
	end)
end

slot0_0.AddFormulaUseCount = function(slot0, slot1, slot2)
	slot0.formulas[slot1]:SetUsedCount(slot0.formulas[slot1]:GetUsedCount() + slot2)
end

slot0_0.IsCompleteAllTools = function(slot0, slot1_1)
	slot1_1 = slot1_1 or 1

	if slot0.completeAllTools[slot1_1] then
		return true
	end

	slot0.completeAllTools[slot1_1] = _.all(_.values(slot0.formulas), function (slot0)
		if slot0:getConfig("version") == slot1_1 then
			if slot0:GetType() ~= AtelierFormula.TYPE.TOOL then
				return true
			end

			return not slot0:IsAvaliable()
		end

		return true
	end)

	return slot0.completeAllTools[slot1_1]
end

return slot0_0
