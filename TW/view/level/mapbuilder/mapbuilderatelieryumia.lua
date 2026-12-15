local slot0_0
slot0_0 = class("MapBuilderAtelierYumia", import(".MapBuilderSPSeriesFull"))

slot0_0.GetType = function(slot0)
	return MapBuilder.TYPEATELIERYUMIA
end

slot0_0.getUIName = function(slot0)
	return "LevelSelectAtelierYumia"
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
	local slot1, slot2, slot3, slot4, slot7, slot10, slot11, slot14, slot16, slot17
	slot1 = {}
	slot2 = pg.NewStoryMgr.GetInstance()
	slot3 = 0
	slot4 = 0

	for slot8_1, slot9_1 in pairs(slot0_1.storyNodesDict) do
		local slot12_1
		slot10 = slot0_1.storyHolder:Find(tostring(slot9_1.id))
		slot11 = slot9_1:IsActive(slot0_1.activity, slot0_1.sceneParent.ptActivity)
		slot12_1 = slot9_1:IsReaded()

		if not _G.isActive(slot10) and slot11 then
			setActive(slot10, slot11)

			slot16 = slot9_1:GetType()

			quickPlayAnimation(slot10, switch(slot16, {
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
			setActive(slot10, slot11)
		end

		if slot9_1:GetType() ~= BossRushStoryNode.NODE_TYPE.LOCATION then
			slot3 = slot3 + (slot12_1 and 1 or 0)
			slot4 = slot4 + 1
		end

		if slot11 then
			local slot13_1, slot15_1
			slot13_1 = nil
			slot14 = slot9_1:GetParams("item_lock")

			if slot14 then
				slot15_1 = Drop.Create(slot14[2])

				if not slot15_1 then
					slot15_1 = nil
				end
			end

			if slot15_1 and slot15_1:getOwnedCount() < slot15_1.count then
				slot13_1 = "item_lock"
			else
				slot17 = slot9_1:GetType()
				slot13_1 = switch(slot17, {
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

			eachChild(slot10, function (slot0, slot1)
				setActive(slot0, slot0.name == slot13_1)
			end)
			switch(slot13_1, {
				story = function (slot0)
					setText(slot0:Find("name/Text"), slot9_1:GetName())
					onButton(slot0_1, slot0, function ()
						if slot12_1 then
							return
						end

						slot0_1:PlayStory(slot9_1:GetStory(), function ()
							slot0_1:UpdateView()
						end)
					end)
				end,
				battle = function (slot0)
					setText(slot0:Find("name/Text"), slot9_1:GetName())
					onButton(slot0_1, slot0, function ()
						if slot12_1 then
							return
						end

						slot0_1:PlayStory(slot9_1:GetStory(), function ()
							slot0_1:UpdateView()
						end)
					end)
				end,
				location = function (slot0)
					setText(slot0:Find("name/Text"), slot9_1:GetName())
					GetImageSpriteFromAtlasAsync("ui/levelselectatelieryumia_atlas", "yumia_story_" .. slot8_1, slot0:Find("name/Image"), false)
				end,
				item_lock = function (slot0)
					setText(slot0:Find("name/Text"), i18n("yumia_storymode_tip1", slot15_1:getName()))
					updateDrop(slot0:Find("IconTpl"), slot15_1)
					setText(slot0:Find("IconTpl/count"), string.format("<color=#23ffedff>%d</color>/%d", slot15_1:getOwnedCount(), slot15_1.count))
					onButton(slot0_1, slot0, function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("yumia_storymode_tip2"))
					end, SFX_UI_CLICK)
				end
			}, function ()
				warning("error state without any display:", slot13_1)
			end, slot10:Find(slot13_1))
		end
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

slot0_0.UpdateButtons = function(slot0)
	slot0_0.super.UpdateButtons(slot0)
	setActive(slot0.sceneParent.actAtelierYumiaBuffBtn, slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE and slot0.contextData.map.configId == 1940002)
end

return slot0_0
