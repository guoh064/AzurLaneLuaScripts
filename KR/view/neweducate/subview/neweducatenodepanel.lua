local slot0_0
slot0_0 = class("NewEducateNodePanel", import("view.base.BaseSubView"))
slot0_0.NODE_TYPE = {
	MAIN_OPTION = 104,
	EVENT_TEXT = 100,
	MAIN_TEXT = 103,
	STORY_BRANCH = 2,
	DROP = 102,
	EVENT_OPTION = 101,
	PERFORMANCE = 1
}
slot0_0.NEXT_TYPE = {
	OPTION = 2,
	NOMARL = 1,
	STORY_FLAG = 4,
	PROBABILITY = 3
}
slot0_0.DROP_TYPE = {
	POLAROID = 4,
	WORD_PERFORMANCE = 1,
	EVENT = 3,
	MAIN_TIP = 2,
	DROP_LAYER = 5
}

slot0_0.getUIName = function(slot0)
	return "NewEducateNodeUI"
end

slot0_0.OnLoaded = function(slot0)
	eachChild(slot0._tf, function (slot0)
		setActive(slot0, false)
	end)

	slot0.loopCpkTF = slot0._tf:Find("cpk_bg")
	slot0.loopCpkTF:GetComponent(typeof(Image)).enabled = false
	slot0.loopCpkPlayer = slot0.loopCpkTF:Find("cpk/usm"):GetComponent(typeof(CriManaCpkUI))

	slot0.loopCpkPlayer:SetMaxFrameDrop(CriWare.CriManaMovieMaterialBase.MaxFrameDrop.Infinite)

	slot0.cpkHandler = NewEducateCpkHandler.New(slot0._tf:Find("cpk"))
	slot0.pictureHandler = NewEducatePictureHandler.New(slot0._tf:Find("picture"))
	slot0.wordHandler = NewEducateWordHandler.New(slot0._tf:Find("dialogue"))
	slot0.dropHandler = NewEducateDropHandler.New(slot0._tf:Find("drop"))
	slot0.siteHandler = NewEducateSiteHandler.New(slot0._tf:Find("site"))
	slot0.optionsHandler = NewEducateOptionsHandler.New(slot0._tf:Find("options"))
	slot0.minigameHandler = NewEducateMinigameHandler.New(slot0._tf:Find("minigame"), slot0.contextData.view)
	slot0.scheduleTF = slot0._tf:Find("scheduleBg")

	setText(slot0.scheduleTF:Find("root/window/left/title/Text"), i18n("child_plan_perform_title"))

	slot1 = slot0.scheduleTF:Find("root/window/left/content")
	slot0.planUIList = UIItemList.New(slot1, slot1:Find("tpl"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.siteHandler:BindEndBtn(function ()
		slot0_1:Hide()
	end, slot0_1.contextData.onSiteEnd, slot0_1.contextData.onNormal)
	slot0_1.planUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			slot3 = slot0_1.plans[slot1 + 1]

			setActive(slot2:Find("icon"), slot3)

			if slot3 then
				LoadImageSpriteAtlasAsync("ui/neweducatecommonui_atlas", "plan_type" .. pg.child2_plan[slot3].replace_type_show, slot2:Find("icon"))
			end
		elseif slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot3 = slot0_1.plans[slot1]

			if slot3 then
				setText(slot2:Find("Text"), shortenString(pg.child2_plan[slot3].name_2, 4))

				slot4 = slot0_1.curPlanIdx < slot1 and "808182" or "ffffff"

				if slot1 == slot0_1.curPlanIdx then
					slot4 = "29bfff"
				end

				setTextColor(slot2:Find("Text"), Color.NewHex(slot4))
				setActive(slot2:Find("selected"), slot1 == slot0_1.curPlanIdx)
			else
				setText(slot2:Find("Text"), i18n("child2_empty_plan"))
				setActive(slot2:Find("selected"), false)
			end
		end
	end)
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 2
	})
end

slot0_0.PlayLoopCpk = function(slot0_1, slot1)
	slot0_1.loopCpkPlayer.cpkPath = string.lower("OriginSource/cpk/" .. slot1 .. ".cpk")
	slot0_1.loopCpkPlayer.movieName = string.lower(slot1 .. ".bytes")

	slot0_1.loopCpkPlayer:StopCpk()
	slot0_1.loopCpkPlayer:SetCpkTotalTimeCallback(function (slot0)
		slot0_1.loopCpkTF:GetComponent(typeof(Image)).enabled = true
	end)
	setActive(slot0_1.loopCpkTF, true)
	slot0_1.loopCpkPlayer:PlayCpk()
end

