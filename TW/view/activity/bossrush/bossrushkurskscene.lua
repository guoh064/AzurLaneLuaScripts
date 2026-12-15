local slot0_0, slot1_0
slot0_0 = class("BossRushKurskScene", import("view.activity.BossRush.BossRushBaseScene"))
slot0_0.DISPLAY = {
	STORY = 2,
	BATTLE = 1
}

slot0_0.getUIName = function(slot0)
	return "BossRushKurskUI"
end

slot0_0.GetAtalsName = function(slot0)
	return "ui/BossRushKurskUI_atlas"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, slot0:GetAtalsName())

	return slot1
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.preload = function(slot0, slot1)
	existCall(slot1)
	slot0._loader:StoreBundle(slot0:GetAtalsName())
end

slot0_0.init = function(slot0)
	local slot1, slot6
	slot0.top = slot0._tf:Find("Top")
	slot0.map = slot0._tf:Find("Map")
	slot1 = slot0._tf:Find("Battle/Nodes")
	slot0.seriesNodes = {}

	for slot5 = 1, slot1.childCount do
		slot6 = slot1:GetChild(slot5 - 1)

		if isActive(slot6) then
			table.insert(slot0.seriesNodes, slot6)
		end
	end

	slot0.ptText = slot0._tf:Find("Battle/Reward/Text")
	slot0.nodes = {}
	slot5 = "Map"

	for slot5 = 1, slot0._tf:Find(slot5).childCount do
		slot6 = slot0._tf:Find("Map"):GetChild(slot5 - 1)
		slot0.nodes[slot6.name] = {
			tfType = 1,
			trans = slot6
		}
	end

	slot5 = "Story/Nodes"

	for slot5 = 1, slot0._tf:Find(slot5).childCount do
		slot6 = slot0._tf:Find("Story/Nodes"):GetChild(slot5 - 1)
		slot0.nodes[slot6.name] = {
			tfType = 2,
			trans = slot6
		}
	end

	slot0.pluralRoot = pg.PoolMgr.GetInstance().root
	slot2 = go(slot0._tf:Find("Link"))

	setActive(slot2, false)

	slot0.plural = PoolUtil.New(slot2, 32)
	slot0.linksContainer = slot0._tf:Find("Links")
	slot0.links = {}
	slot0.storyBar = slot0._tf:Find("Story/StoryBar")
	slot0.storyAward = slot0._tf:Find("Story/PassLevel/Award")
	slot0.ActionSequence = {}

	setText(slot0._tf:Find("Battle/Rank/Title"), i18n("word_billboard"))
	setText(slot0._tf:Find("Battle/Reward/Title"), i18n("series_enemy_reward"))
	setText(slot0._tf:Find("Story/PassLevel/Title"), i18n("series_enemy_storyreward"))
	setText(slot0._tf:Find("Story/PassLevel/PT/Tips"), i18n("series_enemy_storyunlock"))
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.top:Find("option"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = {
				{
					info = i18n("series_enemy_help")
				}
			}
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Battle/Rank"), function ()
		slot0_1:emit(BossRushKurskMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Battle/Reward"), function ()
		slot0_1:emit(BossRushKurskMediator.GO_ACT_SHOP, slot0_1.ptData)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Battle/Story"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Story/Battle"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.BATTLE)
	end, SFX_PANEL)

	slot0_1.storyNodesDict = {}

	_.each(slot0_1.activity:getConfig("config_client").storys or {}, function (slot0)
		slot0_1.storyNodesDict[slot0] = BossRushStoryNode.New({
			id = slot0
		})
	end)

	if #(slot0_1.activity:getConfig("config_client").tasks or {}) > 0 then
		slot3 = slot0_1.activity:getConfig("config_client").tasks[1]
		slot0_1.storyTask = getProxy(TaskProxy):getTaskVO(slot3) or Task.New({
			submitTime = 1,
			id = slot3
		})
	end

	slot0_1.contextData.displayMode = nil

	slot0_1:SetDisplayMode(slot0_1.contextData.displayMode or BossRushKurskScene.DISPLAY.BATTLE)
end

