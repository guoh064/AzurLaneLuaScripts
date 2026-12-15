local slot0, slot1, slot2_0
slot0 = class("SkinGuide3Page", import("...base.BaseActivityPage"))
slot1 = "ui/activityuipage/skinguide3page_atlas"
slot2_0 = {
	{
		50,
		-50
	},
	{
		426,
		-50
	},
	{
		794,
		-50
	}
}

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.countTF = slot0.bg:Find("count")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
end

slot0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskList = slot0.activity:getConfig("config_data")
	slot0.totalCnt = #slot0.taskList
end

slot0.OnFirstFlush = function(slot0_1)
	slot0_1.usedCnt = slot0_1.activity:getData1()
	slot0_1.unlockCnt = pg.TimeMgr.GetInstance():DiffDay(slot0_1.activity:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1
	slot0_1.unlockCnt = slot0_1.totalCnt < slot0_1.unlockCnt and slot0_1.totalCnt or slot0_1.unlockCnt
	slot0_1.remainCnt = slot0_1.totalCnt <= slot0_1.usedCnt and 0 or slot0_1.unlockCnt - slot0_1.usedCnt

	setActive(slot0_1.item, false)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot6, slot7, slot4_2
		slot1 = slot1 + 1
		slot3 = slot0_1.taskList[slot1]
		slot4_2 = slot0_1.taskProxy:getTaskById(slot3)
		slot4_2 = slot4_2 or slot0_1.taskProxy:getFinishTaskById(slot3)

		assert(slot4_2, "without this task by id: " .. slot3)

		if slot0 == UIItemList.EventInit then
			local slot7_2
			slot5 = slot2:Find("item")
			slot2.anchoredPosition = Vector2(slot2_0[slot1][1], slot2_0[slot1][2])
			slot6 = slot4_2:getConfig("award_display")[1]
			slot7_2 = {
				type = slot6[1],
				id = slot6[2],
				count = slot6[3]
			}

			updateDrop(slot5, slot7_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot7_2)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot5 = slot4_2:getTaskStatus()
			slot6 = slot2:Find("got")
			slot7 = slot2:Find("get")

			setActive(slot7, slot5 == 1 and slot0_1.remainCnt > 0)
			setActive(slot6, slot5 == 2)
			onButton(slot0_1, slot7, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot4_2)
			end, SFX_PANEL)
		end
	end)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot6) ~= nil then
			slot1 = slot1 + 1
		end
	end

	if slot0.usedCnt ~= slot1 then
		slot0.usedCnt = slot1
		slot2 = slot0.activity
		slot2.data1 = slot0.usedCnt

		getProxy(ActivityProxy):updateActivity(slot2)
	end

	slot0.unlockCnt = (pg.TimeMgr.GetInstance():DiffDay(slot0.activity:getStartTime(), pg.TimeMgr.GetInstance():GetServerTime()) + 1) * slot0.activity:getConfig("config_id")
	slot0.unlockCnt = slot0.totalCnt < slot0.unlockCnt and slot0.totalCnt or slot0.unlockCnt
	slot0.remainCnt = slot0.totalCnt <= slot0.usedCnt and 0 or slot0.unlockCnt - slot0.usedCnt

	setText(slot0.countTF, string.format("%02d", slot0.remainCnt))

	slot2 = slot0.activity:getConfig("config_client").story

	for slot6, slot7 in ipairs(slot0.taskList) do
		if slot0.taskProxy:getFinishTaskById(slot7) and checkExist(slot2, {
			slot6
		}, {
			1
		}) then
			pg.NewStoryMgr.GetInstance():Play(slot2[slot6][1])
		end
	end

	slot0.itemList:align(#slot0.taskList)
end

slot0.OnShowFlush = function(slot0)
	slot1 = slot0.itemList

	slot1:each(function (slot0, slot1)
		setActive(slot1, true)
	end)
end

slot0.OnDestroy = function(slot0)
end

return slot0
