slot0 = class("JiuJiuExpeditionPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.slider = slot0.bg:Find("slider")
	slot0.step = slot0.bg:Find("step")
	slot0.progress = slot0.bg:Find("progress")
	slot0.awardTF = slot0.bg:Find("award")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot0.help = slot0.bg:Find("help")
	slot0.book = slot0.bg:Find("book")
	slot0.startGame = slot0.bg:Find("startGame")
	slot0.desc = slot0.bg:Find("desc")
end

slot0.OnDataSetting = function(slot0)
	slot0.taskIDList = _.flatten(slot0.activity:getConfig("config_data"))
	slot0.dropList = {}
	slot0.descs = {}

	for slot5, slot6 in ipairs(slot0.taskIDList) do
		table.insert(slot0.dropList, Clone(pg.task_data_template[slot6].award_display[1]))
		table.insert(slot0.descs, pg.task_data_template[slot6].desc)
	end

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4
	onButton(slot0_1, slot0_1.battleBtn, function ()
		if slot0_1.curTaskVO then
			slot0_1:emit(ActivityMediator.ON_TASK_GO, slot0_1.curTaskVO)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.curTaskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.jiujiu_expedition_help.tip
		})
	end, SFX_PANEL)

	if PLATFORM_CODE ~= PLATFORM_JP then
		setActive(slot0_1.book, false)
	else
		slot1, slot2, slot3, slot4 = JiuJiuExpeditionCollectionMediator.GetCollectionData()

		setActive(findTF(slot0_1.book, "tip"), slot4 < slot3)
		onButton(slot0_1, slot0_1.book, function ()
			slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
				viewComponent = JiuJiuExpeditionCollectionLayer,
				mediator = JiuJiuExpeditionCollectionMediator
			}))
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.startGame, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.JIUJIU_EXPEDITION)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot7, slot8, slot4_1
	slot1, slot2 = getActivityTask(slot0_1.activity)
	slot0_1.curTaskVO = slot2

	setText(slot0_1.desc, slot0_1.curTaskVO:getConfig("desc"))

	slot3 = slot2:getConfig("award_display")[1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot0_1.awardTF, slot4_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)

	slot5 = slot2:getProgress()
	slot6 = slot2:getConfig("target_num")

	setText(slot0_1.progress, (slot6 <= slot5 and setColorStr(slot5, COLOR_GREEN) or slot5) .. "/" .. slot6)
	setSlider(slot0_1.slider, 0, slot6, slot5)

	slot7 = table.indexof(slot0_1.taskIDList, slot1, 1)

	setText(slot0_1.step, slot7 .. "/" .. #slot0_1.taskIDList)

	slot8 = slot2:getTaskStatus()

	setActive(slot0_1.battleBtn, slot8 == 0)
	setActive(slot0_1.getBtn, slot8 == 1)
	setActive(slot0_1.gotBtn, slot8 == 2)

	if slot8 == 2 then
		slot0_1.finishedIndex = slot7
	else
		slot0_1.finishedIndex = slot7 - 1
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
