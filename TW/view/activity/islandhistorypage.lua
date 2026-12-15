local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("IslandHistoryPage")
slot1_0 = 8
slot2_0 = {
	{
		-291,
		-6
	},
	{
		-408,
		25
	},
	{
		0,
		0
	},
	{
		-428,
		157
	},
	{
		-341,
		15
	},
	{
		0,
		0
	},
	{
		-414,
		48
	},
	{
		0,
		0
	}
}
slot3_0 = {
	{
		0,
		0,
		-118
	},
	{
		0,
		0,
		-172
	},
	{
		0,
		0,
		0
	},
	{
		0,
		0,
		-121
	},
	{
		0,
		0,
		-163
	},
	{
		0,
		0,
		0
	},
	{
		0,
		0,
		-256
	},
	{
		0,
		0,
		0
	}
}

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot8
	slot0_1.historyPage = slot1
	slot0_1.event = slot2
	slot0_1.activityId = ActivityConst.ISLAND_TASK_ID
	slot0_1.finishTasks = getProxy(ActivityTaskProxy):getFinishTasksByActId(slot0_1.activityId)
	slot0_1.mapDataList = pg.activity_template[slot0_1.activityId].config_client.map_event_list or {}
	slot0_1.pageItemContent = findTF(slot0_1.historyPage, "selectPanel/page")
	slot0_1.pageItemTpl = findTF(slot0_1.historyPage, "selectPanel/page/pageItemTpl")

	setActive(slot0_1.pageItemTpl, false)

	slot0_1.mapPic = findTF(slot0_1.historyPage, "pic")
	slot0_1.mapTitle = findTF(slot0_1.historyPage, "title/desc")
	slot0_1.taskDesc = findTF(slot0_1.historyPage, "taskDesc")

	setText(slot0_1.taskDesc, i18n(IslandTaskScene.island_history_desc))

	slot0_1.pageItemTfs = {}

	for slot6 = 1, slot1_0 do
		local slot7_1
		slot7_1 = slot6
		slot8 = tf(instantiate(slot0_1.pageItemTpl))

		setParent(slot8, slot0_1.pageItemContent)
		setActive(slot8, true)
		onButton(slot0_1.event, slot8, function ()
			slot0_1:selectedPage(slot7_1)
		end, SFX_UI_CLICK)
		table.insert(slot0_1.pageItemTfs, slot8)
	end

	slot0_1.startIndex = 0
	slot0_1.taskList = {}
	slot0_1.listConent = findTF(slot0_1.historyPage, "listPanel/viewcontent/content")
	slot0_1.taskListTpl = findTF(slot0_1.historyPage, "listPanel/viewcontent/content/listTpl")

	setActive(slot0_1.taskListTpl, false)

	slot0_1.gotTf = findTF(slot0_1.historyPage, "got")
	slot0_1.finalAward = findTF(slot0_1.historyPage, "finalAward")

	slot0_1:initPageUI()
	slot0_1:selectedPage(1)
end

slot0.selectedPage = function(slot0, slot1)
	if slot0.startIndex + slot1 > #slot0.mapDataList then
		return
	end

	slot0:updatePage(slot1)
	slot0:updateMap(slot1)
end

slot0.initPageUI = function(slot0)
	local slot5
	for slot4 = 1, slot1_0 do
		slot5 = slot0.startIndex + slot4

		setText(findTF(slot0.pageItemTfs[slot4], "num"), tostring(slot5))
		setActive(findTF(slot0.pageItemTfs[slot4], "lock"), slot5 > #slot0.mapDataList)
		setActive(slot0.pageItemTfs[slot4], slot5 <= #slot0.mapDataList)
		setActive(findTF(slot0.pageItemTfs[slot4], "selected"), false)
		setText(findTF(slot0.pageItemTfs[slot4], "num"), setColorStr(slot5, "#c57053"))
	end
end

slot0.updatePage = function(slot0, slot1)
	slot2 = nil

	if slot0.selectedPageItem then
		setActive(findTF(slot0.selectedPageItem, "selected"), false)
		setText(findTF(slot0.selectedPageItem, "num"), setColorStr(slot0.selectedIndex, "#c57053"))
	end

	slot0.selectedPageItem = slot0.pageItemTfs[slot1]
	slot0.selectedIndex = slot1

	setActive(findTF(slot0.selectedPageItem, "selected"), true)
	setText(findTF(slot0.selectedPageItem, "num"), setColorStr(slot0.selectedIndex, "#84412A"))
end

slot0.updateMap = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot9, slot10, slot11, slot12
	slot0.showMapId = slot0.mapDataList[slot1 + slot0.startIndex]
	slot3 = pg.activity_map_event_list[slot0.showMapId]
	slot0.mapIndex = slot3.area

	setImageSprite(slot0.mapPic, LoadSprite(IslandTaskScene.ui_atlas, "map_" .. slot0.mapIndex), true)
	setImageSprite(slot0.mapTitle, LoadSprite(IslandTaskScene.ui_atlas, "map_" .. slot0.mapIndex .. "_desc"), true)

	slot0.taskDatas = slot3.open_task
	slot4 = #slot0.taskDatas - #slot0.taskList

	if slot4 > 0 then
		slot0:addTaskList(slot4)
	end

	slot5 = true

	for slot9 = 1, #slot0.taskList do
		slot10 = slot0.taskList[slot9]

		if slot9 <= #slot0.taskDatas then
			setActive(slot10, true)

			slot11 = pg.task_data_template[slot0.taskDatas[slot9]]

			setText(findTF(slot10, "text"), slot11.name)

			slot12 = slot0:checkTaskFinish(slot11.id)

			if slot5 and slot12 ~= slot5 then
				slot5 = false
			end

			setActive(findTF(slot10, "tag/complete"), slot12)
		else
			setActive(slot10, false)
		end
	end

	slot6 = getProxy(SixthAnniversaryIslandProxy):GetNode(slot0.showMapId):IsCompleted()

	print("mapId :" .. slot0.showMapId .. " get flag = " .. tostring(slot6))

	slot9 = slot5 and not slot6

	setActive(slot0.finalAward, slot9)
	setActive(slot0.gotTf, slot5 and slot6)
	setLocalPosition(findTF(slot0.historyPage, "finalAward"), Vector3(slot2_0[slot0.mapIndex][1], slot2_0[slot0.mapIndex][2], slot2_0[slot0.mapIndex][3]))
	setLocalEulerAngles(findTF(slot0.historyPage, "finalAward/arrow"), Vector3(slot3_0[slot0.mapIndex][1], slot3_0[slot0.mapIndex][2], slot3_0[slot0.mapIndex][3]))
end

slot0.addTaskList = function(slot0, slot1)
	for slot5 = 1, slot1 do
		slot6 = tf(instantiate(slot0.taskListTpl))

		setActive(slot6, false)
		setParent(slot6, slot0.listConent)
		table.insert(slot0.taskList, slot6)
	end
end

slot0.checkTaskFinish = function(slot0, slot1)
	for slot5 = 1, #slot0.finishTasks do
		if slot0.finishTasks[slot5].id == slot1 then
			return true
		end
	end

	return false
end

slot0.setActive = function(slot0, slot1)
	setActive(slot0.historyPage, slot1)
end

slot0.dispose = function(slot0)
end

return slot0
