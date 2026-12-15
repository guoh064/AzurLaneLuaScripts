local slot0, slot1_0
slot0 = class("CoreReturnerPage")

slot0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0._event = slot2
	slot0.bg = slot0._tf:Find("bg"):GetComponent(typeof(Image))
	slot0.input = slot0._tf:Find("InputField")
	slot0.inputPlaceholder = slot0._tf:Find("InputField/Placeholder"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("confim_btn")
	slot0.taskUIlist = UIItemList.New(slot0._tf:Find("task_list"), slot0._tf:Find("task_list/tpl"))
	slot0.totalProgress = slot0._tf:Find("total_progress"):GetComponent(typeof(Text))
	slot0.progress = slot0._tf:Find("progress"):GetComponent(typeof(Text))
	slot0.awrdOverviewBtn = slot0._tf:Find("award_overview")
	slot0.help = slot0._tf:Find("help")
	slot0.ptTxt = slot0._tf:Find("pt"):GetComponent(typeof(Text))
	slot0.matchBtn = slot0._tf:Find("match_btn")
	slot0.matchedBtn = slot0._tf:Find("matched_btn")

	slot0:Init()
end

slot0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		if slot0_1.code ~= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("return_have_participated_in_act"))

			return
		end

		slot0 = getInputText(slot0_1.input)

		if not slot0 or slot0 == "" then
			return
		end

		if tonumber(slot0) > 2147483647 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_notExist"))

			return
		end

		slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
			activity_id = slot0_1.activity.id,
			cmd = ActivityConst.RETURN_AWARD_OP_SET_RETRUNER,
			arg1 = tonumber(slot0)
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awrdOverviewBtn, function ()
		slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
			cmd = ActivityConst.RETURN_AWARD_OP_SHOW_RETURNER_AWARD_OVERVIEW,
			arg1 = {
				blur = true,
				tasklist = slot0_1.config.task_list,
				ptId = pg.activity_template_headhunting[slot0_1.activity.id].pt,
				totalPt = slot0_1.pt,
				index = slot0_1.taskIndex
			}
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.matchBtn, function ()
		local slot0
		if slot0_1.code ~= 0 then
			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("returner_match_tip"),
			onYes = function ()
				slot0_1._event:emit(ActivityMediator.RETURN_AWARD_OP, {
					activity_id = slot0_1.activity.id,
					cmd = ActivityConst.RETURN_AWARD_OP_MATCH
				})
			end
		})
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1)
	local slot2
	slot0.activity = slot1

	slot0:UpdateData()

	if slot0:ShouldAcceptTasks() then
		slot0:AcceptTasks()
	else
		slot0:UpdateTasks()
	end

	slot2 = slot0.code ~= 0

	if not slot2 then
		slot0.inputPlaceholder.text = i18n("input_returner_code")
	else
		slot0.inputPlaceholder.text = slot0.code

		setInputText(slot0.input, "")
	end

	slot0.input:GetComponent(typeof(InputField)).interactable = not slot2

	setActive(slot0.matchBtn, not slot2)
	setActive(slot0.matchedBtn, slot2)
end

slot0.ShouldAcceptTasks = function(slot0_1)
	local slot1, slot3, slot2_1
	if slot0_1.code == 0 then
		return false
	end

	if slot0_1.taskIndex == 0 then
		return true
	end

	slot1 = slot0_1.config.task_list
	slot2_1 = getProxy(TaskProxy)
	slot3 = _.all(slot1[slot0_1.taskIndex], function (slot0)
		return slot2_1:getFinishTaskById(slot0) ~= nil
	end)

	return _.all(slot1[slot0_1.taskIndex], function (slot0)
		return slot2_1:getTaskById(slot0) == nil and slot2_1:getFinishTaskById(slot0) == nil
	end) or slot3 and not (slot0_1.taskIndex == #slot1) and (function ()
		return slot0_1.taskIndex < slot0_1.day
	end)()
end

slot0.AcceptTasks = function(slot0)
	slot0._event:emit(ActivityMediator.RETURN_AWARD_OP, {
		activity_id = slot0.activity.id,
		cmd = ActivityConst.RETURN_AWARD_OP_RETURNER_GET_AWARD
	})
end

slot0.UpdateData = function(slot0)
	slot1 = slot0.activity
	slot0.config = pg.activity_template_returnner[slot1.id]
	slot0.code = slot1.data2
	slot2 = pg.activity_template_headhunting[slot1.id]
	slot0.pt = slot1.data3
	slot0.taskIndex = slot1.data4
	slot0.ptTxt.text = slot0.pt
	slot0.day = pg.TimeMgr.GetInstance():DiffDay(slot1:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1
end

slot1_0 = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot6, slot7, slot4_1
	slot3 = slot2_1:getConfig("award_display")[1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot1:Find("item"), slot4_1)
	onButton(slot0_1, slot1:Find("item"), function ()
		slot0_1._event:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
	setText(slot1:Find("desc"), slot2_1:getConfig("desc"))
	setFillAmount(slot1:Find("slider"), slot2_1:getProgress() / slot2_1:getConfig("target_num"))

	slot5 = slot1:Find("go")
	slot6 = slot1:Find("get")
	slot7 = slot1:Find("got")

	setActive(slot5, not slot2_1:isFinish())
	setActive(slot6, slot2_1:isFinish() and not slot2_1:isReceive())
	setActive(slot7, slot2_1:isReceive())
	onButton(slot0_1, slot5, function ()
		slot0_1._event:emit(ActivityMediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot6, function ()
		slot0_1._event:emit(ActivityMediator.ON_TASK_SUBMIT, slot2_1)
	end, SFX_PANEL)
end

slot0.UpdateTasks = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.config.task_list
	slot2_1 = slot1[slot0_1.taskIndex]
	slot2_1 = slot2_1 or {}

	slot0_1.taskUIlist:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]
			slot4 = getProxy(TaskProxy)
			slot5 = slot4:getTaskById(slot3)
			slot5 = slot5 or slot4:getFinishTaskById(slot3)

			assert(slot5)
			slot1_0(slot0_1, slot2, slot5)
		end
	end)
	slot0_1.taskUIlist:align(#slot2_1)

	slot0_1.totalProgress.text = #slot1
	slot0_1.progress.text = slot0_1.taskIndex
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)

	slot0.bg.sprite = nil
end

return slot0
