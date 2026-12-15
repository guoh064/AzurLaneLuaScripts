slot0 = class("LaunchBallTaskScene", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "LaunchBallTaskUI"
end

slot0.getBGM = function(slot0)
	return "cw-story"
end

slot0.init = function(slot0_1)
	local slot7, slot9
	slot0_1.taskDatas = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_ZUMA_TASK):getConfig("config_client")
	slot0_1.iconTpl = findTF(slot0_1._tf, "ad/players/Viewport/Content/iconTpl")

	setActive(slot0_1.iconTpl, false)

	slot0_1.iconContent = findTF(slot0_1._tf, "ad/players/Viewport/Content")
	slot0_1.icons = {}

	for slot5 = 1, #slot0_1.taskDatas do
		local slot6_1, slot8_1, slot10_1
		slot6_1 = tf(instantiate(slot0_1.iconTpl))
		slot7 = slot5
		slot8_1 = slot0_1.taskDatas[slot5].player
		slot9 = LaunchBallActivityMgr.GetPlayerZhuanshuIndex(slot8_1)
		slot10_1 = nil
		slot10_1 = (not slot9 or LaunchBallActivityMgr.CheckZhuanShuAble(ActivityConst.MINIGAME_ZUMA, slot9)) and true

		setActive(findTF(slot6_1, "lock"), not slot10_1)
		GetSpriteFromAtlasAsync("ui/launchballtaskui_atlas", "playerIcon" .. slot0_1.taskDatas[slot5].player, function (slot0)
			if slot0 then
				setImageSprite(findTF(slot6_1, "img"), slot0, true)
			end
		end)
		setParent(slot6_1, slot0_1.iconContent)
		setActive(slot6_1, true)
		onButton(slot0_1, slot6_1, function ()
			local slot0
			if slot10_1 then
				slot0_1:selectPlayer(slot8_1)
			else
				slot0 = nil

				if slot8_1 == 2 then
					slot0 = i18n("launchball_lock_Shinano")
				elseif slot8_1 == 3 then
					slot0 = i18n("launchball_lock_Yura")
				elseif slot8_1 == 4 then
					slot0 = i18n("launchball_lock_Shimakaze")
				end

				pg.TipsMgr.GetInstance():ShowTips(slot0)
			end
		end)
		table.insert(slot0_1.icons, {
			tf = slot6_1,
			player = slot8_1
		})
	end

	slot0_1.taskTpl = findTF(slot0_1._tf, "ad/tasks/Viewport/Content/taskTpl")
	slot0_1.taskContent = findTF(slot0_1._tf, "ad/tasks/Viewport/Content")

	setActive(slot0_1.taskTpl, false)

	slot0_1.tasks = {}

	onButton(slot0_1, findTF(slot0_1._tf, "ad/getAll"), function ()
		if #slot0_1.submitTasks > 1 then
			slot0_1:emit(LaunchBallTaskMediator.SUBMIT_ALL, slot0_1.submitTasks)
		end
	end)

	slot0_1.helpWindow = findTF(slot0_1._tf, "helpWindow")

	setActive(slot0_1.helpWindow, false)
	onButton(slot0_1, findTF(slot0_1.helpWindow, "ad"), function ()
		setActive(slot0_1.helpWindow, false)
	end)
	onButton(slot0_1, findTF(slot0_1.helpWindow, "ad/btnOk"), function ()
		setActive(slot0_1.helpWindow, false)
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "ad/back"), function ()
		slot0_1:closeView()
	end)
	slot0_1:selectPlayer(1)
end

slot0.selectPlayer = function(slot0, slot1)
	for slot5 = 1, #slot0.icons do
		setActive(findTF(slot0.icons[slot5].tf, "selected"), slot0.icons[slot5].player == slot1)
	end

	slot0:updateTaskList(slot0:getTaskByPlayer(slot1))

	slot0.selectPlayerId = slot1
end

