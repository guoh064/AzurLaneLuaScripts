slot0 = class("HolidayCoreActivityZ52Page", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.progTF = slot0._tf:Find("bg/prog")
	slot0.btnLock = slot0._tf:Find("bg/btnLock")
	slot0.lock = slot0.btnLock:Find("lock")
	slot0.btnGo = slot0._tf:Find("bg/btnGo")
	slot0.btnSign = slot0._tf:Find("bg/btnSign")
	slot0.tipSign = slot0.btnSign:Find("tip")
	slot0.remainTimes = slot0.btnSign:Find("remainTimes")
	slot0.prog = {}

	for slot4 = 1, slot0.progTF.childCount do
		slot0.prog[slot4] = slot0:createProg(slot0.progTF:Find("prog_" .. slot4))
	end
end

slot0.OnDataSetting = function(slot0)
	slot0.curDay = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.preStory = slot0.activity:getConfig("config_client").preStory

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.btnSign, function ()
		if not slot0_1.enableSign then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot0_1.activity:getConfig("config_client").story

				if checkExist(slot1, {
					slot0_1.curDay
				}, {
					1
				}) then
					pg.NewStoryMgr.GetInstance():Play(slot1[slot0_1.curDay][1], slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				if slot0_1.curTaskVO and slot0_1.curTaskVO:getTaskStatus() == 1 then
					slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.curTaskVO, slot0)
				else
					slot0()
				end
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnGo, function ()
		if slot0_1:isTargetLocking() then
			return
		end

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MALL_MAP)
	end, SFX_PANEL)
	setText(slot0_1.lock, i18n("20260514_story_unlock_tip"))
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot8
	slot0.curDay = slot0.activity.data3
	slot0.enableSign = false
	slot1 = slot0:isAllSigned()
	slot2 = slot0:isTargetLocking()

	setActive(slot0.btnSign, not slot1)
	setActive(slot0.btnLock, slot2 and slot1)
	setActive(slot0.btnGo, not slot2 and slot1)

	if not slot1 then
		slot3 = slot0.taskGroup[slot0.curDay]
		slot4 = math.min(slot0.activity:getDayIndex(), #slot0.taskGroup)
		slot0.curTaskVO = slot0.taskProxy:getTaskById(slot3) or slot0.taskProxy:getFinishTaskById(slot3)
		slot0.remain = math.max(slot4 - slot0.curDay, 0)

		if slot0.curTaskVO:getTaskStatus() == 1 then
			slot0.remain = slot0.remain + 1
		end

		slot0.enableSign = slot0.remain > 0

		setText(slot0.remainTimes, slot0.remain)
	end

	slot3 = slot0.enableSign and slot0.curDay - 1
	slot3 = slot3 or slot0.curDay

	for slot7 = 1, slot3 do
		slot8 = slot0.prog[slot7]

		setActive(slot8.signed, slot7 <= slot3)
		setActive(slot8.current, slot7 == slot3 and not slot1)
	end

	setActive(slot0.tipSign, slot0.enableSign)
	setGray(slot0.btnSign, not slot0.enableSign, true)
end

slot0.createProg = function(slot0, slot1)
	slot2 = {
		current = slot1:Find("current"),
		signed = slot1:Find("signed")
	}

	setActive(slot2.current, false)
	setActive(slot2.signed, false)

	return slot2
end

slot0.getTargetID = function(slot0)
	return 50619
end

slot0.isTargetLocking = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(slot0:getTargetID())

	return not slot1 or slot1:isEnd()
end

slot0.isAllSigned = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.taskGroup[#slot0.taskGroup]
	slot2 = slot0.taskProxy
	slot3 = slot2
	slot2 = slot2.getTaskById(slot3, slot1)

	if not slot2 then
		slot2 = slot0.taskProxy
		slot3 = slot2
		slot2 = slot2.getFinishTaskById(slot3, slot1)
	end

	return slot2 and slot2:getTaskStatus() == 2
end

return slot0
