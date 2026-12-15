local slot0_0
slot0_0 = class("CityRebuildMapScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CityRebuildMapUI"
end

slot0_0.init = function(slot0)
	slot0.ui = slot0._tf:Find("ui")
	slot0.backBtn = slot0.ui:Find("top/backBtn")
	slot0.helpBtn = slot0.ui:Find("top/helpBtn")
	slot0.homeBtn = slot0.ui:Find("top/homeBtn")
	slot0.cityLevel = slot0.ui:Find("left/cityLevel/Text")
	slot0.battleLevel = slot0.ui:Find("left/battleLevel/Text")
	slot0.battleBtn = slot0.ui:Find("right/battleBtn")
	slot0.taskBtn = slot0.ui:Find("right/taskBtn")
	slot0.bookBtn = slot0.ui:Find("right/bookBtn")
	slot0.storyBtn = slot0.ui:Find("right/storyBtn")
	slot0.award = slot0.ui:Find("left/award")
	slot0.charaList = UIItemList.New(slot0._tf:Find("charas"), slot0._tf:Find("charas/chara"))
	slot0.buildingList = UIItemList.New(slot0._tf:Find("buildings"), slot0._tf:Find("buildings/building"))
	slot0.storyList = UIItemList.New(slot0._tf:Find("stories"), slot0._tf:Find("stories/story"))

	setText(slot0.ui:Find("right/tip"), i18n("ninja_game_booktip"))
	setText(slot0.ui:Find("left/cityLevel/title"), i18n("ninja_game_citylevel"))
	setText(slot0.ui:Find("left/battleLevel/title"), i18n("ninja_game_wave"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	slot0_1:emit(CityRebuildMapMediator.GET_DATA, slot0_1.activityId)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(CityRebuildMapMediator.OPEN_BATTLE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(CityRebuildMapMediator.OPEN_TASKS)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.bookBtn, function ()
		slot0_1:emit(CityRebuildMapMediator.OPEN_BOOK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.storyBtn, function ()
		slot0_1:emit(CityRebuildMapMediator.OPEN_STORY)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ninja_game_helper.tip
		})
	end, SFX_PANEL)
	pg.NewStoryMgr.GetInstance():Play(pg.activity_ninja_city[1].story)
end

slot0_0.InitData = function(slot0)
	slot0.activityId = ActivityConst.NINJA_CITY_ACT_ID
	slot0.cityRebuildProxy = getProxy(CityRebuildProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.storyTaskId = pg.activity_template[slot0.activityId].config_client.task_id
end

slot0_0.Refresh = function(slot0_1)
	local slot1, slot2, slot8, slot3_1
	slot0_1.cityRebuildData = slot0_1.cityRebuildProxy:GetData(slot0_1.activityId)

	setText(slot0_1.cityLevel, "LV." .. slot0_1.cityRebuildData.cityLevel)
	setText(slot0_1.battleLevel, slot0_1.cityRebuildData.maxChooseLevel)

	slot1 = slot0_1.taskProxy:getTaskVO(slot0_1.storyTaskId)

	setText(slot0_1.award:Find("title"), slot1:getConfig("desc"))
	setText(slot0_1.award:Find("title/Text"), slot1:getProgress() .. "/" .. slot1:getTargetNumber())

	slot2 = slot1:getConfig("award_display")[1]
	slot3_1 = {
		type = slot2[1],
		id = slot2[2],
		count = slot2[3]
	}

	updateDrop(slot0_1.award:Find("IconTpl"), slot3_1)
	setActive(slot0_1.award:Find("got"), slot1:isReceive())

	slot8 = function()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end

	onButton(slot0_1, slot0_1.award, slot8, SFX_PANEL)
	slot0_1:SetCharaList()
	slot0_1:SetBuildingList()
	slot0_1:SetStoryList()

	for slot8 = 2, 5 do
		setActive(slot0_1._tf:Find("bg/" .. slot8), slot0_1.cityRebuildData.cityLevel < slot8)
	end

	setActive(slot0_1.bookBtn:Find("tip"), CityRebuildBookLayer.ShouldShowTip())
	setActive(slot0_1.taskBtn:Find("tip"), CityRebuildTasksLayer.ShouldShowTip())
end

slot0_0.SetCharaList = function(slot0_1)
	slot0_1.charaList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.cityRebuildData.allCharaIds[slot1 + 1]
			slot4 = pg.activity_ninja_building[slot3]
			slot5 = slot0_1.cityRebuildData:IsRepairedOrRecruited(slot3)
			slot6 = slot5 and slot4.icon[2]
			slot6 = slot6 or slot4.icon[1]
			slot7 = slot5 and slot4.pos[2]
			slot7 = slot7 or slot4.pos[1]

			setActive(slot2, slot6 ~= "")

			if slot6 ~= "" then
				GetImageSpriteFromAtlasAsync(slot6, "", slot2)

				slot2.anchoredPosition = Vector2(slot7[1], slot7[2])

				setActive(slot2:Find("name"), false)
			end
		end
	end)
	slot0_1.charaList:align(#slot0_1.cityRebuildData.allCharaIds)
end

slot0_0.SetBuildingList = function(slot0_1)
	slot0_1.buildingList:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.cityRebuildData.allBuildingIds[slot1 + 1]
			slot4 = pg.activity_ninja_building[slot3_2]
			slot5 = slot0_1.cityRebuildData:IsRepairedOrRecruited(slot3_2)
			slot6 = slot0_1.cityRebuildData:IsUnlock(slot3_2)
			slot7 = slot5 and slot4.icon[2]
			slot7 = slot7 or slot4.icon[1]
			slot8 = slot5 and slot4.pos[2]
			slot8 = slot8 or slot4.pos[1]

			setActive(slot2, slot7 ~= "")

			if slot7 ~= "" then
				GetImageSpriteFromAtlasAsync(slot7, "", slot2)

				slot2.anchoredPosition = Vector2(slot8[1], slot8[2])

				setActive(slot2:Find("name"), slot6)

				if slot6 then
					onButton(slot0_1, slot2, function ()
						slot0_1:emit(CityRebuildMapMediator.OPEN_BOOK, CityRebuildBookLayer.Building, slot3_2)
					end, SFX_PANEL)
					setText(slot2:Find("name/Text"), slot5 and slot4.name[2] or slot4.name[1])
				end
			end
		end
	end)
	slot0_1.buildingList:align(#slot0_1.cityRebuildData.allBuildingIds)
end

slot0_0.SetStoryList = function(slot0_1)
	local slot1_1
	slot1_1 = pg.activity_ninja_building.all

	slot0_1.storyList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot3 = slot1_1[slot1 + 1]
			slot4 = pg.activity_ninja_building[slot3]

			if slot0_1.cityRebuildData:IsRepairedOrRecruited(slot3) then
				slot6_2 = slot4.story

				if not slot6_2 then
					slot6_2 = ""
				end
			end

			setActive(slot2, slot6_2 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot6_2[1]))

			if slot6_2 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot6_2[1]) then
				GetImageSpriteFromAtlasAsync(slot6_2[2], "", slot2:Find("icon"))

				slot7 = slot6_2[3]
				slot2.anchoredPosition = Vector2(slot7[1], slot7[2])

				onButton(slot0_1, slot2, function ()
					pg.NewStoryMgr.GetInstance():Play(slot6_2[1])
				end, SFX_PANEL)
				setText(slot2:Find("name/Text"), slot6_2[5])
			end
		end
	end)
	slot0_1.storyList:align(#slot1_1)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