slot0_0.StopLoopCpk = function(slot0)
	setActive(slot0.loopCpkTF, false)

	slot0.loopCpkTF:GetComponent(typeof(Image)).enabled = false
end

slot0_0.StartNode = function(slot0, slot1)
	local slot4, slot5
	slot0:Show()

	slot0.stystemNo = slot0.contextData.char:GetFSM():GetSystemNo()

	setActive(slot0.scheduleTF, slot0.stystemNo == NewEducateFSM.SYSTEM.PLAN)

	if slot0.stystemNo == NewEducateFSM.SYSTEM.MAP then
		slot3 = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP):GetCurSiteId()

		slot0.siteHandler:SetSite(slot3)

		slot4 = pg.child2_site_display[slot3].type
		slot5 = 0

		if slot4 == NewEducateConst.SITE_TYPE.WORK then
			slot5 = slot0.contextData.char:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.WORK)
		elseif slot4 == NewEducateConst.SITE_TYPE.TRAVEL then
			slot5 = slot0.contextData.char:GetNormalIdByType(NewEducateConst.SITE_NORMAL_TYPE.TRAVEL)
		end

		if slot5 ~= 0 then
			slot0:PlayLoopCpk(pg.child2_site_normal[slot5].cpk[slot0.contextData.char:GetRoundData():getConfig("stage")])
		end
	end

	slot0:ProceedNode(slot1)
end

slot0_0.OnNodeChainEnd = function(slot0)
	setActive(slot0.loopCpkTF, false)

	if slot0.stystemNo == NewEducateFSM.SYSTEM.MAP then
		slot0.cpkHandler:Reset()
		slot0.pictureHandler:Reset()
		slot0.wordHandler:Reset()
		slot0.dropHandler:Reset()
		slot0.minigameHandler:Reset()
		slot0.siteHandler:OnEventEnd()
	elseif slot0.stystemNo == NewEducateFSM.SYSTEM.PLAN then
		if slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN):IsFinish() then
			slot0:Hide()
		end
	else
		slot0:Hide()
	end
end

slot0_0.InitCallback = function(slot0_1, slot1_1)
	slot0_1.callback = nil

	switch(slot1_1, {
		[slot0_0.NEXT_TYPE.NOMARL] = function ()
			slot0_1.callback = function()
				pg.m02:sendNotification(GAME.NEW_EDUCATE_TRIGGER_NODE, {
					id = slot0_1.contextData.char.id
				})
			end
		end,
		[slot0_0.NEXT_TYPE.PROBABILITY] = function ()
			slot0_1.callback = function()
				pg.m02:sendNotification(GAME.NEW_EDUCATE_TRIGGER_NODE, {
					id = slot0_1.contextData.char.id
				})
			end
		end,
		[slot0_0.NEXT_TYPE.OPTION] = function ()
			slot0_1.callback = function(slot0, slot1)
				pg.m02:sendNotification(GAME.NEW_EDUCATE_TRIGGER_NODE, {
					id = slot0_1.contextData.char.id,
					branch = slot0,
					costs = slot1
				})
			end
		end,
		[slot0_0.NEXT_TYPE.STORY_FLAG] = function ()
			slot0_1.callback = function(slot0)
				pg.m02:sendNotification(GAME.NEW_EDUCATE_TRIGGER_NODE, {
					id = slot0_1.contextData.char.id,
					branch = slot0
				})
			end
		end
	}, function ()
		assert(false, "node表非法next_type: " .. slot1_1)
	end)
end

slot0_0.CheckSchedule = function(slot0)
	if slot0.stystemNo == NewEducateFSM.SYSTEM.PLAN then
		slot1 = slot0.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN)
		slot0.unlockPlanNum = slot0.contextData.char:GetRoundData():getConfig("plan_num")
		slot0.plans = slot1:GetPlans()
		slot0.curPlanIdx = slot1:GetCurIdx()

		slot0.planUIList:align(slot0.unlockPlanNum)
	end
end

