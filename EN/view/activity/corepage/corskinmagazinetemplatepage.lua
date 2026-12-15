slot0 = class("SkinMagazineTemplatePage", import("view.activity.CorePage.CoreActivityPage"))
slot0.EXPAND_WIDTH = 839
slot0.CLOSE_WIDTH = 146
slot0.DURATION_PARAMETER = 1500
slot0.TIP_KEY = "SkinMagazinePage2_tip"

slot0.OnInit = function(slot0)
	slot0.items = slot0._tf:Find("AD/items")
	slot0.countTf = slot0._tf:Find("AD/task/count")
	slot0.awardTf = slot0._tf:Find("AD/task/IconTpl")
end

slot0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskList = slot0.activity:getConfig("config_data")
	slot0.totalCnt = #slot0.taskList
end

slot0.RefreshData = function(slot0)
	slot1 = pg.TimeMgr.GetInstance()
	slot0.unlockCnt = (slot1:DiffDay(slot0.activity:getStartTime(), slot1:GetServerTime()) + 1) * slot0.activity:getConfig("config_id")
	slot0.unlockCnt = math.min(slot0.unlockCnt, slot0.totalCnt)
	slot0.remainCnt = slot0.totalCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot5, slot4_1
	slot0_1.usedCnt = slot0_1.activity:getData1()

	slot0_1:RefreshData()

	slot4_1 = slot0_1.TIP_KEY

	setText(slot0_1.awardTf:Find("get/tip/Text"), i18n(slot4_1))

	slot0_1.index = #slot0_1.taskList

	for slot4_1 = 1, #slot0_1.taskList do
		warning(slot0_1.taskList[slot4_1])

		if not slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot4_1]):isReceive() then
			slot0_1.index = slot4_1

			break
		end
	end

	for slot4_1 = 1, slot0_1.items.childCount do
		slot5 = slot0_1.items:GetChild(slot4_1 - 1)
		slot5:GetComponent(typeof(LayoutElement)).preferredWidth = slot4_1 == slot0_1.index and slot0_1.EXPAND_WIDTH or slot0_1.CLOSE_WIDTH

		setImageAlpha(slot5:Find("close"), slot4_1 == slot0_1.index and 0 or 1)
		onButton(slot0_1, slot5, function ()
			slot0_1:SelectItem(slot4_1)
		end, SFX_PANEL)
	end

	slot0_1:UpdateDrop()

	slot1 = slot0_1.activity:getConfig("config_client").firstStory

	if slot1 then
		playStory(slot1)
	end
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = 0
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.taskList) do
		slot2[slot7] = tobool(slot0.taskProxy:getFinishTaskById(slot7))

		if slot2[slot7] then
			slot1 = slot1 + 1
		end

		setActive(slot0.items:GetChild(slot6 - 1):Find("got"), slot2[slot7])
	end

	if slot0.usedCnt ~= slot1 then
		slot0.usedCnt = slot1
		slot3 = slot0.activity
		slot3.data1 = slot0.usedCnt

		getProxy(ActivityProxy):updateActivity(slot3)
	end

	slot0:RefreshData()
	setText(slot0.countTf, slot0.remainCnt)

	slot3 = slot2[slot0.taskList[slot0.index]]

	setActive(slot0.awardTf:Find("got"), slot3)
	setActive(slot0.awardTf:Find("get"), slot0.remainCnt > 0 and not slot3)

	slot4 = slot0.activity:getConfig("config_client").story

	for slot8, slot9 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot9) and checkExist(slot4, {
			slot8
		}, {
			1
		}) then
			playStory(slot4[slot8][1])
		end
	end
end

slot0.SelectItem = function(slot0, slot1)
	local slot2, slot3, slot6, slot8, slot9, slot10
	if slot0.index == slot1 then
		return
	end

	slot0.index = slot1
	slot2 = ipairs
	slot3 = slot0.LTList or {}

	for slot5, slot6 in slot2(slot3) do
		LeanTween.cancel(slot6)
	end

	slot0.LTList = {}

	for slot5 = 1, slot0.items.childCount do
		local slot7_1
		slot6 = slot0.items:GetChild(slot5 - 1)
		slot7_1 = slot6:GetComponent(typeof(LayoutElement))
		slot8 = slot7_1.preferredWidth
		slot9 = slot5 == slot1 and slot0.EXPAND_WIDTH
		slot9 = slot9 or slot0.CLOSE_WIDTH

		if slot8 ~= slot9 then
			slot10 = math.abs(slot9 - slot8) / slot0.DURATION_PARAMETER

			table.insert(slot0.LTList, LeanTween.value(go(slot6), slot8, slot9, slot10):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
				slot7_1.preferredWidth = slot0
			end)).uniqueId)
			table.insert(slot0.LTList, LeanTween.alpha(slot6:Find("close"), slot5 == slot1 and 0 or 1, slot10):setEase(LeanTweenType.easeOutSine).uniqueId)
		end
	end

	slot0:UpdateDrop()
end

slot0.UpdateDrop = function(slot0_1)
	local slot3, slot4, slot5, slot7, slot1_1, slot2_1
	slot1_1 = slot0_1.taskProxy
	slot1_1 = slot1_1:getTaskVO(slot0_1.taskList[slot0_1.index])
	slot2_1 = Drop.Create(slot1_1:getConfig("award_display")[1])

	updateDrop(slot0_1.awardTf, slot2_1)

	slot5 = slot0_1.awardTf
	slot7 = SFX_CONFIRM

	onButton(slot0_1, slot5:Find("get"), function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot1_1)
	end, slot7)
	onButton(slot0_1, slot0_1.awardTf, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end)

	slot3 = {}

	for slot7, slot8 in ipairs(slot0_1.taskList) do
		slot3[slot8] = tobool(slot0_1.taskProxy:getFinishTaskById(slot8))
	end

	slot4 = slot3[slot0_1.taskList[slot0_1.index]]

	setActive(slot0_1.awardTf:Find("got"), slot4)
	setActive(slot0_1.awardTf:Find("get"), slot0_1.remainCnt > 0 and not slot4)
end

slot0.OnDestroy = function(slot0)
	slot1 = ipairs
	slot2 = slot0.LTList or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(slot5)
	end
end

return slot0
