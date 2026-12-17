slot0 = class("EnemyCellView")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

slot0.Ctor = function(slot0)
	slot0._extraEffectList = {}
end

slot0.SetPoolType = function(slot0, slot1)
	slot0.poolType = slot1
end

slot0.GetPoolType = function(slot0)
	return slot0.poolType
end

slot0.ClearExtraEffects = function(slot0)
	slot0:GetLoader():RemoveInst(slot0.tf)
	table.clear(slot0._extraEffectList)
end

slot0.LoadExtraEffects = function(slot0_1, slot1)
	local slot3, slot6
	if slot1 and #slot1 > 0 then
		local slot2_1
		slot2_1 = "effect/" .. slot1
		slot3 = slot0_1:GetLoader()
		slot6 = slot0_1:GetLoader()

		slot3:RegisterInst(slot0_1.tf, slot6:GetPrefab(slot2_1, slot1, true, function (slot0)
			slot0_1._extraEffectList[slot2_1] = slot0

			setParent(slot0, slot0_1.tf, false)

			slot0.transform.localScale = slot0.transform.localScale

			slot0_1:ResetCanvasOrder()
		end))
	end
end

slot0.RefreshEnemyTplIcons = function(slot0, slot1, slot2)
	local slot3, slot6, slot9, slot10, slot4_1
	slot3 = slot0.tf:Find("random_buff_container")

	if not slot3 then
		return
	end

	slot4_1 = {}

	if slot1.icon_type == 1 then
		slot6 = slot1.type

		if ChapterConst.EnemySize[slot6] == 1 or not ChapterConst.EnemySize[slot6] then
			table.insert(slot4_1, "xiao")
		elseif ChapterConst.EnemySize[slot6] == 2 then
			table.insert(slot4_1, "zhong")
		elseif ChapterConst.EnemySize[slot6] == 3 then
			table.insert(slot4_1, "da")
		end
	end

	if slot1.bufficon and #slot1.bufficon > 0 then
		table.insertto(slot4_1, slot1.bufficon)
	end

	slot9 = slot0.line.row
	slot10 = slot0.line.column
	slot6 = underscore(slot2:GetWeather(slot9, slot10))
	slot6 = slot6:chain()
	slot6 = slot6:filter(function (slot0)
		return slot0 == ChapterConst.FlagWeatherFog
	end)

	slot6:each(function (slot0)
		table.insert(slot4_1, pg.weather_data_template[slot0].buff_icon)
	end)
	setActive(slot3, true)
	LevelGrid.AlignListContainer(slot3, #slot4_1)

	for slot9, slot10 in ipairs(slot4_1) do
		if #slot10 > 0 then
			slot0:GetLoader():GetImageSprite("ui/share/ship_gizmos_atlas", slot10, slot3:GetChild(slot9 - 1))
		end
	end
end

slot0.Clear = function(slot0)
	LevelCellView.Clear(slot0)
	slot0:ClearExtraEffects()
end

return slot0
