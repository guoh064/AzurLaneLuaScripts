slot0 = class("DreamSignPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.lockNamed = PLATFORM_CODE == PLATFORM_CH and LOCK_NAMED
	slot0.bg = slot0._tf:Find("AD")
	slot0.signTF = slot0.bg:Find("sign")
	slot0.items = slot0.signTF:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.items:Find("tpl"))
	slot0.signBtn = slot0.signTF:Find("get")
	slot0.goBtn = slot0.signTF:Find("go")
	slot0.lock = slot0.signTF:Find("lock")
	slot0.countText = slot0.signBtn:Find("count")
	slot0.signRed = slot0.signBtn:Find("tip")
	slot0.dreamRed = slot0.goBtn:Find("tip")
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = underscore.flatten(slot0.activity:getConfig("config_data"))
	slot0.taskConfig = pg.task_data_template

	return updateActivityTaskStatus(slot0.activity)
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventInit then
			local slot6_2
			slot6_2 = Drop.Create(slot0_1.taskConfig[slot0_1.taskGroup[slot1 + 1]].award_display[1])

			updateDrop(slot2:Find("item_mask/item"), slot6_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = slot0_1.taskGroup[slot3]
			slot5 = slot0_1.taskProxy:getTaskById(slot4)
			slot5 = slot5 or slot0_1.taskProxy:getFinishTaskById(slot4)

			setActive(slot2:Find("got"), slot3 < slot0_1.nday or slot5 and slot5:getTaskStatus() == 2)
		end
	end)
	onButton(slot0_1, slot0_1.signBtn, function ()
		if not slot0_1.remainCnt or slot0_1.remainCnt <= 0 then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				slot1 = slot0_1.activity:getConfig("config_client").story

				if checkExist(slot1, {
					slot0_1.nday
				}, {
					1
				}) then
					pg.NewStoryMgr.GetInstance():Play(slot1[slot0_1.nday][1], slot0)
				else
					slot0()
				end
			end,
			function (slot0)
				if slot0_1.curTaskVO:getTaskStatus() == 1 then
					slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.curTaskVO, slot0)
				else
					slot0()
				end
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		if slot0_1:IsLock() then
			return
		end

		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.DREAMLAND)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot6
	slot0.nday = slot0.activity.data3
	slot1 = slot0.taskGroup[slot0.nday]
	slot0.curTaskVO = slot0.taskProxy:getTaskById(slot1) or slot0.taskProxy:getFinishTaskById(slot1)
	slot0.remainCnt = math.min(slot0.activity:getDayIndex(), #slot0.taskGroup) - slot0.nday

	if slot0.curTaskVO:getTaskStatus() == 1 then
		slot0.remainCnt = slot0.remainCnt + 1
	end

	slot3 = slot0:IsFinishSign()

	setActive(slot0.signBtn, not slot3)

	slot6 = slot3

	setActive(slot0.goBtn, slot6)
	setActive(slot0.lock, slot3 and slot0:IsLock())
	setActive(slot0.signRed, slot0.remainCnt > 0)
	setActive(slot0.dreamRed, DreamlandFullPreviewScene.DreamlandTip())
	setText(slot0.countText, i18n("liner_sign_cnt_tip") .. slot0.remainCnt)
	slot0.uilist:align(#slot0.taskGroup)
end

slot0.IsFinishSign = function(slot0)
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

slot0.IsLock = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.DREAMLAND_JP_ID)

	return not slot1 or slot1:isEnd()
end

return slot0
