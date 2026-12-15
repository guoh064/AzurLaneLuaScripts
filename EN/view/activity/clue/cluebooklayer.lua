local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("ClueBookLayer", import("view.base.BaseUI"))
slot1_0 = pg.activity_clue
slot2_0 = pg.activity_clue_group
slot3_0 = pg.activity_clue_ending

slot0_0.getUIName = function(slot0)
	return "ClueBookUI"
end

slot0_0.init = function(slot0)
	slot1 = slot0._tf
	slot0.closeBtn = slot1:Find("frame/close")
	slot0.pageTgs = {
		slot0._tf:Find("frame/toggles/sitePageTg"),
		slot0._tf:Find("frame/toggles/charaPageTg"),
		slot0._tf:Find("frame/toggles/endingPageTg"),
		slot0._tf:Find("frame/toggles/storyPageTg")
	}
	slot0.pages = slot0._tf:Find("frame/pages")
	slot0.sitePage = slot0.pages:Find("sitePage")
	slot0.charaPage = slot0.pages:Find("charaPage")
	slot0.endingPage = slot0.pages:Find("endingPage")
	slot0.storyPage = slot0.pages:Find("storyPage")
	slot0.award = slot0._tf:Find("frame/award")

	setText(slot0.pageTgs[1]:Find("Text"), i18n("clue_title_1"))
	setText(slot0.pageTgs[1]:Find("selected/Text"), i18n("clue_title_1"))
	setText(slot0.pageTgs[2]:Find("Text"), i18n("clue_title_2"))
	setText(slot0.pageTgs[2]:Find("selected/Text"), i18n("clue_title_2"))
	setText(slot0.pageTgs[3]:Find("Text"), i18n("clue_title_3"))
	setText(slot0.pageTgs[3]:Find("selected/Text"), i18n("clue_title_3"))
	setText(slot0.pageTgs[4]:Find("Text"), i18n("clue_title_4"))

	slot4 = "clue_title_4"

	setText(slot0.pageTgs[4]:Find("selected/Text"), i18n(slot4))

	for slot4 = 1, 3 do
		setText(slot0.sitePage:Find("right/Viewport/Content/siteGroup" .. slot4 .. "/goBtn/Text"), i18n("clue_task_goto"))
	end

	setText(slot0.charaPage:Find("right/goBtn/Text"), i18n("clue_task_goto"))
	setText(slot0.award:Find("doing/Text"), i18n("clue_get"))
	setText(slot0.award:Find("get/Text"), i18n("clue_get"))
	setText(slot0.award:Find("got/Text"), i18n("clue_got"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:StopBgm()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("mask"), function ()
		slot0_1:StopBgm()
		slot0_1:closeView()
	end, SFX_PANEL)
	slot0_1:InitView()
	slot0_1:UpdateView()
	pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot0_1.bgm)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.InitData = function(slot0)
	slot0.activityId = ActivityConst.Valleyhospital_ACT_ID
	slot0.taskActivityId = ActivityConst.Valleyhospital_TASK_ID
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot0.activityId)
	slot0.taskProxy = getProxy(TaskProxy)
	slot1 = slot0.activity:getConfig("config_client")
	slot0.clueSite = slot1.clue_site
	slot0.clueChara = slot1.clue_chara
	slot0.clueEnding = slot1.clue_ending
	slot0.story = slot1.story
	slot0.storyTaskId = slot1.storyTaskId
	slot0.afterStory = slot1.afterStory
	slot0.bgm = slot1.bgm2
	slot0.contextData.indexInfo.pageIndex = slot0.contextData.indexInfo.pageIndex or 1
	slot0.contextData.indexInfo.subPageSiteIndex = slot0.contextData.indexInfo.subPageSiteIndex or 1
	slot0.contextData.indexInfo.subPageCharaIndex = slot0.contextData.indexInfo.subPageCharaIndex or 1
	slot0.contextData.indexInfo.subPageEndingIndex = slot0.contextData.indexInfo.subPageEndingIndex or 1
	slot0.endingIndex = 1
	slot0.storyIndex = 1
	slot0.playerId = getProxy(PlayerProxy):getRawData().id
	slot0.investigatingGroupId = PlayerPrefs.GetInt("investigatingGroupId_" .. slot0.activityId .. "_" .. slot0.playerId)
