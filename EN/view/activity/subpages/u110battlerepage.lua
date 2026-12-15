slot0 = class("U110BattleRePage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.slider = slot0.bg:Find("slider")
	slot0.step = slot0.bg:Find("step")
	slot0.progress = slot0.bg:Find("progress")
	slot0.desc = slot0.bg:Find("desc")
	slot0.awardTF = slot0.bg:Find("award")
	slot0.battleBtn = slot0.bg:Find("battle_btn")
	slot0.getBtn = slot0.bg:Find("get_btn")
	slot0.gotBtn = slot0.bg:Find("got_btn")
	slot0.buildBtn = slot0.bg:Find("build_btn")
end

slot0.OnDataSetting = function(slot0)
	slot0.taskIDList = _.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskProxy = getProxy(TaskProxy)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.activity
		slot1 = slot0
		slot0 = slot0.getConfig(slot1, "config_client").fightLinkActID
		slot1 = slot0 and getProxy(ActivityProxy):getActivityById(slot0)

		if not slot1 or slot1:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.curTaskVO)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.buildBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.activity
		slot1 = slot0
		slot0 = slot0.getConfig(slot1, "config_client").buildLinkActID
		slot1 = slot0 and getProxy(ActivityProxy):getActivityById(slot0)

		if not slot1 or slot1:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			projectName = BuildShipScene.PROJECTS.SPECIAL
		})
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot9, slot7_1
	slot1 = slot0_1:findCurTaskIndex()

	setText(slot0_1.step, slot1 .. "/" .. #slot0_1.taskIDList)

	slot2 = slot0_1.taskIDList[slot1]
	slot3 = slot0_1.taskProxy:getTaskVO(slot2)
	slot0_1.curTaskVO = slot3
	slot4 = slot3:getProgress()
	slot5 = slot3:getConfig("target_num")

	setText(slot0_1.progress, (slot5 <= slot4 and setColorStr(slot4, COLOR_GREEN) or slot4) .. "/" .. slot5)
	setSlider(slot0_1.slider, 0, slot5, slot4)

	slot6 = slot3:getConfig("award_display")[1]
	slot7_1 = {
		type = slot6[1],
		id = slot6[2],
		count = slot6[3]
	}

	updateDrop(slot0_1.awardTF, slot7_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)
	setText(slot0_1.desc, pg.task_data_template[slot2].desc)

	slot9 = slot3:getTaskStatus()

	setActive(slot0_1.battleBtn, slot9 == 0)
	setActive(slot0_1.getBtn, slot9 == 1)
	setActive(slot0_1.gotBtn, slot9 == 2)
end

slot0.OnDestroy = function(slot0)
end

slot0.findCurTaskIndex = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0.taskIDList) do
		if slot0.taskProxy:getTaskVO(slot6):getTaskStatus() <= 1 then
			slot1 = slot5

			break
		elseif slot5 == #slot0.taskIDList then
			slot1 = slot5
		end
	end

	return slot1
end

return slot0
