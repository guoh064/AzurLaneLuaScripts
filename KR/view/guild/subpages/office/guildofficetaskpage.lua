slot0 = class("GuildOfficeTaskPage", import("...base.GuildBasePage"))

slot0.getTargetUI = function(slot0)
	return "GuildOfficeTaskBluePage", "GuildOfficeTaskRedPage"
end

slot0.OnLoaded = function(slot0)
	slot0.selectTaskPage = GuildOfficeSelectTaskPage.New(slot0._tf.parent, slot0.event)
	slot0.taskTF = slot0._tf:Find("TaskPanel")
	slot0.taskUnOpenTF = slot0._tf:Find("TaskPanel/unopen")
	slot0.unOpenAdmin = slot0.taskUnOpenTF:Find("select")
	slot0.unOpenUnAdmin = slot0.taskUnOpenTF:Find("lock")
	slot0.taskOpenTF = slot0._tf:Find("TaskPanel/open")
	slot0.taskDescTxt = slot0.taskOpenTF:Find("top/desc/Text"):GetComponent(typeof(Text))
	slot0.taskAwardTxt = slot0.taskOpenTF:Find("top/desc1/Text"):GetComponent(typeof(Text))
	slot0.taskProgressTxt = slot0.taskOpenTF:Find("top/progress"):GetComponent(typeof(Text))
	slot0.taskProgressBar = slot0.taskOpenTF:Find("top/progress_bar")
	slot0.privateTaskDesc = slot0.taskOpenTF:Find("bottom/desc"):GetComponent(typeof(Text))
	slot0.privateTaskGetBtn = slot0.taskOpenTF:Find("bottom/get")
	slot0.privateTaskAcceptBtn = slot0.taskOpenTF:Find("bottom/accept")
	slot0.privateTaskProgressTxt = slot0.taskOpenTF:Find("bottom/progress/Text"):GetComponent(typeof(Text))
	slot0.privateTaskReapeatFlag = slot0.taskOpenTF:Find("bottom/reapeat")
	slot0.privateTaskResTxt = slot0.taskOpenTF:Find("bottom/res/Text"):GetComponent(typeof(Text))
	slot0.taskMaskAll = slot0._tf:Find("TaskPanel/open/mask_all")
	slot0.taskMaskTop = slot0._tf:Find("TaskPanel/open/mask_top")
	slot0.contributionList = UIItemList.New(slot0._tf:Find("TaskPanel/SubmitPanel/list"), slot0._tf:Find("TaskPanel/SubmitPanel/list/tpl"))
	slot0.contributionCntTxt = slot0._tf:Find("TaskPanel/SubmitPanel/cnt/Text"):GetComponent(typeof(Text))
	slot0.supplyFrame = slot0._tf:Find("TaskPanel/SupplyPanel/frame")
	slot0.supplyOpenTF = slot0._tf:Find("TaskPanel/SupplyPanel/frame/open")
	slot0.supplyOpenTimeTxt = slot0.supplyOpenTF:Find("time"):GetComponent(typeof(Text))
	slot0.supplyOpenLetfCntTxt = slot0.supplyOpenTF:Find("Text"):GetComponent(typeof(Text))
	slot0.supplyOpenGetBtn = slot0.supplyOpenTF:Find("get")
	slot0.supplyOpenGotBtn = slot0.supplyOpenTF:Find("got")
	slot0.supplyUnOpenTF = slot0._tf:Find("TaskPanel/SupplyPanel/frame/unopen")
	slot0.supplyUnOpenAdminTF = slot0.supplyUnOpenTF:Find("purchase")
	slot0.supplyUnOpenResTF = slot0.supplyUnOpenAdminTF:Find("Text"):GetComponent(typeof(Text))
	slot0.supplyUnOpenLockTF = slot0.supplyUnOpenTF:Find("lock")
end

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1.taskTF, {
		pbList = {
			slot0_1.taskTF
		},
		overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
	})
	onButton(slot0_1, slot0_1.supplyUnOpenAdminTF, function ()
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("guild_start_supply_consume_tip", slot0_1.guild:getSupplyConsume()),
			onYes = function ()
				slot0_1:emit(GuildOfficeMediator.ON_PURCHASE_SUPPLY)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.supplyOpenGetBtn, function ()
		slot0_1:emit(GuildOfficeMediator.GET_SUPPLY_AWARD)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.supplyFrame, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.guild_supply_help_tip.tip
		})
	end, SFX_PANEL)
