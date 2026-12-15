local slot0_0
slot0_0 = class("StarsCityOmenPage", import("view.activity.CorePage.CoreLoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.dayTF = slot0.bg:Find("total_progress/day")
	slot0.maxDayTF = slot0.bg:Find("total_progress/max_day")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.btnDetail = slot0.bg:Find("btn_detail")
	slot0.txtDetail = slot0.btnDetail:Find("detail")
	slot0.ruleTxt = slot0.bg:Find("rule_get")
	slot0.btnStory = slot0.bg:Find("btn_story")
	slot0.redPoint = slot0.btnStory:Find("red")
	slot0.scenario = slot0:GetOutPostScenarioPage().New(slot0._tf, slot0.event)

	slot0.scenario:SetCoreStoryPage(slot0)
	slot0.scenario:RegisterView(slot0.coreActivityUI)

	slot0.taskWindow = StarsCityOmenTaskWindow.New(slot0._tf, slot0.event)

	setActive(slot0.item, false)

	slot0.progressLabel = slot0.bg:Find("total_progress/label")

	setText(slot0.progressLabel, i18n("Outpost_20250904_Progress"))
	setText(slot0.txtDetail, i18n("Outpost_20260514_Detail"))
	setText(slot0.ruleTxt, i18n("Outpost_20260806_rule"))
end

slot0_0.GetOutPostScenarioPage = function(slot0)
	return OutPostScenarioPage_260806
end

slot0_0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_client").unlock_task

	return updateActivityTaskStatus(slot0.activity)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.maxTF, #slot0_1.taskGroup)
	onButton(slot0_1, slot0_1.btnDetail, function ()
		slot0_1.taskWindow:ExecuteAction("Show", slot0_1.activity)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnStory, function ()
		if slot0_1.scenario then
			slot0_1.scenario:Load()
			slot0_1.scenario:SetActivity(slot0_1.activity)
			slot0_1.scenario:UpdateStoryTask()
			slot0_1.scenario:ActionInvoke("UpdateView")
			slot0_1:ShowScenarioLayer(true)
			PlayerPrefs.SetInt(Activity.GetPlayerActivyIDKey(slot0_1.activity.id), 1)
			PlayerPrefs.Save()
			slot0_1:refreshStoryPoint()
		end
	end, SFX_PANEL)
end

slot0_0.OnShowFlush = function(slot0)
	slot0_0.super.OnShowFlush(slot0)
end

slot0_0.ShowScenarioLayer = function(slot0, slot1)
	if slot1 then
		slot0.coreActivityUI:ActiveScenarioLayer(true)

		if slot0.scenario then
			slot0.scenario:ActionInvoke("Show")
		end
	else
		if slot0.scenario then
			slot0.scenario:Hide()
		end

		slot0.coreActivityUI:ActiveScenarioLayer(false)
	end
end

slot0_0.IsShowingPopWindow = function(slot0)
	if slot0.scenario then
		return slot0.scenario:isShowing()
	end
end

slot0_0.ClosePopWindow = function(slot0)
	if slot0.scenario then
		slot0.scenario:Hide()
		slot0:ShowScenarioLayer(false)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	slot1 = #slot0.taskGroup
	slot0.nday = slot0:getTaskIdx(slot0.activity)

	slot0:PlayStory()
	slot0:refreshStoryPoint()

	if slot0.dayTF then
		setText(slot0.dayTF, "DAY " .. slot0.nday)
		setText(slot0.maxDayTF, "/" .. slot1)
	end

	slot0.uilist:align(#slot0.taskGroup[slot0.nday])

	if slot0.taskWindow:isShowing() then
		slot0.taskWindow:ExecuteAction("Show", slot0.activity)
	end
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot6_1, slot7_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot6_1:getProgress()
	slot9 = slot6_1:getConfig("target_num")

	setScrollText(slot2:Find("mask/description"), slot6_1:getConfig("desc"))

	slot10, slot11 = slot0_1:GetProgressColor()

	setText(slot2:Find("progressText"), (slot10 and setColorStr(slot8, slot10) or slot8) .. (slot11 and setColorStr("/" .. slot9, slot11) or "/" .. slot9))
	setSlider(slot2:Find("progress"), 0, slot9, slot8)

	slot12 = slot2:Find("go_btn")
	slot13 = slot2:Find("get_btn")
	slot14 = slot2:Find("got_btn")

	slot0_1:SetBtnLocal(slot2)

	slot15 = slot6_1:getTaskStatus()

	setActive(slot12, slot15 == 0)
	setActive(slot13, slot15 == 1)
	setActive(slot14, slot15 == 2)
	onButton(slot0_1, slot12, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot13, function ()
		local slot0, slot3, slot6, slot7_2
		slot0 = {}
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot6_1:getConfig("award_display"))

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
		end)
	end, SFX_PANEL)
end

slot0_0.getTaskIdx = function(slot0, slot1)
	local slot4, slot5
	slot2 = 1
	slot4 = #slot0.taskGroup
	slot5 = math.min(slot1:getNDay(), slot4)
	slot6 = true

	for slot10 = 1, slot5 do
		if not slot6 then
			break
		end

		slot2 = slot10

		if slot10 < slot5 then
			for slot14, slot15 in ipairs(slot0.taskGroup[slot10]) do
				if not slot0:isTaskFinished(slot15) then
					slot6 = false

					break
				end
			end
		end
	end

	return math.min(slot2, slot4)
end

slot0_0.isTaskFinished = function(slot0, slot1)
	local slot2, slot3
	if not slot0.taskProxy then
		slot0.taskProxy = getProxy(TaskProxy)
	end

	slot2 = slot0.taskProxy
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = slot0.taskProxy
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

slot0_0.refreshStoryPoint = function(slot0)
	setActive(slot0.redPoint, PlayerPrefs.GetInt(Activity.GetPlayerActivyIDKey(slot0.activity.id), 0) == 0)
end

slot0_0.GetProgressColor = function(slot0)
	return "#FFFFFF", "#C3C3C3"
end

slot0_0.SetBtnLocal = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot1:Find("go_btn")
	slot4 = slot1:Find("got_btn")

	setText(slot1:Find("get_btn"):Find("Text"), i18n("LiquorFloorTaskUI_get"))
	setText(slot3:Find("Text"), i18n("LiquorFloorTaskUI_go"))
	setText(slot4:Find("Text"), i18n("LiquorFloorTaskUI_got"))
end

slot0_0.OnHideFlush = function(slot0)
	if slot0.taskWindow:isShowing() then
		slot0.taskWindow:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.taskWindow then
		slot0.taskWindow:Hide()
		slot0.taskWindow:Destroy()

		slot0.taskWindow = nil
	end

	if slot0.scenario then
		if slot0.scenario:isShowing() then
			slot0.scenario:Hide()
		end

		slot0.scenario:Destroy()
	end
end

return slot0_0
