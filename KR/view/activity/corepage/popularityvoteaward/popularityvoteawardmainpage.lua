local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
slot0 = class("PopularityVoteAwardMainPage", import("view.activity.CorePage.CoreActivityPage"))
slot1_0 = 164
slot2_0 = 1073
slot3_0 = 2000
slot4_0 = Vector3(0.52, 0.52, 1)
slot5_0 = Vector3(0.42, 0.42, 1)
slot6_0 = Vector2(85, 80)
slot7_0 = Vector2(88, 74)
slot8_0 = 0.1

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.items = slot1:Find("main/display")
	slot1 = slot0_1._tf
	slot0_1.ptAwardTr = slot1:Find("main/task/item")
	slot2 = slot0_1.items
	slot2 = slot2:GetChild(0)
	slot0_1.ptAwardGotTr = cloneTplTo(slot2:Find("item/got"), slot0_1.ptAwardTr, "got")
	slot1 = slot0_1._tf
	slot0_1.taskOrPtTip = slot1:Find("main/task/tip")
	slot0_1.taskPanel = PopularityVoteAwardMainTaskPanel.New(slot0_1._tf.parent.parent, slot0_1.event)
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("main/task"), function ()
		slot0_1.taskPanel:ExecuteAction("Show", slot0_1.activity)
	end, SFX_CANCEL)
end

slot0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskList = slot0.activity:getConfig("config_data")
	slot0.totalCnt = #slot0.taskList
end

slot0.GetPageLink = function(slot0)
	return {
		slot0.activity:getConfig("config_client").pt_act
	}
end

slot0.OnFirstFlush = function(slot0_1)
	local slot5, slot6, slot7, slot8, slot9, slot10
	slot0_1.index = slot0_1.totalCnt
	slot0_1.itemPivotOffsets = {}

	for slot4_1 = 1, slot0_1.totalCnt do
		slot5 = slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot4_1])
		slot5 = slot5 or slot0_1.taskProxy:getFinishTaskById(slot0_1.taskList[slot4_1])

		if slot5 and not slot5:isReceive() then
			slot0_1.index = slot4_1

			break
		end
	end

	for slot4_1 = 1, slot0_1.items.childCount do
		slot5 = slot0_1.items
		slot5 = slot5:GetChild(slot4_1 - 1)

		onButton(slot0_1, slot5, function ()
			slot0_1:SelectPage(slot4_1)
		end, SFX_PANEL)
		slot0_1:UpdateTaskAwardState(slot5, slot4_1)

		slot6 = slot5:Find("item")
		slot7 = slot6.pivot
		slot8 = slot6.rect
		slot9 = slot6.localScale
		slot10 = Vector2((0.5 - slot7.x) * slot8.width * slot9.x, (0.5 - slot7.y) * slot8.height * slot9.y)
		slot6.pivot = Vector2(0.5, 0.5)
		slot0_1.itemPivotOffsets[slot4_1] = slot10

		slot0_1:UpdateItemDisplay(slot4_1, false)
		onButton(slot0_1, slot6, function ()
			local slot1
			slot1 = slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot0_1.index])

			if slot1:isReceive() or not slot1:isFinish() then
				return
			end

			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot1)
		end, SFX_CONFIRM)
	end

	setText(slot0_1._tf:Find("main/Text"), i18n("PopularityVoteAwardMainPage_desc"))
end

slot0.SelectPage = function(slot0, slot1)
	if slot0.index == slot1 then
		return
	end

	slot0.index = slot1

	slot0:ClearTweens()

	slot0.LTList = {}

	for slot5 = 1, slot0.items.childCount do
		slot0:UpdateItemDisplay(slot5, true)
	end

	slot0:UpdateTaskAwardState(slot0.items:GetChild(slot1 - 1), slot1)
end

slot0.OnUpdateFlush = function(slot0)
	local slot2, slot3
	slot2 = getProxy(ActivityProxy):RawGetActivityById(slot0.activity:getConfig("config_client").pt_act)
	slot3 = ActivityPtData.New(slot2)

	slot0:UpdatePtAward(slot3)
	slot0:UpdateTaskOrPtTip()

	if slot0.taskPanel:isShowing() then
		slot0.taskPanel.ptAct = slot2
		slot0.taskPanel.ptData = slot3

		slot0.taskPanel:UpdatePtList()
	end

	for slot7 = 1, slot0.items.childCount do
		slot0:UpdateTaskAwardState(slot0.items:GetChild(slot7 - 1), slot7)
	end
end