slot0_0.getBGM = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = pg.voice_bgm[slot0.__cname]

	if not slot1 then
		return nil
	end

	slot2 = slot1.bgm
	slot3 = "battle-deepecho"
	slot4 = slot0.contextData.displayMode

	if slot4 == slot0_0.DISPLAY.BATTLE then
		return slot2
	elseif slot4 == slot0_0.DISPLAY.STORY then
		return slot3
	end
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	if slot1 == slot0.contextData.displayMode then
		return
	end

	slot0.contextData.displayMode = slot1

	slot0:PlayBGM()
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0_1._tf:Find("Battle"), slot1)
	setActive(slot0_1._tf:Find("Story"), not slot1)
	setActive(slot0_1._tf:Find("Links"), not slot1)
	slot0_1:UpdateBattle()
	slot0_1:UpdateStory()

	slot2_1 = slot0_1.contextData.displayMode

	slot0_1:addbubbleMsgBoxList({
		function (slot0)
			if slot0_1.activity:HasPassSeries(1001) then
				pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0036", nil, slot0)

				return
			end

			slot0()
		end,
		function (slot0)
			local slot1
			slot1 = nil

			if slot2_1 == slot0_0.DISPLAY.BATTLE then
				slot1 = slot0_1.activity:getConfig("config_client").openActivityStory
			elseif slot2_1 == slot0_0.DISPLAY.STORY then
				slot1 = slot0_1.activity:getConfig("config_client").openStory
			end

			slot0_1:PlayStory(slot1, slot0)
		end,
		function (slot0_2)
			if underscore.all(underscore.values(slot0_1.storyNodesDict), function (slot0)
				return slot0:IsReaded()
			end) then
				slot0_1:PlayStory(slot0_1.activity:getConfig("config_client").endStory, function (slot0)
					slot0_2()

					if slot0 then
						slot0_1:UpdateView()
					end
				end)

				return
			end

			slot0_2()
		end
	})
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.activity
	slot2_1 = slot1_1:GetActiveSeriesIds()

	table.Foreach(slot0_1.seriesNodes, function (slot0, slot1)
		local slot5, slot7, slot8, slot3_2, slot4_2, slot6_2
		slot3_2 = BossRushSeriesData.New({
			id = slot2_1[slot0],
			actId = slot1_1.id
		})
		slot4_2 = slot3_2:IsUnlock(slot1_1)

		setActive(slot1:Find("Pin/NameBG"), slot4_2)
		setActive(slot1:Find("Pin/Lock"), not slot4_2)
		setText(slot1:Find("Pin/ChapterName"), slot3_2:GetSeriesCode())
		setText(slot1:Find("Pin/NameBG/Name"), slot3_2:GetName())

		slot5 = slot3_2:GetType() == BossRushSeriesData.TYPE.SP
		slot8 = slot1

		setActive(slot1.Find(slot8, "Pin/NameBG/BonusCount"), slot4_2 and slot5)

		slot6_2 = true

		if slot5 then
			slot7 = slot1_1:GetUsedBonus()[slot0]
			slot7 = slot7 or 0
			slot8 = slot3_2:GetMaxBonusCount()

			setText(slot1:Find("Pin/NameBG/BonusCount"):GetChild(0), i18n("series_enemy_SP_count"))
			setText(slot1:Find("Pin/NameBG/BonusCount"):GetChild(1), math.max(0, slot8 - slot7) .. "/" .. slot8)

			slot6_2 = slot8 - slot7 > 0
		end

		onButton(slot0_1, slot1, function ()
			if not slot4_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot3_2:GetPreSeriesId()
				}):GetName()))

				return
			end

			if not slot6_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_SP_error"))

				return
			end

			slot0_1:emit(BossRushKurskMediator.ON_FLEET_SELECT, slot3_2)
		end, SFX_PANEL)
	end)
	setActive(slot0_1._tf:Find("Battle/Reward/Tip"), slot0_1.ptData:CanGetAward())
	setText(slot0_1.ptText, slot0_1.ptActivity.data1)
end

slot1_0 = {
	"story_bar_green",
	"story_bar_yellow",
	"story_bar_purple"
}