slot0.updateTaskList = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot9, slot11, slot12, slot13, slot14, slot10_1
	slot0_1.submitTasks = {}

	for slot5 = 1, #slot0_1.tasks do
		setActive(slot0_1.tasks[slot5].tf, false)
	end

	slot2 = {}

	for slot6 = 1, #slot1 do
		slot7 = slot1[slot6][2]
		slot8 = slot1[slot6][1]
		slot9 = getProxy(TaskProxy):getTaskById(slot7)
		slot10_1 = getProxy(TaskProxy):getFinishTaskById(slot7)

		if slot9 then
			table.insert(slot2, {
				data = slot9,
				type = slot8
			})
		elseif slot10_1 then
			table.insert(slot2, {
				data = slot10_1,
				type = slot8
			})
		end
	end

	table.sort(slot2, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0.data
		slot3 = slot1.data

		if slot2:getTaskStatus() == 1 and slot3:getTaskStatus() ~= 1 then
			return true
		elseif slot2:getTaskStatus() ~= 1 and slot3:getTaskStatus() == 1 then
			return false
		elseif slot2:getTaskStatus() == 2 and slot3:getTaskStatus() ~= 2 then
			return false
		elseif slot2:getTaskStatus() ~= 2 and slot3:getTaskStatus() == 2 then
			return true
		else
			return slot2.id < slot3.id
		end
	end)

	for slot6 = 1, #slot2 do
		local slot16_1
		slot7 = nil

		if slot6 > #slot0_1.tasks then
			slot7 = tf(instantiate(slot0_1.taskTpl))

			setParent(slot7, slot0_1.taskContent)
			setActive(slot7, true)
			table.insert(slot0_1.tasks, {
				tf = slot7
			})
		else
			slot7 = slot0_1.tasks[slot6].tf
		end

		slot8 = slot2[slot6].data
		slot9 = slot2[slot6].type
		slot10_1 = slot8.id
		slot11, slot12, slot13, slot14 = nil
		slot11 = slot8:getProgress()
		slot12 = slot8:getTargetNumber()
		slot13 = slot8:getConfig("desc")
		slot14 = slot8:getConfig("award_display")[1]

		setSlider(findTF(slot7, "Slider"), 0, 1, slot11 / slot12)
		updateDrop(findTF(slot7, "icon"), {
			type = slot14[1],
			id = slot14[2],
			count = slot14[3]
		})
		setActive(findTF(slot7, "icon"), true)
		setText(findTF(slot7, "desc"), slot13)
		setText(findTF(slot7, "progress"), slot11 .. "/" .. slot12)

		slot16_1 = nil

		if slot9 == LaunchBallTaskMgr.type_series_split then
			slot16_1 = i18n("launchball_spilt_series")
		elseif slot9 == LaunchBallTaskMgr.type_close_split then
			slot16_1 = i18n("launchball_spilt_mix")
		elseif slot9 == LaunchBallTaskMgr.type_over_split then
			slot16_1 = i18n("launchball_spilt_over")
		elseif slot9 == LaunchBallTaskMgr.type_many_split then
			slot16_1 = i18n("launchball_spilt_many")
		end

		if slot16_1 then
			setActive(findTF(slot7, "tip"), true)
		else
			setActive(findTF(slot7, "tip"), false)
		end

		onButton(slot0_1, findTF(slot7, "tip"), function ()
			setText(findTF(slot0_1.helpWindow, "ad/desc"), slot16_1)
			setActive(slot0_1.helpWindow, true)
		end)
		setActive(findTF(slot7, "go"), slot8:getTaskStatus() == 0)
		setActive(findTF(slot7, "got"), slot8:getTaskStatus() == 2)
		setActive(findTF(slot7, "get"), slot8:getTaskStatus() == 1)
		onButton(slot0_1, findTF(slot7, "go"), function ()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SIXTH_ANNIVERSARY_JP_DARK)
		end)
		onButton(slot0_1, findTF(slot7, "get"), function ()
			pg.m02:sendNotification(GAME.SUBMIT_TASK, slot10_1)
		end)
		setActive(slot7, true)

		if slot8:getTaskStatus() == 1 then
			table.insert(slot0_1.submitTasks, slot8)
		end
	end

	setActive(findTF(slot0_1._tf, "ad/getAll"), #slot0_1.submitTasks > 1)
end

slot0.updateTasks = function(slot0)
	slot0:selectPlayer(slot0.selectPlayerId)
end

slot0.getTaskByPlayer = function(slot0, slot1)
	for slot5 = 1, #slot0.taskDatas do
		if slot0.taskDatas[slot5].player == slot1 then
			return slot0.taskDatas[slot5].task
		end
	end
end

slot0.willExit = function(slot0)
end

return slot0
