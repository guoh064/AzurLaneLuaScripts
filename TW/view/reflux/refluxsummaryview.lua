local slot0_0
slot0_0 = class("RefluxSummaryView", import("..base.BaseSubView"))
slot0_0.TYPE = {
	RE_MAP = 2,
	PERMANENT = 3,
	LIMIT_TIME = 1
}

slot0_0.getUIName = function(slot0)
	return "RefluxSummaryUI"
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot6, slot12, slot13, slot14, slot15, slot16, slot22, slot1_1, slot4_1, slot5_1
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

	for slot10, slot11 in ipairs(pg.activity_guidepage.all) do
		slot12 = pg.activity_guidepage[slot11]

		if slot0:IsValidAct(slot12.active_teamplate_id) then
			slot3(slot12.banner)

			if type(slot12.extra_reward) == "table" then
				slot13 = ipairs
				slot14 = slot12.extra_reward or {}

				for slot16, slot17 in slot13(slot14) do
					slot6(slot17[1], slot17[2])
				end
			end

			slot13 = slot12.re_activity_id

			if slot13 ~= 0 then
				slot14 = pg.activity_limit_item_guide_re
				slot15 = slot14.get_id_list_by_activity[slot13]

				if slot15 and type(slot15) == "table" then
					for slot19, slot20 in ipairs(slot15) do
						slot22 = ActivityRemasterAward.GetDropStatic(slot14[slot20].id)

						slot6(slot22.type, slot22.id)
					end
				end
			else
				slot15 = pg.activity_limit_item_guide
				slot16 = slot15.get_id_list_by_activity[slot12.active_teamplate_id]

				if slot16 and type(slot16) == "table" then
					for slot20, slot21 in ipairs(slot16) do
						slot22 = slot15[slot21]

						slot6(slot22.type, slot22.drop_id)
					end
				end
			end
		end
	end

	for slot11, slot12 in ipairs(getProxy(ActivityPermanentProxy):getActivityIdsByType(ActivityPermanentProxy.TYPE_NORMAL_ACTIVITY)) do
		slot13 = pg.activity_task_permanent[slot12]

		slot2(slot13.banner_route)

		slot14 = ipairs
		slot15 = slot13.drop_display or {}

		for slot17, slot18 in slot14(slot15) do
			slot6(slot18[1], slot18[2])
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
	slot0_1.leftDisplays = underscore.map(pg.re_map_template.all, function (slot0)
		return slot0_1:GetInfos(slot0_0.TYPE.RE_MAP, slot0)
	end)

	table.insertto(slot0_1.leftDisplays, underscore.map(underscore.filter(pg.activity_guidepage.all, function (slot0)
		return slot0_1:IsValidAct(pg.activity_guidepage[slot0].active_teamplate_id)
	end), function (slot0)
		return slot0_1:GetInfos(slot0_0.TYPE.LIMIT_TIME, slot0)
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

slot0_0.GetInfos = function(slot0, slot1, slot2_1)
	local slot5, slot6, slot8, slot9, slot12, slot14, slot3_1, slot4_1, slot7_1
	slot3_1 = nil
	slot4_1 = false
	slot5 = ""
	slot6 = ""
	slot7_1 = {}

	slot12 = function()
		slot3_1 = pg.activity_task_permanent[slot2_1]
		slot7_1 = Clone(slot3_1.drop_display)
		slot4_1 = getProxy(ActivityPermanentProxy):isActivityFinish(slot2_1)
	end

	switch(slot1, {
		[slot0_0.TYPE.LIMIT_TIME] = function ()
			local slot0, slot2, slot3, slot8
			slot3_1 = pg.activity_guidepage[slot2_1]
			slot7_1 = type(slot3_1.extra_reward) == "table" and Clone(slot3_1.extra_reward) or {}
			slot0 = slot3_1.re_activity_id

			if slot0 ~= 0 then
				slot2 = pg.activity_limit_item_guide_re.get_id_list_by_activity[slot0]

				if slot2 and type(slot2) == "table" then
					for slot6, slot7 in ipairs(slot2) do
						slot8 = ActivityRemasterAward.GetDropStatic(slot7)

						table.insert(slot7_1, {
							slot8.type,
							slot8.id
						})
					end
				end
			else
				slot2 = pg.activity_limit_item_guide
				slot3 = slot2.get_id_list_by_activity[slot3_1.active_teamplate_id]

				if slot3 and type(slot3) == "table" then
					for slot7, slot8 in ipairs(slot3) do
						table.insert(slot7_1, {
							slot2[slot8].type,
							slot2[slot8].drop_id
						})
					end
				end
			end
		end,
		[slot0_0.TYPE.RE_MAP] = function ()
			local slot0
			slot3_1 = pg.re_map_template[slot2_1]
			slot0 = BossRushChapterRemasterHelper.ChapterAwardInfo(slot3_1.id)
			slot7_1 = underscore.map(slot3_1.drop_display, function (slot0)
				return slot0[1]
			end)

			if slot0 then
				table.insert(slot7_1, 1, {
					slot0[2][2],
					slot0[2][3]
				})
			elseif #slot3_1.drop_display_sp > 0 then
				slot7_1 = table.mergeArray(underscore.map(slot3_1.drop_display_sp, function (slot0)
					return slot0[1]
				end), slot7_1)
			end
		end,
		[slot0_0.TYPE.PERMANENT] = slot12
	})

	slot8 = {}

	for slot12, slot13 in ipairs(slot7_1) do
		slot14 = Drop.New({
			type = slot13[1],
			id = slot13[2]
		})

		if slot0_0.IsEquipmentSkinBox(slot14) then
			slot8 = table.mergeArray(slot0_0.GetEquipmentSkinDrops(slot14), slot8)
		else
			table.insert(slot8, slot14)
		end
	end

	slot9 = underscore.all(slot8, function (slot0)
		return slot0_0.ExistDrop(slot0)
	end)

	return {
		id = slot2_1,
		type = slot1,
		config = slot3_1,
		drops = slot8,
		isFinished = slot9,
		isFinishedPlus = slot4_1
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

slot0_0.ExistDrop = function(slot0)
	if slot0.type == DROP_TYPE_SHIP then
		return getProxy(BayProxy):getSameGroupShipCount(pg.ship_data_template[slot0.id].group_type) > 0
	else
		return slot0:getOwnedCount() > 0
	end
end

return slot0_0
