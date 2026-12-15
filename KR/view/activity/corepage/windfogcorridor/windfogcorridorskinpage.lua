local slot0_0
slot0_0 = class("WindFogCorridorSkinPage", import("view.activity.CorePage.CoreLoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.prog = slot0.bg:Find("total_progress/prog")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.btnDetail = slot0.bg:Find("btn_detail")
	slot0.getBtn = slot0.bg:Find("btn_get_pt")
	slot0.getBtnGray = slot0.bg:Find("btn_get_pt_gray")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.clientConfig = slot0.activity:getConfig("config_client")
	slot0.taskGroup = slot0.clientConfig.unlock_task
	slot0.ptData = ActivityPtData.New(getProxy(ActivityProxy):getActivityById(slot0.clientConfig.ptActId))

	return updateActivityTaskStatus(slot0.activity)
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.btnDetail, function ()
		slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
			blur = true,
			isBtnActive = true,
			type = slot0_1.ptData.type,
			dropList = slot0_1.ptData.dropList,
			targets = slot0_1.ptData.targets,
			level = slot0_1.ptData.level,
			count = slot0_1.ptData.count,
			resId = slot0_1.ptData.resId,
			resDrop = Drop.New({
				type = DROP_TYPE_RESOURCE,
				id = slot0_1.ptData.resId
			}),
			unlockStamps = slot0_1.ptData:GetDayUnlockStamps(),
			ptActId = slot0_1.clientConfig.ptActId
		})
	end)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot0, slot2, slot6, slot7_2
		if not slot0_1.ptData or slot0_1.ptData:GetMaxAvailableTargetIndex() == slot0_1.ptData:GetLevel() then
			return
		end

		slot0 = {}
		slot2 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot2.gold, slot2.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot0_1.ptData:GetAllAvailableAwards())

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot0
			slot0 = slot0_1.ptData:GetCurrTarget()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 4,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot0
			})
		end)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.nday = slot0:getTaskIdx(slot0.activity)

	if not table.contains(slot0.taskGroup[slot0.nday], slot0.clientConfig.daily_task) then
		table.insert(slot0.taskGroup[slot0.nday], 2, slot0.clientConfig.daily_task)
	end

	if not table.contains(slot0.taskGroup[slot0.nday], slot0.clientConfig.once_task) then
		table.insert(slot0.taskGroup[slot0.nday], 4, slot0.clientConfig.once_task)
	end

	if slot0.prog then
		slot1, slot2 = slot0:GetPtColor()

		setText(slot0.prog, (slot1 and setColorStr(slot0.ptData.count, slot1) or slot0.ptData.count) .. (slot2 and setColorStr("/" .. slot0.ptData:GetTotalResRequire(), slot2) or "/" .. slot0.ptData:GetTotalResRequire()))
	end

	slot0.uilist:align(#slot0.taskGroup[slot0.nday])
	setActive(slot0.getBtnGray, slot0.ptData:GetMaxAvailableTargetIndex() == slot0.ptData:GetLevel())
	setActive(slot0.getBtn, slot0.ptData:GetMaxAvailableTargetIndex() ~= slot0.ptData:GetLevel())
end

slot0_0.getTaskIdx = function(slot0, slot1)
	local slot4, slot5
	slot2 = 1
	slot4 = #slot0.taskGroup
	slot5 = math.min(slot1:getNDay(), slot4)
	slot6 = true

	for slot10 = 1, slot5 do
		if not slot6 then
			break
		end

		slot2 = slot10

		if slot10 < slot5 then
			for slot14, slot15 in ipairs(slot0.taskGroup[slot10]) do
				if slot15 ~= slot0.clientConfig.daily_task and slot15 ~= slot0.clientConfig.once_task and not slot0:isTaskFinished(slot15) then
					slot6 = false

					break
				end
			end
		end
	end

	return math.min(slot2, slot4)
end

slot0_0.isTaskFinished = function(slot0, slot1)
	local slot2
	if not slot0.taskProxy then
		slot0.taskProxy = getProxy(TaskProxy)
	end

	slot2 = slot0.taskProxy:getTaskById(slot1)
	slot2 = slot2 or slot0.taskProxy:getFinishTaskById(slot1)

	originalPrint(" >>>>>>>>>> taskId = ", slot1, ", isFinished = ", slot2 and slot2:getTaskStatus() == 2)

	return slot2 and slot2:getTaskStatus() == 2
end

slot0_0.GetPtColor = function(slot0)
	return "#864749", "#f29b76"
end

return slot0_0
