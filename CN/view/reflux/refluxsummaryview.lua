local slot0_0
slot0_0 = class("RefluxSummaryView", import("..base.BaseSubView"))
slot0_0.TYPE = {
	RE_MAP = 2,
	PERMANENT = 3,
	LIMIT_TIME = 1
}

slot0_0.BuildActivityTaskIndex = function(slot0)
	local slot1
	slot1 = {}
	slot2 = getProxy(ActivityTaskProxy)

	for slot6, slot7 in ipairs(getProxy(ActivityProxy):GetTaskActivities()) do
		slot11 = slot7.id

		for slot11, slot12 in ipairs(slot2:getTaskVOsByActId(slot11)) do
			if not slot1[slot12.id] or slot12:isOver() then
				slot1[slot12.id] = slot12
			end
		end
	end

	return slot1
end

slot0_0.GetGuideTaskDrops = function(slot0, slot1, slot2)
	local slot3, slot4, slot10, slot11, slot15, slot17, slot18
	slot3 = {}

	if type(slot1) == "number" then
		slot1 = {
			slot1
		}
	elseif type(slot1) ~= "table" then
		return slot3
	end

	slot2 = slot2 or {}
	slot4 = getProxy(TaskProxy)

	for slot8, slot9 in ipairs(slot1) do
		slot10 = slot4:getTaskVO(slot9)
		slot11 = nil

		if slot10 then
			slot11 = slot10:isReceive()
		else
			slot2.activityTasks = slot2.activityTasks or slot0:BuildActivityTaskIndex()
			slot10 = slot2.activityTasks[slot9]
			slot11 = slot10 and slot10:isOver()
		end

		if slot10 then
			slot15 = "award_display"

			for slot15, slot16 in ipairs(slot10:getConfig(slot15)) do
				slot17 = Drop.Create(slot16)
				slot18 = slot0_0.IsEquipmentSkinBox(slot17) and slot0_0.GetEquipmentSkinDrops(slot17) or {
					slot17
				}

				for slot22, slot23 in ipairs(slot18) do
					slot23.got = slot11

					table.insert(slot3, slot23)
				end
			end
		end
	end

	return slot3
end

