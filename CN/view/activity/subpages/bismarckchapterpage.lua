local slot0_0
slot0_0 = class("BismarckChapterPage", import("...base.BaseActivityPage"))
slot0_0.tabPos = {
	[1.0] = 10,
	[2.0] = 182.3
}
slot0_0.IconShowFunc = {
	[DROP_TYPE_SHIP] = function (slot0, slot1)
		GetImageSpriteFromAtlasAsync("SquareIcon/" .. pg.ship_skin_template[pg.ship_data_statistics[slot1].skin_id].painting, "", slot0)
	end,
	[DROP_TYPE_FURNITURE] = function (slot0, slot1)
		GetImageSpriteFromAtlasAsync("furnitureicon/" .. pg.furniture_data_template[slot1].icon, "", slot0)
	end
}
slot0_0.TransformType = {
	[TASK_SUB_TYPE_COLLECT_SHIP] = DROP_TYPE_SHIP,
	[TASK_SUB_TYPE_COLLECT_FURNITURE] = DROP_TYPE_FURNITURE
}

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.items = {
		slot0._tf:Find("AD/Item1"),
		slot0._tf:Find("AD/Item2")
	}
	slot0.awardTF = slot0._tf:Find("AD/award")
	slot0.battleBtn = slot0._tf:Find("AD/battle_btn")
	slot0.shopBtn = slot0._tf:Find("AD/exchange_btn")
	slot0.buildBtn = slot0._tf:Find("AD/build_btn")
	slot0.tab = slot0._tf:Find("tab")
	slot0.bar = slot0._tf:Find("bar")
	slot0.scrollList = slot0.tab:Find("Scroll View")
	slot0.content = slot0.scrollList:Find("Content")
	slot0.listTmpl = slot0.tab:Find("listitem")
	slot0.taskList = UIItemList.New(slot0.content, slot0.listTmpl)
	slot0.finalTasks = {}
	slot0.subtasks = {}
	slot0.tabType = 0
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.finalTasks = Clone(slot0_1.activity:getConfig("config_client"))

	_.each(slot0_1.finalTasks, function (slot0)
		local slot1, slot2
		slot1 = pg.task_data_template[slot0]
		slot2 = slot1 and slot1.target_id

		if slot2 then
			table.insert(slot0_1.subtasks, Clone(slot2))
		end
	end)
	setText(slot0_1.bg:Find("desc"), i18n("bismarck_chapter_desc"))
	slot0_1:SubimtCompletedMission()
	slot0_1:InitInteractable()
end

slot0_0.InitInteractable = function(slot0_1)
	local slot7, slot1_1
	slot1_1 = getProxy(TaskProxy)

	for slot5_1, slot6_1 in ipairs(slot0_1.finalTasks) do
		slot7 = pg.task_data_template[slot6_1]

		onButton(slot0_1, slot0_1.items[slot5_1], function ()
			local slot0
			slot0 = slot1_1:getTaskVO(slot6_1)

			if slot0:getTaskStatus() == 1 then
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0)

				return
			end

			if slot0_1.tabType == slot5_1 then
				return
			end

			slot0_1.tabType = slot5_1

			slot0_1:UpdateTab()
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		local slot0, slot1
		if configClinet.shopLinkActID then
			slot0 = getProxy(ActivityProxy):getActivitiesById(configClinet.shopLinkActID)

			if not slot0 then
				slot1 = getProxy(ActivityProxy)
				slot0 = underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
					return not slot0:isEnd()
				end)
			end
		end

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot0.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buildBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bg, function ()
		if slot0_1.tabType > 0 then
			slot0_1.tabType = 0

			slot0_1:UpdateTab()
		end
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateView()
	slot0:UpdateTab()
end

slot0_0.UpdateView = function(slot0)
	local slot8, slot11
	slot1 = getProxy(TaskProxy)

	for slot5 = 1, #slot0.finalTasks do
		slot6 = slot0.finalTasks[slot5]
		slot8 = slot0.items[slot5]

		setActive(slot8, true)

		slot9 = pg.task_data_template[slot6].award_display[1]

		slot0:UpdateIcon(slot8:Find("icon"), slot9[1], slot9[2])

		slot11 = slot1:getTaskVO(slot6):getTaskStatus()

		setActive(slot8:Find("active"), slot11 == 0)
		setActive(slot8:Find("finished"), slot11 == 1)
		setActive(slot8:Find("achieved"), slot11 == 2)
		setButtonEnabled(slot8, slot11 < 2)

		slot0.tabType = slot0.tabType == slot5 and slot11 == 2 and 0 or slot0.tabType
	end

	for slot5 = #slot0.finalTasks + 1, #slot0.items do
		setActive(slot0.items[slot5], false)

		slot0.tabType = slot0.tabType == slot5 and 0 or slot0.tabType
	end
end

slot0_0.UpdateTab = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15
	if slot0.tabType == 0 then
		setActive(slot0.tab, false)

		return
	end

	slot1 = slot0.subtasks[slot0.tabType]
	slot2 = #slot1

	slot0.taskList:align(slot2)

	slot3 = getProxy(TaskProxy)
	slot4 = 0

	for slot8 = 1, slot2 do
		slot9 = slot0.content:GetChild(slot8 - 1)

		setText(slot9:Find("title/Text"), string.format("Task-%02d", slot8))

		slot10 = slot1[slot8]
		slot11 = pg.task_data_template[slot10]
		slot12 = tonumber(slot11.target_id)
		slot13 = slot0_0.TransformType[slot11.sub_type]

		setActive(slot9:Find("tip2"), slot13 == DROP_TYPE_FURNITURE)
		setActive(slot9:Find("tip"), slot13 == DROP_TYPE_SHIP)

		slot14 = false
		slot15 = slot3:getTaskById(slot10)
		slot15 = slot15 or slot3:getFinishTaskById(slot10)

		setActive(slot9:Find("completed"), defaultValue(slot15 and slot15:isFinish(), false))
		setText(slot9:Find("text"), slot11.desc)
		slot0:UpdateIcon(slot9:Find("icon"), slot13, slot12)

		slot4 = slot4 + (slot15 and slot15:isFinish() and 1 or 0)
	end

	setText(slot0.tab:Find("slider/progress"), string.format("[%d/%d]", slot4, slot2))

	slot0.scrollList:GetComponent(typeof(ScrollRect)).verticalNormalizedPosition = 1
	slot5 = slot0.tab.transform.anchoredPosition
	slot5.x = slot0_0.tabPos[slot0.tabType]

	setAnchoredPosition(slot0.tab, slot5)

	slot8 = slot0.bar.sizeDelta
	slot8.x = slot0._tf.sizeDelta.x - slot0.bar.anchoredPosition.x - slot5.x - slot0.tab.sizeDelta.x
	slot0.bar.sizeDelta = slot8

	setActive(slot0.tab, true)
end

slot0_0.UpdateIcon = function(slot0, slot1, slot2, slot3)
	if slot0_0.IconShowFunc[slot2] then
		slot0_0.IconShowFunc[slot2](slot1, slot3)
	end
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.SubimtCompletedMission = function(slot0)
	local slot12
	slot1 = getProxy(TaskProxy)

	for slot5, slot6 in pairs(slot0.subtasks) do
		for slot10, slot11 in pairs(slot6) do
			slot12 = slot1:getTaskById(slot11)

			if slot12 and slot12:isFinish() then
				slot0:emit(ActivityMediator.ON_TASK_SUBMIT, slot12)
			end
		end
	end
end

return slot0_0
