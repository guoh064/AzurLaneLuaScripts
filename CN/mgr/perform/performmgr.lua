local slot8, slot9, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot10_0, slot11_0, slot12_0
pg = pg or {}
slot0_0 = singletonClass("PerformMgr")
pg.PerformMgr = slot0_0
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8 = 0
slot9 = 1
slot10_0 = 2

require("Mgr/Perform/Include")

slot11_0 = true

slot12_0 = function(...)
	if slot11_0 and IsUnityEditor then
		originalPrint(...)
	end
end

slot0_0.Init = function(slot0, slot1)
	slot0.status = slot1_0
	slot0.playedList = {}
	slot0.playQueue = {}

	if slot1 then
		slot1()
	end
end

slot0_0.CheckLoad = function(slot0_1, slot1)
	local slot2
	slot2 = {}
	slot0_1.callbacks = slot0_1.callbacks or {}

	table.insert(slot0_1.callbacks, slot1)

	if not slot0_1.request then
		table.insert(slot2, function (slot0_2)
			slot0_1.request = pg.AutoLoaderMgr.GetInstance():GetBaseLoader():GetPrefab("ui/PerformUI", "", true, function (slot0)
				slot0_1._go = slot0
				slot0_1._tf = tf(slot0_1._go)
				slot0_1.UIOverlay = GameObject.Find("Overlay/UIOverlay")

				slot0_1._go.transform:SetParent(slot0_1.UIOverlay.transform, false)

				slot0_1.cpkPlayer = CpkPerformPlayer.New(findTF(slot0_1._tf, "window_cpk"))
				slot0_1.dialoguePlayer = DialoguePerformPlayer.New(findTF(slot0_1._tf, "window_dialogue"))
				slot0_1.picturePlayer = PictruePerformPlayer.New(findTF(slot0_1._tf, "window_picture"))
				slot0_1.storyPlayer = StoryPerformPlayer.New(findTF(slot0_1._tf, "window_story"))

				setActive(slot0_1._go, false)

				slot0_1.status = slot2_0

				slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, function ()
		for slot3, slot4 in ipairs(slot0_1.callbacks) do
			existCall(slot4)
		end

		slot0_1.callbacks = {}
	end)
end

slot0_0.PlayOne = function(slot0_1, slot1, slot2_1, slot3, slot4)
	assert(pg.child_performance[slot1], "child_performance not exist id: " .. slot1)

	if not slot0_1:CheckState() then
		slot12_0("perform state error" .. slot0_1.status)

		return nil
	end

	slot12_0("OnlyOne Play")
	slot0_1:Show()
	slot0_1:play(slot1, function ()
		slot0_1:Hide()

		if slot2_1 then
			slot2_1()
		end
	end, slot3, slot4)
end

slot0_0.PlayGroup = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = {}

	for slot9, slot10_1 in ipairs(slot1) do
		table.insert(slot5, function (slot0)
			slot0_1:play(slot10_1, slot0, slot3_1, slot4_1)
		end)
	end

	slot0_1:Show()
	seriesAsync(slot5, function (slot0)
		slot0_1:Hide()

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.play = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5_1, slot6_1
	assert(pg.child_performance[slot1], "child_performance not exist id: " .. slot1)

	if not slot0_1:CheckState() then
		slot12_0("perform state error" .. slot0_1.status)

		return nil
	end

	slot12_0("Play Perform:", slot1)
	slot0_1:addTaskProgress(slot1)

	slot0_1.status = slot4_0

	slot5_1 = function()
		slot0_1.status = slot5_0

		if slot2_1 then
			slot2_1()
		end
	end

	slot6_1 = pg.child_performance[slot1]

	slot0_1:setWindowStatus(slot6_1)
	switch(slot6_1.type, {
		[EducateConst.PERFORM_TYPE_ANIM] = function ()
			slot0_1.cpkPlayer:Play(slot6_1, slot5_1, slot4_1)
		end,
		[EducateConst.PERFORM_TYPE_WORD] = function ()
			local slot2
			slot2 = slot3_1

			slot0_1.dialoguePlayer:Play(setmetatable({
				drops = slot2 or {}
			}, {
				__index = slot6_1
			}), slot5_1)
		end,
		[EducateConst.PERFORM_TYPE_STORY] = function ()
			slot0_1.storyPlayer:Play(slot6_1, slot5_1)
		end,
		[EducateConst.PERFORM_TYPE_PICTURE] = function ()
			slot0_1.picturePlayer:Play(slot6_1, slot5_1, slot4_1)
		end
	})
end

slot0_0.addTaskProgress = function(slot0, slot1)
	local slot3, slot4, slot5
	slot3 = {}
	slot4 = {}
	slot5 = {}

	for slot9, slot10 in ipairs(getProxy(EducateProxy):GetTaskProxy():GetPerformAddTasks(slot1)) do
		if slot10:IsMind() then
			table.insert(slot3, {
				progress = 1,
				task_id = slot10.id
			})
		end

		if slot10:IsTarget() then
			table.insert(slot4, {
				progress = 1,
				task_id = slot10.id
			})
		end

		if slot10:IsMain() then
			table.insert(slot5, {
				progress = 1,
				task_id = slot10.id
			})
		end
	end

	if #slot3 > 0 then
		pg.m02:sendNotification(GAME.EDUCATE_ADD_TASK_PROGRESS, {
			system = EducateTask.SYSTEM_TYPE_MIND,
			progresses = slot3
		})
	end

	if #slot4 > 0 then
		pg.m02:sendNotification(GAME.EDUCATE_ADD_TASK_PROGRESS, {
			system = EducateTask.SYSTEM_TYPE_TARGET,
			progresses = slot4
		})
	end

	if #slot5 > 0 then
		pg.m02:sendNotification(GAME.EDUCATE_ADD_TASK_PROGRESS, {
			system = EducateTask.STSTEM_TYPE_MAIN,
			progresses = slot5
		})
	end
end

slot0_0.PlayGroupNoHide = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	local slot5
	slot5 = {}

	for slot9, slot10_1 in ipairs(slot1) do
		table.insert(slot5, function (slot0)
			slot0_1:play(slot10_1, slot0, slot3_1, slot4_1)
		end)
	end

	seriesAsync(slot5, slot2)
end

slot0_0.setWindowStatus = function(slot0, slot1)
	setActive(slot0.cpkPlayer._tf, slot1.cpk_status == slot10_0)
	setActive(slot0.dialoguePlayer._tf, slot1.dialogue_status == slot10_0)
	setActive(slot0.picturePlayer._tf, slot1.picture_status == slot10_0)
	setActive(slot0.storyPlayer._tf, slot1.story_status == slot10_0)
end

slot0_0.CheckState = function(slot0)
	if slot0.status == slot1_0 then
		return false
	end

	return true
end

slot0_0.IsRunning = function(slot0)
	return slot0.status == slot3_0 or slot0.status == slot4_0 or slot0.status == slot5_0
end

slot0_0.Show = function(slot0_1)
	slot0_1:CheckLoad(function ()
		slot0_1:_Show()
	end)
end

slot0_0._Show = function(slot0)
	slot0.status = slot3_0

	setActive(slot0._go, true)
	slot0._tf:SetAsLastSibling()
end

slot0_0.Clear = function(slot0)
	slot0.cpkPlayer:Clear()
	slot0.dialoguePlayer:Clear()
	slot0.picturePlayer:Clear()
	slot0.storyPlayer:Clear()
end

slot0_0.Show = function(slot0_1)
	slot0_1:CheckLoad(function ()
		slot0_1:_Show()
	end)
end

slot0_0.Hide = function(slot0)
	slot0:Clear()
	setActive(slot0._go, false)

	slot0.status = slot6_0
end

slot0_0.ClearRequest = function(slot0)
	if slot0.request then
		pg.AutoLoaderMgr.GetInstance():GetBaseLoader():CancelRequest(slot0.request)

		slot0.request = nil
	end
end

slot0_0.Quit = function(slot0)
	slot0:ClearRequest()

	slot0._go = nil
	slot0._tf = nil
	slot0.status = slot7_0

	if slot0.cpkPlayer then
		slot0.cpkPlayer:Dispose()

		slot0.cpkPlayer = nil
	end

	if slot0.dialoguePlayer then
		slot0.dialoguePlayer:Dispose()

		slot0.dialoguePlayer = nil
	end

	if slot0.picturePlayer then
		slot0.picturePlayer:Dispose()

		slot0.picturePlayer = nil
	end

	if slot0.storyPlayer then
		slot0.storyPlayer:Dispose()

		slot0.storyPlayer = nil
	end
end

slot0_0.SetParamForUI = function(slot0_1, slot1_1)
	slot0_1:CheckLoad(function ()
		slot0_1:_SetParamForUI(slot1_1)
	end)
end

slot0_0._SetParamForUI = function(slot0, slot1)
	slot0.cpkPlayer:SetUIParam(slot0_0.UI_PARAM[slot1] or slot0_0.UI_PARAM.Default)
end

slot0_0.UI_PARAM = {
	Default = {
		showCpkBg = true,
		sliderPos = {
			x = 0,
			y = 358
		},
		cpkPos = {
			x = 0,
			y = -25
		},
		cpkCoverPos = {
			x = 0,
			y = -380
		}
	},
	EducateSchedulePerformLayer = {
		showCpkBg = false,
		sliderPos = {
			x = 144,
			y = 344
		},
		cpkPos = {
			x = 144,
			y = -25
		},
		cpkCoverPos = {
			x = 144,
			y = -383
		}
	}
}
