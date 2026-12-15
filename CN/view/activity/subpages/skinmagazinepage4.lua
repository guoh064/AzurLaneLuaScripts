local slot0_0, slot1_0, slot2_0
slot0_0 = class("SkinMagazinePage4", import("...base.BaseActivityPage"))
slot0_0.TIP_KEY = "SkinMagazinePage2_tip"

slot0_0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.items = slot0.bg:Find("page/items")
	slot0.rtTask = slot0.bg:Find("page/task")
	slot0.countTF = slot0.rtTask:Find("count")
	slot0.rtAward = slot0.rtTask:Find("IconTpl")
end

slot0_0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskList = slot0.activity:getConfig("config_data")
	slot0.totalCnt = #slot0.taskList
end

slot1_0 = 216
slot2_0 = 973

slot0_0.RefreshData = function(slot0)
	slot1 = pg.TimeMgr.GetInstance()
	slot0.unlockCnt = (slot1:DiffDay(slot0.activity:getStartTime(), slot1:GetServerTime()) + 1) * slot0.activity:getConfig("config_id")
	slot0.unlockCnt = math.min(slot0.unlockCnt, slot0.totalCnt)
	slot0.remainCnt = slot0.totalCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3, slot5, slot6, slot7, slot2_1
	slot0_1.usedCnt = slot0_1.activity:getData1()

	slot0_1:RefreshData()

	slot0_1.index = #slot0_1.taskList

	for slot4_1 = 1, #slot0_1.taskList do
		if not slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot4_1]):isReceive() then
			slot0_1.index = slot4_1

			break
		end
	end

	for slot4_1 = 1, slot0_1.items.childCount do
		slot5 = slot0_1.items:GetChild(slot4_1 - 1)
		slot6 = slot5:GetComponent(typeof(LayoutElement))
		slot7 = slot4_1 == slot0_1.index and slot2_0
		slot6.preferredWidth = slot7 or slot1_0

		setImageAlpha(slot5:Find("window/Image"), slot4_1 == slot0_1.index and 0 or 1)
		setImageAlpha(slot5:Find("window/main"), 1)
		onButton(slot0_1, slot5, function ()
			slot0_1:SelectPage(slot4_1)
		end, SFX_PANEL)
	end

	slot2_1 = {}
	slot2_1.type, slot2_1.id, slot2_1.count = unpack(slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot0_1.index]):getConfig("award_display")[1])

	updateDrop(slot0_1.rtAward, slot2_1)
	onButton(slot0_1, slot0_1.rtAward:Find("get"), function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.taskProxy:getTaskVO(slot0_1.taskList[slot0_1.index]))
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.rtAward, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end)
	setText(slot0_1.rtAward:Find("get/click/desc"), i18n(slot0_0.TIP_KEY))

	slot3 = slot0_1.activity:getConfig("config_client").firstStory

	if slot3 then
		pg.NewStoryMgr.GetInstance():Play(slot3)
	end
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = 0
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.taskList) do
		slot2[slot7] = tobool(slot0.taskProxy:getFinishTaskById(slot7))

		if slot2[slot7] then
			slot1 = slot1 + 1
		end

		setActive(slot0.items:GetChild(slot6 - 1):Find("window/got"), slot2[slot7])
	end

	if slot0.usedCnt ~= slot1 then
		slot0.usedCnt = slot1
		slot3 = slot0.activity
		slot3.data1 = slot0.usedCnt

		getProxy(ActivityProxy):updateActivity(slot3)
	end

	slot0:RefreshData()
	setText(slot0.countTF, slot0.remainCnt)

	slot3 = slot2[slot0.taskList[slot0.index]]

	setActive(slot0.rtAward:Find("got"), slot3)
	setActive(slot0.rtAward:Find("get"), slot0.remainCnt > 0 and not slot3)

	slot4 = slot0.activity:getConfig("config_client").story

	for slot8, slot9 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot9) and checkExist(slot4, {
			slot8
		}, {
			1
		}) then
			pg.NewStoryMgr.GetInstance():Play(slot4[slot8][1])
		end
	end
end

slot0_0.SelectPage = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12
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
		slot8 = slot6:Find("window/Image")
		slot9 = slot6:Find("window/main")
		slot10 = slot7_1.preferredWidth
		slot11 = slot5 == slot1 and slot2_0
		slot11 = slot11 or slot1_0

		if slot10 ~= slot11 then
			slot12 = math.abs(slot11 - slot10) / 2000

			table.insert(slot0.LTList, LeanTween.value(go(slot6), slot10, slot11, slot12):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
				slot7_1.preferredWidth = slot0
			end)).uniqueId)
			table.insert(slot0.LTList, LeanTween.alpha(slot6:Find("window/Image"), slot5 == slot1 and 0 or 1, slot12):setEase(LeanTweenType.easeOutSine).uniqueId)
		end
	end

	slot2 = slot0.taskProxy:getTaskVO(slot0.taskList[slot0.index])
	slot4, slot5, slot6 = unpack(slot2:getConfig("award_display")[1])

	updateDrop(slot0.rtAward, {
		count = slot6,
		id = slot5,
		type = slot4
	})

	slot4 = slot2:isReceive()

	setActive(slot0.rtAward:Find("got"), slot4)
	setActive(slot0.rtAward:Find("get"), slot0.remainCnt > 0 and not slot4)
	setActive(slot0.rtTask, false)
	setActive(slot0.rtTask, true)
end

slot0_0.OnDestroy = function(slot0)
	slot1 = ipairs
	slot2 = slot0.LTList or {}

	for slot4, slot5 in slot1(slot2) do
		LeanTween.cancel(slot5)
	end
end

return slot0_0