slot0_0.getUIName = function(slot0)
	return "RefluxSummaryUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot6, slot7, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot23, slot1_1, slot4_1, slot5_1
	slot1_1 = {}

	slot2 = function(slot0)
		local slot1
		if not noEmptyStr(slot0) then
			return
		end

		slot1 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ActivityBanner, slot0)

		table.insert(slot1_1, slot1)

		if HXSet.isHx() then
			table.insert(slot1_1, slot1 .. "_hx")
		end
	end

	slot3 = function(slot0)
		local slot1, slot2
		slot1 = pg.activity_banner[slot0]

		if not slot1 then
			return
		end

		slot2 = slot1.pic

		if HXSet.isHx() and checkABExist(slot2 .. "_hx") then
			slot2 = slot2 .. "_hx"
		end

		table.insert(slot1_1, "MainUIBanner/" .. slot2)
	end

	slot4_1 = function(slot0, slot1)
		local slot3
		slot3 = Drop.New({
			type = slot0,
			id = slot1
		}):getIcon()

		if noEmptyStr(slot3) then
			table.insert(slot1_1, slot3)
		end
	end

	slot5_1 = function(slot0, slot1)
		if slot0 ~= DROP_TYPE_SHIP then
			return
		end

		table.insertto(slot1_1, ResPathSupport.GetPaintingSquareIconListByPaintingName(Ship.getPaintingName(slot1)))
	end

	slot6 = function(slot0, slot1)
		slot4_1(slot0, slot1)
		slot5_1(slot0, slot1)
	end

	for slot10, slot11 in ipairs(pg.re_map_template.all) do
		slot12 = pg.re_map_template[slot11]

		slot2(slot12.bg)

		slot13 = ipairs
		slot14 = slot12.drop_display or {}

		for slot16, slot17 in slot13(slot14) do
			if slot17[1] then
				slot6(slot17[1][1], slot17[1][2])
			end
		end

		slot13 = ipairs
		slot14 = slot12.drop_display_sp or {}

		for slot16, slot17 in slot13(slot14) do
			if slot17[1] then
				slot6(slot17[1][1], slot17[1][2])
			end
		end

		slot13 = BossRushChapterRemasterHelper.ChapterAwardInfo(slot12.id)

		if slot13 then
			slot6(slot13[2][2], slot13[2][3])
		end
	end

	slot7 = {}

	for slot11, slot12 in ipairs(pg.activity_guidepage.all) do
		slot13 = pg.activity_guidepage[slot12]

		if slot0:IsValidAct(slot13.active_teamplate_id) then
			slot3(slot13.banner)

			if type(slot13.extra_reward) == "table" then
				slot14 = ipairs
				slot15 = slot13.extra_reward or {}

				for slot17, slot18 in slot14(slot15) do
					slot6(slot18[1], slot18[2])
				end
			end

			slot14 = slot13.re_activity_id

			if slot14 ~= 0 then
				slot15 = pg.activity_limit_item_guide_re
				slot16 = slot15.get_id_list_by_activity[slot14]

				if slot16 and type(slot16) == "table" then
					for slot20, slot21 in ipairs(slot16) do
						slot23 = ActivityRemasterAward.GetDropStatic(slot15[slot21].id)

						slot6(slot23.type, slot23.id)
					end
				end
			else
				slot16 = pg.activity_limit_item_guide
				slot17 = slot16.get_id_list_by_activity[slot13.active_teamplate_id]

				if slot17 and type(slot17) == "table" then
					for slot21, slot22 in ipairs(slot17) do
						slot23 = slot16[slot22]

						slot6(slot23.type, slot23.drop_id)
					end
				end
			end

			slot18 = slot13.task_reward
			slot19 = slot7

			for slot18, slot19 in ipairs(slot0:GetGuideTaskDrops(slot18, slot19)) do
				slot6(slot19.type, slot19.id)
			end
		end
	end

	for slot12, slot13 in ipairs(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)) do
		slot14 = pg.activity_task_permanent[slot13]

		slot2(slot14.banner_route)

		slot15 = ipairs
		slot16 = slot14.drop_display or {}

		for slot18, slot19 in slot15(slot16) do
			slot6(slot19[1], slot19[2])
		end
	end

	return ResPathSupport.UniqueLuaArr(table.insertto(slot1_1, slot0_0.super.getResource(slot0)))
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1.uiLeftView
	slot0_1.leftScrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.leftScrollRect.onInitItem = function(slot0)
		slot0_1:InitLeftTpl(slot0)
	end

	slot0_1.leftScrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateLeftTpl(slot0, slot1)
	end

	slot0_1.leftCards = {}
	slot1 = slot0_1.uiRightView
	slot0_1.rightScrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.rightScrollRect.onInitItem = function(slot0)
		slot0_1:InitRightTpl(slot0)
	end

	slot0_1.rightScrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateRightTpl(slot0, slot1)
	end

	slot0_1.rightCards = {}
end

slot0_0.OnInit = function(slot0_1)
	local slot3_1
	slot0_1.leftDisplays = underscore.map(pg.re_map_template.all, function (slot0)
		return slot0_1:GetInfos(slot0_0.TYPE.RE_MAP, slot0)
	end)
	slot3_1 = {}

	table.insertto(slot0_1.leftDisplays, underscore.map(underscore.filter(pg.activity_guidepage.all, function (slot0)
		return slot0_1:IsValidAct(pg.activity_guidepage[slot0].active_teamplate_id)
	end), function (slot0)
		return slot0_1:GetInfos(slot0_0.TYPE.LIMIT_TIME, slot0, slot3_1)
	end))
	slot0_1:SortDisplay(slot0_1.leftDisplays)
	slot0_1.leftScrollRect:SetTotalCount(#slot0_1.leftDisplays)

	slot0_1.rightDisplays = underscore.map(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY), function (slot0)
		return slot0_1:GetInfos(slot0_0.TYPE.PERMANENT, slot0)
	end)

	slot0_1:SortDisplay(slot0_1.rightDisplays)
	slot0_1.rightScrollRect:SetTotalCount(#slot0_1.rightDisplays)
	slot0_1:FlushProgress()
end

slot0_0.FlushProgress = function(slot0)
	setText(slot0.uiLeftProgressText, underscore.reduce(slot0.leftDisplays, 0, function (slot0, slot1)
		return slot0 + (slot1.isFinished and 1 or 0)
	end) .. "/" .. #slot0.leftDisplays)
	setText(slot0.uiRightProgressText, underscore.reduce(slot0.rightDisplays, 0, function (slot0, slot1)
		return slot0 + (slot1.isFinishedPlus and 1 or 0)
	end) .. "/" .. #slot0.rightDisplays)
end

slot0_0.SortDisplay = function(slot0, slot1)
	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0.type == slot0_0.TYPE.LIMIT_TIME and 0 or 1
		end,
		function (slot0)
			if slot0.type == slot0_0.TYPE.PERMANENT then
				return slot0.isFinishedPlus and 1 or 0
			else
				return slot0.isFinished and 1 or 0
			end
		end,
		function (slot0)
			return slot0.id
		end
	}))