end

slot0.Update = function(slot0, slot1, slot2)
	slot0:OnUpdateGuild(slot1, slot2)
	slot0:UpdateTaskPanel(false)
	slot0:UpdateContributionPanel()
	slot0:UpdateSupplyPanel()
	slot0:Show()
end

slot0.OnUpdateGuild = function(slot0, slot1, slot2)
	slot0.guild = slot1
	slot0.isAdmin = slot2
end

slot0.OnUpdateContribution = function(slot0)
	slot0:UpdateContributionPanel()
end

slot0.OnUpdateTask = function(slot0, slot1)
	slot0:UpdateTaskPanel(slot1)
end

slot0.OnUpdateSupplyPanel = function(slot0)
	slot0:UpdateSupplyPanel()
end

slot0.UpdateTaskPanel = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.guild
	slot3 = slot2:getWeeklyTask()
	slot4 = slot3:getState()

	if slot4 == GuildTask.STATE_EMPTY then
		slot0:UpdateLockTask()
	elseif slot4 == GuildTask.STATE_ONGOING or slot4 == GuildTask.STATE_FINISHED then
		slot0:UpdatePubliceTask(slot3)
		slot0:UpdatePrivateTask(slot3)
	end

	setActive(slot0.taskOpenTF, slot4 ~= GuildTask.STATE_EMPTY)
	setActive(slot0.taskUnOpenTF, slot4 == GuildTask.STATE_EMPTY)

	if slot1 or slot2:shouldRefreshWeeklyTaskProgress() then
		slot0:emit(GuildOfficeMediator.UPDATE_WEEKLY_TASK)
	end
end

slot0.UpdateLockTask = function(slot0_1)
	setActive(slot0_1.unOpenAdmin, slot0_1.isAdmin)
	setActive(slot0_1.unOpenUnAdmin, not slot0_1.isAdmin)

	if slot0_1.isAdmin then
		onButton(slot0_1, slot0_1.unOpenAdmin, function ()
			slot0_1.selectTaskPage:ExecuteAction("Show", slot0_1.guild, slot0_1.isAdmin)
		end, SFX_PANEL)
	end
end

slot0.UpdatePrivateTask = function(slot0_1, slot1_1)
	local slot2, slot4, slot6, slot7, slot8, slot11, slot3_1, slot5_1
	slot2 = not slot0_1.guild:hasWeeklyTaskFlag()
	slot3_1 = slot1_1:GetPresonTaskId()
	slot4 = getProxy(TaskProxy)
	slot5_1 = slot4:getTaskById(slot3_1)
	slot5_1 = slot5_1 or slot4:getFinishTaskById(slot3_1)
	slot6 = slot5_1 ~= nil

	if not slot6 then
		slot5_1 = Task.New({
			id = slot3_1
		})
	end

	slot0_1.privateTaskDesc.text = slot5_1:getConfig("desc")
	slot0_1.privateTaskProgressTxt.text = slot5_1.progress .. "/" .. slot5_1:getConfig("target_num")
	slot0_1.privateTaskResTxt.text = slot1_1:GetPrivateAward()

	onButton(slot0_1, slot0_1.privateTaskAcceptBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("guild_task_accept", slot1_1:getConfig("name"), slot5_1:getConfig("name"), slot5_1:getConfig("name")),
			onYes = function ()
				slot0_1:emit(GuildOfficeMediator.ON_ACCEPT_TASK, slot3_1)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.privateTaskGetBtn, function ()
		slot0_1:emit(GuildOfficeMediator.ON_SUBMIT_TASK, slot3_1)
	end, SFX_PANEL)

	if slot5_1:isFinish() and not slot5_1:isReceive() and not slot2 then
		slot0_1:emit(GuildOfficeMediator.ON_SUBMIT_TASK, slot3_1)
	elseif not slot6 and slot2 then
		slot0_1:emit(GuildOfficeMediator.ON_ACCEPT_TASK, slot3_1)
	end

	slot7 = not slot2
	slot8 = slot1_1:isFinished() and (not slot6 or not slot2)

	setActive(slot0_1.taskMaskAll, slot8)
	setActive(slot0_1.taskMaskTop, not slot8 and slot1_1:isFinished())
	setActive(slot0_1.privateTaskReapeatFlag, slot7)
	setActive(slot0_1.privateTaskResTxt.gameObject.transform.parent, not slot7)

	slot11 = not slot6 or slot5_1:isReceive()

	setActive(slot0_1.privateTaskAcceptBtn, slot11)

	slot11 = slot6 and slot5_1:isFinish() and not slot5_1:isReceive()

	setActive(slot0_1.privateTaskGetBtn, slot11)
	setActive(slot0_1.privateTaskProgressTxt.gameObject.transform.parent, slot6 and not slot5_1:isFinish())
