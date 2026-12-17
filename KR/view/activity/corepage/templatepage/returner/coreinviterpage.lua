local slot0_0, slot1_0
slot0_0 = class("CoreInviterPage")
slot0_0.REFRESH_TIME = 1800

slot0_0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._event = slot2
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.ptTxt = slot0._tf:Find("bg1/pt_panel/slider/Text"):GetComponent(typeof(Text))
	slot0.phaseTotalTxt = slot0._tf:Find("bg1/pt_panel/total_progress"):GetComponent(typeof(Text))
	slot0.phaseTxt = slot0._tf:Find("bg1/pt_panel/progress"):GetComponent(typeof(Text))
	slot0.progress = slot0._tf:Find("bg1/pt_panel/slider")
	slot0.getBtn = slot0._tf:Find("bg1/pt_panel/get")
	slot0.awardTF = slot0._tf:Find("bg1/pt_panel/item")
	slot0.awardOverView = slot0._tf:Find("bg1/pt_panel/award_overview")
	slot0.bg = slot0._tf:Find("bg"):GetComponent(typeof(Image))
	slot0.returnerList = UIItemList.New(slot0._tf:Find("bg1/returners/content"), slot0._tf:Find("bg1/returners/content/tpl"))
	slot0.help = slot0._tf:Find("bg1/help")
	slot0.pushBtn = slot0._tf:Find("bg1/push_btn")
	slot0.pushedBtn = slot0._tf:Find("bg1/pushed_btn")
	slot0.pushDisBtn = slot0._tf:Find("bg1/push_btn_dis")
	slot0.codeTxt = slot0._tf:Find("bg1/code"):GetComponent(typeof(Text))
	slot0.taskLockPanel = slot0._tf:Find("bg1/task_lock_panel")

	setText(slot0.taskLockPanel:Find("Text"), i18n("word_sell_lock"))

	slot0.taskPanel = slot0._tf:Find("bg1/task_panel")
	slot0.taskItemTF = slot0._tf:Find("bg1/task_panel/item")
	slot0.taskProgress = slot0._tf:Find("bg1/task_panel/progress")
	slot0.taskDesc = slot0._tf:Find("bg1/task_panel/desc")
	slot0.taskGoBtn = slot0._tf:Find("bg1/task_panel/go")
	slot0.taskGotBtn = slot0._tf:Find("bg1/task_panel/got")
	slot0.taskGetBtn = slot0._tf:Find("bg1/task_panel/get")
	slot0.taskProgressTxt = slot0._tf:Find("bg1/task_panel/p"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("bg1/pt_panel/title"), i18n("activity_return_reward_pt"))
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
			activity_id = slot0_1.activity.id,
			cmd = ActivityConst.RETURN_AWARD_OP_GET_AWARD,
			arg1 = slot0_1.nextTarget
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardOverView, function ()
		slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
			cmd = ActivityConst.RETURN_AWARD_OP_SHOW_AWARD_OVERVIEW,
			arg1 = {
				blur = true,
				dropList = slot0_1.config.drop_client,
				targets = slot0_1.config.target,
				fetchList = slot0_1.fetchList,
				count = slot0_1.pt,
				resId = slot0_1.config.pt
			}
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.pushBtn, function ()
		local slot0
		if slot0_1.isPush then
			return
		end

		if not slot0_1.returners or #slot0_1.returners >= 3 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("returner_max_count"))

			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("returner_push_tip"),
			onYes = function ()
				slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
					activity_id = slot0_1.activity.id,
					cmd = ActivityConst.RETURN_AWARD_OP_PUSH_UID,
					arg1 = slot0_1.code
				})
			end
		})
	end, SFX_PANEL)
end

slot0_0.Update = function(slot0, slot1)
	local slot2
	slot0.activity = slot1
	slot2 = pg.TimeMgr.GetInstance():GetServerTime()

	if not ActivityMainScene.FetchReturnersTime or ActivityMainScene.FetchReturnersTime <= slot2 then
		ActivityMainScene.FetchReturnersTime = slot2 + slot0_0.REFRESH_TIME

		slot0._event:emit(ActivityMediator.RETURN_AWARD_OP, {
			activity_id = slot0.activity.id,
			cmd = ActivityConst.RETURN_AWARD_OP_GET_RETRUNERS
		})

		return
	end

	slot0:UpdateData()
	slot0:UpdateUI()
	slot0:UpdateReturners()
end

slot0_0.getTotalPt = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.returners) do
		slot2 = slot2 + slot7:getPt()
	end

	return slot2 + slot1
end