end

slot0_0.InitView = function(slot0_1)
	for slot4_1, slot5 in ipairs(slot0_1.pageTgs) do
		setActive(slot5:Find("selected"), slot0_1.contextData.indexInfo.pageIndex == slot4_1)
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1.contextData.indexInfo.pageIndex = slot4_1

				for slot4 = 0, slot0_1.pages.childCount - 1 do
					setActive(slot0_1.pages:GetChild(slot4), slot4 == slot4_1 - 1)
					setActive(slot0_1.pageTgs[slot4 + 1]:Find("tip"), slot0_0.ShouldShowTip(slot4 + 1))
					setActive(slot0_1.pageTgs[slot4 + 1]:Find("selected"), slot0_1.contextData.indexInfo.pageIndex == slot4 + 1)
				end

				if slot4_1 == 1 then
					slot0_1:ShowSitePage()
				elseif slot4_1 == 2 then
					slot0_1:ShowCharaPage()
				elseif slot4_1 == 3 then
					slot0_1:ShowEndingPage()
				elseif slot4_1 == 4 then
					slot0_1:ShowStoryPage()
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.UpdateView = function(slot0)
	triggerToggle(slot0.pageTgs[slot0.contextData.indexInfo.pageIndex], true)
end

slot0_0.SetClueGroup = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3 = slot2_0[slot1_1]
	slot4 = slot1_0.get_id_list_by_group[slot1_1]
	slot5 = {
		slot1_0[slot4[1]],
		slot1_0[slot4[2]],
		slot1_0[slot4[3]]
	}
	slot6 = {}
	slot7 = slot0_1.taskProxy:getTaskVO(tonumber(slot5[3].task_id)):getProgress()

	for slot11 = 1, 3 do
		slot6[slot11] = slot0_1.taskProxy:getFinishTaskById(tonumber(slot5[slot11].task_id))
	end

	setText(slot2_1:Find("title/Text"), slot3.title)
	setActive(slot2_1:Find("title/Text"), slot6[1] or slot6[2] or slot6[3])
	setActive(slot2_1:Find("title/lock"), not slot6[1] and not slot6[2] and not slot6[3])
	LoadImageSpriteAsync("cluepictures/" .. slot3.pic, "", slot2_1:Find("picture"), false)
	setActive(slot2_1:Find("picture/lock"), not slot6[1] and not slot6[2] and not slot6[3])

	slot8 = false

	for slot12 = 1, 3 do
		if slot6[slot12] then
			setText(slot2_1:Find("clue" .. slot12), slot5[slot12].desc)
		elseif slot0_1.investigatingGroupId == slot1_1 then
			setText(slot2_1:Find("clue" .. slot12), "<color=#858593>" .. slot5[slot12].unlock_desc .. slot5[slot12].unlock_num .. i18n("clue_task_tip", slot7) .. "</color>")
		elseif not slot8 then
			slot8 = true

			setText(slot2_1:Find("clue" .. slot12), "<color=#858593>" .. slot5[slot12].unlock_desc .. slot5[slot12].unlock_num .. i18n("clue_task_tip", slot7) .. "</color>")
		else
			setText(slot2_1:Find("clue" .. slot12), "<color=#858593>？？？</color>")
		end
	end

	setActive(slot2_1:Find("goBtn"), not slot6[1] or not slot6[2] or not slot6[3])
	setActive(slot2_1:Find("goBtn/selected"), slot0_1.investigatingGroupId == slot1_1)
	onButton(slot0_1, slot2_1:Find("goBtn"), function ()
		slot0_1.investigatingGroupId = slot1_1

		PlayerPrefs.SetInt("investigatingGroupId_" .. slot0_1.activityId .. "_" .. slot0_1.playerId, slot1_1)
		setActive(slot2_1:Find("goBtn/selected"), true)

		if slot0_1.contextData.indexInfo.pageIndex == 1 then
			slot0_1:ShowSitePage()
		elseif slot0_1.contextData.indexInfo.pageIndex == 2 then
			slot0_1:ShowCharaPage()
		end

		slot0_1:OpenChapter(slot1_1)
	end, SFX_PANEL)
