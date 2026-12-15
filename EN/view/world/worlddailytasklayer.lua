local slot0_0
slot0_0 = class("WorldDailyTaskLayer", import("view.base.BaseUI"))
slot0_0.Listeners = {
	onUpdateTasks = "OnUpdateTasks"
}
slot0_0.optionsPath = {
	"blur_panel/adapt/top/title/option"
}

slot0_0.getUIName = function(slot0)
	return "WorldDailyTaskUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot1 = slot0_1._tf
	slot0_1.rtBg = slot1:Find("bg")
	slot1 = slot0_1._tf
	slot0_1.rtBlurPanel = slot1:Find("blur_panel")
	slot1 = slot0_1.rtBlurPanel
	slot0_1.rtTasks = slot1:Find("adapt/tasks")
	slot2 = slot0_1.rtTasks

	setText(slot2:Find("frame/empty/Text"), i18n("world_daily_task_none"))

	slot2 = slot0_1.rtTasks

	setText(slot2:Find("frame/empty/Text_en"), i18n("world_daily_task_none_2"))

	slot1 = slot0_1.rtBlurPanel
	slot0_1.rtTop = slot1:Find("adapt/top")
	slot1 = slot0_1.rtTop
	slot0_1.btnBack = slot1:Find("title/back_button")
	slot1 = slot0_1.rtTop
	slot0_1.btnAllAccept = slot1:Find("title/btn_accept_all")
	slot1 = slot0_1.rtTop
	slot0_1.rtTopTitle = slot1:Find("title")
	slot1 = slot0_1.rtTopTitle
	slot0_1.rtImageTitle = slot1:Find("print/title")
	slot1 = slot0_1.rtTopTitle
	slot0_1.rtImageTitleTask = slot1:Find("print/title_task")
	slot1 = slot0_1.rtTopTitle
	slot0_1.rtImageTitleShop = slot1:Find("print/title_shop")
	slot1 = slot0_1._tf
	slot0_1.rtTaskWindow = slot1:Find("task_window")
	slot0_1.wsTasks = {}
	slot1 = slot0_1.rtTasks
	slot1 = slot1:Find("frame/viewport/content")
	slot0_1.taskItemList = UIItemList.New(slot1, slot1:GetChild(0))
	slot3 = slot0_1.taskItemList

	slot3:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.wsTasks[slot1]

			if not slot3_2 then
				slot3_2 = WSPortTask.New(slot2)

				onButton(slot0_1, slot3_2.btnInactive, function ()
					local slot0, slot1
					slot0, slot1 = WorldTask.canTrigger(slot3_2.task.id)

					if slot0 then
						slot0_1:emit(WorldDailyTaskMediator.OnAccepetTask, {
							slot3_2.task.id
						})
					else
						pg.TipsMgr.GetInstance():ShowTips(slot1)
					end
				end, SFX_PANEL)
				onButton(slot0_1, slot3_2.btnOnGoing, function ()
					slot0_1:showTaskWindow(slot3_2.task)
				end, SFX_PANEL)
				onButton(slot0_1, slot3_2.btnFinished, function ()
					slot0_1:emit(WorldDailyTaskMediator.OnSubmitTask, slot3_2.task)
				end, SFX_PANEL)

				slot3_2.onDrop = function(slot0)
					slot0_1:emit(slot0_0.ON_DROP, slot0)
				end

				slot0_1.wsTasks[slot1] = slot3_2
			end

			slot3_2:Setup(slot0_1.taskVOs[slot1])
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:BlurPanel(slot0_1._tf)
	slot0_1:BlurPanel(slot0_1.rtBlurPanel)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnAllAccept, function ()
		slot0_1:emit(WorldDailyTaskMediator.OnAccepetTask, underscore.map(slot0_1.taskVOs, function (slot0)
			return slot0.id
		end))
	end, SFX_CONFIRM)
	slot0_1:OnUpdateTasks()
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0.btnBack)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.rtBlurPanel, slot0._tf)
	slot0:UnOverlayPanel(slot0._tf)
	slot0:DisposeTasks()
	slot0.taskProxy:RemoveListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateTasks)

	slot0.taskProxy = nil
end

slot0_0.SetTaskProxy = function(slot0, slot1)
	slot0.taskProxy = slot1

	slot0.taskProxy:AddListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateTasks)
end

slot0_0.OnUpdateTasks = function(slot0)
	slot0.taskVOs = underscore.map(slot0.taskProxy:getDailyTaskIds(), function (slot0)
		return WorldTask.New({
			id = slot0
		})
	end)

	table.sort(slot0.taskVOs, CompareFuncs(WorldTask.sortDic))
	slot0.taskItemList:align(#slot0.taskVOs)
	setActive(slot0.rtTasks:Find("frame/empty"), #slot0.taskVOs == 0)
	setActive(slot0.btnAllAccept, slot0.taskProxy:canAcceptDailyTask())
end

slot0_0.DisposeTasks = function(slot0)
	_.each(slot0.wsTasks, function (slot0)
		slot0:Dispose()
	end)

	slot0.wsTasks = nil
end

slot0_0.showTaskWindow = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot13
	slot2 = slot1_1.config.rare_task_icon
	slot3 = slot0_1.rtTaskWindow:Find("main_window/left_panel")

	setActive(slot3:Find("bg"), slot1_1:IsSpecialType())

	if #slot2 > 0 then
		GetImageSpriteFromAtlasAsync("shipyardicon/" .. slot2, "", slot3:Find("card"), true)
	else
		GetImageSpriteFromAtlasAsync("ui/worldportui_atlas", "nobody", slot3:Find("card"), true)
	end

	slot4 = slot0_1.rtTaskWindow:Find("main_window/right_panel")

	setText(slot4:Find("title/Text"), slot1_1.config.name)
	setText(slot4:Find("content/desc"), slot1_1.config.rare_task_text)
	setText(slot4:Find("content/slider_progress/Text"), slot1_1:getProgress() .. "/" .. slot1_1:getMaxProgress())
	setSlider(slot4:Find("content/slider"), 0, slot1_1:getMaxProgress(), slot1_1:getProgress())

	slot5 = slot4:Find("content/item_tpl")
	slot6 = slot4:Find("content/award_bg/panel/content")
	slot7 = slot1_1.config.show

	removeAllChildren(slot6)

	for slot11, slot12 in ipairs(slot7) do
		local slot14_1
		slot13 = cloneTplTo(slot5, slot6)
		slot14_1 = {
			type = slot12[1],
			id = slot12[2],
			count = slot12[3]
		}

		updateDrop(slot13, slot14_1)
		onButton(slot0_1, slot13, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot14_1)
		end, SFX_PANEL)
		setActive(slot13, true)
	end

	setActive(slot5, false)
	setActive(slot4:Find("content/award_bg/arror"), #slot7 > 3)
	onButton(slot0_1, slot4:Find("btn_close"), function ()
		slot0_1:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtTaskWindow:Find("bg"), function ()
		slot0_1:hideTaskWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot4:Find("btn_go"), function ()
		slot0_1:hideTaskWindow()
		slot0_1:emit(WorldDailyTaskMediator.OnTaskGoto, slot1_1.id)
	end, SFX_PANEL)
	setButtonEnabled(slot4:Find("btn_go"), slot1_1:GetFollowingAreaId() or slot1_1:GetFollowingEntrance())
	setActive(slot0_1.rtTaskWindow, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtTaskWindow)
end

slot0_0.hideTaskWindow = function(slot0)
	setActive(slot0.rtTaskWindow, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtTaskWindow, slot0._tf)
end

return slot0_0
