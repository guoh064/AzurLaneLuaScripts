local slot0_0
slot0_0 = class("IslandPoppingQueue")
slot0_0.PERFORMANCE = 1
slot0_0.DISPLAY_AWARD = 2
slot0_0.MSGBOX = 3
slot0_0.STORY = 4
slot0_0.TASK_ACCEPT_PAGE = 5

slot0_0.CreateTask = function(slot0, slot1)
	slot2 = {
		type = slot0,
		args = slot1 or {}
	}
	slot2.callback = slot2.args.callback

	return slot2
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.islandScene = slot1
	slot0.schedule = {}
	slot0.ignoringStoryList = {}
	slot0.playerList = {}
end

slot0_0.GetSceneView = function(slot0)
	return slot0.islandScene
end

slot0_0.Enqueue = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.CreateTask(slot1, slot2)

	if not slot0:IsValid(slot3) then
		return
	end

	table.insert(slot0.schedule, slot3)

	if #slot0.schedule == 1 then
		slot0:ProcessNextOne()
	end
end

slot0_0.IsValid = function(slot0, slot1)
	if slot1.type == slot0_0.STORY and table.contains(slot0.ignoringStoryList, slot1.args.name) then
		slot0:ExecuteStory(slot1.callback, slot1.args.name, slot1.args.refreshNpc)

		return false
	end

	return true
end

slot0_0.ProcessNextOne = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.schedule[1]

	slot2 = function()
		if slot1_1.callback then
			slot1_1.callback()
		end

		if not slot0_1.schedule then
			return
		end

		slot0_1.ignoringStoryList = {}

		table.remove(slot0_1.schedule, 1)

		if #slot0_1.schedule > 0 then
			onNextTick(function ()
				slot0_1:ProcessNextOne()
			end)
		end
	end

	if slot1_1.type == slot0_0.PERFORMANCE then
		slot0_1:ExecutePerformer(slot2, slot1_1.args.name)
	elseif slot1_1.type == slot0_0.DISPLAY_AWARD then
		slot0_1:ExecuteAwardDisplay(slot2, slot1_1.args.dropData, slot1_1.args.displayType)
	elseif slot1_1.type == slot0_0.MSGBOX then
		slot0_1:ExecuteMsgbox(slot2, slot1_1.args)
	elseif slot1_1.type == slot0_0.STORY then
		slot0_1:ExecuteStory(slot2, slot1_1.args.name, slot1_1.args.refreshNpc)
	elseif slot1_1.type == slot0_0.TASK_ACCEPT_PAGE then
		slot0_1:ExecuteTaskAcceptWin(slot2, slot1_1.args.taskId)
	else
		error("Unknown popping type: " .. tostring(slot1_1.type))
	end
end

slot0_0.ExecuteStory = function(slot0_1, slot1_1, slot2, slot3)
	local slot4
	slot4 = slot0_1:GetSceneView()

	slot4:TryDisVisible()

	slot4 = slot0_1:GetSceneView()
	slot4 = slot4:GetSubView(IslandStoryMgr)

	slot4:ExecuteAction("Play", slot2, slot3, function ()
		slot0_1:GetSceneView():TryVisible()
		slot1_1()
	end)
end

slot0_0.ExecuteMsgbox = function(slot0, slot1, slot2)
	slot0:GetSceneView():GetSubView(IslandMsgBox):ExecuteAction("Show", slot2, slot1)
end

slot0_0.ExecutePerformer = function(slot0_1, slot1_1, slot2)
	local slot3, slot4_1
	slot3 = pg.NewStoryMgr.GetInstance():GetScript(slot2)

	if not slot3 or #slot3 <= 0 then
		slot1_1()

		return
	end

	for slot7, slot8 in ipairs(slot3) do
		if slot8.type == IslandPerformancePerformer.TYPE_STORY then
			table.insert(slot0_1.ignoringStoryList, slot8.name)
		end
	end

	slot4_1 = IslandPerformancePerformer.New(slot0_1:GetSceneView().event)

	slot4_1:Play(slot2, slot3, function ()
		slot4_1:Dispose()
		table.removebyvalue(slot0_1.playerList, slot4_1)
		slot1_1()
	end)
	table.insert(slot0_1.playerList, slot4_1)
end

slot0_0.ExecuteAwardDisplay = function(slot0_1, slot1, slot2_1, slot3_1)
	seriesAsync({
		function (slot0)
			if not slot2_1.drops or #slot2_1.drops <= 0 then
				slot0()

				return
			end

			slot0_1:GetSceneView():emit(BaseUI.ON_ACHIEVE, slot2_1.drops, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			local slot1
			if not slot2_1.awards or #slot2_1.awards <= 0 then
				slot0()

				return
			end

			slot1 = slot0_1:GetSceneView()

			slot1:DisplayAward({
				type = slot3_1,
				title = i18n("island_get_item_tip"),
				awards = slot2_1.awards,
				callback = slot0
			})
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			if not slot2_1.exp or slot2_1.exp <= 0 then
				slot0()

				return
			end

			slot0_1:GetSceneView():ShowExpAdd(slot2_1.exp, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:GetSceneView():DisplaySystemUnlock(slot2_1.abilitys, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			pg.m02:sendNotification(GAME.ISLAND_UPGRADE, {
				callback = slot0
			})
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			local slot1
			if not slot2_1.overflowAwards or #slot2_1.overflowAwards == 0 then
				slot0()

				return
			end

			slot1 = slot0_1:GetSceneView()

			slot1:DisplayAward({
				titleColor = "#ab4734",
				title = i18n("island_add_temp_bag"),
				awards = slot2_1.overflowAwards,
				callback = slot0
			})
		end,
		function (slot0)
			if not slot2_1.overflowAwards or #slot2_1.overflowAwards == 0 then
				slot0()

				return
			end

			slot0_1:GetSceneView():OpenPage(IslandInventoryPage)
			slot0()
		end
	}, slot1)
end

slot0_0.ExecuteTaskAcceptWin = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	slot3 = slot0_1:GetSceneView()

	slot3:emitCore(ISLAND_EVT.DISABLE_INPUT)

	slot4 = slot0_1:GetSceneView()
	slot4 = slot4:GetSubView(Island3dTaskAcceptPage)

	slot4:ExecuteAction("Show", slot2, function ()
		slot0_1:GetSceneView():emitCore(ISLAND_EVT.ENABLE_INPUT)
		slot1_1()
	end)
end

slot0_0.AnyPlayerIsRunning = function(slot0)
	return #slot0.playerList > 0
end

slot0_0.Dispose = function(slot0)
	slot0.schedule = nil
	slot1 = ipairs
	slot2 = slot0.playerList or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.playerList = nil
end

return slot0_0
