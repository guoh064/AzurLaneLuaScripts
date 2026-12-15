local slot0_0, slot1_0, slot2_0
slot0_0 = class("ClueMapScene", import("view.base.BaseUI"))
slot1_0 = pg.activity_single_enemy
slot2_0 = pg.activity_clue

slot0_0.getUIName = function(slot0)
	return "ClueMapUI"
end

slot0_0.init = function(slot0)
	slot0.ui = slot0._tf:Find("ui")
	slot0.closeBtn = slot0._tf:Find("ui/top/back_button")
	slot1 = slot0._tf
	slot0.homeBtn = slot1:Find("ui/top/home_button")
	slot0.bgs = {
		slot0._tf:Find("bgs/bg1"),
		slot0._tf:Find("bgs/bg2"),
		slot0._tf:Find("bgs/bg3")
	}
	slot0.mapsSwitch = {
		slot0._tf:Find("ui/mapsSwitch/map1"),
		slot0._tf:Find("ui/mapsSwitch/map2"),
		slot0._tf:Find("ui/mapsSwitch/map3")
	}
	slot0.chapters = {
		slot0._tf:Find("ui/chapters/t1"),
		slot0._tf:Find("ui/chapters/t2"),
		slot0._tf:Find("ui/chapters/t3"),
		slot0._tf:Find("ui/chapters/t4")
	}
	slot0.chapterSp = slot0._tf:Find("ui/chapterSp")
	slot0.pt = slot0._tf:Find("ui/pt")
	slot0.explore = slot0._tf:Find("ui/exploreTarget")
	slot0.taskBtn = slot0._tf:Find("ui/taskBtn")
	slot0.bookBtn = slot0._tf:Find("ui/bookBtn")

	setText(slot0.pt:Find("total"), i18n("clue_pt_tip"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:InitData()
	slot0_1:ShowResUI()
	slot0_1:InitMapsSwitch()
	slot0_1:UpdateCluePanel()
	setText(slot0_1.pt:Find("Text"), slot0_1.ptData.count)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:StopBgm()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	setActive(slot0_1.taskBtn:Find("tip"), ClueTasksLayer.ShouldShowTip())
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(ClueMapMediator.OPEN_CLUE_TASk, function ()
			if slot0_1._tf then
				setActive(slot0_1.taskBtn:Find("tip"), ClueTasksLayer.ShouldShowTip())

				slot0_1.ptActivity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_PT_ACT_ID)
				slot0_1.ptData = ActivityPtData.New(slot0_1.ptActivity)

				setText(slot0_1.pt:Find("Text"), slot0_1.ptData.count)

				slot0_1.activity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID)

				setText(slot0_1.chapterSp:Find("ticket/count"), "X " .. slot0_1.activity.data1)
			end
		end)
	end, SFX_PANEL)
	setActive(slot0_1.bookBtn:Find("tip"), ClueBookLayer.ShouldShowTip())
	onButton(slot0_1, slot0_1.bookBtn, function ()
		slot0_1:emit(ClueMapMediator.OPEN_CLUE_BOOK, function ()
			if slot0_1._tf then
				slot0_1:UpdateCluePanel()
				setActive(slot0_1.bookBtn:Find("tip"), ClueBookLayer.ShouldShowTip())

				slot0_1.ptActivity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_PT_ACT_ID)
				slot0_1.ptData = ActivityPtData.New(slot0_1.ptActivity)

				setText(slot0_1.pt:Find("Text"), slot0_1.ptData.count)

				slot0_1.activity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID)

				setText(slot0_1.chapterSp:Find("ticket/count"), "X " .. slot0_1.activity.data1)
			end
		end)
	end, SFX_PANEL)
	pg.NewStoryMgr.GetInstance():Play(slot0_1.enterStory)
	slot0_1:SubmitClueTask()

	slot1 = getProxy(ContextProxy):getContextByMediator(ClueMapMediator)

	if slot1.cleanChild and slot0_1.contextData.bookOpen then
		triggerButton(slot0_1.bookBtn)
	end

	slot1.cleanChild = false
end