slot0_0.UpdateData = function(slot0)
	local slot1
	slot1 = slot0.activity
	slot0.isPush = slot1.data2_list[1] == 1
	slot0.code = getProxy(PlayerProxy):getRawData().id
	slot0.fetchList = slot1.data1_list
	slot0.config = pg.activity_template_headhunting[slot1.id]
	slot0.targets = slot0.config.target
	slot0.nextIndex = -1

	for slot5 = 1, #slot0.targets do
		if not table.contains(slot0.fetchList, slot0.targets[slot5]) then
			slot0.nextIndex = slot5

			break
		end
	end

	if slot0.nextIndex == -1 then
		slot0.fetchIndex = #slot0.targets
		slot0.nextIndex = #slot0.targets
	else
		slot0.fetchIndex = math.max(slot0.nextIndex - 1, 0)
	end

	slot0.drops = slot0.config.drop_client
	slot0.nextDrops = slot0.config.drop_client[slot0.nextIndex]
	slot0.nextTarget = slot0.targets[slot0.nextIndex]
	slot0.returners = slot1:getClientList()
	slot0.pt = slot0:getTotalPt(slot1.data3)

	setActive(slot0.pushBtn, not slot0.isPush and #slot0.returners < 3)
	setActive(slot0.pushedBtn, slot0.isPush)
	setActive(slot0.pushDisBtn, not slot0.isPush and #slot0.returners >= 3)
end

slot0_0.UpdateUI = function(slot0_1)
	local slot1, slot2_1
	slot0_1.codeTxt.text = slot0_1.code
	slot0_1.ptTxt.text = slot0_1.pt .. "/" .. slot0_1.nextTarget

	setActive(slot0_1.getBtn, slot0_1.fetchIndex ~= #slot0_1.targets and slot0_1.nextTarget <= slot0_1.pt)

	slot0_1.phaseTxt.text = slot0_1.fetchIndex
	slot0_1.phaseTotalTxt.text = #slot0_1.targets

	setFillAmount(slot0_1.progress, slot0_1.pt / slot0_1.nextTarget)

	slot1 = slot0_1.nextDrops
	slot2_1 = {
		type = slot1[1],
		id = slot1[2],
		count = slot1[3]
	}

	updateDrop(slot0_1.awardTF, slot2_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1._event:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)
	slot0_1:UpdateTasks(pg.activity_template_headhunting[slot0_1.activity.id].tasklist)
end

slot0_0.getTask = function(slot0, slot1)
	local slot2
	slot2 = getProxy(TaskProxy)

	return slot2:getTaskById(slot1) or slot2:getFinishTaskById(slot1)
end

slot0_0.UpdateTasks = function(slot0, slot1)
	local slot2, slot5, slot6
	if slot0.isPush then
		slot2 = slot0.activity
		slot3 = slot2:getDayIndex()
		slot4 = getProxy(TaskProxy)
		slot5 = 0

		for slot9 = #slot1, 1, -1 do
			if slot0:getTask(slot1[slot9]) then
				slot5 = slot9

				break
			end
		end

		slot6 = slot0:getTask(slot1[slot5])

		if (not slot6 or slot6:isReceive()) and slot5 < slot3 then
			if slot5 == #slot1 and slot6 and slot6:isReceive() then
				slot0:UpdateTaskTF(slot6)
			else
				slot0._event:emit(ActivityMediator.RETURN_AWARD_OP, {
					activity_id = slot2.id,
					cmd = ActivityConst.RETURN_AWARD_OP_ACCEPT_TASK
				})
			end
		else
			assert(slot6)
			slot0:UpdateTaskTF(slot6)
		end
	else
		setActive(slot0.taskPanel, false)
		setActive(slot0.taskLockPanel, true)
	end
end

slot0_0.UpdateTaskTF = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot5_1
	setActive(slot0_1.taskLockPanel, false)
	setActive(slot0_1.taskPanel, true)

	slot2 = slot1_1:isFinish()
	slot3 = slot1_1:isReceive()
	slot6 = slot1_1 and not slot2

	setActive(slot0_1.taskGoBtn, slot6)

	slot6 = slot1_1 and slot3

	setActive(slot0_1.taskGotBtn, slot6)
	setActive(slot0_1.taskGetBtn, slot1_1 and slot2 and not slot3)

	slot4 = slot1_1:getConfig("award_display")[1]
	slot5_1 = {
		type = slot4[1],
		id = slot4[2],
		count = slot4[3]
	}

	updateDrop(slot0_1.taskItemTF, slot5_1)
	onButton(slot0_1, slot0_1.taskItemTF, function ()
		slot0_1._event:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)
	setFillAmount(slot0_1.taskProgress, slot1_1:getProgress() / slot1_1:getConfig("target_num"))
	setText(slot0_1.taskDesc, slot1_1:getConfig("desc"))

	slot0_1.taskProgressTxt.text = slot1_1:getProgress() .. "/" .. slot1_1:getConfig("target_num")

	onButton(slot0_1, slot0_1.taskGoBtn, function ()
		slot0_1._event:emit(ActivityMediator.ON_TASK_GO, slot1_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskGetBtn, function ()
		slot0_1._event:emit(ActivityMediator.ON_TASK_SUBMIT, slot1_1)
	end, SFX_PANEL)
end

slot1_0 = function(slot0_1, slot1)
	LoadSpriteAsync("qicon/" .. slot1:getPainting(), "", function (slot0)
		if not IsNil(slot0_1) then
			slot0_1:GetComponent(typeof(Image)).sprite = slot0
		end
	end)
	UIItemList.New(slot0_1:Find("starts"), slot0_1:Find("starts/tpl")):align(slot1:getStar())
end

slot0_0.UpdateReturners = function(slot0)
	local slot1_1
	slot1_1 = slot0.returners

	slot0.returnerList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			if slot3 then
				slot1_0(slot2:Find("info/icon"), Ship.New({
					configId = slot3:getIcon()
				}))
				setText(slot2:Find("info/name"), slot3:getName())
				setText(slot2:Find("info/pt/Text"), slot3:getPt())
			end

			setActive(slot2:Find("empty"), not slot3)
			setActive(slot2:Find("info"), slot3)
		end
	end)
	slot0.returnerList:align(2)
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	slot0.bg.sprite = nil
end

return slot0_0
