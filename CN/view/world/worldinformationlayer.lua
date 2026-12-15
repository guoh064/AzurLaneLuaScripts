local slot0_0
slot0_0 = class("WorldInformationLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "WorldInformationUI"
end

slot0_0.Listeners = {
	onUpdateDailyTask = "OnUpdateDailyTask",
	onUpdateTask = "OnUpdateTask"
}

slot0_0.init = function(slot0_1)
	local slot1, slot3
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot0_1.rtLeftPanel = slot0_1._tf:Find("adapt/left_panel")

	setText(slot0_1.rtLeftPanel:Find("title/Text"), i18n("world_map_title_tips"))
	setText(slot0_1.rtLeftPanel:Find("title/Text_en"), i18n("world_map_title_tips_en"))

	slot0_1.wsWorldInfo = WSWorldInfo.New()
	slot0_1.wsWorldInfo.transform = slot0_1.rtLeftPanel:Find("world_info")

	slot0_1.wsWorldInfo:Setup()
	setText(slot0_1.wsWorldInfo.transform:Find("power/bg/Word"), i18n("world_total_power"))
	setText(slot0_1.wsWorldInfo.transform:Find("explore/mileage/Text"), i18n("world_mileage"))
	setText(slot0_1.wsWorldInfo.transform:Find("explore/pressing/Text"), i18n("world_pressing"))

	slot0_1.rtRightPanel = slot0_1._tf:Find("adapt/right_panel")
	slot0_1.rtNothingTip = slot0_1.rtRightPanel:Find("nothing_tip")

	setText(slot0_1.rtNothingTip:Find("Text"), i18n("world_task_notask"))

	slot0_1.btnClose = slot0_1.rtRightPanel:Find("title/close_btn")
	slot0_1.toggleAll = slot0_1.rtRightPanel:Find("title/task_all")

	setText(slot0_1.toggleAll, i18n("world_task_all"))

	slot0_1.toggleMain = slot0_1.rtRightPanel:Find("title/task_main")

	setText(slot0_1.toggleAll, i18n("world_task_main"))

	slot0_1.rtContainer = slot0_1.rtRightPanel:Find("main/viewport/content")
	slot0_1.taskItemList = UIItemList.New(slot0_1.rtContainer, slot0_1.rtContainer:Find("task_tpl"))

	slot0_1.taskItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskTpl(slot2, slot0_1.filterTaskList[slot1 + 1])
		end
	end)

	slot0_1.btnDailyTask = slot0_1.rtLeftPanel:Find("world_info/task_btn")
	slot1 = slot0_1.rtContainer:Find("task_tpl")
	slot3 = slot1:Find("base_panel/btn_get/Text")

	setText(slot1:Find("base_panel/btn_go/Text"), i18n("world_task_view"))
	setText(slot3, i18n("world_task_get"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnClose, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		triggerButton(slot0_1.btnClose)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.toggleAll, function (slot0)
		if slot0 then
			slot0_1.filterType = nil

			slot0_1:UpdateFilterTaskList()
		end

		setTextColor(slot0_1.toggleAll, slot0 and Color.white or Color.New(0.48627450980392156, 0.5215686274509804, 0.6431372549019608))
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.toggleMain, function (slot0)
		if slot0 then
			slot0_1.filterType = 0

			slot0_1:UpdateFilterTaskList()
		end

		setTextColor(slot0_1.toggleMain, slot0 and Color.white or Color.New(0.48627450980392156, 0.5215686274509804, 0.6431372549019608))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnDailyTask, function ()
		if nowWorld():IsSystemOpen(WorldConst.SystemDailyTask) then
			slot0_1:emit(WorldInformationMediator.OnOpenDailyTaskPanel)
		else
			pg.TipsMgr.GetInstance(i18n("world_daily_task_lock"))
		end
	end, SFX_PANEL)
	slot0_1:OnUpdateDailyTask()
	triggerToggle(slot0_1.toggleAll, true)
	slot0_1:BlurPanel(slot0_1._tf)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.taskProxy:RemoveListener(WorldTaskProxy.EventUpdateTask, slot0.onUpdateTask)
	slot0.taskProxy:RemoveListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateDailyTask)
	slot0.wsWorldInfo:Dispose()
end

slot0_0.setWorldTaskProxy = function(slot0, slot1)
	slot0.taskProxy = slot1

	slot0.taskProxy:AddListener(WorldTaskProxy.EventUpdateTask, slot0.onUpdateTask)
	slot0.taskProxy:AddListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateDailyTask)

	slot0.taskList = slot0.taskProxy:getDoingTaskVOs()
end

