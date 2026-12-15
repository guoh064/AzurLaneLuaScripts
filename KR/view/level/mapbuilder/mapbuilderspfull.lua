local slot0_0
slot0_0 = class("MapBuilderSPFull", import(".MapBuilderSP"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPESPFULL
end

slot0_0.getUIName = function(slot0)
	return "LevelSelectSPFullUI"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.progressText = slot0._tf:Find("Story/Desc/Digit")
	slot0.mapSwitchList = slot0._tf:Find("Battle/MapItems/List")
end

slot0_0.UpdateButtons = function(slot0)
	local slot1, slot2
	slot0_0.super.UpdateButtons(slot0)

	slot1 = slot0:getMaps()
	slot2 = {}

	if slot0.contextData.map:isRemaster() then
		slot2 = pg.re_map_template[slot0.contextData.map:getRemaster()].drop_gain
	end

	setActive(slot0.sceneParent.eventContainer, #slot2 <= 0 and #slot1 <= 1)

	if slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE then
		slot0:UpdateSwitchMapButtons()
	else
		slot0.sceneParent:HideBtns()
	end
end

slot0_0.OnHide = function(slot0)
	slot0.sceneParent:HideBtns()
	slot0_0.super.OnHide(slot0)
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1, slot9, slot3_1
	slot1 = getProxy(ChapterProxy)
	slot3_1 = {}

	for slot7, slot8 in ipairs(slot0_1.displayChapterIDs) do
		slot9 = slot1:getChapterById(slot8)

		if slot9:isUnlock() or slot9:activeAlways() then
			table.insert(slot3_1, slot9)
		end
	end

	table.clear(slot0_1.chapterTFsById)
	UIItemList.StaticAlign(slot0_1.itemHolder, slot0_1.chapterTpl, #slot3_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot3_1[slot1 + 1]

		slot0_1:UpdateMapItem(slot2, slot3)

		slot2.name = "Chapter_" .. slot3.id
		slot0_1.chapterTFsById[slot3.id] = slot2
	end)
end

slot0_0.UpdateSwitchMapButtons = function(slot0_1)
	local slot1, slot2, slot3, slot7, slot8, slot9, slot10, slot4_1, slot5_1
	slot1 = slot0_1.contextData.displayMode == slot0_0.DISPLAY.BATTLE
	slot2, slot3 = slot0_1.contextData.map:isActivity()
	slot4_1 = slot0_1.contextData.map
	slot5_1 = slot0_1:getMaps()

	if #slot5_1 > 1 then
		slot8 = slot0_1.mapSwitchList

		UIItemList.StaticAlign(slot0_1.mapSwitchList, slot8:GetChild(0), #slot5_1, function (slot0, slot1, slot2)
			local slot4, slot5, slot6, slot9, slot10, slot3_2, slot7_2, slot8_2
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3_2 = slot5_1[slot1 + 1]
			slot4 = slot3_2:getMapType()

			setActive(slot2:Find("Unselect"), slot3_2.id ~= slot4_1.id)
			setActive(slot2:Find("Selected"), slot3_2.id == slot4_1.id)

			slot5 = nil
			slot6 = slot3_2:getConfig("map_name")

			if #(slot6 or "") > 0 then
				slot5 = i18n(slot6)
			elseif slot4 == Map.ACT_EXTRA then
				if slot3_2:getChapters()[1]:IsSpChapter() then
					slot5 = i18n("levelscene_mapselect_sp")
				else
					slot5 = i18n("levelscene_mapselect_ex")
				end
			else
				slot7_2 = slot3_2.id % 10
				slot8_2 = assert
				slot9 = slot7_2 == 1 or slot7_2 == 2

				slot8_2(slot9)

				slot5 = i18n("levelscene_mapselect_part" .. slot7_2)
			end

			if slot4 == Map.ACT_EXTRA then
				slot7_2 = slot3_2:getChapters()[1]

				if slot7_2:IsSpChapter() then
					setActive(slot2:Find("Tip"), slot3_2.id ~= slot4_1.id and getProxy(ChapterProxy):IsActivitySPChapterActive(pg.expedition_data_by_map[slot7_2:getConfig("map")].on_activity) and SettingsProxy.IsShowActivityMapSPTip())
				end
			end

			setText(slot2:Find("Unselect/Text"), slot5)
			setText(slot2:Find("Selected/Text"), slot5)

			slot7_2, slot8_2 = slot3_2:isUnlock()
			slot9 = getProxy(PlayerProxy):getRawData().id
			slot10 = nil

			if slot7_2 then
				slot10 = PlayerPrefs.GetInt("MapFirstUnlock" .. slot3_2.id .. "_" .. slot9, 0) == 0
			end

			setActive(slot2:Find("Unselect/Lock"), not slot7_2 or slot10)
			onButton(slot0_1, slot2, function ()
				if slot3_2.id == slot4_1.id then
					return
				end

				if slot7_2 then
					slot0_1:emit(LevelUIConst.SET_MAP, slot3_2.id)
				else
					pg.TipsMgr.GetInstance():ShowTips(slot8_2)
				end
			end, SFX_PANEL)
		end)
	else
		setActive(slot0_1._tf:Find("Battle/MapItems"), false)
	end

	slot7 = setActive
	slot8 = slot0_1.sceneParent.actExtraRank

	if slot4_1:getConfig("type") == Map.ACT_EXTRA then
		slot10 = getProxy(ActivityProxy)
		slot9 = _.any(slot10:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_EXTRA_CHAPTER_RANK), function (slot0)
			local slot3, slot1_2
			if not slot0 or slot0:isEnd() then
				return
			end

			slot1_2 = slot0:getConfig("config_data")[1]
			slot3 = slot4_1

			return _.any(slot3:getChapters(), function (slot0)
				if not slot0:IsEXChapter() then
					return false
				end

				return table.contains(slot0:getConfig("boss_expedition_id"), slot1_2)
			end)
		end)
	else
		slot9 = false
	end

	slot7(slot8, slot9)
	setActive(slot0_1.sceneParent.actExchangeShopBtn, not ActivityConst.HIDE_PT_PANELS and not inRemasterMap and slot0_1.sceneParent:IsActShopActive())

	slot7 = slot0_1.contextData.map and getProxy(ActivityProxy):getActivityById(slot0_1.contextData.map:getConfig("on_activity"))
	slot7 = slot7 or nil
	slot8 = nil

	if slot7 and not slot7:isEnd() then
		slot8 = slot7:GetConfigClientPTActivity()
	end

	slot0_1.sceneParent:updatePtActivity(slot8)
	setActive(slot0_1.sceneParent.ptTotal, not ActivityConst.HIDE_PT_PANELS and not inRemasterMap and slot3 and slot0_1.sceneParent.ptActivity and not slot0_1.sceneParent.ptActivity:isEnd() and slot1)
	slot0_1.sceneParent:updateCountDown()
end

slot0_0.PlayEnterAnim = function(slot0)
	local slot1, slot5, slot2_1
	slot1 = slot0.contextData.map
	slot2_1 = slot0:getMaps()

	if #slot2_1 > 1 then
		slot5 = slot0.mapSwitchList

		UIItemList.StaticAlign(slot0.mapSwitchList, slot5:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot6, slot7
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot2_1[slot1 + 1]
			slot4, slot5 = slot3:isUnlock()
			slot6 = getProxy(PlayerProxy):getRawData().id
			slot7 = nil

			if slot4 then
				slot7 = PlayerPrefs.GetInt("MapFirstUnlock" .. slot3.id .. "_" .. slot6, 0) == 0
			end

			setActive(slot2:Find("Unselect/Lock"), not slot4 or slot7)

			if slot7 then
				quickPlayAnimation(slot2:Find("Unselect"), "anim_spfullui_unlock")
				PlayerPrefs.SetInt("MapFirstUnlock" .. slot3.id .. "_" .. slot6, 1)
			end
		end)
	else
		setActive(slot0._tf:Find("Battle/MapItems"), false)
	end
end

slot0_0.getMaps = function(slot0)
	local slot1
	slot1 = slot0.contextData.map
	slot3 = nil

	return _.select((not slot1:isRemaster() or getProxy(ChapterProxy):getRemasterMaps(slot1.remasterId)) and getProxy(ChapterProxy):getMapsByActivities(slot1:getConfig("on_activity")), function (slot0)
		return slot0:getMapType() ~= Map.ACTIVITY_HARD
	end)
end

return slot0_0
