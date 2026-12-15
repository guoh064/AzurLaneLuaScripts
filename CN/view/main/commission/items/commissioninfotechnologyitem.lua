local slot0_0
slot0_0 = class("CommissionInfoTechnologyItem", import(".CommissionInfoItem"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.commingTF = slot0._tf:Find("comming")
	slot0.techFrame = slot0._tf:Find("frame")
	slot0.lockTF = slot0._tf:Find("lock")

	setActive(slot0.lockTF, false)
	setText(slot0.lockTF:Find("Text"), i18n("commission_label_unlock_tech_tip"))
end

slot0_0.CanOpen = function(slot0)
	return getProxy(PlayerProxy):getData().level >= 30 and not LOCK_TECHNOLOGY
end

slot0_0.Init = function(slot0)
	local slot1
	if LOCK_TECHNOLOGY then
		setActive(slot0._tf:Find("frame"), false)
		setActive(slot0.lockTF, false)
		setActive(slot0.commingTF, true)
	else
		setActive(slot0._tf:Find("frame"), true)
		setActive(slot0.lockTF, false)
		setActive(slot0.commingTF, false)

		slot1 = slot0:CanOpen()

		setActive(slot0.lockTF, not slot1)
		setGray(slot0.toggle, not slot1, true)
		setActive(slot0.foldFlag, false)
		setActive(slot0.goBtn, slot1)
		slot0_0.super.Init(slot0)
	end
end

slot0_0.OnFlush = function(slot0)
	local slot1, slot2_1
	slot1 = getProxy(TechnologyProxy):getPlanningTechnologys()
	slot0.list = {}
	slot2_1 = {
		ongoing = 0,
		finished = 0,
		leisure = TechnologyConst.QUEUE_TOTAL_COUNT + 1
	}

	for slot6, slot7 in ipairs(slot1) do
		if slot7:isCompleted() then
			slot2_1.leisure = slot2_1.leisure - 1
			slot2_1.finished = slot2_1.finished + 1
		elseif slot7:isActivate() then
			slot2_1.leisure = slot2_1.leisure - 1
			slot2_1.ongoing = slot2_1.ongoing + 1
		end
	end

	eachChild(slot0._tf:Find("frame/counter"), function (slot0)
		setActive(slot0, slot2_1[slot0.name] > 0)
		setText(slot0:Find("Text"), slot2_1[slot0.name])
	end)
	setActive(slot0.goBtn, slot2_1.finished == 0)
	setActive(slot0.finishedBtn, slot2_1.finished > 0)
end

slot0_0.UpdateListItem = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot6, slot7, slot4_1
	slot4_1 = slot2
	slot5 = pg.TimeMgr.GetInstance():GetServerTime()
	slot6 = slot4_1:getConfig("time")
	slot7 = slot4_1.time

	if slot7 == 0 then
		setText(slot3:Find("unlock/desc/name_bg/Text"), i18n("commission_idle"))
		onButton(slot0_1, slot3:Find("unlock/leisure/go_btn"), function ()
			slot0_1:OnSkip()
		end, SFX_PANEL)
		onButton(slot0_1, slot3, function ()
			slot0_1:OnSkip()
		end, SFX_PANEL)
	elseif slot5 < slot7 - slot6 then
		slot0_1:UpdateTechnology(slot3, slot4_1)
		setText(slot3:Find("unlock/ongoging/time"), pg.TimeMgr.GetInstance():DescCDTime(slot6))
	elseif slot5 < slot7 then
		slot0_1:UpdateTechnology(slot3, slot4_1)
		slot0_1:AddTimer(slot4_1, slot3)
	else
		slot0_1:UpdateTechnology(slot3, slot4_1)

		if slot4_1:finishCondition() then
			local slot8_1
			slot8_1 = slot3:Find("unlock/finished/finish_btn")

			onButton(slot0_1, slot8_1, function ()
				slot0_1:emit(CommissionInfoMediator.ON_TECH_FINISHED, {
					id = slot4_1.id,
					pool_id = slot4_1.poolId
				})
			end, SFX_PANEL)
			onButton(slot0_1, slot3, function ()
				triggerButton(slot8_1)
			end, SFX_PANEL)
		else
			setText(slot3:Find("unlock/ongoging/time"), "00:00:00")
		end
	end

	setActive(slot3:Find("unlock"), true)
	setActive(slot3:Find("lock"), false)
	setActive(slot3:Find("unlock/leisure"), not slot4_1:isActivate())
	setActive(slot3:Find("unlock/ongoging"), slot4_1:isActivate() and not slot4_1:isCompleted())
	setActive(slot3:Find("unlock/finished"), slot4_1:isCompleted())
	setActive(slot3:Find("unlock/desc/task_bg"), slot4_1:isActivate() and slot4_1:getConfig("condition") > 0)
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot2:Find("unlock/ongoging/time"):GetComponent(typeof(Text))
	slot0_1.timers[slot1_1.id] = Timer.New(function ()
		local slot0
		slot0 = slot1_1:getFinishTime() - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 > 0 then
			slot3_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		else
			slot0_1:RemoveTimer(slot1_1)
			slot0_1:OnFlush()
			slot0_1:UpdateList()
		end
	end, 1, -1)

	slot0_1.timers[slot1_1.id]:Start()
	slot0_1.timers[slot1_1.id].func()
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1.id] then
		slot0.timers[slot1.id]:Stop()

		slot0.timers[slot1.id] = nil
	end
end

slot0_0.UpdateTechnology = function(slot0, slot1, slot2)
	local slot3
	setText(slot1:Find("unlock/desc/name_bg/Text"), slot2:getConfig("name"))

	slot3 = slot2:getConfig("condition")

	if slot3 > 0 then
		slot4 = getProxy(TaskProxy):getTaskVO(slot3)

		setText(slot1:Find("unlock/desc/task_bg/Text"), shortenString(slot4:getConfig("desc") .. "(" .. slot4:getProgress() .. "/" .. slot4:getConfig("target_num") .. ")", 10))
	end
end

slot0_0.GetList = function(slot0)
	local slot4
	slot3 = slot0.list
	slot4 = pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "TechnologyMediator") and TechnologyConst.QUEUE_TOTAL_COUNT + 1

	return slot3, slot4 or 0
end

slot0_0.OnSkip = function(slot0)
	slot0:emit(CommissionInfoMediator.ON_ACTIVE_TECH)
end

slot0_0.OnFinishAll = function(slot0)
	local slot1
	slot1 = getProxy(TechnologyProxy)

	if slot1.queue[1] and slot1.queue[1]:isCompleted() then
		slot0:emit(CommissionInfoMediator.ON_TECH_QUEUE_FINISH)
	else
		slot2 = slot1:getActivateTechnology()

		slot0:emit(CommissionInfoMediator.ON_TECH_FINISHED, {
			id = slot2.id,
			pool_id = slot2.poolId
		})
	end
end

return slot0_0
