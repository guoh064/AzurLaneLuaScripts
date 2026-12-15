local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("PopularityVoteAwardMainTaskPanel", import("view.base.BaseSubView"))
slot1_0 = Vector2(23.7, 0)
slot2_0 = Color.NewHex("#4172FF")
slot3_0 = Color.NewHex("#5C83AC")

slot0_0.getUIName = function(slot0)
	return "PopularityVoteAwardTaskPanel"
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.uiTaskList = UIItemList.New(slot0_1._tf:Find("frame/scrollrect/content"), slot0_1._tf:Find("frame/scrollrect/content/tpl"))
	slot0_1.uiPtList = UIItemList.New(slot0_1._tf:Find("frame/award"), slot0_1._tf:Find("frame/award/1"))
	slot0_1.ptItemPositions = {}

	slot0_1.uiPtList:each(function (slot0, slot1)
		slot0_1.ptItemPositions[slot0 + 1] = getAnchoredPosition(slot1)
	end)

	slot0_1.ptProgressText = slot0_1._tf:Find("frame/Text/Text")
	slot0_1.getAllPtBtn = slot0_1._tf:Find("frame/get_all")

	setText(slot0_1._tf:Find("frame/Text/label"), i18n("PopularityVoteAwardMainTaskPanel_pt_progress"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("frame/title/close"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.getAllPtBtn, function ()
		local slot0, slot3, slot2_2
		slot0 = slot0_1:GetCanGetTaskList()

		if not slot0_1.ptData:AnyAwardCanGet() and #slot0 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("main_mailMediator_notingToTake"))

			return
		end

		slot2_2 = function()
			slot0_1.ptData:Update(getProxy(ActivityProxy):RawGetActivityById(slot0_1.ptData:GetId()))

			if slot0_1.ptData:AnyAwardCanGet() then
				slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 4,
					activity_id = slot0_1.ptData:GetId(),
					arg1 = slot0_1.ptData:GetCurrTarget()
				})
			end
		end

		if #slot0 > 0 then
			slot3 = slot0_1

			slot3:emit(PopularityVoteAwardMainTaskMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskAct.id, slot0, function (slot0)
				if slot0 then
					slot2_2()
				end
			end)
		else
			slot2_2()
		end
	end, SFX_CONFIRM)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.m02:registerMediator(PopularityVoteAwardMainTaskMediator.New(slot0))

	slot0.ptAct = getProxy(ActivityProxy):RawGetActivityById(slot1:getConfig("config_client").pt_act)
	slot0.taskAct = getProxy(ActivityProxy):RawGetActivityById(slot1:getConfig("config_client").task_act)

	assert(slot0.ptAct and slot0.taskAct, "PopularityVoteAwardMainTaskPanel:Show ptAct or taskAct is nil")

	slot0.ptData = ActivityPtData.New(slot0.ptAct)

	slot0:UpdateTaskList()
	slot0:UpdatePtList()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.m02:removeMediator(PopularityVoteAwardMainTaskMediator.__cname)
end

slot0_0.UpdatePtList = function(slot0_1)
	local slot1
	slot1 = slot0_1.ptData.targets

	slot0_1.uiPtList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdatePtItem(slot2, slot1 + 1)
		end
	end)
	slot0_1.uiPtList:align(#slot1)
	setText(slot0_1.ptProgressText, "<color=#4172ff>" .. slot0_1.ptData.count .. "</color><color=#6e6e70>/" .. slot1[#slot1] .. "</color>")
	slot0_1:UpdateGetAllBtn()
end

slot0_0.UpdateGetAllBtn = function(slot0)
	setGray(slot0.getAllPtBtn, not slot0.ptData:AnyAwardCanGet() and #slot0:GetCanGetTaskList() == 0)
end

slot0_0.GetCanGetTaskList = function(slot0)
	local slot1, slot8
	slot1 = {}
	slot2 = getProxy(TaskProxy)
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot0.taskAct:getConfig(slot6)) do
		slot8 = slot2:getTaskById(slot7)

		if slot8 and slot8:isFinish() and not slot8:isReceive() then
			slot1[#slot1 + 1] = slot7
		end
	end

	return slot1
end

slot0_0.UpdatePtItem = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot10, slot11, slot12, slot13, slot14, slot15, slot8_1, slot9_1
	slot3 = slot1:Find("item")
	slot4 = slot1:Find("got")
	slot5 = slot1:Find("lock")
	slot6 = slot1:Find("Text")
	slot7 = slot1:Find("sel")
	slot8_1 = slot0_1.ptData.targets[slot2_1]
	slot9_1 = Drop.Create(slot0_1.ptData.dropList[slot2_1])
	slot10 = slot0_1.ptData:GetDroptItemState(slot2_1)
	slot11 = slot10 == ActivityPtData.STATE_CAN_GET
	slot12 = slot0_1.ptItemPositions[slot2_1]
	slot12 = slot12 or slot0_1.ptItemPositions[1]
	slot13 = setAnchoredPosition
	slot14 = slot1
	slot15 = slot11 and slot12 + slot1_0

	slot13(slot14, slot15 or slot12)
	updateDrop(slot3, slot9_1)
	setText(slot6, slot8_1)

	slot13 = setTextColor
	slot14 = slot6
	slot15 = slot11 and slot2_0

	slot13(slot14, slot15 or slot3_0)
	setActive(slot4, slot10 == ActivityPtData.STATE_GOT)
	setActive(slot5, slot10 == ActivityPtData.STATE_LOCK)
	setActive(slot7, slot11)
	onButton(slot0_1, slot3, function ()
		if slot0_1.ptData:GetDroptItemState(slot2_1) == ActivityPtData.STATE_CAN_GET then
			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot8_1
			})
		else
			slot0_1:emit(BaseUI.ON_DROP, slot9_1)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateTaskList = function(slot0_1)
	local slot2, slot6, slot8, slot1_1
	slot1_1 = {}
	slot2 = getProxy(TaskProxy)
	slot6 = "config_data"

	for slot6, slot7 in ipairs(slot0_1.taskAct:getConfig(slot6)) do
		slot8 = slot2:getTaskById(slot7)
		slot8 = slot8 or slot2:getFinishTaskById(slot7)

		if slot8 then
			slot1_1[#slot1_1 + 1] = slot8
		end
	end

	slot0_1.uiTaskList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTaskItem(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.uiTaskList:align(#slot1_1)
	slot0_1:UpdateGetAllBtn()
end

slot0_0.UpdateTaskItem = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot9, slot4_1
	setText(slot1:Find("Text"), slot2_1:getConfig("desc"))

	slot4_1 = Drop.Create(slot2_1:getConfig("award_display")[1])

	updateDrop(slot1:Find("item"), slot4_1)

	slot5 = slot2_1:isReceive()
	slot6 = slot2_1:isFinish()

	setActive(slot1:Find("got"), slot5)
	setActive(slot1:Find("got"), slot5)
	setActive(slot1:Find("finish"), slot5)

	slot9 = slot1

	setActive(slot1.Find(slot9, "get"), slot6 and not slot5)
	setActive(slot1:Find("go"), not slot6)
	setFillAmount(slot1:Find("progress/Image"), slot2_1:getProgress() / slot2_1:getConfig("target_num"))
	setText(slot1:Find("progress/Text"), slot2_1:getProgress() .. "/" .. slot2_1:getConfig("target_num"))
	onButton(slot0_1, slot1:Find("go"), function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("item"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
