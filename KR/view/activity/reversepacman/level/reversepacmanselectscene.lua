local slot0_0, slot1_0, slot2_0
slot0_0 = class("ReversePacmanSelectScene", import("view.base.BaseUI"))
slot0_0.LEVEL_TYPES = {
	EASY = 1,
	HARD = 2
}
slot0_0.SHIP_TYPES = {
	ALL = 0,
	FOLLOW = 1,
	FLEXIBLE = 3,
	PREJUDGE = 2
}
slot1_0 = pg.activity_chasing_level
slot2_0 = pg.activity_chasing_character

slot0_0.getUIName = function(slot0)
	return "ReversePacmanSelectUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	setText(slot0_1.uiDeployTipText, i18n("reverse_pacman_deploy_tip"))

	slot2 = slot0_1.uiLevelPanelTF

	setText(slot2:Find("left/title/Text"), i18n("reverse_pacman_select_level_title"))

	slot2 = slot0_1.uiShipPanelTF

	setText(slot2:Find("left/title/Text"), i18n("reverse_pacman_select_ship_title"))

	slot3 = slot0_1.uiTopTF

	onButton(slot0_1, slot3:Find("back"), function ()
		slot0_1:onBackPressed()
	end, SOUND_BACK)

	slot3 = slot0_1.uiTopTF

	onButton(slot0_1, slot3:Find("home"), function ()
		slot0_1:quickExitFunc()
	end, SOUND_BACK)
	setActive(slot0_1.uiLevelPanelTF, true)
	eachChild(slot0_1.uiLevelTogglesTF, function (slot0)
		local slot1_2
		slot1_2 = tonumber(slot0.name)

		setText(slot0:Find("Text"), i18n("reverse_pacman_level_type_" .. slot1_2))
		onToggle(slot0_1, slot0, function (slot0)
			if slot0 then
				slot0_1:UpdateLevelList(slot1_2)
			end
		end)
	end)

	slot3 = slot0_1.uiLevelContentTF
	slot0_1.levelUIList = UIItemList.New(slot0_1.uiLevelContentTF, slot3:Find("tpl"))
	slot1 = slot0_1.levelUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateLevelTpl(slot1, slot2)
		end
	end)
	onButton(slot0_1, slot0_1.uiDeployBtn, function ()
		slot0_1:SwitchShipView()
	end, SFX_PANEL)

	slot3 = slot0_1.uiMapAwardTF
	slot0_1.awardUIList = UIItemList.New(slot0_1.uiMapAwardTF, slot3:Find("tpl"))
	slot1 = slot0_1.awardUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.awards[slot1 + 1]

			updateDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end, SFX_PANEL)
			setActive(slot2:Find("got"), slot0_1.levelGradeRecords[slot0_1.selLevelId])
		end
	end)
	setActive(slot0_1.uiShipPanelTF, false)
	eachChild(slot0_1.uiShipTogglesTF, function (slot0)
		local slot1_2
		slot1_2 = tonumber(slot0.name)

		setText(slot0:Find("Text"), slot1_2)
		setText(slot0:Find("Text"), i18n("reverse_pacman_ship_type_" .. slot1_2))
		onToggle(slot0_1, slot0, function (slot0)
			if slot0 then
				slot0_1:UpdateShipList(slot1_2)
			end
		end)
	end)

	slot3 = slot0_1.uiShipContentTF
	slot0_1.shipUIList = UIItemList.New(slot0_1.uiShipContentTF, slot3:Find("tpl"))
	slot1 = slot0_1.shipUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateShipTpl(slot1, slot2)
		end
	end)
	onButton(slot0_1, slot0_1.uiAutoBtn, function ()
		slot0_1:ApplyAutoDeploy()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiStartBtn, function ()
		local slot1, slot3
		if not underscore.any(slot0_1.slotShipIds, function (slot0)
			return slot0 ~= 0
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_deploy_empty"))

			return
		end

		slot1 = {}

		for slot5, slot6 in ipairs(slot0_1.buffIds) do
			if slot6 ~= 0 then
				slot1[slot5] = slot0_1.activity:GetVitemNumber(pg.activity_chasing_skill[slot6].item_id)
			else
				slot1[slot5] = 0
			end
		end

		slot3 = slot0_1.activity:GetVitemNumber(pg.activity_chasing_skill[ReversePacmanConst.BUFF_EDU].item_id)

		slot0_1:emit(ReversePacmanSelectMediator.GO_SCENE, SCENE.REVERSE_PACMAN_GAME, {
			levelId = slot0_1.selLevelId,
			slotShipIds = slot0_1.slotShipIds,
			buffIds = slot0_1.buffIds,
			buffCnts = slot1,
			eduBuffCnt = slot3
		})
	end, SFX_PANEL)

	slot3 = slot0_1.uiBuffSlotsTF
	slot0_1.buffSlotUIList = UIItemList.New(slot0_1.uiBuffSlotsTF, slot3:Find("tpl"))
	slot1 = slot0_1.buffSlotUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.buffIds[slot1 + 1]
			slot4 = slot3 == 0

			setActive(slot2:Find("empty"), slot4)
			setActive(slot2:Find("icon"), not slot4)

			if not slot4 then
				LoadImageSpriteAsync(pg.activity_chasing_skill[slot3].icon, "", slot2:Find("icon"))
			end

			setActive(slot2:Find("Text"), false)
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = slot0_1.buffSubView

				slot0:ExecuteAction("Show", slot0_1.mapData.skillSlotCount, function ()
					slot0_1:UpdateShipViewWithBuff()
				end)
			end, SFX_PANEL)
		end
	end)

	slot0_1.buffSubView = ReversePacmanBuffSubView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
