local slot0_0
slot0_0 = class("WorldOverviewLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "WorldOverviewUI"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"scenes/worldoverview"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.preload = function(slot0, slot1)
	slot0:LoadAtlasOverall(slot1)
end

slot0_0.init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.rtBg = slot1:Find("bg")

	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	setText(slot1:Find("tip/Text"), i18n("click_back_tip"))

	slot0_1.rtTaskPanel = slot1:Find("panel/middle/info_panel/task_panel")

	setActive(slot0_1.rtTaskPanel, false)
	setActive(slot0_1.rtTaskPanel:Find("btn_next"), false)

	slot0_1.entranceItemList = UIItemList.New(slot0_1.rtTaskPanel:Find("entrance_list/target_list"), slot0_1.rtTaskPanel:Find("entrance_list/target_tpl"))

	slot0_1.entranceItemList:make(function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			if slot0_1.entranceIds[slot1] then
				slot3 = nowWorld():GetEntrance(slot0_1.entranceIds[slot1])

				setActive(slot2:Find("Image"), true)
				setText(slot2:Find("Text"), i18n("world_task_view1") .. slot3:GetBaseMap():GetName())
			else
				setActive(slot2:Find("Image"), true)
				setText(slot2:Find("Text"), i18n("world_task_view1") .. i18n("world_task_view2"))
			end
		end
	end)

	slot0_1.areaItemList = UIItemList.New(slot0_1.rtTaskPanel:Find("entrance_list/target_list"), slot0_1.rtTaskPanel:Find("entrance_list/target_tpl"))

	slot0_1.areaItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			if slot0_1.areaIds[slot1] then
				setActive(slot2:Find("Image"), true)
				setText(slot2:Find("Text"), i18n("world_task_view1") .. pg.world_regions_data[slot0_1.areaIds[slot1]].name)
			else
				setActive(slot2:Find("Image"), true)
				setText(slot2:Find("Text"), i18n("world_task_view1") .. i18n("world_task_view2"))
			end
		end
	end)

	slot0_1.rtAchievementPanel = slot1:Find("panel/middle/info_panel/achievement_panel")

	setActive(slot0_1.rtAchievementPanel, false)

	slot0_1.btnAchieve = slot0_1.rtAchievementPanel:Find("btn_all")

	onButton(slot0_1, slot0_1.btnAchieve, function ()
		local slot0, slot1
		slot0, slot1 = nowWorld():GetFinishAchievements()

		if #slot0 == 0 then
			pg.TipsMgr.GetInstance():ShowTips("without any award")
		else
			slot0_1:emit(WorldOverviewMediator.OnAchieveStar, slot0)
			slot0_1:closeView()
		end
	end, SFX_CONFIRM)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.contextData.info
	slot0_1.mode = slot1.mode

	if slot0_1.mode == "Task" then
		slot0_1.taskId = slot1.taskId

		slot0_1:UpdateTaskPanel()
	elseif slot0_1.mode == "Achievement" then
		slot0_1:UpdateAchievementPanel()
	else
		slot0_1.entranceIds = slot1.ids
	end

	slot2 = slot0_1._tf
	slot2 = slot2:GetComponent("DftAniEvent")

	slot2:SetEndEvent(function (slot0)
		local slot3, slot1_2
		slot1_2 = {}

		_.each(slot0_1.entranceIds, function (slot0)
			slot1_2[slot0] = true
		end)

		if #slot0_1.entranceIds > 0 then
			slot0_1.wsAtlasOverall:UpdateTargetEntrance(slot0_1.entranceIds[1])
		end

		slot0_1.wsAtlasOverall:UpdateStaticMark(slot1_2, slot0_1:GetOverviewMark())
		slot0_1:DisplayAtlasOverall()

		if slot0_1.mode then
			setActive(slot0_1["rt" .. slot0_1.mode .. "Panel"], true)

			if slot0_1.mode == "Task" then
				eachChild(slot0_1.entranceItemList.container, function (slot0)
					slot1 = GetComponent(slot0:Find("Text"), typeof(Typewriter))

					slot1:setSpeed(0.03)
					slot1:Play()
				end)

				slot3 = GetComponent(slot0_1.rtTaskPanel:Find("entrance_list/target_tpl"):Find("Text"), typeof(Typewriter))

				slot3:setSpeed(0.03)
				slot3:Play()
			end
		end
	end)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.mode then
		setActive(slot0["rt" .. slot0.mode .. "Panel"], false)
	end

	slot0:HideAtlasOverall()
	slot0:DisposeAtlasOverall()
