slot0 = class("PassChaptersTemplatePage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.slider = slot0.bg:Find("slider"):GetComponent(typeof(Slider))
	slot0.step = slot0.bg:Find("step"):GetComponent(typeof(Text))
	slot0.progress = slot0.bg:Find("progress"):GetComponent(typeof(Text))
	slot0.desc = slot0.bg:Find("desc"):GetComponent(typeof(Text))
	slot0.awardTF = slot0.bg:Find("award")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot0.buildBtn = slot0.bg:Find("build_btn")
end

slot0.OnDataSetting = function(slot0)
	slot1 = getProxy(TaskProxy)
	slot0.taskList = slot0.taskList or slot0.activity:getConfig("config_data")

	for slot5, slot6 in ipairs(slot0.taskList) do
		slot0.taskIndex = slot5
		slot0.taskVO = slot1:getTaskVO(slot6)

		if not slot0.taskVO:isReceive() then
			break
		end
	end

	assert(slot0.taskVO, "without any taskVO!!!")
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.taskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buildBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = slot0_1.taskVO
	slot1 = slot1:getConfig("award_display")[1]
	slot2_1 = {
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	}

	updateDrop(slot0_1.awardTF, slot2_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)

	if slot0_1.step then
		setText(slot0_1.step, slot0_1.taskIndex .. "/" .. #slot0_1.taskList)
	end

	slot3 = slot0_1.taskVO:getProgress()
	slot4 = slot0_1.taskVO:getConfig("target_num")

	setText(slot0_1.desc, slot0_1.taskVO:getConfig("desc"))
	setText(slot0_1.progress, slot3 .. "/" .. slot4)
	setSlider(slot0_1.slider, 0, slot4, slot3)

	slot5 = slot0_1.taskVO:getTaskStatus()

	setActive(slot0_1.battleBtn, slot5 == 0)
	setActive(slot0_1.getBtn, slot5 == 1)
	setActive(slot0_1.gotBtn, slot5 == 2)
end

slot0.OnDestroy = function(slot0)
end

return slot0
