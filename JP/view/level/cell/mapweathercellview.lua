local slot0_0
slot0_0 = class("MapWeatherCellView", import(".StaticCellView"))

slot0_0.Ctor = function(slot0, ...)
	slot0_0.super.Ctor(slot0, ...)

	slot0.weatherPrefabs = {}
end

slot0_0.GetOrder = function(slot0)
	return ChapterConst.CellPriorityUpperEffect
end

slot0_0.Update = function(slot0_1, slot1)
	local slot8, slot9
	if IsNil(slot0_1.go) then
		local slot6_1
		slot6_1 = "_"

		slot0_1:PrepareBase("weathers" .. slot0_1.line.row .. slot6_1 .. slot0_1.line.column)
	end

	for slot5, slot6_1 in ipairs(slot1) do
		if not slot0_1.weatherPrefabs[slot6_1] then
			slot0_1.weatherPrefabs[slot6_1] = true
			slot8 = pg.weather_data_template[slot6_1].icon

			if slot8 and #slot8 > 0 then
				slot9 = slot0_1:GetLoader()

				slot9:GetPrefab("ui/" .. slot8, slot8, function (slot0)
					setParent(slot0, slot0_1.tf)
					setActive(slot0, true)
					slot0_1:OnLoadedPrefab(slot0, slot6_1)
				end, "Weather" .. slot6_1)
			elseif IsUnityEditor then
				slot9 = GameObject("weatherID_" .. slot6_1)

				slot0_1:GetLoader():RegisterLoaded("Weather" .. slot6_1, slot9)
				setParent(slot9, slot0_1.tf)
				setActive(slot9, true)
			end
		end
	end

	for slot5, slot6 in pairs(slot0_1.weatherPrefabs) do
		if not table.contains(slot1, slot5) then
			slot0_1:GetLoader():ClearRequest("Weather" .. slot5)

			slot0_1.weatherPrefabs[slot5] = nil
		end
	end
end

slot0_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0.weatherPrefabs) do
		if isa(slot5, RequestPackage) then
			slot0:GetLoader():CancelRequest(slot5)
		end
	end

	table.clear(slot0.weatherPrefabs)
	slot0_0.super.Clear(slot0)
end

slot0_0.OnLoadedPrefab = function(slot0, slot1, slot2)
	local slot4, slot3_1
	if slot2 == ChapterConst.FlagWeatherFog then
		slot3_1 = tf(slot1).childCount
		slot4 = math.random(1, slot3_1)

		for slot8 = 1, slot3_1 do
			setActive(tf(slot1):GetChild(slot8 - 1), slot8 == slot4)
		end
	elseif slot2 == ChapterConst.FlagWeatherFogVisible then
		slot3_1 = WorldConst.Pos2FogRes(slot0.line.row, slot0.line.column)

		eachChild(tf(slot1), function (slot0, slot1)
			setActive(slot0, slot0.name == slot3_1)
		end)
	end
end

return slot0_0
