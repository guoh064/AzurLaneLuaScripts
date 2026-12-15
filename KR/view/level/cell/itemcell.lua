local slot0_0
slot0_0 = class("ItemCell", import("view.level.cell.LevelCellView"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0)

	slot0.go = slot1
	slot0.tf = slot0.go.transform
	slot0.line = {
		row = slot2,
		column = slot3
	}
	slot0.assetName = nil

	slot0:OverrideCanvas()
	slot0:ResetCanvasOrder()
end

slot0_0.Init = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0.info = CreateShell(slot1)
end

slot0_0.GetInfo = function(slot0)
	return slot0.info
end

slot0_0.GetOriginalInfo = function(slot0)
	local slot1, slot2
	slot1 = slot0.info

	if slot1 then
		slot2 = slot0.info
		slot1 = getmetatable(slot2)
	end

	return slot1 and slot1.__index
end

slot0_0.Update = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.info
	slot2 = slot0_1.loader

	slot2:GetPrefabBYStopLoading("chapter/" .. slot1_1.item, slot1_1.item, function (slot0)
		local slot1
		slot1 = slot0.transform
		slot1.name = slot1_1.item

		slot1:SetParent(slot0_1.go, false)

		slot1.anchoredPosition3D = slot1_1.itemOffset

		slot0_1:RecordCanvasOrder(slot1)
		slot0_1:AddCanvasOrder(slot1, slot0_1:GetCurrentOrder())
	end, "ChapterItem" .. slot0_1.line.row .. "_" .. slot0_1.line.column)
end

slot0_0.UpdateAsset = function(slot0, slot1)
	if not slot0.info or not slot1 or slot1 == rawget(slot0.info, "item") then
		return
	end

	slot0.info.item = slot1

	slot0:Update()
end

slot0_0.ClearLoader = function(slot0)
end

slot0_0.Clear = function(slot0)
	slot0.loader:ClearRequest("ChapterItem" .. slot0.line.row .. "_" .. slot0.line.column)
	slot0_0.super.Clear(slot0)
end

slot0_0.TransformItemAsset = function(slot0, slot1_1)
	local slot2_1
	if type(slot1_1) ~= "string" then
		return
	end

	slot2_1 = slot0:getConfig("ItemTransformPattern")

	if type(slot2_1) ~= "table" then
		return slot1_1
	end

	_.each(slot0:getExtraFlags(), function (slot0_2)
		if slot2_1[slot0_2] and (function ()
			local slot0
			slot0 = slot2_1[slot0_2][3]

			if not slot0 then
				return true
			end

			return math.random() <= slot0
		end)() then
			slot1_1 = string.gsub(slot1_1, slot2_1[slot0_2][1], slot2_1[slot0_2][2])
		end
	end)

	return slot1_1
end

return slot0_0