end

slot0_0.SetData = function(slot0)
	local slot1, slot2, slot8
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN)

	assert(slot0.activity and not slot0.activity:isEnd(), "not exist act, type: " .. ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN)

	slot0.mapDataDic = {}

	for slot4, slot5 in ipairs(slot1_0.all) do
		slot0.mapDataDic[slot5] = require("view.activity.ReversePacman.Maps." .. slot1_0[slot5].map_json)
	end

	slot0.gridType2tpl = {
		[ReversePacmanConst.GRID.BLOCK] = slot0.uiMapTpls:Find("block"),
		[ReversePacmanConst.GRID.ROAD] = slot0.uiMapTpls:Find("road"),
		[ReversePacmanConst.GRID.SPAWN] = slot0.uiMapTpls:Find("spawn"),
		[ReversePacmanConst.GRID.DEPLOY] = slot0.uiMapTpls:Find("deploy")
	}
	slot0.levelTimeRecords = slot0.activity:GetStageDataList()
	slot1 = underscore.keys(slot0.levelTimeRecords)
	slot0.unlockHard = #slot1 > 0
	slot0.levelGradeRecords = {}

	for slot5, slot6 in ipairs(slot1) do
		slot8 = slot0.mapDataDic[slot6].duration
		slot0.levelGradeRecords[slot6] = ReversePacmanConst.GetGrade(slot8 - slot0.levelTimeRecords[slot6], slot8, slot0.mapDataDic[slot6].ratingThresholds)
	end

	slot2 = slot0.activity
	slot0.allSortShipIds = slot2:GetRoleIds()

	table.sort(slot0.allSortShipIds, CompareFuncs({
		function (slot0)
			return -slot2_0[slot0].base_speed
		end,
		function (slot0)
			return slot0
		end
	}))
end

slot0_0.didEnter = function(slot0)
	local slot1
	slot0:SetData()

	slot1 = slot0.uiLevelTogglesTF:Find(tostring(slot0_0.LEVEL_TYPES.HARD))

	setActive(slot1:Find("lock"), not slot0.unlockHard)
	onButton(slot0, slot1:Find("lock"), function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_select_level_lock_tip"))
	end, SFX_PANEL)
	slot0:UpdateLevelToggleTips()
	setToggleEnabled(slot1, slot0.unlockHard)
	triggerToggle(slot0.uiLevelTogglesTF:Find(tostring(slot0.contextData.levelType or slot0_0.LEVEL_TYPES.EASY)), true)
end