end

slot0_0.InitLeftTpl = function(slot0_1, slot1)
	local slot2
	slot2 = ManualsMapActCard.New(slot1)

	slot2:SetAwardClickFunc(function (slot0)
		slot0_1:emit(BaseUI.ON_DROP, slot0)
	end)

	slot0_1.leftCards[slot1] = slot2
end

slot0_0.UpdateLeftTpl = function(slot0, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0.leftCards[slot2]

	if not slot3 then
		slot0:InitLeftTpl(slot2)

		slot3 = slot0.leftCards[slot2]
	end

	slot4_1 = slot0.leftDisplays[slot1 + 1]

	slot3:Update(slot4_1)
	onButton(slot0, slot3.goBtn, function ()
		if slot4_1.type == slot0_0.TYPE.LIMIT_TIME then
			slot0_0.ActivityBannerSkip(slot4_1.config.banner)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
				open_remaster = true
			})
		end
	end, SFX_PANEL)
end

slot0_0.InitRightTpl = function(slot0, slot1)
	slot2 = ManualsSkinActCard.New(slot1)

	onButton(slot0, slot2._tf, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			event = ActivityMediator.ACTIVITY_PERMANENT
		})
	end, SFX_PANEL)

	slot0.rightCards[slot1] = slot2
end

slot0_0.UpdateRightTpl = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.rightCards[slot2]

	if not slot3 then
		slot0:InitRightTpl(slot2)

		slot3 = slot0.rightCards[slot2]
	end

	slot3:Update(slot0.rightDisplays[slot1 + 1])
end

slot0_0.IsValidAct = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2
	slot2 = slot2.getActivityById(slot3, slot1)

	return slot2 and not slot2:isEnd()
end

slot0_0.GetInfos = function(slot0, slot1, slot2_1, slot3)
	local slot6, slot7, slot9, slot10, slot13, slot15, slot4_1, slot5_1, slot8_1
	slot4_1 = nil
	slot5_1 = false
	slot6 = ""
	slot7 = ""
	slot8_1 = {}

	slot13 = function()
		slot4_1 = pg.activity_task_permanent[slot2_1]
		slot8_1 = Clone(slot4_1.drop_display)
		slot5_1 = getProxy(ActivityPermanentProxy):isActivityFinish(slot2_1)
	end

	switch(slot1, {
		[slot0_0.TYPE.LIMIT_TIME] = function ()
			local slot0, slot2, slot3, slot8
			slot4_1 = pg.activity_guidepage[slot2_1]
			slot8_1 = type(slot4_1.extra_reward) == "table" and Clone(slot4_1.extra_reward) or {}
			slot0 = slot4_1.re_activity_id

			if slot0 ~= 0 then
				slot2 = pg.activity_limit_item_guide_re.get_id_list_by_activity[slot0]

				if slot2 and type(slot2) == "table" then
					for slot6, slot7 in ipairs(slot2) do
						slot8 = ActivityRemasterAward.GetDropStatic(slot7)

						table.insert(slot8_1, {
							slot8.type,
							slot8.id
						})
					end
				end
			else
				slot2 = pg.activity_limit_item_guide
				slot3 = slot2.get_id_list_by_activity[slot4_1.active_teamplate_id]

				if slot3 and type(slot3) == "table" then
					for slot7, slot8 in ipairs(slot3) do
						table.insert(slot8_1, {
							slot2[slot8].type,
							slot2[slot8].drop_id
						})
					end
				end
			end
		end,
		[slot0_0.TYPE.RE_MAP] = function ()
			local slot0
			slot4_1 = pg.re_map_template[slot2_1]
			slot0 = BossRushChapterRemasterHelper.ChapterAwardInfo(slot4_1.id)
			slot8_1 = underscore.map(slot4_1.drop_display, function (slot0)
				return slot0[1]
			end)

			if slot0 then
				table.insert(slot8_1, 1, {
					slot0[2][2],
					slot0[2][3]
				})
			elseif #slot4_1.drop_display_sp > 0 then
				slot8_1 = table.mergeArray(underscore.map(slot4_1.drop_display_sp, function (slot0)
					return slot0[1]
				end), slot8_1)
			end
		end,
		[slot0_0.TYPE.PERMANENT] = slot13
	})

	slot9 = {}

	for slot13, slot14 in ipairs(slot8_1) do
		slot15 = Drop.New({
			type = slot14[1],
			id = slot14[2]
		})

		if slot0_0.IsEquipmentSkinBox(slot15) then
			slot9 = table.mergeArray(slot0_0.GetEquipmentSkinDrops(slot15), slot9)
		else
			table.insert(slot9, slot15)
		end
	end

	if slot1 == slot0_0.TYPE.LIMIT_TIME then
		table.insertto(slot9, slot0:GetGuideTaskDrops(slot4_1.task_reward, slot3))
	end

	slot10 = underscore.all(slot9, function (slot0)
		return slot0_0.IsDropGot(slot0)
	end)

	return {
		id = slot2_1,
		type = slot1,
		config = slot4_1,
		drops = slot9,
		isFinished = slot10,
		isFinishedPlus = slot5_1
	}
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.leftScrollRect)

	for slot4, slot5 in pairs(slot0.leftCards) do
		slot5:Dispose()
	end

	slot0.leftCards = {}

	ClearLScrollrect(slot0.rightScrollRect)

	for slot4, slot5 in pairs(slot0.rightCards) do
		slot5:Dispose()
	end

	slot0.rightCards = {}
