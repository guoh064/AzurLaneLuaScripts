local slot0_0
slot0_0 = class("EducateTargetLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateTargetUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.taskProxy = getProxy(EducateProxy):GetTaskProxy()
	slot0.targetId = slot0.taskProxy:GetTargetId()
	slot0.mainTaskVOs = slot0.taskProxy:FilterByGroup(slot0.taskProxy:GetMainTasksForShow())
	slot0.otherTaskVOs = slot0.taskProxy:FilterByGroup(slot0.taskProxy:GetTargetTasksForShow())
	slot0.canGetTargetAward = slot0.taskProxy:CanGetTargetAward()
end

slot0_0.findUI = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.leftTF = slot0_1.windowTF:Find("left/content")
	slot0_1.leftEmptyTF = slot0_1.windowTF:Find("left/empty")

	setText(slot0_1.leftEmptyTF:Find("target_info/Text"), i18n("child_target_set_empty"))

	slot0_1.targetSetBtn = slot0_1.leftEmptyTF:Find("target_info/target_set_btn")

	setText(slot0_1.targetSetBtn:Find("skip_title"), i18n("child_target_set_skip"))

	slot0_1.targetInfoTF = slot0_1.leftTF:Find("target_info")
	slot0_1.iconTF = slot0_1.targetInfoTF:Find("icon")
	slot0_1.nameTF = slot0_1.targetInfoTF:Find("name_bg/name")
	slot0_1.unfinishTF = slot0_1.targetInfoTF:Find("unfinish")
	slot0_1.sliderTF = slot0_1.unfinishTF:Find("progress")
	slot0_1.progressWhiteTF = slot0_1.sliderTF:Find("white")

	setActive(slot0_1.progressWhiteTF, true)
	setText(slot0_1.unfinishTF:Find("progress/title"), i18n("child_target_progress"))

	slot0_1.progressTextTF = slot0_1.unfinishTF:Find("progress/title/Text")
	slot0_1.targetAwardTF = slot0_1.unfinishTF:Find("award")
	slot0_1.finishTF = slot0_1.targetInfoTF:Find("finish")

	setText(slot0_1.finishTF:Find("Text"), i18n("child_target_finish_tip"))
	setText(slot0_1.leftTF:Find("time/title"), i18n("child_target_time_title"))

	slot0_1.timeTF = slot0_1.leftTF:Find("time/Text")
	slot0_1.taskContentTF = slot0_1.windowTF:Find("task_scrollview/content")
	slot0_1.mainTaskTF = slot0_1.taskContentTF:Find("main_list")

	setText(slot0_1.mainTaskTF:Find("list/tpl/status/get/btn/Text"), i18n("word_take"))

	slot0_1.mainTaskUIList = UIItemList.New(slot0_1.mainTaskTF:Find("list"), slot0_1.mainTaskTF:Find("list/tpl"))
	slot0_1.mainTitleTF = slot0_1.mainTaskTF:Find("title/Text")

	setText(slot0_1.mainTitleTF, i18n("child_target_title1"))

	slot0_1.mainProgressTF = slot0_1.mainTaskTF:Find("title/progress")

	setActive(slot0_1.mainProgressTF, false)

	slot0_1.otherTaskTF = slot0_1.taskContentTF:Find("other_list")

	setText(slot0_1.otherTaskTF:Find("list/tpl/status/get/btn/Text"), i18n("word_take"))

	slot0_1.otherTaskUIList = UIItemList.New(slot0_1.otherTaskTF:Find("list"), slot0_1.otherTaskTF:Find("list/tpl"))
	slot0_1.otherTitleTF = slot0_1.otherTaskTF:Find("title/Text")

	setText(slot0_1.otherTitleTF, i18n("child_target_title2"))
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("anim_root/close"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.targetSetBtn, function ()
		slot0_1.onExit = function()
			local slot0
			slot0 = getProxy(EducateProxy)

			slot0:MainAddLayer(Context.New({
				viewComponent = EducateTargetSetLayer,
				mediator = EducateTargetSetMediator
			}))
		end

		slot0_1:_close()
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})
	slot0_1:initLeft()

	slot1 = slot0_1.mainTaskUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot1, slot2, "main")
		end
	end)

	slot1 = slot0_1.otherTaskUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot1, slot2, "other")
		end
	end)
	slot0_1:updateItems()
	EducateGuideSequence.CheckGuide(slot0_1.__cname, function ()
	end)
end

slot0_0.sumbitTask = function(slot0, slot1)
	slot0:emit(EducateTargetMediator.ON_TASK_SUBMIT, slot1)
end

slot0_0.initLeft = function(slot0_1)
	local slot1, slot2, slot4
	setActive(slot0_1.leftTF, slot0_1.targetId ~= 0)
	setActive(slot0_1.leftEmptyTF, slot0_1.targetId == 0)

	if slot0_1.targetId ~= 0 then
		local slot3_1
		slot1 = pg.child_target_set[slot0_1.targetId]

		LoadImageSpriteAsync("educatetarget/" .. slot1.icon, "", slot0_1.iconTF, true)
		setText(slot0_1.nameTF, slot1.name)

		slot2 = slot1.drop_display
		slot3_1 = {
			type = slot2[1],
			id = slot2[2],
			number = slot2[3]
		}

		EducateHelper.UpdateDropShow(slot0_1.targetAwardTF, slot3_1)
		onButton(slot0_1, slot0_1.targetAwardTF, function ()
			if slot0_1.canGetFinishAward then
				slot0_1:emit(EducateTargetMediator.ON_GET_TARGET_AWARD)
			else
				slot0_1:emit(slot0_0.EDUCATE_ON_ITEM, {
					drop = slot3_1
				})
			end
		end, SFX_PANEL)

		slot4 = getProxy(EducateProxy):GetCharData():GetStageReaminWeek(slot1.stage)

		setText(slot0_1.timeTF, slot4 <= 1 and i18n("word_in_one_week") or slot4 .. i18n("word_week"))
	end

	slot0_1:updataTarget()
