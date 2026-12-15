local slot0_0
slot0_0 = class("EducateMindLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateMindUI"
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.initData = function(slot0)
	slot0.taskProxy = getProxy(EducateProxy):GetTaskProxy()
	slot0.taskVOs = slot0.taskProxy:GetTasksBySystem(EducateTask.SYSTEM_TYPE_MIND)
end

slot0_0.findUI = function(slot0_1)
	slot0_1.anim = slot0_1._tf:Find("anim_root"):GetComponent(typeof(Animation))
	slot0_1.animEvent = slot0_1._tf:Find("anim_root"):GetComponent(typeof(DftAniEvent))

	slot0_1.animEvent:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot0_1.windowTF = slot0_1._tf:Find("anim_root/window")
	slot0_1.scrollview = slot0_1.windowTF:Find("scrollview")
	slot0_1.emptyTF = slot0_1.scrollview:Find("empty")

	setText(slot0_1.emptyTF:Find("Text"), i18n("child_mind_empty_tip"))

	slot0_1.contentTF = slot0_1.scrollview:Find("view/content")
	slot0_1.finishListTF = slot0_1.contentTF:Find("finish_list")
	slot0_1.finishUIList = UIItemList.New(slot0_1.finishListTF:Find("list"), slot0_1.finishListTF:Find("list/tpl"))

	setText(slot0_1.finishListTF:Find("title/Text"), i18n("child_mind_finish_title"))
	setText(slot0_1.finishListTF:Find("list/tpl/get_btn/Text"), i18n("word_take"))

	slot0_1.unFinishListTF = slot0_1.contentTF:Find("unfinish_list")
	slot0_1.unFinishUIList = UIItemList.New(slot0_1.unFinishListTF:Find("list"), slot0_1.unFinishListTF:Find("list/tpl"))

	setText(slot0_1.unFinishListTF:Find("title/Text"), i18n("child_mind_processing_title"))
	setText(slot0_1.unFinishListTF:Find("list/tpl/time_desc"), i18n("child_mind_time_title"))
end

slot0_0.addListener = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("anim_root/bg"), function ()
		slot0_1:_close()
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})
	slot0_1.finishUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			GetOrAddComponent(slot2, "CanvasGroup").alpha = 1

			slot0_1:updateFinishItem(slot1, slot2)
		end
	end)
	slot0_1.unFinishUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateUnfinishItem(slot1, slot2)
		end
	end)
	slot0_1:updateItems()
	EducateTipHelper.ClearNewTip(EducateTipHelper.NEW_MIND_TASK)
end

slot0_0.sumbitTask = function(slot0, slot1)
	slot0:emit(EducateMindMediator.ON_TASK_SUBMIT, slot1)
end

slot0_0.updateItems = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(EducateProxy):GetCurTime()
	slot0_1.taskVOs = underscore.select(slot0_1.taskVOs, function (slot0)
		return slot0:InTime(slot1_1)
	end)
	slot0_1.finishTaskVOs = {}
	slot0_1.unFinishTaskVOs = {}

	underscore.each(slot0_1.taskVOs, function (slot0)
		if slot0:IsFinish() then
			table.insert(slot0_1.finishTaskVOs, slot0)
		else
			table.insert(slot0_1.unFinishTaskVOs, slot0)
		end
	end)

	slot2 = CompareFuncs({
		function (slot0)
			return slot0:GetRemainTime(slot1_1)
		end,
		function (slot0)
			return slot0.id
		end
	})

	table.sort(slot0_1.finishTaskVOs, slot2)
	table.sort(slot0_1.unFinishTaskVOs, slot2)
	setActive(slot0_1.finishListTF, #slot0_1.finishTaskVOs > 0)
	slot0_1.finishUIList:align(#slot0_1.finishTaskVOs)
	setActive(slot0_1.unFinishListTF, #slot0_1.unFinishTaskVOs > 0)
	slot0_1.unFinishUIList:align(#slot0_1.unFinishTaskVOs)
	setActive(slot0_1.emptyTF, #slot0_1.finishTaskVOs <= 0 and #slot0_1.unFinishTaskVOs <= 0)
end

slot0_0.updateFinishItem = function(slot0_1, slot1, slot2_1)
	local slot3_1
	if LeanTween.isTweening(slot2_1.gameObject) then
		LeanTween.cancel(slot2_1.gameObject)
	end

	GetOrAddComponent(slot2_1, "CanvasGroup").alpha = 1

	setActive(slot2_1, true)

	slot3_1 = slot0_1.finishTaskVOs[slot1 + 1]

	setText(slot2_1:Find("desc"), slot3_1:getConfig("name"))
	onButton(slot0_1, slot2_1:Find("get_btn"), function ()
		local slot0
		if not slot0_1.isClick then
			slot0_1.isClick = true
			slot0 = slot0_1

			slot0:doAnim(slot2_1, function ()
			end)
			onDelayTick(function ()
				slot0_1.isClick = nil

				slot0_1:sumbitTask(slot3_1)
			end, 0.165)
		end
	end, SFX_PANEL)
end

slot0_0.updateUnfinishItem = function(slot0, slot1, slot2)
	local slot4
	slot3 = slot0.unFinishTaskVOs[slot1 + 1]

	setText(slot2:Find("desc"), slot3:getConfig("name"))

	slot4 = slot3:GetRemainTime()

	setText(slot2:Find("time_desc/time"), (slot4 < 7 and 0 or math.floor(slot4 / 7)) .. i18n("word_week"))
end

slot0_0.doAnim = function(slot0, slot1_1, slot2_1)
	local slot5, slot4_1
	slot4_1 = slot1_1.transform.localPosition
	slot5 = LeanTween.alphaCanvas(GetOrAddComponent(slot1_1, "CanvasGroup"), 0, 0.198)

	slot5:setFrom(1)

	slot5 = LeanTween.value(go(slot1_1), slot4_1.x, slot4_1.x + 200, 0.264)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		slot1_1.transform.localPosition = Vector3(slot0, slot4_1.y, slot4_1.z)
	end))
	slot5 = slot5:setEase(LeanTweenType.easeInCubic)

	slot5:setOnComplete(System.Action(function ()
		slot1_1.transform.localPosition = slot4_1

		setActive(slot1_1, false)
		slot2_1()
	end))
end

slot0_0.updateView = function(slot0)
	slot0:initData()
	slot0:updateItems()
end

slot0_0._close = function(slot0)
	if slot0.isClick then
		return
	end

	slot0.anim:Play("anim_educate_mind_out")
end

slot0_0.onBackPressed = function(slot0)
	slot0:_close()
end

slot0_0.willExit = function(slot0)
	slot0.animEvent:SetEndEvent(nil)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
