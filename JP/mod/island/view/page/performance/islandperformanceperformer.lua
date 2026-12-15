local slot0_0
slot0_0 = class("IslandPerformancePerformer", import("view.base.BaseEventLogic"))
slot0_0.START_PERFORMANCE = "IslandPerformancePerformer:START_PERFORMANCE"
slot0_0.END_PERFORMANCE = "IslandPerformancePerformer:END_PERFORMANCE"
slot0_0.TYPE_FINDPATH = 1
slot0_0.TYPE_TRANSFER = 2
slot0_0.TYPE_STORY = 3
slot0_0.TYPE_HIDE_UNIT = 4
slot0_0.TYPE_UPDATE_STORY = 5
slot0_0.TYPE_LOCK_NPC_REFRESH = 6

slot0_0.GetStoryNameList = function(slot0)
	local slot1, slot2, slot3
	slot1 = pg.NewStoryMgr.GetInstance():GetScript(slot0)

	if not slot1 then
		return {}
	end

	slot2 = function(slot0, slot1)
		local slot2
		slot2 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1)

		if slot2 then
			table.insert(slot0, slot2)
		end
	end

	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		if slot8.type == slot0_0.TYPE_STORY then
			if slot8.name then
				slot2(slot3, slot8.name)
			end
		elseif slot8.type == slot0_0.TYPE_UPDATE_STORY then
			if slot8.index then
				slot2(slot3, slot8.index)
			end
		elseif slot8.type == slot0_0.TYPE_FINDPATH and slot8.index then
			slot2(slot3, slot8.index)
		end
	end

	slot2(slot3, slot0)

	return slot3
end

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2
	slot0_0.super.Ctor(slot0_1, slot1)

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	slot2 = UpdateBeat

	slot2:AddListener(slot0_1.handle)
	slot0_1:bind(IslandBaseScene.ON_SCENE_LOADED, function ()
		slot0_1:OnSceneLoaded()
	end)
end

slot0_0.GetPlayer = function(slot0, slot1)
	if slot1 == slot0_0.TYPE_FINDPATH then
		return IslandFindingPathPlayer.New(slot0)
	elseif slot1 == slot0_0.TYPE_TRANSFER then
		return IslandTransferPlayer.New(slot0)
	elseif slot1 == slot0_0.TYPE_STORY then
		return IslandPerformanceStoryPlayer.New(slot0)
	elseif slot1 == slot0_0.TYPE_HIDE_UNIT then
		return IslandPerformanceActiveUnitPlayer.New(slot0)
	elseif slot1 == slot0_0.TYPE_UPDATE_STORY then
		return IslandUpdateStoryPlayer.New(slot0)
	elseif slot1 == slot0_0.TYPE_LOCK_NPC_REFRESH then
		return IslandLockNpcRefreshPlayer.New(slot0)
	end
end

slot0_0.Play = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5_1, slot6_1
	slot0_1:OnStart(slot1)

	slot4 = {}
	slot5_1 = _.detect(slot2, function (slot0)
		return slot0.type == slot0_0.TYPE_LOCK_NPC_REFRESH
	end)
	slot6_1 = false

	for slot10, slot11_1 in ipairs(slot2) do
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = slot0_1:GetPlayer(slot11_1.type)

			if isa(slot1, IslandFindingPathPlayer) and slot5_1 then
				slot1:SetEndCallback(function ()
					slot0_1:ClearLockNpc(slot5_1.unitIdList, false)
				end)

				slot6_1 = true
			end

			slot1:Play(slot11_1, slot0)

			slot0_1.player = slot1
		end)
	end

	seriesAsync(slot4, function ()
		local slot0
		slot0 = not slot6_1 and slot5_1

		if slot0 then
			slot0_1:ClearLockNpc(slot5_1.unitIdList, true)
		end

		slot0_1:OnEnd(slot0)

		slot0_1.player = nil

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.ClearLockNpc = function(slot0, slot1, slot2)
	if not slot1 then
		return
	end

	for slot6, slot7 in ipairs(slot1) do
		slot0:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.RELEASE_NPC_REFRESH, slot7, IslandConst.UNIT_LIST_OBJ)
	end
end

slot0_0.OnStart = function(slot0, slot1)
	slot0.runing = true

	pg.m02:sendNotification(GAME.STORY_UPDATE, {
		storyId = slot1
	})
	slot0:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.PERFORMANCE_START)
end

slot0_0.OnEnd = function(slot0, slot1)
	slot0.runing = false

	slot0:emit(IslandBaseScene.LINK_CORE_EVENT, IslandProxy.PERFORMANCE_END, slot1)
end

slot0_0.OnSceneLoaded = function(slot0)
	if not slot0.player then
		return
	end

	if isa(slot0.player, IslandTransferPlayer) then
		slot0.player:EndAction()
	end
end

slot0_0.Update = function(slot0)
	if slot0.player then
		slot0.player:Update()
	end
end

slot0_0.IsRunning = function(slot0)
	return slot0.runing
end

slot0_0.Dispose = function(slot0)
	slot0:disposeEvent()
	slot0:cleanManagedTween()

	slot0.player = nil

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	slot0.handle = nil
end

return slot0_0