end

slot0_0.updateOutline = function(slot0)
end

slot0_0.ActivityBannerSkip = function(slot0)
	local slot3, slot1_1
	slot1_1 = pg.activity_banner[slot0]

	if slot1_1.type == GAMEUI_BANNER_1 then
		Application.OpenURL(slot1_1.param)
	elseif slot1_1.type == GAMEUI_BANNER_2 then
		pg.m02:sendNotification(GAME.GO_SCENE, slot1_1.param[1], slot1_1.param[2])
	elseif slot1_1.type == GAMEUI_BANNER_3 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = tonumber(slot1_1.param)
		})
	elseif slot1_1.type == GAMEUI_BANNER_4 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHOP, {
			warp = slot1_1.param or NewShopsScene.TYPE_ACTIVITY
		})
	elseif slot1_1.type == GAMEUI_BANNER_5 then
		-- Nothing
	elseif slot1_1.type == GAMEUI_BANNER_6 then
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SELTECHNOLOGY)
	elseif slot1_1.type == GAMEUI_BANNER_7 then
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_1.param[1])
	elseif slot1_1.type == GAMEUI_BANNER_8 then
		if getProxy(GuildProxy):getRawData() then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GUILD)
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NEWGUILD)
		end
	elseif slot1_1.type == GAMEUI_BANNER_14 then
		-- Nothing
	elseif slot1_1.type == GAMEUI_BANNER_15 then
		-- Nothing
	elseif slot1_1.type == GAMEUI_BANNER_16 then
		if type(slot1_1.param) == "table" then
			if not pg.NewStoryMgr.GetInstance():IsPlayed(slot1_1.param[2]) then
				slot3 = pg.NewStoryMgr.GetInstance()

				slot3:Play(slot1_1.param[2], function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
						coreName = slot1_1.param[1]
					})
				end)
			else
				pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
					coreName = slot1_1.param[1]
				})
			end
		else
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CORE_ACTIVITY, {
				coreName = slot1_1.param
			})
		end
	end
end

slot0_0.IsEquipmentSkinBox = function(slot0)
	return slot0.type == DROP_TYPE_ITEM and slot0:getConfig("type") == Item.EQUIPMENT_SKIN_BOX
end

slot0_0.GetEquipmentSkinDrops = function(slot0)
	return underscore.map(slot0:getConfig("display_icon"), function (slot0)
		return Drop.Create(slot0)
	end)
end

slot0_0.IsDropGot = function(slot0)
	if slot0.got ~= nil then
		return slot0.got
	end

	if slot0.type == DROP_TYPE_SHIP then
		return getProxy(BayProxy):getSameGroupShipCount(pg.ship_data_template[slot0.id].group_type) > 0
	else
		return slot0:getOwnedCount() > 0
	end
end

return slot0_0
