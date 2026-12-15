local slot0_0
slot0_0 = class("MapBuilderEXSP", import(".MapBuilderSPSeriesFull"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPEEXSP
end

slot0_0.getUIName = function(slot0)
	return "LevelSelectEXSPUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot0_0.super.OnInit(slot0_1)

	slot1 = slot0_1._tf
	slot0_1.personalBtn = slot1:Find("Story/PersonalCard")
	slot0_1.personalPage = SecretsAbyssPersonalPage.New(slot0_1._tf, slot0_1, {})

	onButton(slot0_1, slot0_1.personalBtn, function ()
		slot0_1.personalPage:ExecuteAction("Show")
	end)
end

slot0_0.OnDestroy = function(slot0)
	slot0.personalPage:Destroy()

	slot0.personalBtn = nil

	slot0_0.super.OnDestroy(slot0)
end

slot0_0.UpdateMapVO = function(slot0_1, slot1)
	local slot2
	slot0_0.super.UpdateMapVO(slot0_1, slot1)

	if slot0_1.activity:getConfig("config_client").roll_task then
		slot2 = slot0_1.personalPage

		slot2:RegisterRandomCallback(function ()
			slot0_1.sceneParent:emit(LevelMediator2.ON_UPDATE_LOWPRIORITY_TASK, slot0_1.activity:getConfig("config_client").roll_task)
		end)
	end
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	slot0_0.super.SetDisplayMode(slot0, slot1)

	if slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE then
		quickPlayAnimation(slot0._tf, "Anim_LevelSelectAtelierYumia_Battle_In")
	else
		quickPlayAnimation(slot0._tf, "Anim_LevelSelectAtelierYumia_In")
	end
end

slot0_0.PlayerLevelTplAnimation = function(slot0, slot1, slot2)
	quickPlayAnimation(slot1, switch(slot2.status, {
		Lock = function ()
			return "Anim_LevelSelectAtelierYumia_LevelTplLock_In"
		end,
		Normal = function ()
			return "Anim_LevelSelectAtelierYumia_LevelTpNormal_In"
		end,
		Hard = function ()
			return "Anim_LevelSelectAtelierYumia_LevelTpHard_In"
		end
	}))
end

slot0_0.UpdateStory = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot12, slot15, slot16, slot17, slot18
	slot1 = {}
	slot2 = pg.NewStoryMgr.GetInstance()
	slot3 = 0
	slot4 = 0
	slot5 = {}

	for slot9, slot10_1 in pairs(slot0_1.storyNodesDict) do
		local slot13_1
		slot11 = slot0_1.storyHolder:Find(tostring(slot10_1.id))
		slot12 = slot10_1:IsActive(slot0_1.activity, slot0_1.ptActivity)
		slot13_1 = slot10_1:IsReaded()

		if not _G.isActive(slot11) and slot12 then
			setActive(slot11, slot12)

			slot17 = slot10_1:GetType()

			quickPlayAnimation(slot11, switch(slot17, {
				[BossRushStoryNode.NODE_TYPE.NORMAL] = function ()
					return "Anim_LevelSelectAtelierYumia_storytpl_In"
				end,
				[BossRushStoryNode.NODE_TYPE.BATTLE] = function ()
					return "Anim_LevelSelectAtelierYumia_bettletpl_In"
				end,
				[BossRushStoryNode.NODE_TYPE.LOCATION] = function ()
					return "Anim_LevelSelectAtelierYumia_Item_Lock_In"
				end
			}, function ()
				assert(false)
			end))
		else
			setActive(slot11, slot12)
		end

		if slot10_1:GetType() ~= BossRushStoryNode.NODE_TYPE.LOCATION then
			slot3 = slot3 + (slot13_1 and 1 or 0)
			slot4 = slot4 + 1

			if slot13_1 then
				table.insert(slot5, slot10_1)
			end
		end

		if slot12 then
			local slot14_1
			slot14_1 = nil
			slot15 = slot10_1:GetParams("item_lock")
			slot16 = slot15 and Drop.Create(slot15[2])
			slot16 = slot16 or nil

			if slot16 and slot16:getOwnedCount() < slot16.count then
				slot14_1 = "item_lock"
			else
				slot18 = slot10_1:GetType()
				slot14_1 = switch(slot18, {
					[BossRushStoryNode.NODE_TYPE.NORMAL] = function ()
						return "story"
					end,
					[BossRushStoryNode.NODE_TYPE.BATTLE] = function ()
						return "battle"
					end,
					[BossRushStoryNode.NODE_TYPE.LOCATION] = function ()
						return "location"
					end
				})
			end

			eachChild(slot11, function (slot0, slot1)
				setActive(slot0, slot0.name == slot14_1)
			end)
			switch(slot14_1, {
				story = function (slot0)
					setText(slot0:Find("name/Text"), slot10_1:GetName())
					onButton(slot0_1, slot0, function ()
						if slot13_1 then
							return
						end

						slot0_1:PlayStory(slot10_1:GetStory(), function ()
							slot0_1:UpdateView()
							slot0_1:CheckAutoShowPersonal()
						end)
					end)
				end,
				battle = function (slot0)
					setText(slot0:Find("name/Text"), slot10_1:GetName())
					onButton(slot0_1, slot0, function ()
						if slot13_1 then
							return
						end

						slot0_1:PlayStory(slot10_1:GetStory(), function ()
							slot0_1:UpdateView()
							slot0_1:CheckAutoShowPersonal()
						end)
					end)
				end,
				location = function (slot0)
					local slot1
					setText(slot0:Find("name/Text"), slot10_1:GetName())

					slot1 = slot0:Find("en")

					if slot0:Find("en") then
						setActive(slot0:Find("en"), PLATFORM_CODE ~= PLATFORM_US)
						setText(slot0:Find("en"), slot10_1:getConfig("en_name"))
					end
				end
			}, function ()
				warning("error state without any display:", slot14_1)
			end, slot11:Find(slot14_1))
		end
	end

	setText(slot0_1.progressText, slot3 .. "/" .. slot4)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot7_1
		slot7_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])

		updateDrop(slot0_1.storyAward:GetChild(0), slot7_1)

		slot8 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot8 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot8 == 2)
		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot7_1)
		end)
	end

	table.sort(slot5, function (slot0, slot1)
		return slot0:getConfig("id") < slot1:getConfig("id")
	end)

	slot6 = slot5[#slot5]
	slot7 = nil
	slot8 = #slot5 - 1

	while slot8 > 0 do
		if #slot0_1.personalPage:GetActivitySingleEventOption(slot5[slot8]) > 0 then
			slot7 = slot5[slot8]

			break
		end

		slot8 = slot8 - 1
	end

	if slot6 and #slot0_1.personalPage:GetActivitySingleEventOption(slot6) > 0 or slot7 and #slot0_1.personalPage:GetActivitySingleEventOption(slot7) > 0 then
		setActive(slot0_1.personalBtn, true)
	else
		setActive(slot0_1.personalBtn, false)
	end

	slot0_1.personalPage:SetBossRushNode(slot6, slot7 and slot7 or slot6)

	if slot3 == slot4 then
		slot0_1.personalPage:UnlockRandom()
	end

	if slot0_1.activity:getConfig("config_client").first_story then
		pg.NewStoryMgr.GetInstance():Play(slot0_1.activity:getConfig("config_client").first_story)
	end
end

slot0_0.CheckAutoShowPersonal = function(slot0)
	if #slot0.personalPage:GetActivitySingleEventOption(slot0.personalPage:GetCurrentEvent()) > 0 then
		slot0.personalPage:SetUpgrade()
		slot0.personalPage:ExecuteAction("Show")
		slot0.personalPage:ExecuteAction("UpdateView")
	end
end

slot0_0.presonalRandomData = nil

return slot0_0