slot0_0.InitData = function(slot0)
	local slot1, slot4, slot6, slot13
	slot0.easyChapters = {}
	slot0.normalChapters = {}
	slot0.hardChapters = {}
	slot0.spChapter = nil

	for slot4, slot5 in ipairs(slot1_0.all) do
		slot6 = slot1_0[slot5]

		if slot6.activity_type == 2 then
			if slot6.type == 1 then
				table.insert(slot0.easyChapters, slot6)
			elseif slot6.type == 2 then
				table.insert(slot0.normalChapters, slot6)
			elseif slot6.type == 3 then
				table.insert(slot0.hardChapters, slot6)
			elseif slot6.type == 4 then
				slot0.spChapter = slot6
			end
		end
	end

	slot0.activity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID)
	slot0.ptActivity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_PT_ACT_ID)
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
	slot4 = 1
	slot0.contextData.mapIndex = defaultValue(slot0.contextData.mapIndex, slot4)
	slot0.submitGroupIds = {}
	slot0.canSubmitTaskIds = {}
	slot0.submitClueIds = {}

	for slot4, slot5 in pairs(slot2_0.get_id_list_by_group) do
		slot6 = false

		for slot10, slot11 in ipairs(slot5) do
			slot13 = tonumber(slot2_0[slot11].task_id)

			if getProxy(TaskProxy):getTaskVO(slot13):getTaskStatus() == 1 then
				if not slot0.canSubmitTaskIds[slot4] then
					slot0.canSubmitTaskIds[slot4] = {}
					slot0.submitClueIds[slot4] = {}
				end

				table.insert(slot0.canSubmitTaskIds[slot4], slot13)
				table.insert(slot0.submitClueIds[slot4], slot11)

				slot6 = true
			end
		end

		if slot6 then
			table.insert(slot0.submitGroupIds, slot4)
		end
	end

	slot1 = slot0.activity:getConfig("config_client")
	slot0.enterStory = slot1.enterStory
	slot0.bgms = slot1.bgm1
end

slot0_0.RefreshPtAndTicket = function(slot0)
	slot0.ptActivity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_PT_ACT_ID)
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)

	setText(slot0.pt:Find("Text"), slot0.ptData.count)

	slot0.activity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID)

	setText(slot0.chapterSp:Find("ticket/count"), "X " .. slot0.activity.data1)
end

