slot0 = class("DALStagePage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0)
	slot0.AD = slot0._tf:Find("AD")
	slot0.tabs = slot0.AD:Find("tabs")
	slot0.tabsList = slot0.tabs.transform.childCount

	setText(slot0.AD:Find("headline_bg/Text (Legacy)"), i18n("DAL_story_tip"))
end

slot0.OnFirstFlush = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.config_data = slot0.activity:getConfig("config_data")
	slot0.config_client = slot0.activity:getConfig("config_client").story
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot6, slot8, slot9, slot1_1
	for slot4 = 1, #slot0_1.config_data do
		local slot5_1
		slot5_1 = slot0_1.taskProxy:getTaskVO(slot0_1.config_data[slot4])
		slot6 = slot5_1:getTaskStatus()

		SetActive(slot0_1.AD:Find("tabs/" .. slot4 .. "/got_red"), slot6 == 2)
		SetActive(slot0_1.AD:Find("tabs/" .. slot4 .. "/red"), slot6 == 1)

		if slot6 == 2 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot0_1.config_client[slot4][1]) then
			slot8, slot9 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot0_1.config_client[slot4][1])

			pg.m02:sendNotification(GAME.STORY_UPDATE_LIST, {
				storyIds = {
					slot8
				},
				callback = callback
			})
		end
	end

	slot1_1 = -1

	for slot5_1 = 0, slot0_1.tabsList - 1 do
		slot8 = slot0_1.tabs

		onToggle(slot0_1, slot8:GetChild(slot5_1), function (slot0)
			if slot0 then
				if slot1_1 ~= slot5_1 then
					slot0_1:OnUpdata(slot5_1 + 1)
				end

				slot1_1 = slot5_1
			end
		end, SFX_PANEL)
	end

	triggerToggle(slot0_1.tabs:Find("1"), true)
end

slot0.OnUpdata = function(slot0_1, slot1_1)
	local slot3, slot5, slot2_1, slot4_1
	setText(slot0_1.AD:Find("id"), "0" .. slot1_1)
	setText(slot0_1.AD:Find("id/Text"), i18n("dal_story_tip_name_en_" .. slot1_1))
	setText(slot0_1.AD:Find("go/name"), i18n("text_goto"))
	setImageSprite(slot0_1.AD:Find("Image"), LoadSprite("ui/DALStagePage_atlas", slot1_1), true)

	slot2_1 = slot0_1.taskProxy:getTaskVO(slot0_1.config_data[slot1_1])

	setText(slot0_1.AD:Find("Image/lock/Text"), slot2_1:getConfig("desc"))
	setText(slot0_1.AD:Find("Text"), slot2_1:getConfig("name"))

	slot3 = slot2_1:getConfig("award_display")[1]
	slot4_1 = {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	}

	updateDrop(slot0_1.AD:Find("award"), slot4_1)
	onButton(slot0_1, slot0_1.AD:Find("award/icon_mask"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)

	slot5 = slot2_1:getTaskStatus()

	SetActive(slot0_1.AD:Find("award/lock"), slot5 == 2)
	SetActive(slot0_1.AD:Find("play"), slot5 == 1 and not slot0_1.IsPlayeds)
	SetActive(slot0_1.AD:Find("go"), slot5 == 0)
	SetActive(slot0_1.AD:Find("Image/lock"), slot5 == 0)
	onButton(slot0_1, slot0_1.AD:Find("play"), function ()
		pg.NewStoryMgr.GetInstance():Play(slot0_1.config_client[slot1_1][1], function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot2_1)
		end, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.AD:Find("go"), function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot2_1)
	end, SFX_PANEL)

	if slot5 == 0 then
		setText(slot0_1.AD:Find("rule"), i18n("dal_story_tip1"))
	elseif slot5 == 1 then
		setText(slot0_1.AD:Find("rule"), i18n("dal_story_tip2"))
	elseif slot5 == 2 then
		setText(slot0_1.AD:Find("rule"), i18n("dal_story_tip3"))
	end
end

return slot0
