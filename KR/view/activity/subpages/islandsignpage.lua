local slot0_0
slot0_0 = class("IslandSignPage", import("view.base.BaseActivityPage"))

slot0_0.getUIName = function(slot0)
	return "IslandSignPage"
end

slot0_0.OnInit = function(slot0)
	slot0.uilist = UIItemList.New(slot0.uiItemsTf, slot0.uiItemTf)
	slot0.uiGotList = UIItemList.New(slot0.uiItemsGetTf, slot0.uiGotItemTf)

	setText(slot0.uiText, i18n("island_sign_text"))
end

slot0_0.OnDataSetting = function(slot0)
	slot0.actTaskProxy = getProxy(ActivityTaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskConfig = pg.task_data_template
end

slot0_0.UpdateTaskData = function(slot0_1)
	local slot1
	slot1 = slot0_1.actTaskProxy
	slot0_1.taskVOs = slot1:getTaskById(slot0_1.activity.id)
	slot1 = slot0_1.actTaskProxy
	slot0_1.finishTaksVOs = slot1:getFinishTaskById(slot0_1.activity.id)
	slot0_1.taskDic = {}

	_.each(slot0_1.taskVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
	_.each(slot0_1.finishTaksVOs, function (slot0)
		slot0_1.taskDic[slot0.id] = slot0
	end)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot5_2
			slot3 = slot1 + 1
			slot5_2 = Drop.Create(slot0_1.taskConfig[slot0_1.taskGroup[slot3]].award_display[1])

			if slot3 < 7 then
				updateDrop(slot2:Find("item"), slot5_2)
			end

			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiGotList:make(function (slot0, slot1, slot2)
		local slot5, slot8
		if slot0 == UIItemList.EventUpdate then
			slot5 = slot0_1.taskDic[slot0_1.taskGroup[slot1 + 1]]
			slot8 = slot2

			setActive(slot2.Find(slot8, "get_bg"), slot5 and slot5:isOver())

			slot8 = slot2

			setActive(slot2.Find(slot8, "tip"), slot5 and slot5:getTaskStatus() == 0 and not slot5:isOver())
		end
	end)
	setActive(slot0_1.uiGoBtn:Find("tip"), #slot0_1:GetCanReceiveTaskList() > 0)
	onButton(slot0_1, slot0_1.uiGoBtn, function ()
		if slot0_1.liveAreaPage == nil then
			slot0_1.liveAreaPage = MainLiveAreaPage.New(slot0_1._parentTf, slot0_1.event)
		end

		slot0_1.liveAreaPage:ExecuteAction("Show", true, function ()
			local slot0
			slot0 = slot0_1:GetCanReceiveTaskList()

			if #slot0 > 0 then
				slot0_1:emit(ActivityMediator.ON_ACTIVITY_TASK_LIST_SUBMIT, {
					activityId = slot0_1.activity.id,
					ids = slot0
				})
			end
		end)
	end, SFX_PANEL)
	PlayerPrefs.SetString("IslandSignPage", slot0_0.GetDate())
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateTaskData()
	slot0.uilist:align(#slot0.taskGroup)
	slot0.uiGotList:align(#slot0.taskGroup)
	setActive(slot0.uiGoBtn:Find("tip"), #slot0:GetCanReceiveTaskList() > 0)
end

slot0_0.GetDate = function()
	return pg.TimeMgr.GetInstance():STimeDescC(pg.TimeMgr.GetInstance():GetServerTime(), "%Y/%m/%d")
end

slot0_0.IsShowRed = function()
	return slot0_0.IsShowAwardRed()
end

slot0_0.IsShowGoRed = function()
	return PlayerPrefs.GetString("IslandSignPage", "") ~= slot0_0.GetDate()
end

slot0_0.IsShowAwardRed = function()
	slot0 = getProxy(ActivityTaskProxy)

	return _.any(slot0:getTaskById(ActivityConst.ISLAND_SIGN_ID), function (slot0)
		return slot0:getTaskStatus() == 0
	end)
end

slot0_0.GetCanReceiveTaskList = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(getProxy(ActivityTaskProxy):getTaskById(ActivityConst.ISLAND_SIGN_ID)) do
		if slot7:getTaskStatus() == 0 then
			table.insert(slot2, slot7.id)
		end
	end

	return slot2
end

slot0_0.Destroy = function(slot0)
	if slot0.liveAreaPage then
		slot0.liveAreaPage:Destroy()

		slot0.liveAreaPage = nil
	end

	slot0_0.super.Destroy(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.liveAreaPage and slot0.liveAreaPage:GetLoaded() and slot0.liveAreaPage:isShowing() then
		slot0.liveAreaPage:Hide()

		return true
	end

	return false
end

return slot0_0