slot0_0.CheckLastDrops = function(slot0_1, slot1_1, slot2_1)
	if not slot0_1.curNodeId or not slot1_1 or #slot1_1 == 0 then
		slot2_1()
	else
		local slot3_1, slot4_1
		slot3_1 = pg.child2_node[slot0_1.curNodeId]
		slot4_1 = slot3_1.drop_type_client

		switch(slot4_1, {
			[slot0_0.DROP_TYPE.WORD_PERFORMANCE] = function ()
				if slot0_1.stystemNo == NewEducateFSM.SYSTEM.PLAN then
					slot0_1.contextData.char:GetFSM():GetState(NewEducateFSM.SYSTEM.PLAN):AddDrops(slot1_1)
				end

				slot0_1.wordHandler:Play(slot3_1.performance_param[1], slot2_1, slot1_1, false)
			end,
			[slot0_0.DROP_TYPE.MAIN_TIP] = function ()
				slot0_1.dropHandler:Play(slot1_1, slot2_1)
				slot0_1.wordHandler:Reset()
			end,
			[slot0_0.DROP_TYPE.EVENT] = function ()
				seriesAsync({
					function (slot0)
						local slot1
						slot1 = underscore.select(slot1_1, function (slot0)
							return slot0.type == NewEducateConst.DROP_TYPE.BUFF
						end)

						if #slot1 > 0 then
							slot0_1:emit(NewEducateBaseUI.ON_DROP, {
								items = slot1,
								removeFunc = slot0
							})
						else
							slot0()
						end
					end
				}, function ()
					slot0_1.siteHandler:Play(slot0_1.curNodeId, slot2_1, slot1_1)
				end)
			end,
			[slot0_0.DROP_TYPE.POLAROID] = function ()
				local slot0
				slot0_1:StopLoopCpk()
				slot0_1.cpkHandler:Reset()
				slot0_1.wordHandler:Reset()

				slot0 = {}

				for slot4, slot5_2 in ipairs(slot1_1) do
					assert(slot5_2.type == NewEducateConst.DROP_TYPE.POLAROID, "drop_type_client4的掉落必须为大头贴")
					table.insert(slot0, function (slot0)
						slot0_1.dropHandler:PlayPolaroid(slot5_2, slot0)
					end)
					table.insert(slot0, function (slot0)
						local slot1
						slot1 = pg.child2_polaroid[slot5_2.id].desc

						if #slot1 > 0 then
							slot0_1.wordHandler:PlayWordIds(slot1, slot0)
						else
							slot0()
						end
					end)
				end

				seriesAsync(slot0, function ()
					existCall(slot2_1)

					if #slot1_1 > 0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("child_polaroid_get_tip"))
					end
				end)
			end,
			[slot0_0.DROP_TYPE.DROP_LAYER] = function ()
				slot0_1:emit(NewEducateBaseUI.ON_DROP, {
					items = slot1_1,
					removeFunc = slot2_1
				})
			end
		}, function ()
			warning("node表非法drop_type_client: " .. slot4_1 .. ",node:" .. slot0_1.curNodeId)
			slot0_1:emit(NewEducateBaseUI.ON_DROP, {
				items = slot1_1,
				removeFunc = slot2_1
			})
		end)

		if slot0_1.stystemNo == NewEducateFSM.SYSTEM.MAP and slot4_1 == slot0_0.DROP_TYPE.WORD_PERFORMANCE then
			slot0_1.siteHandler:AddDropRecords(slot1_1)
		end
	end
end

slot0_0.ProceedNode = function(slot0_1, slot1_1, slot2_1, slot3_1)
	seriesAsync({
		function (slot0)
			slot0_1:CheckLastDrops(slot2_1, slot0)
		end
	}, function ()
		slot0_1:_ProceedNode(slot1_1, slot2_1, slot3_1)
	end)
end

slot0_0._ProceedNode = function(slot0_1, slot1_1, slot2, slot3)
	local slot4_1
	slot0_1.curNodeId = slot1_1

	if slot0_1.curNodeId == 0 then
		existCall(slot3)
		slot0_1:OnNodeChainEnd()

		return
	end

	slot0_1:CheckSchedule()

	slot4_1 = pg.child2_node[slot1_1]

	originalPrint("ProceedNode", slot1_1)
	slot0_1:InitCallback(slot4_1.next_type)
	switch(slot4_1.type, {
		[slot0_0.NODE_TYPE.PERFORMANCE] = function ()
			slot0_1:PlayPerformances(slot4_1.performance_type, slot4_1.performance_param, slot0_1.callback)
		end,
		[slot0_0.NODE_TYPE.DROP] = function ()
			slot0_1.callback()
		end,
		[slot0_0.NODE_TYPE.STORY_BRANCH] = function ()
			local slot0
			slot0 = slot0_1

			slot0:PlayStoryBranch(slot4_1.performance_param, function (slot0)
				slot0_1.callback(slot0)
			end)
		end,
		[slot0_0.NODE_TYPE.EVENT_TEXT] = function ()
			slot0_1.siteHandler:Play(slot1_1, slot0_1.callback)
		end,
		[slot0_0.NODE_TYPE.EVENT_OPTION] = function ()
			slot0_1.siteHandler:Play(slot1_1, slot0_1.callback)
		end,
		[slot0_0.NODE_TYPE.MAIN_TEXT] = function ()
			local slot0, slot2
			slot0 = slot0_1:_IsShowNextInMainText(slot4_1)

			if slot4_1.next_type == slot0_0.NEXT_TYPE.OPTION then
				slot2 = slot0_1.wordHandler

				slot2:Play(tonumber(slot4_1.text), function ()
					slot0_1.optionsHandler:Play(slot4_1.next, slot0_1.callback)
				end, nil, slot0, true)
			else
				slot0_1.wordHandler:Play(tonumber(slot4_1.text), slot0_1.callback, nil, slot0, true)
			end
		end,
		[slot0_0.NODE_TYPE.MAIN_OPTION] = function ()
			slot0_1.callback()
		end
	}, function ()
		assert(false, "node表非法type: " .. slot4_1.type)
	end)
