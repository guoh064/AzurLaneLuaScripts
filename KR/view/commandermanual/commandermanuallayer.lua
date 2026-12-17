local slot0_0
slot0_0 = class("CommanderManualLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "CommanderManualUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"weaponframes",
		"shiptype",
		"ui/iconcolorful",
		"ui/MsgBox"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/top/CommonTitleAndBack/back_btn")
	slot0.helpBtn = slot0._tf:Find("blur_panel/top/helpBtn")
	slot0.taskBtn = slot0._tf:Find("blur_panel/panel/pageBtns/taskBtn")
	slot0.techBtn = slot0._tf:Find("blur_panel/panel/pageBtns/techBtn")
	slot1 = slot0._tf
	slot0.guideBtn = slot1:Find("blur_panel/panel/pageBtns/guideBtn")
	slot0.topBtns = {
		slot0.taskBtn,
		slot0.techBtn,
		slot0.guideBtn
	}
	slot0.pages = slot0._tf:Find("blur_panel/panel/pages")
	slot0.taskPage = slot0._tf:Find("blur_panel/panel/pages/taskPage")
	slot0.techPage = slot0._tf:Find("blur_panel/panel/pages/techPage")
	slot0.guidePage = slot0._tf:Find("blur_panel/panel/pages/guidePage")
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.pageBg = slot0._tf:Find("blur_panel/panel/mask/pageBg")

	slot0:OverlayPanel(slot0.blurPanel, {
		pbList = {
			slot0.pageBg
		}
	})
	setText(slot0._tf:Find("blur_panel/top/CommonTitleAndBack/title"), i18n("handbook_name"))
	setText(slot0._tf:Find("blur_panel/top/CommonTitleAndBack/title/en"), "HANDBOOK")
	setText(slot0.taskPage:Find("page/scroll/Viewport/Content/tpl/normal/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.taskPage:Find("page/scroll/Viewport/Content/tpl/normal/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.taskPage:Find("page/scroll/Viewport/Content/tpl/normal/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.taskPage:Find("page/ptPanel/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.taskPage:Find("page/ptPanel/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.taskPage:Find("page/ptPanel/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.techPage:Find("page/scroll/Viewport/Content/tpl/normal/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.techPage:Find("page/scroll/Viewport/Content/tpl/normal/lock_btn/Text"), i18n("handbook_process"))
	setText(slot0.techPage:Find("page/scroll/Viewport/Content/tpl/normal/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.techPage:Find("page/scroll/Viewport/Content/tpl/normal/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.techPage:Find("page/ptPanel/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.techPage:Find("page/ptPanel/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.techPage:Find("page/ptPanel/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/normal/content/descBg/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/normal/content/descBg/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/normal/content/descBg/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/fold/descBg/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/fold/descBg/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.guidePage:Find("page/scroll/Viewport/Content/tpl/fold/descBg/got_btn/Text"), i18n("handbook_finished"))
	setText(slot0.guidePage:Find("page/ptPanel/go_btn/Text"), i18n("handbook_process"))
	setText(slot0.guidePage:Find("page/ptPanel/get_btn/Text"), i18n("handbook_claim"))
	setText(slot0.guidePage:Find("page/ptPanel/got_btn/Text"), i18n("handbook_finished"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.handbook_gametip.tip
		})
	end, SFX_PANEL)
	slot0_1:InitData()
	slot0_1:RefreshAll()
end

slot0_0.InitData = function(slot0)
	slot0.commanderManualProxy = getProxy(CommanderManualProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskPages = slot0.commanderManualProxy:GetPagesByType(1)
	slot0.guidePages = slot0.commanderManualProxy:GetPagesByType(2)
	slot0.topTaskCfg = pg.tutorial_handbook[CommanderManualProxy.TOP_PAGE_TASK]
	slot0.topTechCfg = pg.tutorial_handbook[CommanderManualProxy.TOP_PAGE_TECH]
	slot0.topGuideCfg = pg.tutorial_handbook[CommanderManualProxy.TOP_PAGE_GUIDE]

	slot0:UpdateTechActivity()
end

slot0_0.UpdateTechActivity = function(slot0)
	local slot1
	slot0.techActivity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FRESH_TEC_CATCHUP)

	if not slot0.techActivity or slot0.techActivity:isEnd() then
		return
	end

	slot1 = slot0.techActivity
	slot0.allTechPhase = #slot1:getConfig("config_data")[3] + 1

	if slot1.data1 == 0 then
		slot0.phaseId = "ready"
	else
		slot0.phaseId = slot1.data1

		if slot0.phaseId == 1 and slot1.data2 < 1 then
			slot0.phaseId = 0
		end
	end

	slot0.techFinishTaskId = slot0.phaseId ~= "ready" and slot1:getConfig("config_data")[3][math.max(1, slot0.phaseId)][2] or nil
	slot0.finishPhaseDic = {}

	for slot6, slot7 in ipairs(slot1.data1_list) do
		slot0.finishPhaseDic[slot7] = true
	end

	slot0.finishPhaseDic[0] = slot0.finishPhaseDic[1]
	slot0.finishPhaseDic[1] = slot1.data2 == 1 and slot1.data1 ~= 1
end

slot0_0.RefreshAll = function(slot0_1)
	local slot4, slot5, slot6, slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1.commanderManualProxy:IsTopUnlock(CommanderManualProxy.TOP_PAGE_TASK)
	slot2_1 = slot0_1.commanderManualProxy:IsTopUnlock(CommanderManualProxy.TOP_PAGE_TECH)
	slot3_1 = slot0_1.commanderManualProxy:IsTopUnlock(CommanderManualProxy.TOP_PAGE_GUIDE)

	setActive(slot0_1.taskBtn, not slot0_1.commanderManualProxy:IsTopPageComplete(1))

	slot4, slot5 = TechnologyConst.isTecActOn()

	setActive(slot0_1.techBtn, slot4)
	setActive(slot0_1.taskBtn:Find("Text/lock"), not slot1_1)
	setActive(slot0_1.techBtn:Find("Text/lock"), not slot2_1)
	setActive(slot0_1.guideBtn:Find("Text/lock"), not slot3_1)
	setText(slot0_1.taskBtn:Find("Text"), slot1_1 and slot0_1.topTaskCfg.name or slot0_1.topTaskCfg.lock_name)
	setText(slot0_1.techBtn:Find("Text"), slot2_1 and slot0_1.topTechCfg.name or slot0_1.topTechCfg.lock_name)
	setText(slot0_1.guideBtn:Find("Text"), slot3_1 and slot0_1.topGuideCfg.name or slot0_1.topGuideCfg.lock_name)
	setText(slot0_1.taskBtn:Find("select/Text"), slot0_1.topTaskCfg.name)
	setText(slot0_1.techBtn:Find("select/Text"), slot0_1.topTechCfg.name)
	setText(slot0_1.guideBtn:Find("select/Text"), slot0_1.topGuideCfg.name)
	setText(slot0_1.taskBtn:Find("select/en"), slot0_1.topTaskCfg.eng_name)
	setText(slot0_1.techBtn:Find("select/en"), slot0_1.topTechCfg.eng_name)
	setText(slot0_1.guideBtn:Find("select/en"), slot0_1.topGuideCfg.eng_name)
	setActive(slot0_1.taskBtn:Find("tip"), slot0_1.commanderManualProxy:ShouldShowTipByType(1))
	setActive(slot0_1.techBtn:Find("tip"), slot5)
	setActive(slot0_1.guideBtn:Find("tip"), slot0_1.commanderManualProxy:ShouldShowTipByType(2))

	slot0_1.hasRefreshed = false

	onButton(slot0_1, slot0_1.taskBtn, function ()
		local slot0
		if slot0_1.contextData.topIndex ~= 1 or not slot0_1.hasRefreshed then
			if slot1_1 then
				slot0_1.contextData.topIndex = 1

				if slot0_1.hasRefreshed then
					slot0_1.contextData.currentPageId = nil
				end

				slot0_1:SetPagesActive(1)
				slot0_1:ShowTaskPage()

				for slot3, slot4 in ipairs(slot0_1.topBtns) do
					setActive(slot4:Find("select"), slot4 == slot0_1.taskBtn)
				end
			else
				slot0 = slot0_1.commanderManualProxy:GetLockTip(CommanderManualProxy.TOP_PAGE_TASK)

				if slot0 and slot0 ~= "" then
					pg.TipsMgr.GetInstance():ShowTips(slot0)
				end
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.techBtn, function ()
		local slot0
		if slot0_1.contextData.topIndex ~= 2 or not slot0_1.hasRefreshed then
			if slot2_1 then
				slot0_1.contextData.topIndex = 2

				if slot0_1.hasRefreshed then
					slot0_1.contextData.currentPageId = nil
				end

				slot0_1:SetPagesActive(2)
				slot0_1:ShowTechPage()

				for slot3, slot4 in ipairs(slot0_1.topBtns) do
					setActive(slot4:Find("select"), slot4 == slot0_1.techBtn)
				end
			else
				slot0 = slot0_1.commanderManualProxy:GetLockTip(CommanderManualProxy.TOP_PAGE_TECH)

				if slot0 and slot0 ~= "" then
					pg.TipsMgr.GetInstance():ShowTips(slot0)
				end
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.guideBtn, function ()
		local slot0
		if slot0_1.contextData.topIndex ~= 3 or not slot0_1.hasRefreshed then
			if slot3_1 then
				slot0_1.contextData.topIndex = 3

				if slot0_1.hasRefreshed then
					slot0_1.contextData.currentPageId = nil
				end

				slot0_1:SetPagesActive(3)
				slot0_1:ShowGuidePage()

				for slot3, slot4 in ipairs(slot0_1.topBtns) do
					setActive(slot4:Find("select"), slot4 == slot0_1.guideBtn)
				end
			else
				slot0 = slot0_1.commanderManualProxy:GetLockTip(CommanderManualProxy.TOP_PAGE_GUIDE)

				if slot0 and slot0 ~= "" then
					pg.TipsMgr.GetInstance():ShowTips(slot0)
				end
			end
		end
	end, SFX_PANEL)

	if slot0_1.contextData.topIndex then
		triggerButton(slot0_1.topBtns[slot0_1.contextData.topIndex])

		slot0_1.hasRefreshed = true
	else
		slot6 = false

		for slot10, slot11 in ipairs(slot0_1.topBtns) do
			if isActive(slot11) and not isActive(slot11:Find("Text/lock")) and isActive(slot11:Find("tip")) then
				triggerButton(slot11)

				slot6 = true
				slot0_1.hasRefreshed = true

				break
			end
		end

		if not slot6 then
			for slot10, slot11 in ipairs(slot0_1.topBtns) do
				if isActive(slot11) and not isActive(slot11:Find("Text/lock")) then
					triggerButton(slot11)

					slot0_1.hasRefreshed = true

					break
				end
			end
		end
	end
end

slot0_0.SetPagesActive = function(slot0, slot1)
	for slot5 = 1, slot0.pages.childCount do
		setActive(slot0.pages:GetChild(slot5 - 1), slot5 == slot1)
	end
end

slot0_0.ShowTaskPage = function(slot0_1)
	local slot1, slot6, slot2_1, slot3_1
	if not slot0_1.taskItemAnimTime then
		slot0_1.taskItemAnimTime = {}
	end

	slot1 = UIItemList.New(slot0_1.taskPage:Find("subPageScroll/Viewport/Content"), slot0_1.taskPage:Find("subPageScroll/Viewport/Content/subPageBtn"))
	slot2_1 = UIItemList.New(slot0_1.taskPage:Find("page/scroll/Viewport/Content"), slot0_1.taskPage:Find("page/scroll/Viewport/Content/tpl"))
	slot3_1 = false

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.taskPages[slot1_2 + 1]

			setActive(slot2:Find("name/lock"), not slot3_2.isUnlock)
			setActive(slot2:Find("tip"), slot3_2:ShouldShowTip())
			setText(slot2:Find("name"), slot3_2.isUnlock and slot3_2:getConfig("name") or slot3_2:getConfig("lock_name"))
			setText(slot2:Find("name/en"), slot3_2:getConfig("eng_name"))
			setText(slot2:Find("select/name"), slot3_2:getConfig("name"))
			setText(slot2:Find("select/name/en"), slot3_2:getConfig("eng_name"))

			slot2:GetComponent(typeof(CanvasGroup)).alpha = slot3_2.isUnlock and 1 or 0.5

			onButton(slot0_1, slot2, function ()
				local slot0, slot3
				if slot3_2.isUnlock then
					slot0_1.contextData.currentPageId = slot3_2.id
					slot3 = "subPageScroll/Viewport/Content"

					for slot3 = 1, slot0_1.taskPage:Find(slot3).childCount do
						setActive(slot0_1.taskPage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("select"), slot3 == slot1_2 + 1)
						setActive(slot0_1.taskPage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("name"), slot3 ~= slot1_2 + 1)

						slot0_1.taskPage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("tip").anchoredPosition = Vector2(slot3 == slot1_2 + 1 and -34.295 or 18, -2)
					end

					slot3_2:SortTaskIdList()
					slot2_1:make(function (slot0, slot1, slot2)
						local slot3, slot4, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14
						if slot0 == UIItemList.EventUpdate then
							local slot5_4
							slot3 = slot3_2.taskIdList[slot1 + 1]
							slot4 = pg.task_data_template[slot3]
							slot5_4 = slot0_1.taskProxy:getTaskById(slot3)

							setText(slot2:Find("normal/number"), string.format("NO.%02d", slot1 + 1))
							setText(slot2:Find("normal/desc"), slot4.desc)

							slot6 = slot2:Find("normal/awards")

							slot0_1:updateTaskAwards(slot4.award_display, slot6, slot6:GetChild(0))

							slot8 = slot4.target_num
							slot9 = slot2:Find("normal/go_btn")
							slot10 = slot2:Find("normal/get_btn")
							slot11 = slot2:Find("normal/got_btn")
							slot12 = slot2:Find("normal")
							slot13 = slot2:Find("lock")

							if slot5_4 then
								slot14 = math.min(slot5_4:getProgress(), slot8)

								setText(slot2:Find("normal/progress"), slot14 .. "/" .. slot8)
								setSlider(slot2:Find("normal/slider"), 0, slot8, slot14)

								if slot5_4:getTaskStatus() == 0 then
									setActive(slot9, true)
									setActive(slot10, false)
									setActive(slot11, false)
								elseif slot5_4:getTaskStatus() == 1 then
									setActive(slot9, false)
									setActive(slot10, true)
									setActive(slot11, false)
								elseif slot5_4:getTaskStatus() == 2 then
									setActive(slot9, false)
									setActive(slot10, false)
									setActive(slot11, true)
								end

								onButton(slot0_1, slot9, function ()
									slot0_1:emit(CommanderManualMediator.ON_TASK_GO, slot5_4)
								end, SFX_PANEL)
								onButton(slot0_1, slot10, function ()
									slot0_1:TaskAwardsCheckAndSubmit(slot5_4)
								end, SFX_PANEL)
								setActive(slot12, true)
								setActive(slot13, false)
							elseif slot3_2:IsTaskComplete(slot3) then
								setText(slot2:Find("normal/progress"), slot8 .. "/" .. slot8)
								setSlider(slot2:Find("normal/slider"), 0, slot8, slot8)
								setActive(slot9, false)
								setActive(slot10, false)
								setActive(slot11, true)
								setActive(slot12, true)
								setActive(slot13, false)
							else
								setText(slot2:Find("lock/lockBg/Text"), slot3_2:GetTaskLockTip(slot3))
								setActive(slot12, false)
								setActive(slot13, true)
							end

							if not slot0_1.taskItemAnimTime[slot3] or Time.realtimeSinceStartup - slot0_1.taskItemAnimTime[slot3] > 1 then
								slot2:GetComponent(typeof(Animation)):Play("anim_CommanderManualUI_tpl_update")

								slot0_1.taskItemAnimTime[slot3] = Time.realtimeSinceStartup
							end
						end
					end)
					slot2_1:align(#slot3_2.taskIdList)
					scrollTo(slot0_1.taskPage:Find("page/scroll"), 0, 1)
					slot0_1:SetPtPanel(slot0_1.taskPage:Find("page/ptPanel"), slot3_2)
				else
					slot0 = slot3_2:GetLockTip()

					if slot0 and slot0 ~= "" then
						pg.TipsMgr.GetInstance():ShowTips(slot0)
					end
				end
			end, SFX_PANEL)

			if slot0_1.contextData.currentPageId == slot3_2.id then
				slot3_1 = true

				triggerButton(slot2)
			end

			if not slot0_1.contextData.currentPageId and slot3_2.isUnlock and isActive(slot2:Find("tip")) then
				slot3_1 = true
				slot0_1.contextData.currentPageId = slot3_2.id

				triggerButton(slot2)
			end
		end
	end)
	slot1:align(#slot0_1.taskPages)

	if not slot3_1 then
		for slot7 = #slot0_1.taskPages, 1, -1 do
			if slot0_1.taskPages[slot7].isUnlock then
				triggerButton(slot0_1.taskPage:Find("subPageScroll/Viewport/Content"):GetChild(slot7 - 1))

				break
			end
		end
	end

	slot0_1:ShowBottomTip(slot0_1.taskPage, 1)

	slot6 = slot0_1.taskPage

	onScroll(slot0_1, slot6:Find("subPageScroll"), function (slot0)
		slot0_1:ShowBottomTip(slot0_1.taskPage, slot0.y)
	end)
end

slot0_0.ShowGuidePage = function(slot0_1)
	local slot1, slot6, slot2_1, slot3_1
	slot1 = UIItemList.New(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"), slot0_1.guidePage:Find("subPageScroll/Viewport/Content/subPageBtn"))
	slot2_1 = UIItemList.New(slot0_1.guidePage:Find("page/scroll/Viewport/Content"), slot0_1.guidePage:Find("page/scroll/Viewport/Content/tpl"))
	slot3_1 = false

	slot1:make(function (slot0, slot1_2, slot2)
		local slot4, slot5, slot6, slot9
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.guidePages[slot1_2 + 1]
			slot4 = slot3_2:getConfig("name")
			slot5 = slot3_2:getConfig("lock_name")

			setActive(slot2:Find("lock0/lock"), not slot3_2.isUnlock)
			setActive(slot2:Find("tip"), slot3_2:ShouldShowTip())

			slot6 = slot2:Find("mask/name"):GetComponent("ScrollText")

			slot6:SetText(slot3_2.isUnlock and slot4 or slot5 or "")

			slot9 = slot3_2

			setText(slot2:Find("en"), slot3_2.getConfig(slot9, "eng_name"))
			slot2:Find("select/mask/name"):GetComponent("ScrollText"):SetText(tostring(slot4 or ""))
			setText(slot2:Find("select/en"), slot3_2:getConfig("eng_name"))

			slot2:GetComponent(typeof(CanvasGroup)).alpha = slot3_2.isUnlock and 1 or 0.5

			onButton(slot0_1, slot2, function ()
				local slot0, slot3
				if slot3_2.isUnlock then
					slot0_1.contextData.currentPageId = slot3_2.id
					slot3 = "subPageScroll/Viewport/Content"

					for slot3 = 1, slot0_1.guidePage:Find(slot3).childCount do
						setActive(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("select"), slot3 == slot1_2 + 1)
						setActive(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("lock0"), slot3 ~= slot1_2 + 1)
						setActive(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("mask"), slot3 ~= slot1_2 + 1)
						setActive(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("en"), slot3 ~= slot1_2 + 1)

						slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(slot3 - 1):Find("tip").anchoredPosition = Vector2(slot3 == slot1_2 + 1 and -34.295 or 18, -2)
					end

					slot3_2:SortTaskIdList()
					slot2_1:make(function (slot0, slot1, slot2)
						local slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot14
						if slot0 == UIItemList.EventUpdate then
							local slot5_4, slot12_4, slot13_4, slot15_4, slot16_4
							slot3 = slot3_2.taskIdList[slot1 + 1]
							slot4 = pg.task_data_template[slot3]
							slot5_4 = slot0_1.taskProxy:getTaskById(slot3)

							setText(slot2:Find("normal/number"), string.format("NO.%02d", slot1 + 1))
							setText(slot2:Find("normal/name"), slot4.name)
							setText(slot2:Find("normal/content/descBg/desc"), slot4.desc)
							LoadImageSpriteAsync(slot4.tutorial_handbook_pic, "", slot2:Find("normal/content/picture"))
							setText(slot2:Find("fold/number"), string.format("NO.%02d", slot1 + 1))
							setText(slot2:Find("fold/name"), slot4.name)
							setText(slot2:Find("fold/descBg/desc"), slot4.desc)

							slot6 = slot2:Find("normal/content/descBg/go_btn")
							slot7 = slot2:Find("normal/content/descBg/get_btn")
							slot8 = slot2:Find("normal/content/descBg/got_btn")
							slot9 = slot2:Find("fold/descBg/go_btn")
							slot10 = slot2:Find("fold/descBg/get_btn")
							slot11 = slot2:Find("fold/descBg/got_btn")
							slot12_4 = slot2:Find("normal")
							slot13_4 = slot2:Find("fold")
							slot14 = slot2:Find("lock")
							slot15_4 = slot2:GetComponent(typeof(Animation))
							slot16_4 = slot2:GetComponent(typeof(DftAniEvent))

							if slot5_4 then
								if slot5_4:getTaskStatus() == 0 then
									setActive(slot6, true)
									setActive(slot7, false)
									setActive(slot8, false)
									setActive(slot9, true)
									setActive(slot10, false)
									setActive(slot11, false)
								elseif slot5_4:getTaskStatus() == 1 then
									setActive(slot6, false)
									setActive(slot7, true)
									setActive(slot8, false)
									setActive(slot9, false)
									setActive(slot10, true)
									setActive(slot11, false)
								elseif slot5_4:getTaskStatus() == 2 then
									setActive(slot6, false)
									setActive(slot7, false)
									setActive(slot8, true)
									setActive(slot9, false)
									setActive(slot10, false)
									setActive(slot11, true)
								end

								onButton(slot0_1, slot6, function ()
									slot0_1:emit(CommanderManualMediator.ON_TASK_GO, slot5_4)
								end, SFX_PANEL)
								onButton(slot0_1, slot7, function ()
									slot0_1:TaskAwardsCheckAndSubmit(slot5_4)
								end, SFX_PANEL)
								onButton(slot0_1, slot9, function ()
									slot0_1:emit(CommanderManualMediator.ON_TASK_GO, slot5_4)
								end, SFX_PANEL)
								onButton(slot0_1, slot10, function ()
									slot0_1:TaskAwardsCheckAndSubmit(slot5_4)
								end, SFX_PANEL)
								setActive(slot2:Find("normal/content/descBg/triangle"), false)
								setActive(slot12_4, true)
								setActive(slot13_4, false)
								setActive(slot14, false)
							elseif slot3_2:IsTaskComplete(slot3) then
								setActive(slot6, false)
								setActive(slot7, false)
								setActive(slot8, true)
								setActive(slot9, false)
								setActive(slot10, false)
								setActive(slot11, true)
								setActive(slot2:Find("normal/content/descBg/triangle"), true)
								onButton(slot0_1, slot2:Find("normal/content/descBg/triangle"), function ()
									setActive(slot12_4, true)
									slot16_4:SetEndEvent(function ()
										setActive(slot12_4, false)
										setActive(slot13_4, true)
									end)
									slot15_4:Play("anim_CommanderManualUI_tpl_guidePage_expand")
								end, SFX_PANEL)
								onButton(slot0_1, slot2:Find("fold/descBg/triangle"), function ()
									setActive(slot12_4, true)
									slot16_4:SetEndEvent(function ()
										setActive(slot13_4, false)
									end)
									slot15_4:Play("anim_CommanderManualUI_tpl_guidePage_retract")
								end, SFX_PANEL)
								setActive(slot12_4, false)
								setActive(slot13_4, true)
								setActive(slot14, false)
							else
								setText(slot2:Find("lock/lockBg/Text"), slot3_2:GetTaskLockTip(slot3))
								setActive(slot12_4, false)
								setActive(slot13_4, false)
								setActive(slot14, true)
							end

							slot15_4:Play("anim_CommanderManualUI_tpl_guidePage")
						end
					end)
					slot2_1:align(#slot3_2.taskIdList)
					scrollTo(slot0_1.guidePage:Find("page/scroll"), 0, 1)
					slot0_1:SetPtPanel(slot0_1.guidePage:Find("page/ptPanel"), slot3_2)
				else
					slot0 = slot3_2:GetLockTip()

					if slot0 and slot0 ~= "" then
						pg.TipsMgr.GetInstance():ShowTips(slot0)
					end
				end
			end, SFX_PANEL)

			if slot0_1.contextData.currentPageId == slot3_2.id then
				slot3_1 = true

				triggerButton(slot2)
			end

			if not slot0_1.contextData.currentPageId and slot3_2.isUnlock and isActive(slot2:Find("tip")) then
				slot3_1 = true
				slot0_1.contextData.currentPageId = slot3_2.id

				triggerButton(slot2)
			end
		end
	end)
	slot1:align(#slot0_1.guidePages)

	if not slot3_1 then
		triggerButton(slot0_1.guidePage:Find("subPageScroll/Viewport/Content"):GetChild(0))
	end

	slot0_1:ShowBottomTip(slot0_1.guidePage, 1)

	slot6 = slot0_1.guidePage

	onScroll(slot0_1, slot6:Find("subPageScroll"), function (slot0)
		slot0_1:ShowBottomTip(slot0_1.guidePage, slot0.y)
	end)
end

slot0_0.SetPtPanel = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6
	slot3 = slot2_1:getConfig("target")
	slot4 = slot2_1:getConfig("drop_client")

	setText(slot1:Find("upgrade/progress/progress1"), slot2_1.pt)
	setText(slot1:Find("upgrade/progress/progress2"), "/" .. #slot2_1.taskIdList)
	setSlider(slot1:Find("slider"), 0, #slot2_1.taskIdList, slot2_1.pt)

	if slot2_1.pt == #slot2_1.taskIdList then
		slot1:Find("upgrade"):GetComponent(typeof(Animation)):Play("anim_CommanderManualUI_ptPanel_upgrade")
	end

	slot5 = slot2_1:GetCurrentPtTarget()

	setText(slot1:Find("desc"), i18n("handbook_unfinished", slot5))

	slot6 = slot1:Find("awards")

	slot0_1:updateTaskAwards(slot2_1:GetCurrentPtAward(), slot6, slot6:GetChild(0))
	setActive(slot1:Find("go_btn"), slot2_1.pt < slot5)
	setActive(slot1:Find("get_btn"), slot5 <= slot2_1.pt and slot2_1.award < #slot2_1:getConfig("target"))
	setActive(slot1:Find("got_btn"), slot2_1.award == #slot2_1:getConfig("target"))
	onButton(slot0_1, slot1:Find("get_btn"), function ()
		slot0_1:PtAwardsCheckAndSubmit(slot2_1)
	end, SFX_PANEL)
end

slot0_0.updateTaskAwards = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12
	slot4 = _.slice(slot1, 1, 3)
	slot5 = slot2.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot3, slot2)
	end

	slot5 = slot2.childCount

	for slot9 = 1, slot5 do
		slot10 = slot2:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4

		setActive(slot10, slot11)

		if slot11 then
			local slot13_1
			slot12 = slot4[slot9]
			slot13_1 = {
				type = slot12[1],
				id = slot12[2],
				count = slot12[3]
			}

			updateDrop(slot10, slot13_1)
			onButton(slot0_1, slot10, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
		end
	end
end

slot0_0.ShowTechPage = function(slot0_1)
	local slot1, slot2, slot3_1
	slot1 = slot0_1.techPage:Find("subPageScroll/Viewport/Content")

	UIItemList.StaticAlign(slot1, slot1:GetChild(0), slot0_1.allTechPhase, function (slot0, slot1_2, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			slot2_2.name = "Phase" .. slot1_2

			setText(slot2_2:Find("name"), i18n("tec_catchup_" .. slot1_2))
			setText(slot2_2:Find("name/en"), "")
			setText(slot2_2:Find("select/name"), i18n("tec_catchup_" .. slot1_2))
			setText(slot2_2:Find("select/name/en"), "")
			onToggle(slot0_1, slot2_2, function (slot0)
				setActive(slot2_2:Find("select"), slot0)
				setCanvasGroupAlpha(slot2_2, not slot0 and slot0_1.finishPhaseDic[slot1_2] and 0.5 or 1)

				slot2_2:Find("tip").anchoredPosition = Vector2(slot0 and -34.295 or 18, -2)

				setActive(slot2_2:Find("name"), not slot0)

				if slot0 then
					slot0_1:SetTechDisplayPage(slot1_2)
				end
			end, SFX_PANEL)
		end
	end)
	slot0_1:UpdateTechPageState()

	slot2 = slot0_1.phaseId == "ready"

	setActive(slot0_1.techPage:Find("page"), true)

	slot3_1 = slot0_1.phaseId == "ready" and 0 or slot0_1.phaseId

	eachChild(slot1, function (slot0, slot1)
		triggerToggle(slot0, slot1 == slot3_1)
	end)
	slot0_1:ShowBottomTip(slot0_1.techPage, 1)
	onScroll(slot0_1, slot0_1.techPage:Find("subPageScroll"), function (slot0)
		slot0_1:ShowBottomTip(slot0_1.techPage, slot0.y)
	end)
end

slot0_0.GetTechTask = function(slot0, slot1, slot2)
	local slot3
	slot3 = Task.New({
		id = slot1
	})

	if slot2 then
		slot3.progress = slot3:getConfig("target_num")
		slot3.submitTime = 1
	end

	return slot3
end

slot0_0.SetTechDisplayPage = function(slot0_1, slot1_1)
	local slot6, slot7, slot9, slot10, slot12, slot13, slot14, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot25, slot26, slot29, slot2_1, slot3_1, slot8_1, slot11_1
	slot2_1 = slot1_1 == slot0_1.phaseId
	slot3_1 = slot0_1.finishPhaseDic[slot1_1]

	setActive(slot0_1.techPage:Find("page/lock_mask"), not slot2_1)

	slot6, slot7 = unpack(slot0_1.techActivity:getConfig("config_data")[3][math.max(1, slot1_1)])
	slot8_1 = underscore.map(slot6, function (slot0)
		local slot1, slot4
		if not slot0_1.taskProxy:getTaskVO(slot0) then
			slot4 = slot2_1
			slot1 = slot0_1:GetTechTask(slot0, slot4 or slot3_1)
		end

		return slot1
	end)

	table.sort(slot8_1, CompareFuncs({
		function (slot0)
			return slot0:isReceive() and 1 or 0
		end,
		function (slot0)
			return slot0:isFinish() and 0 or 1
		end,
		function (slot0)
			return slot0.id
		end
	}))

	slot9 = slot0_1.techPage:Find("page/scroll/Viewport/Content")

	UIItemList.StaticAlign(slot9, slot9:Find("tpl"), #slot8_1, function (slot0, slot1, slot2)
		local slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot8_1[slot1]

			setText(slot2:Find("normal/number"), string.format("NO.%02d", slot1))
			setText(slot2:Find("normal/desc"), slot3_2:getConfig("desc"))

			slot4 = slot2:Find("normal/awards")

			slot0_1:updateTaskAwards(slot3_2:getConfig("award_display"), slot4, slot4:GetChild(0))

			slot6 = slot2:Find("normal/go_btn")
			slot7 = slot2:Find("normal/get_btn")
			slot8 = slot2:Find("normal/got_btn")
			slot9 = slot2:Find("normal/lock_btn")
			slot10 = slot2:Find("normal")
			slot11 = slot2:Find("lock")
			slot12 = slot3_2:getConfig("target_num")
			slot13 = math.min(slot3_2:getProgress(), slot12)

			setText(slot2:Find("normal/progress"), slot13 .. "/" .. slot12)
			setSlider(slot2:Find("normal/slider"), 0, slot12, slot13)

			if not slot2_1 and not slot3_1 then
				setActive(slot6, false)
				setActive(slot7, false)
				setActive(slot8, false)
				setActive(slot9, true)
			else
				slot15 = slot3_2:getTaskStatus()

				setActive(slot6, slot15 == 0)
				setActive(slot7, slot15 == 1)
				setActive(slot8, slot15 == 2)
				setActive(slot9, false)
			end

			onButton(slot0_1, slot6, function ()
				slot0_1:emit(CommanderManualMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot7, function ()
				slot0_1:TaskAwardsCheckAndSubmit(slot3_2)
			end, SFX_PANEL)
			setActive(slot10, true)
			setActive(slot11, false)
			slot2:GetComponent(typeof(Animation)):Play("anim_CommanderManualUI_tpl_update")
		end
	end)
	scrollTo(slot0_1.techPage:Find("page/scroll"), 0, 1)

	slot10 = slot0_1.techPage:Find("page/ptPanel")
	slot11_1 = nil

	if slot2_1 then
		slot11_1 = slot0_1.taskProxy:getTaskVO(slot7)
	elseif slot3_1 then
		slot11_1 = slot0_1:GetTechTask(slot7, slot3_1)
	end

	if slot11_1 then
		if slot11_1 and slot11_1:isClientTrigger() and not slot11_1:isFinish() then
			slot0_1:emit(CommanderManualMediator.ON_UPDATE, slot11_1)
		end

		slot12 = slot11_1:getConfig("target_num")
		slot13 = math.min(slot11_1:getProgress(), slot12)

		setText(slot10:Find("upgrade/progress/progress1"), slot13)
		setText(slot10:Find("upgrade/progress/progress2"), "/" .. slot12)
		setSlider(slot10:Find("slider"), 0, slot12, slot13)

		if slot13 == slot12 then
			slot10:Find("upgrade"):GetComponent(typeof(Animation)):Play("anim_CommanderManualUI_ptPanel_upgrade")
		end

		setText(slot10:Find("desc"), slot11_1:getConfig("desc"))

		slot14 = slot10:Find("awards")

		slot0_1:updateTaskAwards(slot11_1:getConfig("award_display"), slot14, slot14:GetChild(0))

		slot16 = slot10:Find("go_btn")
		slot17 = slot10:Find("get_btn")
		slot18 = slot10:Find("got_btn")
		slot19 = slot11_1:getTaskStatus()

		setActive(slot16, slot19 == 0)
		setActive(slot17, slot19 == 1)
		setActive(slot18, slot19 == 2)

		slot21 = slot10:Find("wait_btn")

		setActive(slot10:Find("unlock_btn"), false)
		setActive(slot21, false)
		onButton(slot0_1, slot16, function ()
			slot0_1:emit(CommanderManualMediator.ON_TASK_GO, slot11_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot17, function ()
			slot0_1:TaskAwardsCheckAndSubmit(slot11_1)
		end, SFX_PANEL)
	else
		slot12 = #slot8_1
		slot13 = slot2_1 and underscore.reduce(slot8_1, 0, function (slot0, slot1)
			return slot0 + (slot1:isReceive() and 1 or 0)
		end)
		slot13 = slot13 or 0

		setText(slot10:Find("upgrade/progress/progress1"), slot13)
		setText(slot10:Find("upgrade/progress/progress2"), "/" .. slot12)
		setSlider(slot10:Find("slider"), 0, slot12, slot13)

		if slot13 == slot12 then
			slot10:Find("upgrade"):GetComponent(typeof(Animation)):Play("anim_CommanderManualUI_ptPanel_upgrade")
		end

		setText(slot10:Find("desc"), i18n("handbook_research_final_task_desc_locked", i18n("tec_catchup_" .. slot1_1)))

		slot14 = slot10:Find("awards")

		slot0_1:updateTaskAwards(pg.task_data_template[slot7].award_display, slot14, slot14:GetChild(0))

		slot17 = slot10:Find("get_btn")
		slot18 = slot10:Find("got_btn")

		setActive(slot10:Find("go_btn"), false)
		setActive(slot17, false)
		setActive(slot18, false)

		if slot12 <= slot13 then
			slot0_1:emit(CommanderManualMediator.ON_TRIGGER, {
				cmd = 2,
				activity_id = slot0_1.techActivity.id
			})
		end

		slot19, slot20 = TechnologyConst.isTecActOn()
		slot21 = slot0_1.techFinishTaskId
		slot21 = slot21 and slot0_1.taskProxy:getTaskVO(slot0_1.techFinishTaskId)
		slot22 = slot0_1.phaseId == "ready" or slot19 and slot21 and slot21:isReceive()
		slot25 = slot10:Find("unlock_btn")
		slot26 = slot10:Find("wait_btn")

		setText(slot25:Find("Text"), i18n("handbook_research_confirm", i18n("tec_catchup_" .. slot1_1)))
		setText(slot26:Find("Text"), i18n("handbook_research_final_task_btn_locked"))

		slot29 = not slot3_1 and not slot2_1 and (slot22 and (slot1_1 ~= 1 or slot0_1.finishPhaseDic[0] or slot0_1.phaseId == 0))

		setActive(slot25, slot29)
		setActive(slot26, slot2_1 and slot13 < slot12)
		onButton(slot0_1, slot25, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("tec_catchup_confirm"),
				onYes = function ()
					if slot1_1 == 1 then
						slot0_1:emit(CommanderManualMediator.ON_TRIGGER, {
							cmd = 3,
							activity_id = slot0_1.techActivity.id
						})
					else
						slot0_1:emit(CommanderManualMediator.ON_TRIGGER, {
							cmd = 1,
							activity_id = slot0_1.techActivity.id,
							arg1 = math.max(slot1_1, 1)
						})
					end
				end
			})
		end, SFX_CONFIRM)
		onButton(slot0_1, slot26, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("handbook_research_final_task_desc_locked", i18n("tec_catchup_" .. slot1_1)))
		end, SFX_CONFIRM)
	end
end

slot0_0.UpdateTechPageState = function(slot0_1)
	local slot1, slot3, slot2_1, slot4_1
	slot1, slot2_1 = TechnologyConst.isTecActOn()
	slot3 = slot0_1.techFinishTaskId
	slot3 = slot3 and slot0_1.taskProxy:getTaskVO(slot0_1.techFinishTaskId)
	slot4_1 = slot0_1.phaseId
	slot4_1 = slot4_1 == "ready" or slot1 and slot3 and slot3:isReceive()

	eachChild(slot0_1.techPage:Find("subPageScroll/Viewport/Content"), function (slot0, slot1)
		local slot2, slot4, slot5, slot6
		slot2 = not slot0_1.finishPhaseDic[slot1] and slot0_1.phaseId ~= slot1

		setActive(slot0:Find("name/lock"), false)
		setActive(slot0:Find("select/bg"), not slot0_1.finishPhaseDic[slot1])
		setActive(slot0:Find("select/bg_end"), slot0_1.finishPhaseDic[slot1])

		if slot4_1 and (slot1 ~= 1 or slot0_1.finishPhaseDic[0] or slot0_1.phaseId == 0) then
			setActive(slot0:Find("tip"), slot2)
		else
			slot4 = setActive
			slot5 = slot0:Find("tip")
			slot6 = slot1 == slot0_1.phaseId and slot2_1

			slot4(slot5, slot6)
		end
	end)
end

slot0_0.ShowBottomTip = function(slot0, slot1, slot2)
	local slot4, slot8, slot9, slot11, slot12, slot13
	slot3 = slot1:Find("subPageScroll"):GetComponent(typeof(ScrollRect))
	slot4 = slot1:Find("subPageScroll/Viewport/Content")
	slot5 = slot4:GetComponent(typeof(VerticalLayoutGroup))
	slot8 = slot5.spacing
	slot9 = slot4:GetChild(0).rect.height
	slot11 = slot1:Find("subPageScroll/Viewport").rect.height

	if slot5.padding.top + slot5.padding.bottom + slot9 * slot4.childCount + slot8 * (slot4.childCount - 1) < slot11 + slot8 + slot9 then
		setActive(slot1:Find("bottomTip"), false)

		return
	end

	slot12 = math.floor(slot11 / (slot9 + slot8))
	slot13 = math.ceil((slot4.childCount - slot12) * (1 - slot2) + slot12)

	if slot13 < slot12 then
		slot13 = slot12
	end

	if slot13 > slot4.childCount - 1 then
		setActive(slot1:Find("bottomTip"), false)

		return
	end

	slot17 = "bottomTip"

	setActive(slot1:Find(slot17), false)

	for slot17 = slot13, slot4.childCount - 1 do
		if isActive(slot4:GetChild(slot17):Find("tip")) then
			setActive(slot1:Find("bottomTip"), true)

			break
		end
	end
end

slot0_0.TaskAwardsCheckAndSubmit = function(slot0_1, slot1_1)
	local slot2, slot5, slot8, slot9_1
	slot2 = {}
	slot5 = getProxy(PlayerProxy):getRawData()
	slot8, slot9_1 = Task.StaticJudgeOverflow(slot5.gold, slot5.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1_1:getConfig("award_display"))

	if slot8 then
		table.insert(slot2, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot9_1,
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:emit(CommanderManualMediator.ON_TASK_SUBMIT, slot1_1)
	end)
end

slot0_0.PtAwardsCheckAndSubmit = function(slot0_1, slot1_1)
	local slot2, slot5, slot8, slot9_1
	slot2 = {}
	slot5 = getProxy(PlayerProxy):getRawData()
	slot8, slot9_1 = Task.StaticJudgeOverflow(slot5.gold, slot5.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1_1:GetCurrentPtAward())

	if slot8 then
		table.insert(slot2, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				type = MSGBOX_TYPE_ITEM_BOX,
				content = i18n("award_max_warning"),
				items = slot9_1,
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:emit(CommanderManualMediator.GET_PT_AWARD, slot1_1.id)
	end)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

return slot0_0
