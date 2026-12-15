slot0 = class("PreviewPtHybridTemplatePage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.btnList = slot0.bg:Find("btn_list")
	slot0.battleBtn = slot0.btnList:Find("fight")
	slot0.getBtn = slot0.btnList:Find("get_btn")
	slot0.gotBtn = slot0.btnList:Find("got_btn")
	slot0.ptList = slot0.bg:Find("pt_list")
	slot0.slider = slot0.ptList:Find("slider")
	slot0.step = slot0.ptList:Find("step")
	slot0.progress = slot0.ptList:Find("progress")
	slot0.awardTF = slot0.ptList:Find("award")
end

slot0.OnFirstFlush = function(slot0_1)
	slot0_1:initBtn()
	eachChild(slot0_1.btnList, function (slot0)
		slot0_1.btnFuncList[slot0.name](slot0)
	end)
end

slot0.OnDataSetting = function(slot0)
	if slot0.ptData then
		slot0.ptData:Update(slot0.activity)
	else
		slot0.ptData = ActivityPtData.New(slot0.activity)
	end
end

slot0.initBtn = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = function(slot0)
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityById(slot0)

		if not slot1 or slot1 and slot1:isEnd() then
			return true
		else
			return false
		end
	end

	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:getConfig("config_client")
	slot0_1.btnFuncList = {
		task = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.taskLinkActID and slot1_1(slot2_1.taskLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
					page = "activity"
				})
			end)
		end,
		shop = function (slot0)
			onButton(slot0_1, slot0, function ()
				local slot0, slot1
				if slot2_1.shopLinkActID then
					slot0 = getProxy(ActivityProxy):getActivitiesById(slot2_1.shopLinkActID)

					if not slot0 then
						slot1 = getProxy(ActivityProxy)
						slot0 = underscore.detect(slot1:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP), function (slot0)
							return not slot0:isEnd()
						end)
					end
				end

				if not slot0 or slot0:isEnd() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.GO_SHOPS_LAYER, {
					warp = NewShopsScene.TYPE_ACTIVITY,
					actId = slot0.id
				})
			end)
		end,
		build = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.buildLinkActID and slot1_1(slot2_1.buildLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
					page = BuildShipScene.PAGE_BUILD,
					projectName = BuildShipScene.PROJECTS.ACTIVITY
				})
			end)
		end,
		fight = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.fightLinkActID and slot1_1(slot2_1.fightLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.BATTLE_OPERA)
			end)
		end,
		lottery = function (slot0)
			onButton(slot0_1, slot0, function ()
				if slot2_1.lotteryLinkActID and slot1_1(slot2_1.lotteryLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0_1:emit(ActivityMediator.GO_LOTTERY)
			end)
		end,
		memory = function (slot0)
		end,
		activity = function (slot0)
		end,
		mountain = function (slot0)
		end,
		skinshop = function (slot0)
			onButton(slot0_1, slot0, function ()
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
			end)
		end,
		display_btn = function (slot0)
			onButton(slot0_1, slot0, function ()
				slot0_1:emit(ActivityMediator.SHOW_AWARD_WINDOW, PtAwardWindow, {
					type = slot0_1.ptData.type,
					dropList = slot0_1.ptData.dropList,
					targets = slot0_1.ptData.targets,
					level = slot0_1.ptData.level,
					count = slot0_1.ptData.count,
					resDrop = slot0_1.ptData:GetRes(),
					unlockStamps = slot0_1.ptData:GetDayUnlockStamps()
				})
			end, SFX_PANEL)
		end,
		get_btn = function (slot0)
			onButton(slot0_1, slot0, function ()
				local slot0, slot1, slot3, slot6, slot7_3
				slot0 = {}
				slot1 = slot0_1.ptData:GetAward()
				slot3 = getProxy(PlayerProxy):getRawData()
				slot6, slot7_3 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
					{
						slot1.type,
						slot1.id,
						slot1.count
					}
				})

				if slot6 then
					table.insert(slot0, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							type = MSGBOX_TYPE_ITEM_BOX,
							content = i18n("award_max_warning"),
							items = slot7_3,
							onYes = slot0
						})
					end)
				end

				seriesAsync(slot0, function ()
					local slot0, slot1
					slot0, slot1 = slot0_1.ptData:GetResProgress()

					slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
						cmd = 1,
						activity_id = slot0_1.ptData:GetId(),
						arg1 = slot1
					})
				end)
			end, SFX_PANEL)
		end,
		got_btn = function (slot0)
		end,
		boost_btn = function (slot0)
			onButton(slot0_1, slot0, function ()
				local slot0, slot1, slot2, slot3, slot4, slot5
				if slot2_1.boostLinkActID and slot1_1(slot2_1.boostLinkActID) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

					return
				end

				slot0 = getProxy(ActivityProxy):getActivityById(slot2_1.boostLinkActID)
				slot1 = slot0:getConfig("config_id")
				slot2 = slot0:getConfig("config_client").icon
				slot3 = slot0:getConfig("config_client").name
				slot4 = slot0:getConfig("config_client").desc

				if slot2 and slot3 and slot4 then
					slot5 = pg.MsgboxMgr.GetInstance()

					slot5:ShowMsgBox({
						yesText = "text_confirm",
						hideNo = true,
						type = MSGBOX_TYPE_DROP_ITEM,
						content = i18n(slot4),
						name = i18n(slot3),
						iconPath = {
							"Props/" .. slot2,
							slot2
						}
					})
				end
			end, SFX_PANEL)
		end
	}
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9_1
	slot1 = slot0_1.ptData:getTargetLevel()
	slot2 = slot0_1.activity:getConfig("config_client").story

	if checkExist(slot2, {
		slot1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot2[slot1][1])
	end

	if slot0_1.step then
		slot3, slot4, slot5 = slot0_1.ptData:GetLevelProgress()

		setText(slot0_1.step, slot3 .. "/" .. slot4)
	end

	slot3, slot4, slot5 = slot0_1.ptData:GetResProgress()

	setText(slot0_1.progress, (slot5 >= 1 and setColorStr(slot3, COLOR_GREEN) or slot3) .. "/" .. slot4)
	setSlider(slot0_1.slider, 0, 1, slot5)

	slot6 = slot0_1.ptData:CanGetAward()
	slot7 = slot0_1.ptData:CanGetNextAward()

	setActive(slot0_1.battleBtn, slot0_1.ptData:CanGetMorePt() and not slot6 and slot7)
	setActive(slot0_1.getBtn, slot6)
	setActive(slot0_1.gotBtn, not slot7)

	slot9_1 = slot0_1.ptData:GetAward()

	updateDrop(slot0_1.awardTF, slot9_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
end

slot0.GetWorldPtData = function(slot0, slot1)
	if slot1 <= pg.TimeMgr.GetInstance():GetServerTime() - (ActivityMainScene.Data2Time or 0) then
		ActivityMainScene.Data2Time = pg.TimeMgr.GetInstance():GetServerTime()

		slot0:emit(ActivityMediator.EVENT_PT_OPERATION, {
			cmd = 2,
			activity_id = slot0.ptData:GetId()
		})
	end
end

return slot0