end

slot0_0.SetAward = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot6, slot9, slot3_1, slot5_1
	slot3_1 = slot0_1.taskProxy:getTaskVO(slot1_1)
	slot4 = slot3_1:getConfig("award_display")[1]
	slot5_1 = {
		type = slot4[1],
		id = slot4[2],
		count = slot4[3]
	}

	updateDrop(slot0_1.award:Find("mask/IconTpl"), slot5_1)
	onButton(slot0_1, slot0_1.award:Find("mask"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)

	slot6 = slot3_1:getTaskStatus()

	setText(slot0_1.award:Find("Text"), slot3_1:getConfig("desc"))
	setActive(slot0_1.award:Find("mask/IconTpl/mask"), slot6 == 2)
	setActive(slot0_1.award:Find("doing"), slot6 == 0)
	setActive(slot0_1.award:Find("get"), slot6 == 1)
	setActive(slot0_1.award:Find("got"), slot6 == 2)

	if slot2_1 then
		slot9 = slot0_1.award

		onButton(slot0_1, slot9:Find("get"), function ()
			local slot0
			slot0 = slot0_1

			slot0:emit(ClueBookMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
				slot1_1
			}, function (slot0)
				if slot0 then
					slot2_1()
				end
			end)
		end, SFX_PANEL)
	else
		slot9 = slot0_1.award

		onButton(slot0_1, slot9:Find("get"), function ()
			local slot0, slot3, slot6, slot7_2
			slot0 = {}
			slot3 = getProxy(PlayerProxy):getRawData()
			slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot3_1:getConfig("award_display"))

			if slot6 then
				table.insert(slot0, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot7_2,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot0, function ()
				slot0_1:emit(ClueBookMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
					slot1_1
				})
			end)
		end, SFX_PANEL)
	end
end