slot0_0.UpdateLevelToggleTips = function(slot0_1)
	local slot3, slot4
	slot3 = slot0_1.uiLevelTogglesTF

	setActive(slot3:Find(tostring(slot0_0.LEVEL_TYPES.EASY) .. "/tip"), underscore.any(slot1_0.all, function (slot0)
		local slot1, slot3
		slot1 = slot0_1.activity:IsUnlockStage(slot0)
		slot3 = slot1_0[slot0].difficulty

		return slot3 == slot0_0.LEVEL_TYPES.EASY and slot1 and not slot0_1.levelGradeRecords[slot0] and slot0_1.activity:IsLevelTip(slot0)
	end))

	slot4 = slot0_1.uiLevelTogglesTF

	setActive(slot4:Find(tostring(slot0_0.LEVEL_TYPES.HARD) .. "/tip"), underscore.any(slot1_0.all, function (slot0)
		local slot1, slot3
		slot1 = slot0_1.activity:IsUnlockStage(slot0)
		slot3 = slot1_0[slot0].difficulty

		return slot3 == slot0_0.LEVEL_TYPES.HARD and slot1 and not slot0_1.levelGradeRecords[slot0] and slot0_1.activity:IsLevelTip(slot0)
	end))
end

slot0_0.SwitchLevelView = function(slot0)
	setActive(slot0.uiLevelPanelTF, true)
	setActive(slot0.uiDeployBtn, true)
	setActive(slot0._tf:Find("right/awards"), true)
	setActive(slot0.uiShipPanelTF, false)
	slot0:SetDeployVisibility(false)
end