end

slot0_0._IsShowNextInMainText = function(slot0, slot1)
	if slot1.next == "" then
		return false
	end

	if slot1.next_type == slot0_0.NEXT_TYPE.NOMARL then
		return pg.child2_node[tonumber(slot1.next)].type ~= slot0_0.NODE_TYPE.DROP
	end

	return true
end

slot0_0.PlayPerformances = function(slot0_1, slot1_1, slot2_1, slot3_1)
	switch(slot1_1, {
		[NewEducateConst.PERFORM_TYPE.CPK] = function ()
			local slot0, slot1
			slot0_1.wordHandler:Reset()

			slot0 = slot0_1.contextData.char:GetRoundData():getConfig("stage")
			slot1 = ""

			if slot0_1.stystemNo == NewEducateFSM.SYSTEM.PLAN then
				slot1 = pg.child2_plan[slot0_1.plans[slot0_1.curPlanIdx]].name
			end

			slot0_1.cpkHandler:SetUIParam(slot0_1.stystemNo == NewEducateFSM.SYSTEM.PLAN)
			slot0_1.cpkHandler:Play(slot2_1[slot0], slot3_1, slot1)
		end,
		[NewEducateConst.PERFORM_TYPE.PICTURE] = function ()
			slot0_1.wordHandler:Reset()
			slot0_1.pictureHandler:Play(slot2_1, slot3_1)
		end,
		[NewEducateConst.PERFORM_TYPE.WORD] = function ()
			slot0_1.wordHandler:Play(slot2_1[1], slot3_1, nil, not (pg.child2_node[slot0_1.curNodeId].next == ""), true)
		end,
		[NewEducateConst.PERFORM_TYPE.STORY] = function ()
			NewEducateHelper.PlaySpecialStory(slot2_1, function (slot0, slot1)
				slot3_1(slot1)
			end, true)
		end,
		[NewEducateConst.PERFORM_TYPE.MINIGAME] = function ()
			local slot0
			slot0 = slot0_1.minigameHandler

			slot0:Play(tonumber(slot2_1), function (slot0)
				slot3_1(slot0)
				slot0_1.minigameHandler:Reset()
			end)
		end
	}, function ()
		assert(false, "node表非法performance_type: " .. slot1_1)
	end)
end

slot0_0.PlayStoryBranch = function(slot0, slot1, slot2_1)
	NewEducateHelper.PlaySpecialStory(slot1, function (slot0, slot1)
		slot2_1(slot1)
	end, true)
end

slot0_0.PlayWordIds = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1:Show()

	slot3 = slot0_1.wordHandler

	slot3:PlayWordIds(slot1, function ()
		slot0_1.wordHandler:Reset()
		slot0_1.super.Hide(slot0_1)
		existCall(slot2_1)
	end)
end

slot0_0.UpdateCallName = function(slot0)
	slot0.wordHandler:UpdateCallName()
	slot0.siteHandler:UpdateCallName()
	slot0.optionsHandler:UpdateCallName()
end

slot0_0.Hide = function(slot0)
	existCall(slot0.contextData.onHide)
	slot0:StopLoopCpk()
	slot0.cpkHandler:Reset()
	slot0.pictureHandler:Reset()
	slot0.wordHandler:Reset()
	slot0.dropHandler:Reset()
	slot0.siteHandler:Reset()
	slot0.optionsHandler:Reset()
	slot0.minigameHandler:Reset()
	slot0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.cpkHandler then
		slot0.cpkHandler:Destroy()
	end

	if slot0.pictureHandler then
		slot0.pictureHandler:Destroy()
	end

	if slot0.wordHandler then
		slot0.wordHandler:Destroy()
	end

	if slot0.dropHandler then
		slot0.dropHandler:Destroy()
	end

	if slot0.siteHandler then
		slot0.siteHandler:Destroy()
	end

	if slot0.optionsHandler then
		slot0.optionsHandler:Destroy()
	end

	if slot0.minigameHandler then
		slot0.minigameHandler:Destroy()
	end
end

return slot0_0