slot0.UpdatePtAward = function(slot0, slot1)
	local slot2, slot3
	slot2 = nil

	for slot6 in ipairs(slot1.targets) do
		if not slot1:IsGotLevelAward(slot6) then
			slot2 = slot6

			break
		end
	end

	slot3 = slot1.dropList[slot2 or #slot1.targets]

	if slot3 then
		updateDrop(slot0.ptAwardTr, Drop.Create(slot3))
	end

	setActive(slot0.ptAwardGotTr, slot2 == nil)
end

slot0.UpdateTaskOrPtTip = function(slot0)
	local slot3, slot4
	slot1 = slot0.activity:getConfig("config_client")
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2:RawGetActivityById(slot1.pt_act)
	slot4 = slot2:RawGetActivityById(slot1.task_act)

	SetActive(slot0.taskOrPtTip, slot3 and slot3:readyToAchieve() or slot4 and slot4:readyToAchieve() or false)
end

slot0.UpdateItemDisplay = function(slot0, slot1, slot2)
	local slot3, slot5, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot17, slot4_1, slot6_1, slot7_1, slot8_1, slot16_1, slot18_1
	slot3 = slot0.items:GetChild(slot1 - 1)
	slot4_1 = slot3:GetComponent(typeof(LayoutElement))
	slot5 = slot1 == slot0.index
	slot6_1 = slot4_1.preferredWidth

	if slot5 then
		slot7_1 = slot2_0

		if not slot7_1 then
			slot7_1 = slot1_0
		end
	end

	if slot2 and slot6_1 == slot7_1 then
		return
	end

	slot8_1 = slot3:Find("item")
	slot9 = slot3:Find("Image")
	slot10 = slot3:Find("main")
	slot11 = slot5 and 0 or 1
	slot12 = slot5 and 1 or 0
	slot13 = slot5 and slot4_0
	slot13 = slot13 or slot5_0
	slot14 = slot5 and slot6_0
	slot14 = slot14 or slot7_0
	slot15 = slot0.itemPivotOffsets[slot1]
	slot16_1 = {
		x = slot14.x + slot15.x,
		y = slot14.y + slot15.y
	}

	if not slot2 then
		slot4_1.preferredWidth = slot7_1

		setImageAlpha(slot9, slot11)
		setImageAlpha(slot10, slot12)

		slot8_1.localScale = slot13

		setAnchoredPosition(slot8_1, slot16_1)

		return
	end

	slot17 = math.abs(slot7_1 - slot6_1) / slot3_0
	slot18_1 = slot8_1.anchoredPosition

	table.insert(slot0.LTList, LeanTween.scale(go(slot8_1), slot13, math.min(slot17, slot8_0)):setEase(LeanTweenType.easeOutSine).uniqueId)
	table.insert(slot0.LTList, LeanTween.value(go(slot3), slot6_1, slot7_1, slot17):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
		local slot1
		slot4_1.preferredWidth = slot0
		slot1 = (slot0 - slot6_1) / (slot7_1 - slot6_1)

		setAnchoredPosition(slot8_1, {
			x = slot18_1.x + (slot16_1.x - slot18_1.x) * slot1,
			y = slot18_1.y + (slot16_1.y - slot18_1.y) * slot1
		})
	end)).uniqueId)
	table.insert(slot0.LTList, LeanTween.alpha(slot9, slot11, slot17):setEase(LeanTweenType.easeOutSine).uniqueId)
	table.insert(slot0.LTList, LeanTween.alpha(slot10, slot12, slot17).uniqueId)
end

slot0.UpdateTaskAwardState = function(slot0, slot1, slot2)
	slot3 = slot1:Find("item")
	slot4 = slot0.taskProxy:getTaskVO(slot0.taskList[slot2])
	slot6, slot7, slot8 = unpack(slot4:getConfig("award_display")[1])

	updateDrop(slot3, {
		count = slot8,
		id = slot7,
		type = slot6
	})

	slot6 = slot4:isReceive()

	setActive(slot3:Find("got"), slot6)
	setActive(slot3:Find("red"), not slot6)
end

slot0.ClearTweens = function(slot0)
	slot1 = ipairs
	slot2 = slot0.LTList or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(slot5)
	end
end

slot0.IsShowingPopWindow = function(slot0)
	return slot0.taskPanel:isShowing()
end

slot0.ClosePopWindow = function(slot0)
	slot0.taskPanel:Hide()
end

slot0.OnDestroy = function(slot0)
	if slot0.taskPanel then
		if slot0.taskPanel:isShowing() then
			slot0.taskPanel:Hide()
		end

		slot0.taskPanel:Destroy()
	end

	slot0.taskPanel = nil

	slot0:ClearTweens()
end

return slot0