slot0_0.UpdateFilterTaskList = function(slot0_1)
	slot0_1.filterTaskList = _.filter(slot0_1.taskList, function (slot0)
		return not slot0_1.filterType or slot0.config.type == slot0_1.filterType
	end)

	table.sort(slot0_1.filterTaskList, CompareFuncs(WorldTask.sortDic))
	slot0_1.taskItemList:align(#slot0_1.filterTaskList)
	setActive(slot0_1.rtNothingTip, #slot0_1.filterTaskList == 0)
end

slot0_0.UpdateTaskTpl = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot20
	slot3 = slot1:Find("base_panel")

	GetImageSpriteFromAtlasAsync("ui/worldtaskfloatui_atlas", pg.WorldToastMgr.Type2PictrueName[slot2_1.config.type], slot3:Find("type"), true)
	setText(slot3:Find("extend_show/title/Text"), slot2_1.config.name)
	setText(slot3:Find("base_show/title/Text"), slot2_1.config.name)
	setText(slot3:Find("base_show/desc"), slot2_1.config.description)

	slot4 = slot3:Find("base_show/IconTpl")
	slot5 = slot3:Find("base_show/award")

	removeAllChildren(slot5)

	slot6 = slot2_1.config.show
	slot10 = 2

	for slot10 = 1, math.min(#slot6, slot10) do
		local slot13_1
		slot11 = slot6[slot10]
		slot12 = cloneTplTo(slot4, slot5)
		slot13_1 = {
			type = slot11[1],
			id = slot11[2],
			count = slot11[3]
		}

		updateDrop(slot12, slot13_1)
		onButton(slot0_1, slot12, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot13_1)
		end, SFX_PANEL)
		setActive(slot12, true)
	end

	setActive(slot4, false)
	setSlider(slot3:Find("base_show/title/progress"), 0, slot2_1:getMaxProgress(), slot2_1:getProgress())

	slot7 = slot3:Find("btn_go")

	onButton(slot0_1, slot7, function ()
		slot0_1:emit(WorldInformationMediator.OnTaskGoto, slot2_1.id)
		slot0_1:closeView()
	end, SFX_PANEL)
	setButtonEnabled(slot7, tobool(slot2_1:GetFollowingAreaId() or slot2_1:GetFollowingEntrance()))

	slot8 = slot3:Find("btn_get")

	onButton(slot0_1, slot8, function ()
		slot0_1:emit(WorldInformationMediator.OnSubmitTask, slot2_1)
	end, SFX_CONFIRM)

	slot9 = slot2_1:getState()

	setActive(slot7, slot9 == WorldTask.STATE_ONGOING)
	setActive(slot8, slot9 == WorldTask.STATE_FINISHED)

	slot10 = slot1:Find("extend_panel")
	slot11 = slot2_1.config.rare_task_icon

	if #slot11 > 0 then
		GetImageSpriteFromAtlasAsync("shipyardicon/" .. slot11, "", slot10:Find("card"), true)
	else
		GetImageSpriteFromAtlasAsync("ui/worldinformationui_atlas", "nobody", slot10:Find("card"), true)
	end

	setText(slot10:Find("content/desc"), slot2_1.config.rare_task_text)
	setText(slot10:Find("content/slider_progress/Text"), slot2_1:getProgress() .. "/" .. slot2_1:getMaxProgress())
	setSlider(slot10:Find("content/slider"), 0, slot2_1:getMaxProgress(), slot2_1:getProgress())

	slot12 = slot10:Find("content/item_tpl")
	slot13 = slot10:Find("content/award_bg/panel/content")
	slot14 = slot2_1.config.show

	removeAllChildren(slot13)

	for slot18, slot19 in ipairs(slot14) do
		local slot21_1
		slot20 = cloneTplTo(slot12, slot13)
		slot21_1 = {
			type = slot19[1],
			id = slot19[2],
			count = slot19[3]
		}

		updateDrop(slot20, slot21_1)
		onButton(slot0_1, slot20, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot21_1)
		end, SFX_PANEL)
		setActive(slot20, true)
	end

	setActive(slot12, false)
	setActive(slot10:Find("content/award_bg/arror"), #slot14 > 3)
end

slot0_0.OnUpdateTask = function(slot0)
	slot0.taskList = slot0.taskProxy:getDoingTaskVOs()

	slot0:UpdateFilterTaskList()
end

slot0_0.OnUpdateDailyTask = function(slot0)
	setActive(slot0.btnDailyTask:Find("tip"), slot0.taskProxy:canAcceptDailyTask())
	setActive(slot0.btnDailyTask:Find("locked"), not nowWorld():IsSystemOpen(WorldConst.SystemDailyTask))
end

return slot0_0