end

slot0_0.updataTarget = function(slot0)
	local slot3, slot4, slot5
	slot1, slot2 = getProxy(EducateProxy):GetTaskProxy():GetOtherTargetTaskProgress()
	slot3 = slot1 / slot2

	if slot3 > 1 then
		slot3 = 1
	end

	if slot2 == 0 then
		slot3 = 1
	end

	setText(slot0.progressTextTF, slot1 .. "/" .. slot2)

	if not slot0.lastProgress or slot3 <= slot0.lastProgress then
		setSlider(slot0.sliderTF, 0, 1, slot3)

		slot0.lastProgress = slot3
	else
		slot5 = slot0

		slot0.playProgressAnim(slot5, slot3)

		slot0.lastProgress = slot3
	end

	slot4 = slot3 >= 1
	slot0.canGetFinishAward = slot4 and slot0.canGetTargetAward

	setActive(slot0.unfinishTF, not slot4 or slot0.canGetFinishAward)
	setActive(slot0.targetAwardTF:Find("receiveVX"), slot0.canGetFinishAward)
	setActive(slot0.unfinishTF:Find("tip"), slot0.canGetFinishAward)
	setActive(slot0.finishTF, slot4 and not slot0.canGetTargetAward)
end

slot0_0.playProgressAnim = function(slot0_1, slot1_1)
	local slot3, slot4, slot2_1
	slot0_1:cleanManagedTween()

	slot2_1 = slot0_1.sliderTF
	slot2_1 = slot2_1:GetComponent(typeof(Slider)).value
	slot3 = slot0_1.sliderTF.rect
	slot0_1.progressWhiteTF.sizeDelta = Vector2(slot3.width * slot1_1, slot3.height)
	slot4 = slot0_1.sliderTF
	slot4 = slot4:GetComponent(typeof(Animation))

	slot4:Play("anim_educate_target_progress_add")
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.sliderTF), slot2_1, slot1_1, 0.264):setOnUpdate(System.Action_float(function (slot0)
			setSlider(slot0_1.sliderTF, 0, 1, slot0)
		end)):setEase(LeanTweenType.easeInCubic)
	end, 0.132, nil)
end

slot0_0.updateItems = function(slot0)
	setActive(slot0.mainTaskTF, #slot0.mainTaskVOs > 0)
	slot0.mainTaskUIList:align(#slot0.mainTaskVOs)
	setActive(slot0.otherTaskTF, #slot0.otherTaskVOs > 0)
	slot0.otherTaskUIList:align(#slot0.otherTaskVOs)
end

slot0_0.updateItem = function(slot0_1, slot1, slot2_1, slot3)
	local slot5, slot4_1, slot6_1
	if slot3 == "main" then
		slot4_1 = slot0_1.mainTaskVOs[slot1 + 1]

		if not slot4_1 then
			slot4_1 = slot0_1.otherTaskVOs[slot1 + 1]
		end
	end

	setText(slot2_1:Find("desc"), slot4_1:getConfig("name"))
	setText(slot2_1:Find("status/go/btn/Text"), slot4_1:GetProgress() .. "/" .. slot4_1:GetFinishNum())

	slot5 = slot4_1:GetTaskStatus()

	setActive(slot2_1:Find("status/go"), slot5 == EducateTask.STATUS_UNFINISH)
	setActive(slot2_1:Find("status/get"), slot5 == EducateTask.STATUS_FINISH)
	setActive(slot2_1:Find("status/got"), slot5 == EducateTask.STATUS_RECEIVE)

	slot6_1 = slot4_1:GetAwardShow()

	EducateHelper.UpdateDropShow(slot2_1:Find("award"), slot6_1)
	onButton(slot0_1, slot2_1:Find("award"), function ()
		slot0_1:emit(slot0_0.EDUCATE_ON_ITEM, {
			drop = slot6_1
		})
	end)
	onButton(slot0_1, slot2_1:Find("status/get"), function ()
		if slot0_1.isClick then
			return
		end

		slot0_1.isClick = true

		slot2_1:GetComponent(typeof(Animation)):Play(slot4_1:IsMain() and "anim_educate_target_tpl_maingot" or "anim_educate_target_tpl_othergot")
		onDelayTick(function ()
			slot0_1.isClick = nil

			slot0_1:sumbitTask(slot4_1)
			slot4_1:SetRecieve()
		end, 0.5)
	end, SFX_PANEL)
end

slot0_0.updateView = function(slot0)
	slot0:initData()
	slot0:updateItems()
	slot0:updataTarget()
end

slot0_0._close = function(slot0)
	if slot0.isClick then
		return
	end

	slot0.anim:Play("anim_educate_target_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.onExit then
		slot0.onExit()
	elseif getProxy(EducateProxy):GetCurTime().month == 2 then
		getProxy(EducateProxy):CheckGuide("EducateScene")
	end
end

return slot0_0