slot0_0.ShowResUI = function(slot0)
	local slot1
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot2 = findTF(slot0._tf, "ui/top/res/gold/max")
	slot0.goldMax = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0._tf, "ui/top/res/gold/Text")
	slot0.goldValue = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0._tf, "ui/top/res/oil/max")
	slot0.oilMax = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0._tf, "ui/top/res/oil/Text")
	slot0.oilValue = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0._tf, "ui/top/res/gem/Text")
	slot0.gemValue = slot2:GetComponent(typeof(Text))

	PlayerResUI.StaticFlush(slot1, slot0.goldMax, slot0.goldValue, slot0.oilMax, slot0.oilValue, slot0.gemValue)
	onButton(slot0, findTF(slot0._tf, "ui/top/res/gold"), function ()
		pg.playerResUI:ClickGold()
	end, SFX_PANEL)
	onButton(slot0, findTF(slot0._tf, "ui/top/res/oil"), function ()
		pg.playerResUI:ClickOil()
	end, SFX_PANEL)
	onButton(slot0, findTF(slot0._tf, "ui/top/res/gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

slot0_0.UpdateCluePanel = function(slot0)
	local slot3, slot4, slot5, slot6, slot7, slot11
	slot3 = PlayerPrefs.GetInt("investigatingGroupId_" .. ActivityConst.Valleyhospital_ACT_ID .. "_" .. getProxy(PlayerProxy):getRawData().id, 0)
	slot4 = true
	slot5 = nil
	slot6 = 0

	if slot3 ~= 0 then
		slot7 = slot2_0.get_id_list_by_group[slot3]
		slot5 = {
			slot2_0[slot7[1]],
			slot2_0[slot7[2]],
			slot2_0[slot7[3]]
		}
		slot11 = slot5[3].task_id
		slot6 = getProxy(TaskProxy):getTaskVO(tonumber(slot11)):getProgress()

		for slot11 = 1, 3 do
			if not getProxy(TaskProxy):getFinishTaskById(tonumber(slot5[slot11].task_id)) then
				slot4 = false

				break
			end
		end
	end

	if slot4 then
		setText(slot0.explore:Find("target/Text"), i18n("clue_unselect_tip"))
	else
		setText(slot0.explore:Find("target/Text"), slot5[1].unlock_desc .. slot5[1].unlock_num .. "/" .. slot5[2].unlock_num .. "/" .. slot5[3].unlock_num .. i18n("clue_task_tip", slot6))
	end
end

slot0_0.InitMapsSwitch = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.mapsSwitch) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.contextData.mapIndex = slot4_1

				for slot4_2 = 1, 3 do
					setActive(slot0_1.bgs[slot4_2], slot4_2 == slot4_1)

					slot0_1.mapsSwitch[slot4_2]:GetComponent(typeof(CanvasGroup)).alpha = slot4_2 == slot4_1 and 1 or 0.4
				end

				if slot4_1 == 1 then
					for slot4_2, slot5 in ipairs(slot0_1.chapters) do
						setActive(slot5:Find("dusk"), slot4_1 == 2)
						setActive(slot5:Find("night"), slot4_1 == 3)
						setActive(slot5:Find("title"), true)
						setActive(slot5:Find("title2"), false)
						onButton(slot0_1, slot5, function ()
							slot0_1:OpenChapterLayer(slot0_1.easyChapters[slot4_2].id)
						end, SFX_PANEL)
					end
				elseif slot4_1 == 2 then
					for slot4_2_1, slot5 in ipairs(slot0_1.chapters) do
						setActive(slot5:Find("dusk"), slot4_1 == 2)
						setActive(slot5:Find("night"), slot4_1 == 3)
						setActive(slot5:Find("title"), true)
						setActive(slot5:Find("title2"), false)
						onButton(slot0_1, slot5, function ()
							slot0_1:OpenChapterLayer(slot0_1.normalChapters[slot4_2_1].id)
						end, SFX_PANEL)
					end
				else
					for slot4_2_2, slot5 in ipairs(slot0_1.chapters) do
						setActive(slot5:Find("dusk"), slot4_1 == 2)
						setActive(slot5:Find("night"), slot4_1 == 3)
						setActive(slot5:Find("title"), false)
						setActive(slot5:Find("title2"), true)
						onButton(slot0_1, slot5, function ()
							slot0_1:OpenChapterLayer(slot0_1.hardChapters[slot4_2_2].id)
						end, SFX_PANEL)
					end
				end

				setActive(slot0_1.chapterSp:Find("dusk"), slot4_1 == 2)
				setActive(slot0_1.chapterSp:Find("night"), slot4_1 == 3)
				GetImageSpriteFromAtlasAsync(pg.item_virtual_data_statistics[slot0_1.spChapter.enter_cost].icon, "", slot0_1.chapterSp:Find("ticket/icon"), false)

				slot0_1.activity = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID)

				setText(slot0_1.chapterSp:Find("ticket/count"), "X " .. slot0_1.activity.data1)
				onButton(slot0_1, slot0_1.chapterSp, function ()
					slot0_1:OpenChapterLayer(slot0_1.spChapter.id)
				end, SFX_PANEL)
				pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot0_1.bgms[slot0_1.contextData.mapIndex])
			end
		end, SFX_PANEL)

		if slot0_1.contextData.mapIndex == slot4_1 then
			triggerToggle(slot5, true)
		end
	end
end

slot0_0.OpenChapterLayer = function(slot0, slot1)
	slot0:emit(ClueMapMediator.OPEN_STAGE, slot1)
end

slot0_0.SubmitClueTask = function(slot0_1)
	if #slot0_1.submitGroupIds > 0 then
		slot0_1:emit(ClueMapMediator.ON_TASK_SUBMIT_ONESTEP, ActivityConst.Valleyhospital_TASK_ID, slot0_1.canSubmitTaskIds[slot0_1.submitGroupIds[1]], function (slot0)
			if slot0 then
				slot0_1:UpdateCluePanel()
				slot0_1:OpenSingleClueGroupPanel()
			end
		end)

		slot0_1.showClueGroupId = table.remove(slot0_1.submitGroupIds, 1)
	end
end

slot0_0.OpenSingleClueGroupPanel = function(slot0_1)
	slot0_1:emit(ClueMapMediator.OPEN_SINGLE_CLUE_GROUP, slot0_1.showClueGroupId, slot0_1.submitClueIds[slot0_1.showClueGroupId], function ()
		slot0_1:SubmitClueTask()
		slot0_1:UpdateCluePanel()
		setActive(slot0_1.bookBtn:Find("tip"), ClueBookLayer.ShouldShowTip())
	end)
end

slot0_0.willExit = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	slot0:StopBgm()
	slot0:closeView()
end

return slot0_0
