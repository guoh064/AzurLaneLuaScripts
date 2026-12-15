local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IslandTaskScene", import("..base.BaseUI"))
slot0_0.OPEN_SUBMIT = "open submit"
slot0_0.ryza_task_tag_explore = "ryza_task_tag_explore"
slot0_0.ryza_task_tag_battle = "ryza_task_tag_battle"
slot0_0.ryza_task_tag_dalegate = "ryza_task_tag_dalegate"
slot0_0.ryza_task_tag_develop = "ryza_task_tag_develop"
slot0_0.ryza_task_tag_adventure = "ryza_task_tag_adventure"
slot0_0.ryza_task_tag_build = "ryza_task_tag_build"
slot0_0.ryza_task_tag_create = "ryza_task_tag_create"
slot0_0.ryza_task_tag_daily = "ryza_task_tag_daily"
slot0_0.add_tages = {
	slot0_0.ryza_task_tag_explore,
	slot0_0.ryza_task_tag_battle,
	slot0_0.ryza_task_tag_dalegate,
	slot0_0.ryza_task_tag_develop,
	slot0_0.ryza_task_tag_adventure,
	slot0_0.ryza_task_tag_build,
	slot0_0.ryza_task_tag_create,
	slot0_0.ryza_task_tag_daily
}
slot0_0.ryza_task_detail_content = "ryza_task_detail_content"
slot0_0.ryza_task_detail_award = "ryza_task_detail_award"
slot0_0.ryza_task_confirm = "ryza_task_confirm"
slot0_0.ryza_task_cancel = "ryza_task_cancel"
slot0_0.sub_item_warning = "sub_item_warning"
slot0_0.island_build_desc = "island_build_desc"
slot0_0.island_history_desc = "island_history_desc"
slot0_0.island_build_level = "island_build_level"
slot0_0.icon_atlas = "ui/islandtaskicon_atlas"
slot0_0.ui_atlas = "ui/islandtaskui_atlas"
slot0_0.task_level_num = 5
slot0_0.task_add_num = 4
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.getUIName = function(slot0)
	return "IslandTaskUI"
end

slot0_0.init = function(slot0)
	local slot1
	slot0.activityId = ActivityConst.ISLAND_TASK_ID
	slot1 = findTF(slot0._tf, "ad")
	slot0.btnBack = findTF(slot1, "btnBack")
	slot0.btnBuild = findTF(slot1, "leftBtns/btnBuild")
	slot0.btnTask = findTF(slot1, "leftBtns/btnTask")
	slot0.btnHistory = findTF(slot1, "leftBtns/btnHistory")
	slot0.taskPage = IslandTaskPage.New(findTF(slot1, "pages/taskPage"), slot0.contextData, findTF(slot1, "tpl"), slot0)
	slot0.buildPage = IslandBuildPage.New(findTF(slot1, "pages/buildPage"), slot0)
	slot0.historyPage = IslandHistoryPage.New(findTF(slot1, "pages/historyPage"), slot0)

	slot0.taskPage:setActive(false)
	slot0.buildPage:setActive(false)
	slot0.historyPage:setActive(false)

	slot0.submitPanel = findTF(findTF(slot0._tf, "pop"), "submitPanel")

	setActive(slot0.submitPanel, false)

	slot0.submitDisplayContent = findTF(slot0.submitPanel, "itemDisplay/viewport/content")
	slot0.submitConfirm = findTF(slot0.submitPanel, "btnComfirm")
	slot0.submitCancel = findTF(slot0.submitPanel, "btnCancel")
	slot0.subimtItem = findTF(slot0.submitPanel, "itemDisplay/viewport/content/item")
	slot0.submitItemDesc = findTF(slot0.submitPanel, "itemDesc")
	slot0.btnCancel = findTF(slot0.submitPanel, "btnCancel")

	setText(findTF(slot0.submitPanel, "btnComfirm/text"), i18n(slot0_0.ryza_task_confirm))
	setText(findTF(slot0.submitPanel, "btnCancel/text"), i18n(slot0_0.ryza_task_cancel))
	setText(findTF(slot0.submitPanel, "bg/text"), i18n(slot0_0.sub_item_warning))
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onToggle(slot0_1, slot0_1.btnBuild, function (slot0)
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnBuild, "bg"), not slot0)
		setActive(findTF(slot0_1.btnBuild, "bg_selected"), slot0)

		if slot0 then
			slot0_1:showPage(slot3_0)
		end
	end, SFX_CONFIRM)
	onToggle(slot0_1, slot0_1.btnTask, function (slot0)
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnTask, "bg"), not slot0)
		setActive(findTF(slot0_1.btnTask, "bg_selected"), slot0)

		if slot0 then
			slot0_1:showPage(slot1_0)
		end
	end, SFX_CONFIRM)
	onToggle(slot0_1, slot0_1.btnHistory, function (slot0)
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnHistory, "bg"), not slot0)
		setActive(findTF(slot0_1.btnHistory, "bg_selected"), slot0)

		if slot0 then
			slot0_1:showPage(slot2_0)
		end
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.submitConfirm, function ()
		slot0_1:emit(IslandTaskMediator.SUBMIT_TASK, {
			activityId = slot0_1.activityId,
			id = slot0_1.selectTask.id
		})
		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.submitCancel, function ()
		setActive(slot0_1.submitPanel, false)
	end, SOUND_BACK)
	slot0_1:bind(IslandTaskScene.OPEN_SUBMIT, function (slot0, slot1, slot2)
		slot0_1:openSubmitPanel(slot1)
	end)
	triggerToggle(slot0_1.btnTask, true)
end

slot0_0.clearTagBtn = function(slot0)
	setActive(findTF(slot0.btnBuild, "bg"), true)
	setActive(findTF(slot0.btnBuild, "bg_selected"), false)
	setActive(findTF(slot0.btnTask, "bg"), true)
	setActive(findTF(slot0.btnTask, "bg_selected"), false)
	setActive(findTF(slot0.btnHistory, "bg"), true)
	setActive(findTF(slot0.btnHistory, "bg_selected"), false)
end

slot0_0.showPage = function(slot0, slot1)
	slot0.taskPage:setActive(slot1 == slot1_0)
	slot0.buildPage:setActive(slot1 == slot3_0)
	slot0.historyPage:setActive(slot1 == slot2_0)
end

slot0_0.openSubmitPanel = function(slot0, slot1)
	setActive(slot0.submitPanel, true)

	slot2 = tonumber(slot1:getConfig("target_id_2"))

	updateDrop(slot0.subimtItem, {
		type = DROP_TYPE_RYZA_DROP,
		id = tonumber(slot2),
		count = slot1:getConfig("target_num")
	})
	setText(slot0.submitItemDesc, pg.activity_ryza_item[slot2].name)
end

slot0_0.updateTask = function(slot0, slot1)
	slot0.taskPage:updateTask(slot1)
end

slot0_0.willExit = function(slot0)
	slot0.taskPage:dispose()
	slot0.historyPage:dispose()
	slot0.buildPage:dispose()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
