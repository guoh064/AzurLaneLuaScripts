slot0 = class("MapBuilderSPSeriesRecrew", import(".MapBuilderSPSeriesFull"))

slot0.GetType = function(slot0)
	return MapBuilder.TYPESPSERIESRECREW
end

slot0.getUIName = function(slot0)
	return "LevelSelectSPSeriesRecrewUI"
end

slot0.UpdateStory = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot7, slot10, slot13
	slot1 = {}
	slot2 = pg.NewStoryMgr.GetInstance()
	slot3 = 0
	slot4 = 0

	for slot8, slot9_1 in pairs(slot0_1.storyNodesDict) do
		local slot12_1
		slot10 = slot0_1.storyHolder:Find(tostring(slot9_1.id))

		setActive(slot10, slot9_1:IsActive(slot0_1.activity, slot0_1.sceneParent.ptActivity))
		setText(slot10:Find("main/char/bg/Text"), slot9_1:GetName())
		setText(slot10:Find("main/talk/bg/Text"), slot9_1:GetName())

		slot12_1 = slot9_1:IsReaded()

		setActive(slot10:Find("main/char"), not slot12_1)
		setActive(slot10:Find("main/talk"), slot12_1)

		slot13 = slot9_1:IsRecrew()

		if slot13 == nil then
			setActive(slot10:Find("main/recrew"), false)
		else
			setActive(slot10:Find("main/recrew"), true)
			setActive(slot10:Find("main/recrew/recrewed"), slot13)
			setActive(slot10:Find("main/recrew/not_recrew"), not slot13)
			setText(slot10:Find("main/recrew/recrewed/label"), i18n("story_recrewed"))
			setText(slot10:Find("main/recrew/not_recrew/label"), i18n("story_not_recrew"))
		end

		onButton(slot0_1, slot10, function ()
			local slot0, slot1
			slot0 = slot9_1
			slot1 = slot0
			slot0 = slot0.GetParams(slot1, BossRushStoryNode.REPEATABLE_KEY)
			slot1 = slot0 and slot0[2]

			if slot12_1 and not slot1 then
				return
			end

			slot0_1:PlayStory(slot9_1:GetStory(), function ()
				local slot0, slot2
				slot0 = slot0_1.activity:getConfig("config_client").storys

				if slot0[#slot0] == slot9_1.id and not slot12_1 then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						type = MSGBOX_TYPE_HELP,
						helps = i18n("multiple_endings_tip")
					})
				end

				slot0_1:UpdateView()
			end, slot1)
		end)

		slot3 = slot3 + (slot12_1 and 1 or 0)
		slot4 = slot4 + 1
	end

	setText(slot0_1.progressText, slot3 .. "/" .. slot4)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot6_1
		slot6_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])

		updateDrop(slot0_1.storyAward:GetChild(0), slot6_1)

		slot7 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot7 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot7 == 2)
		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot6_1)
		end)
	end
end

slot0.SwitchStoryMapAndBGM = function(slot0)
	local slot1, slot2, slot3, slot4, slot9
	slot1 = slot0.data:getConfig("default_background")
	slot2 = slot0.data:getConfig("default_bgm")
	slot3 = slot0.data:getConfig("ani_name")
	slot4 = underscore.keys(slot0.storyNodesDict)

	table.sort(slot4)

	for slot8 = 1, #slot4 do
		slot9 = slot0.storyNodesDict[slot4[slot8]]

		if slot9:IsReaded() then
			slot1 = defaultValue(slot9:GetCleanBG(), slot1)
			slot2 = defaultValue(slot9:GetCleanBGM(), slot2)
			slot3 = defaultValue(slot9:GetCleanAnimator(), slot3)
		else
			break
		end
	end

	slot0.sceneParent:SwitchBG({
		{
			bgPrefix = "bg",
			BG = slot1,
			Animator = slot3
		}
	})
	pg.BgmMgr.GetInstance():Push(slot0.__cname, slot2)
end

return slot0
