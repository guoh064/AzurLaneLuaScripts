local slot0_0
slot0_0 = class("IslandMechaTaskPage", import("view.base.BaseActivityPage"))

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.item = slot1:Find("bg/tasks/task")
	slot1 = slot0_1._tf
	slot0_1.items = slot1:Find("bg/tasks")
	slot0_1.uilist = UIItemList.New(slot0_1.items, slot0_1.item)
	slot1 = slot0_1._tf
	slot1 = slot1:Find("bg/time/Text")
	slot0_1.timeTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("bg/desc")
	slot0_1.descTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("bg/progress")
	slot0_1.progressTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot0_1.lookAllBtn = slot1:Find("bg/look_all")
	slot1 = slot0_1._tf
	slot0_1.preViewBtn = slot1:Find("bg/preview")
	slot2 = slot0_1._tf

	setText(slot2:Find("bg/preview/Text"), i18n("island_mecha_task_preview"))

	slot2 = slot0_1._tf

	setText(slot2:Find("bg/look_all/Text"), i18n("island_mecha_task_look_all"))

	slot0_1.descPage = IslandMechaTaskDescPage.New(pg.UIMgr.GetInstance().OverlayMain, slot0_1.event)

	onButton(slot0_1, slot0_1.preViewBtn, function ()
		pg.m02:sendNotification(IslandMediator.OPEN_MACHA_MODEL_PREVIEW)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.lookAllBtn, function ()
		slot0_1.descPage:ExecuteAction("Show", slot0_1.activity:getStartTime(), slot0_1.activity:getDayIndex(), slot0_1.taskGroup)
	end, SFX_PANEL)

	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)
end

slot0_0.OnFirstFlush = function(slot0)
	IslandTaskActhelper.SetNonFirstEnter(slot0.activity.id)
end

slot0_0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskGroup = slot0.activity:getIslandConfig("config_data")
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot5_1, slot7_1, slot17_1, slot19_1, slot18_1
	slot4 = slot2:Find("item")
	slot5_1 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6 = IslandTask.New({
		id = slot5_1,
		process_list = {}
	})

	assert(slot6, "without this task by id: " .. slot5_1)

	slot7_1 = slot6:GetAwards()[1]

	updateCustomDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(IslandMediator.SHOW_MSG_BOX, {
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot7_1
		})
	end, SFX_PANEL)

	slot8 = slot2:Find("go_btn")
	slot9 = slot2:Find("get_btn")
	slot10 = slot2:Find("got_btn")
	slot11 = slot2:Find("un_finish")
	slot12, slot13, slot14 = IslandTaskActhelper.GetIslandTaskState(slot5_1)

	setText(slot2:Find("description"), slot6:getConfig("task_desc"))
	setText(slot2:Find("progressText"), slot12 .. "/" .. slot13)
	setSlider(slot2:Find("progress"), 0, slot13, slot12)

	slot16 = pg.island_task_target[slot6:GetTargetList()[1].id]
	slot17_1 = tonumber(slot16.tips)
	slot19_1 = slot16.jump_ui
	slot18_1 = tonumber(slot19_1)
	slot19_1 = slot17_1 or slot18_1

	setActive(slot11, slot14 == 0 and not slot19_1)
	setActive(slot8, slot14 == 0 and slot19_1)
	setActive(slot9, slot14 == 1)
	setActive(slot10, slot14 == 2)
	onButton(slot0_1, slot8, function ()
		local slot0
		if not slot19_1 then
			return
		end

		if slot18_1 then
			slot0_1:_SkipBtn(slot18_1)
		elseif slot17_1 then
			slot0 = pg.island_world_objects[slot17_1].mapId

			if IslandMainBtnTipHelper.IsUnlock("map") then
				slot0_1:_SkipObj(slot17_1)
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot9, function ()
		pg.m02:sendNotification(GAME.ISLAND_SUBMIT_TASK, {
			taskId = slot5_1
		})
	end, SFX_PANEL)
end

slot0_0.UpdateAll = function(slot0)
	if not slot0.activity then
		return
	end

	slot0.nday = IslandTaskActhelper.GetNDay(slot0.activity)

	slot0:UpdateDay()
	slot0:UpdateDesc()
	slot0:UpdateProgress()
	slot0.uilist:align(#(slot0.taskGroup[slot0.nday] or {}))
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateAll()
end

slot0_0.OnShowFlush = function(slot0)
	slot0:UpdateAll()
end

slot0_0.UpdateDay = function(slot0)
	slot1 = slot0.activity:getConfig("time")
	slot0.timeTxt.text = string.format("%d.%d - %d.%d%s", slot1[2][1][2], slot1[2][1][3], slot1[3][1][2], slot1[3][1][3], i18n("island_draw_time_1"))
end

slot0_0.UpdateDesc = function(slot0)
	slot0.descTxt.text = i18n("island_mecha_task_description")
end

slot0_0.UpdateProgress = function(slot0)
	slot0.progressTxt.text = i18n("island_mecha_task_progress", slot0.nday, #slot0.taskGroup)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.descPage and slot0.descPage:isShowing() then
		slot0.descPage:Hide()
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0.descPage then
		slot0.descPage:Destroy()

		slot0.descPage = nil
	end

	eachChild(slot0.items, function (slot0)
		Destroy(slot0)
	end)
end

slot0_0._SkipBtn = function(slot0, slot1)
	local slot2
	slot2 = pg.island_main_btns[slot1]

	if not getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(slot2.ability_id) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_taskjump_systemnoopen_tips"))

		return
	end

	if slot2.open_page ~= "" then
		slot0:emit(IslandMediator.OPEN_PAGE, slot2.open_page, slot2.page_param)
	end
end

slot0_0._SkipObj = function(slot0, slot1)
	local slot2
	slot2 = pg.island_world_objects[slot1].mapId

	if not getProxy(IslandProxy):GetIsland():GetAblityAgency():IsUnlockMap(slot2) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_taskjump_placenoopen_tips"))

		return
	end

	slot0:emit(IslandSeasonPage.CLOSE)

	if _IslandCore and slot2 == _IslandCore:GetController():GetMapID() then
		return
	end

	slot0:emit(IslandBaseMediator.SWITCH_MAP, slot2, pg.island_map[slot2].born_object)
end

return slot0_0