slot0_0.ShowSitePage = function(slot0_1)
	local slot1
	slot1 = UIItemList.New(slot0_1.sitePage:Find("left/Viewport/Content"), slot0_1.sitePage:Find("left/Viewport/Content/pageTg"))

	slot1:make(function (slot0, slot1_2, slot2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.clueSite[slot1_2 + 1]
			slot4_2 = tonumber(slot2_0[slot3_2[1]].task_id)
			slot5 = slot0_1.taskProxy:getTaskVO(slot4_2):getTaskStatus()

			setText(slot2:Find("Text"), "PAGE  " .. string.format("%02d", slot1_2 + 1))
			setText(slot2:Find("selected/Text"), "PAGE  " .. string.format("%02d", slot1_2 + 1))
			setActive(slot2:Find("Text"), slot0_1.contextData.indexInfo.subPageSiteIndex ~= slot1_2 + 1)
			setActive(slot2:Find("selected"), slot0_1.contextData.indexInfo.subPageSiteIndex == slot1_2 + 1)
			setActive(slot2:Find("completed"), slot5 == 2)
			setActive(slot2:Find("tip"), slot5 == 1)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.contextData.indexInfo.subPageSiteIndex = slot1_2 + 1

					for slot4 = 1, #slot0_1.clueSite do
						setActive(slot0_1.sitePage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("Text"), slot0_1.contextData.indexInfo.subPageSiteIndex ~= slot4)
						setActive(slot0_1.sitePage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("selected"), slot0_1.contextData.indexInfo.subPageSiteIndex == slot4)
					end

					for slot4 = 1, 3 do
						slot0_1:SetClueGroup(slot3_2[slot4], slot0_1.sitePage:Find("right/Viewport/Content/siteGroup" .. slot4))
					end

					slot0_1:SetAward(slot4_2)
				end
			end, SFX_PANEL)

			if slot0_1.contextData.indexInfo.subPageSiteIndex == slot1_2 + 1 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot1:align(#slot0_1.clueSite)
end

slot0_0.ShowCharaPage = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot2 = slot0_1.charaPage
	slot3 = slot0_1.charaPage
	slot1 = UIItemList.New(slot2:Find("left/Viewport/Content"), slot3:Find("left/Viewport/Content/pageTg"))

	slot1:make(function (slot0, slot1_2, slot2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.clueChara[slot1_2 + 1][1]
			slot4_2 = tonumber(slot2_0[slot3_2].task_id)
			slot5 = slot0_1.taskProxy:getTaskVO(slot4_2):getTaskStatus()

			if slot0_1:GetGroupClueCompleteCount(slot3_2) == 0 then
				setText(slot2:Find("Text"), "？？？")
				setText(slot2:Find("selected/Text"), "？？？")
			else
				setText(slot2:Find("Text"), slot2_0[slot3_2].title)
				setText(slot2:Find("selected/Text"), slot2_0[slot3_2].title)
			end

			setActive(slot2:Find("Text"), slot0_1.contextData.indexInfo.subPageCharaIndex ~= slot1_2 + 1)
			setActive(slot2:Find("selected"), slot0_1.contextData.indexInfo.subPageCharaIndex == slot1_2 + 1)
			setActive(slot2:Find("Text/completed"), slot5 == 2)
			setActive(slot2:Find("selected/Text/completed"), slot5 == 2)
			setActive(slot2:Find("tip"), slot5 == 1)
			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.contextData.indexInfo.subPageCharaIndex = slot1_2 + 1

					for slot4 = 1, #slot0_1.clueChara do
						setActive(slot0_1.charaPage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("Text"), slot0_1.contextData.indexInfo.subPageCharaIndex ~= slot4)
						setActive(slot0_1.charaPage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("selected"), slot0_1.contextData.indexInfo.subPageCharaIndex == slot4)
					end

					slot0_1:SetClueGroup(slot3_2, slot0_1.charaPage:Find("right"))
					slot0_1:SetAward(slot4_2)
				end
			end, SFX_PANEL)

			if slot0_1.contextData.indexInfo.subPageCharaIndex == slot1_2 + 1 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot1:align(#slot0_1.clueChara)

	slot4 = slot0_1.charaPage

	onScroll(slot0_1, slot4:Find("left"), function (slot0)
		setActive(slot0_1.charaPage:Find("triangle"), slot0.y > 0.01)
	end)
end

slot0_0.GetGroupClueCompleteCount = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1_0.get_id_list_by_group[slot1]
	slot3 = {
		slot1_0[slot2[1]],
		slot1_0[slot2[2]],
		slot1_0[slot2[3]]
	}
	slot4 = 0

	for slot8 = 1, 3 do
		if slot0.taskProxy:getFinishTaskById(tonumber(slot3[slot8].task_id)) then
			slot4 = slot4 + 1
		end
	end

	return slot4
end

slot0_0.ShowEndingPage = function(slot0_1)
	local slot1
	slot1 = UIItemList.New(slot0_1.endingPage:Find("left/Viewport/Content"), slot0_1.endingPage:Find("left/Viewport/Content/pageTg"))

	slot1:make(function (slot0, slot1_2, slot2)
		local slot5, slot6, slot7, slot15
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot0_1.clueEnding[slot1_2 + 1][1]
			slot4_2 = slot0_1.clueEnding[slot1_2 + 1][2]
			slot5 = slot0_1.taskProxy:getTaskVO(slot4_2):getTaskStatus()

			setText(slot2:Find("Text"), slot3_0[slot3_2[#slot3_2]].title2)
			setText(slot2:Find("selected/Text"), slot3_0[slot3_2[#slot3_2]].title2)
			setActive(slot2:Find("Text"), slot0_1.contextData.indexInfo.subPageEndingIndex ~= slot1_2 + 1)
			setActive(slot2:Find("selected"), slot0_1.contextData.indexInfo.subPageEndingIndex == slot1_2 + 1)
			setActive(slot2:Find("Text/completed"), slot5 == 2)
			setActive(slot2:Find("selected/Text/completed"), slot5 == 2)

			slot6 = false

			if slot5 == 1 then
				slot6 = true
			else
				slot7 = true

				for slot11 = 1, #slot3_2 do
					slot15 = slot0_1.taskProxy:getTaskVO(tonumber(slot3_0[slot3_2[slot11]].task_id)):getTaskStatus()

					if slot15 == 1 and slot7 then
						slot6 = true
					end

					if slot15 ~= 2 then
						slot7 = false
					end
				end
			end

			setActive(slot2:Find("tip"), slot6)
			onToggle(slot0_1, slot2, function (slot0)
				local slot1, slot10
				if slot0 then
					slot0_1.contextData.indexInfo.subPageEndingIndex = slot1_2 + 1

					for slot4 = 1, #slot0_1.clueEnding do
						local slot5_3
						setActive(slot0_1.endingPage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("Text"), slot0_1.contextData.indexInfo.subPageEndingIndex ~= slot4)

						slot5_3 = setActive

						slot5_3(slot0_1.endingPage:Find("left/Viewport/Content"):GetChild(slot4 - 1):Find("selected"), slot0_1.contextData.indexInfo.subPageEndingIndex == slot4)
					end

					table.sort(slot3_2, function (slot0, slot1)
						return slot3_0[slot0].unlock_pre < slot3_0[slot1].unlock_pre
					end)

					slot1 = true

					for slot5_3 = 1, #slot3_2 do
						local slot7_3, slot9_3
						slot7_3 = slot3_0[slot3_2[slot5_3]]
						slot9_3 = slot0_1.taskProxy:getTaskVO(tonumber(slot7_3.task_id)):getTaskStatus()

						setActive(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/icon"), slot1)
						setActive(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/selected"), slot0_1.endingIndex == slot5_3)
						setActive(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/lock"), not slot1)
						setActive(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/tip"), slot9_3 == 1 and slot1)

						slot0_1.endingPage:Find("right/ending" .. slot5_3):GetComponent(typeof(CanvasGroup)).alpha = slot1 and 1 or 0.8

						if slot1 then
							setText(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/title"), slot7_3.title)
							onToggle(slot0_1, slot0_1.endingPage:Find("right/ending" .. slot5_3), function (slot0)
								local slot3
								if slot0 then
									local slot1_4, slot2_4
									slot0_1.endingIndex = slot5_3

									for slot4 = 1, #slot3_2 do
										setActive(slot0_1.endingPage:Find("right/ending" .. slot4 .. "/selected"), slot4 == slot0_1.endingIndex)
									end

									slot1_4 = slot7_3.clue
									slot2_4 = slot7_3.locate

									setText(slot0_1.endingPage:Find("middle/titleBg/Text"), slot7_3.title2)
									setText(slot0_1.endingPage:Find("middle/endingDetail/Viewport/Content/detail"), slot7_3.desc)
									onScroll(slot0_1, slot0_1.endingPage:Find("middle/endingDetail"), function (slot0)
										setActive(slot0_1.endingPage:Find("middle/triangle"), slot0.y > 0.01)
									end)
									setActive(slot0_1.endingPage:Find("right/combine"), slot9_3 == 1)
									onButton(slot0_1, slot0_1.endingPage:Find("right/combine"), function ()
										slot0_1:emit(ClueBookMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
											tonumber(slot7_3.task_id)
										})
									end, SFX_PANEL)
									setActive(slot0_1.endingPage:Find("middle/cluePanel"), slot9_3 ~= 2)

									if slot9_3 ~= 2 then
										slot3 = UIItemList.New(slot0_1.endingPage:Find("middle/cluePanel"), slot0_1.endingPage:Find("middle/cluePanel/clueGroup"))

										slot3:make(function (slot0, slot1_5, slot2)
											local slot4, slot5, slot6, slot7, slot8, slot9, slot11
											if slot0 == UIItemList.EventUpdate then
												local slot3_5
												slot3_5 = slot1_4[slot1_5 + 1]
												slot4 = slot2_4[slot1_5 + 1][1]
												slot5 = slot2_4[slot1_5 + 1][2]
												slot6 = slot2_4[slot1_5 + 1][3]

												if slot7_3.type == 1 then
													slot7 = slot2_0[slot3_5]

													for slot11 = 1, 4 do
														setActive(slot2:Find("" .. slot11), slot4 == slot11)
													end

													setActive(slot2:Find("ending"), false)

													slot8 = slot2:GetChild(slot4 - 1)
													slot9 = slot0_1:GetGroupClueCompleteCount(slot3_5)
													slot8:GetComponent(typeof(CanvasGroup)).alpha = slot9 == 0 and 0.4 or 1

													if slot9 == 0 then
														setText(slot8:Find("name/Text"), "？？？")
													else
														setText(slot8:Find("name/Text"), slot7.title)
													end

													setText(slot8:Find("progress"), slot9 .. "/3")
													setActive(slot8:Find("progress"), slot9 == 1 or slot9 == 2)
													setActive(slot8:Find("complete"), slot9 == 3)
													onButton(slot0_1, slot2, function ()
														slot0_1:emit(ClueBookMediator.OPEN_SINGLE_CLUE_GROUP, slot3_5)
													end, SFX_PANEL)
												else
													slot11 = "ending/name"

													setText(slot2:Find(slot11), slot3_0[slot3_5].title2)

													for slot11 = 1, 4 do
														setActive(slot2:Find("" .. slot11), false)
													end

													slot11 = "ending"

													setActive(slot2:Find(slot11), true)

													for slot11 = 1, 3 do
														setActive(slot2:Find("ending/icon" .. slot11), slot1_5 + 1 == slot11)
													end

													onButton(slot0_1, slot2, function ()
														triggerToggle(slot0_1.endingPage:Find("right/ending" .. slot1_5 + 1), true)
													end, SFX_PANEL)
												end

												slot2.anchoredPosition = Vector2(slot5[1], slot5[2])
												slot2.localScale = Vector3(slot6, slot6, 1)
											end
										end)
										slot3:align(#slot1_4)
									end
								end
							end, SFX_PANEL)
						else
							slot10 = "64646a"

							if slot5_3 == #slot3_2 then
								slot10 = "6683cf"
							end

							setText(slot0_1.endingPage:Find("right/ending" .. slot5_3 .. "/title"), "<color=#" .. slot10 .. ">" .. slot7_3.title .. "</color>")
							removeOnToggle(slot0_1.endingPage:Find("right/ending" .. slot5_3))
						end

						if slot9_3 ~= 2 then
							slot1 = false
						end
					end

					triggerToggle(slot0_1.endingPage:Find("right/ending" .. slot0_1.endingIndex), true)
					slot0_1:SetAward(slot4_2)
				end
			end, SFX_PANEL)

			if slot0_1.contextData.indexInfo.subPageEndingIndex == slot1_2 + 1 then
				triggerToggle(slot2, true)
			end
		end
	end)
	slot1:align(#slot0_1.clueEnding)
end

slot0_0.ShowStoryPage = function(slot0_1)
	local slot4, slot5, slot6, slot7, slot9, slot13, slot1_1
	slot1_1 = function()
		setText(slot0_1.storyPage:Find("pageIndex/Text"), slot0_1.storyIndex .. "/2")
		setActive(slot0_1.storyPage:Find("leftBtn"), slot0_1.storyIndex == 2)
		setActive(slot0_1.storyPage:Find("rightBtn"), slot0_1.storyIndex == 1)
		setActive(slot0_1.storyPage:Find("subPages/page1"), slot0_1.storyIndex == 1)
		setActive(slot0_1.storyPage:Find("subPages/page2"), slot0_1.storyIndex == 2)
	end

	slot1_1()

	slot4 = slot0_1.storyPage

	onButton(slot0_1, slot4:Find("leftBtn"), function ()
		slot0_1.storyIndex = 1

		slot1_1()
	end, SFX_PANEL)

	slot4 = slot0_1.storyPage

	slot5 = function()
		slot0_1.storyIndex = 2

		slot1_1()
	end

	onButton(slot0_1, slot4:Find("rightBtn"), slot5, SFX_PANEL)

	for slot5 = 1, #slot0_1.story do
		local slot10_1, slot11_1
		slot6 = nil
		slot6 = (slot5 > 5 or slot0_1.storyPage:Find("subPages/page1"):GetChild(slot5 - 1)) and slot0_1.storyPage:Find("subPages/page2"):GetChild(slot5 - 6)
		slot7 = slot0_1.story[slot5]
		slot9 = slot7[2]
		slot10_1 = slot7[3]
		slot11_1 = slot7[4]
		slot13 = slot0_1.taskProxy:getTaskVO(slot10_1):getTaskStatus()

		if slot7[1] == 1 then
			setText(slot6:Find("lock/Text"), i18n("clue_lock_tip1"))
		else
			setText(slot6:Find("lock/Text"), i18n("clue_lock_tip2", slot3_0[slot9].title))
		end

		setActive(slot6:Find("lock"), slot13 == 0)
		setActive(slot6:Find("canGet"), slot13 == 1)

		slot6:GetComponent(typeof(CanvasGroup)).alpha = slot13 == 0 and 0.4 or 1

		if slot13 == 1 then
			onButton(slot0_1, slot6, function ()
				local slot0
				slot0 = slot0_1

				slot0:emit(ClueBookMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
					slot10_1
				}, function (slot0)
					if slot0 then
						pg.NewStoryMgr.GetInstance():Play(slot11_1)
					end
				end)
			end, SFX_PANEL)
		elseif slot13 == 2 then
			onButton(slot0_1, slot6, function ()
				pg.NewStoryMgr.GetInstance():Play(slot11_1, nil, true)
			end, SFX_PANEL)
		else
			removeOnButton(slot6)
		end
	end

	slot0_1:SetAward(slot0_1.storyTaskId, function ()
		pg.NewStoryMgr.GetInstance():Play(slot0_1.afterStory)
	end)
end

slot0_0.OpenChapter = function(slot0, slot1)
	slot0:emit(ClueBookMediator.OPEN_CLUE_JUMP, slot1)
end

slot0_0.willExit = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	slot0:StopBgm()
	slot0:closeView()
end

slot0_0.ShouldShowTip = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot13, slot16, slot24
	slot2 = getProxy(TaskProxy)
	slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.Valleyhospital_ACT_ID):getConfig("config_client")
	slot4 = slot3.clue_site
	slot5 = slot3.clue_chara
	slot6 = slot3.clue_ending
	slot7 = slot3.story
	slot8 = slot3.storyTaskId

	if not slot0 or slot0 == 1 then
		for slot12 = 1, #slot4 do
			if slot2:getTaskVO(tonumber(slot2_0[slot4[slot12][1]].task_id)):getTaskStatus() == 1 then
				return true
			end
		end
	end

	if not slot0 or slot0 == 2 then
		for slot12 = 1, #slot5 do
			if slot2:getTaskVO(tonumber(slot2_0[slot5[slot12][1]].task_id)):getTaskStatus() == 1 then
				return true
			end
		end
	end

	if not slot0 or slot0 == 3 then
		for slot12 = 1, #slot6 do
			slot13 = slot6[slot12][1]

			if slot2:getTaskVO(slot6[slot12][2]):getTaskStatus() == 1 then
				return true
			end

			slot16 = true

			for slot20 = 1, #slot13 do
				slot24 = slot2:getTaskVO(tonumber(slot3_0[slot13[slot20]].task_id)):getTaskStatus()

				if slot24 == 1 and slot16 then
					return true
				end

				if slot24 ~= 2 then
					slot16 = false
				end
			end
		end
	end

	if not slot0 or slot0 == 4 then
		if slot2:getTaskVO(slot8):getTaskStatus() == 1 then
			return true
		end

		for slot13 = 1, #slot7 do
			if slot2:getTaskVO(slot7[slot13][3]):getTaskStatus() == 1 then
				return true
			end
		end
	end

	return false
end

return slot0_0