slot0_0.UpdateStory = function(slot0_1)
	local slot7, slot9, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot1_1 = pg.NewStoryMgr.GetInstance()
	slot2_1 = 0
	slot3_1 = 0
	slot4_1, slot5_1 = nil

	slot0_1:ReturnLinks()

	slot6_1 = false

	table.Foreach(slot0_1.storyNodesDict, function (slot0, slot1_2)
		local slot5, slot6, slot7, slot2_2, slot3_2, slot4_2, slot8_2
		slot2_2 = slot0_1.nodes[slot1_2:GetIconName()].trans
		slot3_2 = slot1_2:IsActive(slot0_1.activity, slot0_1.ptActivity)
		slot4_2 = slot1_2:IsReaded()
		slot5 = slot1_2:GetStory()
		slot6 = true

		if slot5 and slot5 ~= "" then
			slot2_1 = slot2_1 + (slot1_1:IsPlayed(slot5) and 1 or 0)
			slot3_1 = slot3_1 + 1
		end

		slot7 = slot1_2:GetType()

		if slot7 == BossRushStoryNode.NODE_TYPE.NORMAL then
			slot0_1._loader:GetImageSprite(slot0_1:GetAtalsName(), slot3_2 and "story_green_active" or "story_green", slot2_2:GetChild(0), true)
		elseif slot7 == BossRushStoryNode.NODE_TYPE.EVENT then
			setActive(slot2_2, slot3_2)
			slot0_1._loader:GetImageSprite(slot0_1:GetAtalsName(), slot3_2 and "story_yellow_active" or "story_yellow", slot2_2:GetChild(0), true)
		elseif slot7 == BossRushStoryNode.NODE_TYPE.BATTLE then
			-- Nothing
		end

		if slot3_2 and not slot4_2 then
			setAnchoredPosition(slot0_1.storyBar, slot0_1._tf:Find("Story"):InverseTransformPoint(slot2_2.position))
			setText(slot0_1.storyBar:Find("Text"), slot1_2:GetName())
			slot0_1._loader:GetImageSprite(slot0_1:GetAtalsName(), slot1_0[slot7], slot0_1.storyBar, true)
			onButton(slot0_1, slot0_1.storyBar, function ()
				slot0_1:PlayStory(slot1_2:GetStory(), function ()
					slot0_1:UpdateView()
				end)
			end)

			slot6_1 = true
		end

		slot8_2 = slot1_2:GetActiveLink();

		(function ()
			local slot2, slot3, slot5
			if slot8_2 == 0 or not slot4_2 then
				return
			end

			slot2 = slot0_1.plural:Dequeue()

			table.insert(slot0_1.links, go(slot2))
			setActive(slot2, true)
			setParent(slot2, slot0_1.linksContainer)

			slot3 = slot0_1.linksContainer:InverseTransformPoint(slot2_2.position)
			slot5 = slot0_1.linksContainer:InverseTransformPoint(slot0_1.nodes[slot0_1.storyNodesDict[slot8_2]:GetIconName()].trans.position) - slot3
			tf(slot2).sizeDelta = Vector2(Vector2.Magnitude(slot5), 2)
			tf(slot2).anchoredPosition = slot3
			tf(slot2).localRotation = Quaternion.FromToRotation(Vector3.right, slot5)
		end)()
		_.each(slot1_2:GetTriggers(), function (slot0)
			if slot0.type == BossRushStoryNode.TRIGGER_TYPE.PT_GOT then
				if slot3_2 then
					slot5_1 = slot5_1 and math.max(slot0.value, slot5_1) or slot0.value
				else
					slot4_1 = slot4_1 and math.min(slot0.value, slot4_1) or slot0.value
				end
			end
		end)
	end)
	setText(slot0_1._tf:Find("Story/PassLevel/PT/Text"), slot0_1.ptActivity.data1 .. "/" .. (slot4_1 or slot5_1 or ""))
	setText(slot0_1._tf:Find("Story/PassLevel/Values"):GetChild(0), slot2_1)
	setText(slot0_1._tf:Find("Story/PassLevel/Values"):GetChild(2), slot3_1)
	setActive(slot0_1.storyBar, slot6_1)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot8_1
		slot7 = slot0_1.storyTask:getConfig("award_display")
		slot8_1 = {
			type = slot7[1][1],
			id = slot7[1][2],
			count = slot7[1][3]
		}

		updateDrop(slot0_1.storyAward:Find("Mask"):GetChild(0), slot8_1)
		onButton(slot0_1, slot0_1.storyAward:Find("Mask"):GetChild(0), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot8_1)
		end)

		slot9 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("Got"), slot9 == 2)

		if slot9 == 1 then
			slot0_1:emit(BossRushKurskMediator.ON_TASK_SUBMIT, slot0_1.storyTask)
		end
	end

	setActive(slot0_1._tf:Find("Battle/Story/New"), slot6_1)
end

slot0_0.ReturnLinks = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.links) do
		if not slot0.plural:Enqueue(slot6, slot1) then
			setParent(slot6, slot0.pluralRoot)
		end
	end

	table.clean(slot0.links)
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	if not slot1_1 then
		return existCall(slot2_1)
	end

	slot3_1 = pg.NewStoryMgr.GetInstance()
	slot4_1 = slot3_1:IsPlayed(slot1_1)

	seriesAsync({
		function (slot0)
			local slot1
			if slot4_1 then
				return slot0()
			end

			slot1 = tonumber(slot1_1)

			if slot1 and slot1 > 0 then
				slot0_1:emit(BossRushKurskMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot3_1:Play(slot1_1, slot0)
			end
		end,
		function (slot0, ...)
			existCall(slot2_1, ...)
		end
	})
end

slot0_0.UpdateTasks = function(slot0_1, slot1)
	if _.any(slot1, function (slot0)
		return slot0_1.storyTask and slot0_1.storyTask.id == slot0
	end) then
		slot0_1.storyTask.submitTime = 1

		slot0_1:UpdateView()
	end
end

slot0_0.addbubbleMsgBoxList = function(slot0, slot1)
	table.insertto(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.addbubbleMsgBox = function(slot0, slot1)
	table.insert(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.resumeBubble = function(slot0_1)
	local slot1_1
	if #slot0_1.ActionSequence == 0 then
		return
	end

	slot1_1 = nil

	slot1_1 = function()
		local slot0
		slot0 = slot0_1.ActionSequence[1]

		if slot0 then
			slot0(function ()
				table.remove(slot0_1.ActionSequence, 1)
				slot1_1()
			end)
		end
	end

	slot1_1()
end

slot0_0.CleanBubbleMsgbox = function(slot0)
	table.clean(slot0.ActionSequence)
end

slot0_0.willExit = function(slot0)
	slot0:ReturnLinks(true)

	if slot0.plural then
		slot0.plural:Clear()

		slot0.plural = nil
	end

	slot0_0.super.willExit(slot0)
end

return slot0_0