slot0_0.UpdateLevelList = function(slot0_1, slot1)
	local slot3
	slot0_1.levelType = slot1
	slot0_1.contextData.levelType = slot1
	slot0_1.showLevelIds = {}

	for slot5, slot6 in ipairs(slot1_0.all) do
		if slot1_0[slot6].difficulty == slot1 then
			table.insert(slot0_1.showLevelIds, slot6)
		end
	end

	slot0_1.levelUIList:align(#slot0_1.showLevelIds)

	slot3 = (function ()
		for slot3, slot4 in ipairs(slot0_1.showLevelIds) do
			if not slot0_1.levelGradeRecords[slot4] and slot0_1.activity:IsUnlockStage(slot4) then
				return slot4
			end
		end

		return slot0_1.showLevelIds[1]
	end)()

	triggerButton(slot0_1.uiLevelContentTF:Find(tostring(slot3)))
	scrollToIndex(slot0_1.levelUIList.container, table.indexof(slot0_1.showLevelIds, slot3))
end

slot0_0.UpdateLevelTpl = function(slot0_1, slot1, slot2_1)
	local slot4, slot7, slot9, slot10, slot3_1, slot5_1, slot6_1
	slot3_1 = slot0_1.showLevelIds[slot1 + 1]
	slot2_1.name = tostring(slot3_1)
	slot4 = slot1_0[slot3_1]

	setText(slot2_1:Find("unsel/Text"), slot4.name)
	setText(slot2_1:Find("sel/Text"), slot4.name)

	slot5_1 = slot0_1.levelGradeRecords[slot3_1]

	setActive(slot2_1:Find("sel/grade"), slot5_1)
	setActive(slot2_1:Find("unsel/grade"), slot5_1)

	if slot5_1 then
		LoadImageSpriteAtlasAsync("ui/reversepacmanui_atlas", "level_" .. slot5_1, slot2_1:Find("sel/grade/Image"))
		LoadImageSpriteAtlasAsync("ui/reversepacmanui_atlas", "level_" .. slot5_1 .. "_1", slot2_1:Find("unsel/grade/Image"))
	end

	slot6_1 = slot0_1.activity:IsUnlockStage(slot3_1)
	slot7 = slot0_1.selLevelId == slot3_1

	setActive(slot2_1:Find("lock"), not slot6_1)

	slot10 = slot2_1

	setActive(slot2_1.Find(slot10, "sel"), slot6_1 and slot7)

	slot10 = slot2_1

	setActive(slot2_1.Find(slot10, "unsel"), slot6_1 and not slot7)

	slot10 = slot2_1

	setActive(slot2_1.Find(slot10, "tip"), slot6_1 and not slot5_1 and slot0_1.activity:IsLevelTip(slot3_1))

	if not slot6_1 then
		setText(slot2_1:Find("lock/Text"), slot4.unlock_date)

		slot9 = pg.TimeMgr.GetInstance()
		slot10 = slot9:parseTimeFromConfig(slot4.unlock_date[1])

		setText(slot2_1:Find("lock/Text"), i18n("reverse_pacman_unlock_date_tip", slot9:STimeDescS(slot10, "%m"), slot9:STimeDescS(slot10, "%d")))
	end

	onButton(slot0_1, slot2_1, function ()
		if not slot6_1 then
			return
		end

		if slot0_1.selLevelId and slot3_1 == slot0_1.selLevelId then
			return
		end

		if not slot5_1 then
			slot0_1.activity:SetLevelTip(slot3_1)
			setActive(slot2_1:Find("tip"), false)
			slot0_1:UpdateLevelToggleTips()
		end

		slot0_1.selLevelId = slot3_1

		slot0_1.levelUIList:align(#slot0_1.showLevelIds)
		slot0_1:UpdateLevelView()
	end, SFX_PANEL)
end

slot0_0.UpdateLevelView = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot1_0[slot0.selLevelId]
	slot0.mapData = slot0.mapDataDic[slot0.selLevelId]

	setText(slot0.uiMapInfosTF:Find("terrain"), slot1.terrain_tags)
	setText(slot0.uiMapInfosTF:Find("time"), slot0.mapData.duration .. "s")
	setText(slot0.uiMapInfosTF:Find("monster_cnt"), #slot0.mapData.spawnPoints)
	setText(slot0.uiMapInfosTF:Find("monster_speed"), slot1.monster_speed_rating)

	slot2 = slot0.levelGradeRecords[slot0.selLevelId]

	setActive(slot0.uiMapGradeExistTF, slot2)
	setActive(slot0.uiMapGradeNoTF, not slot2)

	if slot2 then
		LoadImageSpriteAtlasAsync("ui/reversepacmanui_atlas", "level_" .. slot2, slot0.uiMapGradeExistTF:Find("Image"), true)
	end

	slot3 = slot1.first_clear_reward
	slot0.awards = {}

	if slot3 and type(slot3) == "table" then
		slot0.awards = underscore.map(slot3, function (slot0)
			return Drop.Create(slot0)
		end)
	end

	slot0.awardUIList:align(#slot0.awards)
	slot0:UpdateMap()
	slot0:SetDeployVisibility(false)
end

slot0_0.UpdateMap = function(slot0_1)
	local slot1, slot2, slot14, slot15, slot16, slot17
	removeAllChildren(slot0_1.uiMapGridsTF)
	removeAllChildren(slot0_1.uiMapRolesTF)

	slot1 = ReversePacmanConst.GRID_SIZE_2
	slot2 = {
		x = slot0_1.mapData.width * slot1.x,
		y = slot0_1.mapData.height * slot1.y
	}

	setSizeDelta(slot0_1.uiMapGridsTF, slot2)
	setSizeDelta(slot0_1.uiMapRolesTF, slot2)

	slot0_1.deployTFs = {}
	slot0_1.deployPosList = {}
	slot0_1.monsterPosList = {}

	for slot6_1, slot7 in ipairs(slot0_1.mapData.grid) do
		for slot11, slot12 in ipairs(slot7) do
			slot14 = cloneTplTo(slot0_1.gridType2tpl[slot12 ~= ReversePacmanConst.GRID.BLOCK and ReversePacmanConst.GRID.ROAD or ReversePacmanConst.GRID.BLOCK], slot0_1.uiMapGridsTF)
			slot14.name = slot11 .. "_" .. slot6_1

			setActive(slot14, true)

			slot15 = (slot11 - 1) * slot1.x - slot2.x / 2 + slot1.x / 2
			slot16 = slot2.y / 2 - (slot6_1 - 1) * slot1.y - slot1.y / 2

			setLocalPosition(slot14, Vector2(slot15, slot16))

			if slot12 == ReversePacmanConst.GRID.DEPLOY then
				slot17 = cloneTplTo(slot0_1.gridType2tpl[slot12], slot0_1.uiMapRolesTF)

				table.insert(slot0_1.deployTFs, slot17)
				table.insert(slot0_1.deployPosList, {
					x = slot11,
					y = slot6_1
				})
				setLocalPosition(slot17, Vector2(slot15, slot16))
			elseif slot12 == ReversePacmanConst.GRID.SPAWN then
				slot17 = cloneTplTo(slot0_1.gridType2tpl[slot12], slot0_1.uiMapRolesTF)

				table.insert(slot0_1.monsterPosList, {
					x = slot11,
					y = slot6_1
				})
				setLocalPosition(slot17, Vector2(slot15, slot16))
			end
		end
	end

	for slot6_1, slot7 in ipairs(slot0_1.deployTFs) do
		onButton(slot0_1, slot7, function ()
			if slot0_1.selSlot and slot0_1.selSlot == slot6_1 then
				return
			end

			slot0_1.selSlot = slot6_1

			slot0_1:UpdateShipViewWithShipOrSlot()
		end, SFX_PANEL)
	end
end

slot0_0.SetDeployVisibility = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.deployTFs) do
		setActive(slot6, slot1)
	end
end

slot0_0.SwitchShipView = function(slot0)
	local slot4
	setActive(slot0.uiLevelPanelTF, false)
	setActive(slot0.uiDeployBtn, false)

	slot4 = "right/awards"

	setActive(slot0._tf:Find(slot4), false)
	setActive(slot0.uiShipPanelTF, true)
	slot0:SetDeployVisibility(true)

	slot0.slotShipIds = {}

	for slot4 = 1, #slot0.deployTFs do
		table.insert(slot0.slotShipIds, 0)
	end

	slot0.selSlot = 1

	if not slot0.shipType then
		triggerToggle(slot0.uiShipTogglesTF:Find(tostring(slot0_0.SHIP_TYPES.ALL)), true)
	end

	slot0:UpdateShipView()
end

slot0_0.UpdateShipView = function(slot0)
	slot0:UpdateShipViewWithShipOrSlot()
	slot0:UpdateShipViewWithBuff()
end

slot0_0.UpdateShipList = function(slot0, slot1)
	slot0.shipType = slot1
	slot0.showShipIds = {}

	for slot5, slot6 in ipairs(slot0.allSortShipIds) do
		if slot1 == slot0_0.SHIP_TYPES.ALL or slot2_0[slot6].ai_type == slot1 then
			table.insert(slot0.showShipIds, slot6)
		end
	end

	slot0.shipUIList:align(#slot0.showShipIds)
end

slot0_0.UpdateShipTpl = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = slot0_1.showShipIds[slot1 + 1]
	slot2.name = tostring(slot3_1)
	slot4 = slot2_0[slot3_1]

	setText(slot2:Find("name"), HXSet.hxLan(slot4.name))
	setActive(slot2:Find("recommend"), table.contains(slot0_1.recommendIds, slot3_1))
	setActive(slot2:Find("sel"), slot3_1 == slot0_1.slotShipIds[slot0_1.selSlot])
	setActive(slot2:Find("occupy"), table.contains(slot0_1.slotShipIds, slot3_1))
	LoadImageSpriteAsync(slot4.sd_avatar, "", slot2:Find("icon"))

	slot5 = ReversePacmanHomeConst.GetSpeedLevel(slot4.base_speed)
	slot6 = slot2:Find("speed/Text")

	setTextColor(slot6, Color.white)
	setScrollText(slot6, i18n("reverse_pacman_select_ship_speed", slot5.value))
	setScrollText(slot2:Find("tags/resume/Text"), slot4.resume_text)
	setScrollText(slot2:Find("tags/trait/Text"), slot4.trait_text)
	onButton(slot0_1, slot2, function ()
		local slot0
		slot0 = slot3_1

		if slot0_1.slotShipIds[slot0_1.selSlot] == slot3_1 then
			slot0 = 0
		end

		for slot4, slot5 in ipairs(slot0_1.slotShipIds) do
			if slot5 == slot3_1 then
				slot0_1.slotShipIds[slot4] = 0
			end
		end

		slot0_1.slotShipIds[slot0_1.selSlot] = slot0

		slot0_1:UpdateShipViewWithShipOrSlot()
		slot0_1:AutoSelEmotySlot()
	end, SOUND_BACK)
end

slot0_0.AutoSelEmotySlot = function(slot0_1)
	local slot2
	slot2 = (function ()
		for slot3, slot4 in ipairs(slot0_1.slotShipIds) do
			if slot4 == 0 then
				return slot3
			end
		end
	end)()

	if slot2 and slot2 ~= slot0_1.selSlot then
		slot0_1.selSlot = slot2

		slot0_1:UpdateShipViewWithShipOrSlot()
	end
end

slot0_0.UpdateShipViewWithShipOrSlot = function(slot0_1)
	local slot4, slot5
	slot0_1.recommendIds = slot0_1.mapData.deployPoints[slot0_1.selSlot].recommendedRoleIds
	slot4 = {
		function (slot0)
			return table.contains(slot0_1.recommendIds, slot0) and 0 or 1
		end
	}

	slot5 = function(slot0)
		return slot0
	end

	slot4[2] = slot5

	table.sort(slot0_1.showShipIds, CompareFuncs(slot4))
	slot0_1.shipUIList:align(#slot0_1.showShipIds)

	for slot4, slot5 in ipairs(slot0_1.deployTFs) do
		setActive(slot5:Find("selected"), slot0_1.selSlot == slot4)
		setActive(slot5:Find("ship"), slot0_1.slotShipIds[slot4] ~= 0)

		if slot0_1.slotShipIds[slot4] ~= 0 then
			LoadImageSpriteAsync(slot2_0[slot0_1.slotShipIds[slot4]].sd_avatar, "", slot5:Find("ship/Image"))
		end
	end
end

slot0_0.UpdateShipViewWithBuff = function(slot0)
	slot1 = slot0.mapData.skillSlotCount
	slot0.buffIds = ReversePacmanBuffSubView.GetSelBuffIds(slot1)

	slot0.buffSlotUIList:align(slot1)
end

slot0_0.ApplyAutoDeploy = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot10
	slot1 = {}
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot0_1.allSortShipIds) do
		slot1[slot8] = true
	end

	for slot7 = 1, #slot0_1.deployTFs do
		slot8 = 0
		slot9 = slot0_1.mapData.deployPoints[slot7]
		slot10 = slot9 and slot9.recommendedRoleIds or {}

		for slot14, slot15 in ipairs(slot10) do
			if slot1[slot15] and not slot2[slot15] then
				slot8 = slot15
				slot2[slot15] = true

				break
			end
		end

		slot0_1.slotShipIds[slot7] = slot8

		if slot8 == 0 then
			table.insert(slot3, slot7)
		end
	end

	slot8 = function(slot0)
		return slot0
	end

	table.sort(slot3, CompareFuncs({
		function (slot0)
			return slot0_1:_GetNeaestDis(slot0)
		end,
		slot8
	}))

	slot4 = 1

	for slot8, slot9 in ipairs(slot3) do
		while slot4 <= #slot0_1.allSortShipIds and slot2[slot0_1.allSortShipIds[slot4]] do
			slot4 = slot4 + 1
		end

		slot10 = slot0_1.allSortShipIds[slot4]

		if not slot10 then
			break
		end

		slot0_1.slotShipIds[slot9] = slot10
		slot2[slot10] = true
		slot4 = slot4 + 1
	end

	slot0_1:UpdateShipViewWithShipOrSlot()
end

slot0_0._GetNeaestDis = function(slot0, slot1)
	local slot2, slot9
	slot2 = 0
	slot3 = slot0.deployPosList[slot1]

	for slot7, slot8 in ipairs(slot0.monsterPosList) do
		slot9 = math.abs(slot8.x - slot3.x) + math.abs(slot8.y - slot3.y)
		slot2 = slot2 == 0 and slot9 or math.min(slot2, slot9)
	end

	return slot2
end

slot0_0.onBackPressed = function(slot0)
	if slot0.buffSubView and slot0.buffSubView:isShowing() then
		slot0.buffSubView:ExecuteAction("Hide")

		return
	end

	if isActive(slot0.uiShipPanelTF) then
		slot0:SwitchLevelView()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.buffSubView then
		slot0.buffSubView:Destroy()

		slot0.buffSubView = nil
	end
end

return slot0_0