end

slot0_0.GetOverviewMark = function(slot0)
	if slot0.mode == "Task" then
		if slot0.isTaskArea then
			return {
				"overview_port"
			}
		else
			return {
				"overview_task_port",
				"overview_task"
			}
		end
	elseif slot0.mode == "Achievement" then
		return {
			"overview_achievement",
			"overview_achievement"
		}
	else
		return {
			"overview_task_port",
			"overview_task"
		}
	end
end

slot0_0.UpdateTaskPanel = function(slot0)
	local slot1, slot2, slot4, slot6
	slot1 = nowWorld()
	slot2 = slot1:GetTaskProxy():getTaskById(slot0.taskId)

	assert(slot2, "without this doing task: " .. slot0.taskId)

	slot3 = slot0.rtTaskPanel:Find("task_info")

	GetImageSpriteFromAtlasAsync("ui/worldtaskfloatui_atlas", pg.WorldToastMgr.Type2PictrueName[slot2.config.type], slot3:Find("type"), true)
	setText(slot3:Find("name/Text"), slot2.config.name)

	slot4 = slot2:GetFollowingAreaId()

	if slot4 then
		slot0.isTaskArea = true
		slot0.entranceIds = underscore.to_array(slot1:GetAreaEntranceIds(slot4))
		slot0.areaIds = {
			slot4
		}

		slot0.areaItemList:align(math.max(#slot0.areaIds, 1))
	else
		slot0.isTaskArea = false
		slot0.entranceIds = {
			slot2:GetFollowingEntrance()
		}

		slot0.entranceItemList:align(math.max(#slot0.entranceIds, 1))
	end

	slot5 = slot0.rtTaskPanel:Find("entrance_list/target_tpl")
	slot6 = slot1:GetActiveEntrance()

	setActive(slot5:Find("Image"), false)
	setText(slot5:Find("Text"), i18n("world_task_view2") .. slot6:GetBaseMap():GetName())
end

slot0_0.UpdateAchievementPanel = function(slot0)
	local slot7
	slot1 = nowWorld()
	slot2, slot3, slot4 = slot1:CountAchievements()

	setText(slot0.rtAchievementPanel:Find("achievement_info/name/info/number"), slot2 + slot3 .. "/" .. slot4)

	slot5, slot6 = slot1:GetFinishAchievements()
	slot7 = 0

	for slot11, slot12 in ipairs(slot5) do
		slot7 = slot7 + #slot12.star_list
	end

	slot8 = slot0.rtAchievementPanel:Find("word_list/target_tpl")

	setActive(slot8:Find("Image"), true)
	setText(slot8:Find("Text"), i18n("world_target_count", "  " .. setColorStr(tostring(slot7), COLOR_YELLOW) .. "  "))

	slot0.entranceIds = slot6

	setActive(slot0.btnAchieve, pg.gameset.world_target_obtain.key_value <= #slot5)
end

slot0_0.DisplayAtlasOverall = function(slot0)
	if slot0.wsAtlasOverall then
		setActive(slot0.wsAtlasOverall.tfEntity:Find("Plane"), false)
		slot0.wsAtlasOverall:ShowOrHide(true)
	end
end

slot0_0.HideAtlasOverall = function(slot0)
	if slot0.wsAtlasOverall then
		slot0.wsAtlasOverall:ShowOrHide(false)
	end
end

slot0_0.LoadAtlasOverall = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	if not slot0_1.wsAtlasOverall then
		table.insert(slot2, function (slot0_2)
			local slot1
			slot0_1.wsAtlasOverall = WSAtlasOverall.New()
			slot1 = slot0_1.wsAtlasOverall

			slot1:Setup()

			slot1 = slot0_1.wsAtlasOverall

			slot1:LoadScene(function ()
				slot0_1.wsAtlasOverall:UpdateAtlas(nowWorld():GetAtlas())

				return slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.DisposeAtlasOverall = function(slot0)
	if slot0.wsAtlasOverall then
		slot0.wsAtlasOverall:Dispose()

		slot0.wsAtlasOverall = nil
	end
end

return slot0_0