end

slot0.UpdatePubliceTask = function(slot0, slot1)
	slot2 = slot1:getProgress()
	slot3 = slot1:getMaxProgress()
	slot0.taskProgressTxt.text = slot2 .. "/<size=40>" .. slot3 .. "</size>"

	setFillAmount(slot0.taskProgressBar, slot2 / slot3)

	slot0.taskDescTxt.text = slot2
	slot0.taskAwardTxt.text = slot1:GetCurrCaptailAward()
end

slot0.UpdateContributionPanel = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = slot0_1.guild
	slot2_1 = slot1:getDonateTasks()
	slot3_1 = slot1:getRemainDonateCnt() + slot1:GetExtraDonateCnt()

	slot0_1.contributionList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot2_1[slot1 + 1]
			slot4_2 = GuildDonateCard.New(slot2)

			slot4_2:update(slot3_2)
			onButton(slot0_1, slot4_2.commitBtn, function ()
				local slot0, slot2, slot4
				slot0 = slot3_2:getCommitItem()
				slot2 = slot4_2:GetResCntByAward(slot0)
				slot4 = pg.MsgboxMgr.GetInstance()

				slot4:ShowMsgBox({
					content = i18n("guild_donate_tip", Drop.New({
						type = slot0[1],
						id = slot0[2],
						count = slot0[3]
					}):getConfig("name"), slot0[3], slot2, slot2 < slot0[3] and "#FF5C5CFF" or "#92FC63FF"),
					onYes = function ()
						slot0_1:emit(GuildOfficeMediator.ON_COMMIT, slot3_2.id)
					end
				})
			end, SFX_PANEL)
			setButtonEnabled(slot4_2.commitBtn, slot3_1 > 0)
		end
	end)
	slot0_1.contributionList:align(#slot2_1)

	slot0_1.contributionCntTxt.text = i18n("guild_left_donate_cnt", slot3_1)
end

slot0.UpdateSupplyPanel = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0.guild
	slot2 = slot1:isOpenedSupply()

	setActive(slot0.supplyOpenTF, slot2)
	setActive(slot0.supplyUnOpenTF, not slot2)

	if not slot2 then
		setActive(slot0.supplyUnOpenAdminTF, slot0.isAdmin)
		setActive(slot0.supplyUnOpenLockTF, not slot0.isAdmin)

		if slot0.isAdmin then
			slot0.supplyUnOpenResTF.text = slot1:getSupplyConsume()
		end
	else
		slot3 = slot1:getSupplyCnt()
		slot4 = slot1:getSupplyLeftCnt()

		setActive(slot0.supplyOpenGetBtn, slot3 > 0)
		setActive(slot0.supplyOpenGotBtn, slot3 <= 0)

		if slot4 < 0 then
			slot0.supplyOpenTimeTxt.text = i18n("guild_exist_unreceived_supply_award")
		else
			slot0.supplyOpenTimeTxt.text = i18n("guild_left_supply_day", slot4)
		end

		slot0.supplyOpenLetfCntTxt.text = i18n1(slot3 .. "/" .. GuildConst.MAX_SUPPLY_CNT)
	end
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.taskTF, slot0._tf)
	slot0.selectTaskPage:Destroy()
end

return slot0
