local slot0_0
slot0_0 = class("ActivityBossSceneTemplate", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	error("Need Complete")
end

slot0_0.getGroupName = function(slot0)
	return "ActivityBossSceneTemplate"
end

slot0_0.optionsPath = {
	"adapt/top/option"
}

slot0_0.init = function(slot0_1)
	local slot4
	slot0_1.mainTF = slot0_1._tf:Find("adapt")
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.bottom = slot0_1.mainTF:Find("bottom")
	slot0_1.hpBar = slot0_1.bottom:Find("progress")
	slot0_1.barList = {}

	for slot4 = 1, 4 do
		slot0_1.barList[slot4] = slot0_1.hpBar:Find(slot4)
	end

	slot0_1.progressDigit = slot0_1.bottom:Find("digit")
	slot0_1.digitbig = slot0_1.progressDigit:Find("big")
	slot0_1.digitsmall = slot0_1.progressDigit:Find("small")
	slot0_1.left = slot0_1.mainTF:Find("left")
	slot0_1.rankTF = slot0_1.left:Find("rank")
	slot4 = "layout"
	slot0_1.rankList = CustomIndexLayer.Clone2Full(slot0_1.rankTF:Find(slot4), 3)

	for slot4, slot5 in ipairs(slot0_1.rankList) do
		setActive(slot5, false)
	end

	slot0_1.right = slot0_1.mainTF:Find("right")
	slot0_1.stageList = {}

	for slot4 = 1, 4 do
		slot0_1.stageList[slot4] = slot0_1.right:Find(slot4)
	end

	slot0_1.stageSP = slot0_1.right:Find("5")

	if not IsNil(slot0_1.stageSP) then
		setActive(slot0_1.stageSP, false)
	end

	slot0_1.awardFlash = slot0_1.right:Find("ptaward/flash")
	slot0_1.awardBtn = slot0_1.right:Find("ptaward/button")
	slot0_1.ptScoreTxt = slot0_1.right:Find("ptaward/Text")
	slot0_1.top = slot0_1.mainTF:Find("top")
	slot0_1.ticketNum = slot0_1.top:Find("ticket/Text")
	slot0_1.helpBtn = slot0_1.top:Find("help")

	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	setActive(slot0_1.top, false)
	setAnchoredPosition(slot0_1.top, {
		y = 1080
	})
	setActive(slot0_1.left, false)
	setAnchoredPosition(slot0_1.left, {
		x = -1920
	})
	setActive(slot0_1.right, false)
	setAnchoredPosition(slot0_1.right, {
		x = 1920
	})
	setActive(slot0_1.bottom, false)
	setAnchoredPosition(slot0_1.bottom, {
		y = -1080
	})
	slot0_1:buildCommanderPanel()

	slot0_1.chapterAutoDetailPanel = ChapterAutoDetailPanelTypeBoss.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.chapterAutoDetailPanel:RegisterView(slot0_1)
end

slot0_0.GetBonusWindow = function(slot0)
	if not slot0.bonusWindow then
		slot0.bonusWindow = ActivityBossPtAwardSubPanel.New(slot0)

		slot0.bonusWindow:Load()
	end

	return slot0.bonusWindow
end

slot0_0.DestroyBonusWindow = function(slot0)
	if slot0.bonusWindow then
		slot0.bonusWindow:Destroy()

		slot0.bonusWindow = nil
	end
end

slot0_0.GetFleetEditPanel = function(slot0)
	if not slot0.fleetEditPanel then
		slot0.fleetEditPanel = ActivityBossBattleFleetSelectSubPanel.New(slot0)

		slot0.fleetEditPanel:Load()
	end

	return slot0.fleetEditPanel
end

slot0_0.DestroyFleetEditPanel = function(slot0)
	if slot0.fleetEditPanel then
		slot0.fleetEditPanel:Destroy()

		slot0.fleetEditPanel = nil
	end
end

slot0_0.EnterAnim = function(slot0)
	setActive(slot0.top, true)
	setActive(slot0.left, true)
	setActive(slot0.right, true)
	setActive(slot0.bottom, true)
	slot0.mainTF:GetComponent("Animation"):Play("Enter_Animation")
end

slot0_0.didEnter = function(slot0_1)
	local slot4_1, slot1_1
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1:ShowAwards()
	end, SFX_PANEL)

	slot4_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help.tip
		})
	end

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, SFX_PANEL)
	slot0_1:UpdateDropItems()

	for slot4_1 = 1, #slot0_1.stageList - 1 do
		onButton(slot0_1, slot0_1.stageList[slot4_1], function ()
			if slot0_1.contextData.activity:checkBattleTimeInBossAct() then
				slot0_1:ShowNormalFleet(slot4_1, true)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.stageList[#slot0_1.stageList], function ()
		if slot0_1.contextData.activity:checkBattleTimeInBossAct() then
			slot0_1:ShowEXFleet()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		end
	end, SFX_PANEL)

	if not IsNil(slot0_1.stageSP) then
		setActive(slot0_1.stageSP, slot0_1.contextData.spStageID)
		onButton(slot0_1, slot0_1.stageSP, function ()
			if slot0_1.contextData.activity:checkBattleTimeInBossAct() then
				slot0_1:emit(ActivityBossMediatorTemplate.ONEN_BUFF_SELECT)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
			end
		end, SFX_PANEL)
	end

	if slot0_1.contextData.editFleet then
		slot1_1 = slot0_1.contextData.editFleet

		if slot1_1 <= #slot0_1.contextData.normalStageIDs then
			slot0_1:ShowNormalFleet(slot1_1)
		elseif slot0_1.contextData.editFleet == #slot0_1.contextData.normalStageIDs + 1 then
			slot0_1:ShowEXFleet()
		elseif slot0_1.contextData.editFleet == #slot0_1.contextData.normalStageIDs + 2 then
			slot0_1:ShowSPFleet()
		end
	end

	slot0_1:EnterAnim()

	if slot0_1.contextData.msg then
		slot1_1 = slot0_1.contextData.msg.param

		switch(slot0_1.contextData.msg.type, {
			lastBonus = function ()
				pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1_1)
			end,
			oil = function ()
				if not ItemTipPanel.ShowOilBuyTip(slot1_1) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("stage_beginStage_error_noResource"))
				end
			end,
			shipCapacity = function ()
				BeginStageCommand.DockOverload()
			end,
			energy = function ()
				Fleet.EnergyCheck(_.map(_.values(slot1_1.ships), function (slot0)
					return getProxy(BayProxy):getShipById(slot0)
				end), Fleet.DEFAULT_NAME_BOSS_ACT[slot1_1.id], function (slot0)
					if slot0 then
						slot0_1:emit(PreCombatMediator.BEGIN_STAGE_PROXY, {
							curFleetId = slot1_1.id
						})
					end
				end)
			end
		})

		slot0_1.contextData.msg = nil
	end
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdatePage()
	slot0:CheckStory()
end

slot0_0.CheckStory = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = pg.NewStoryMgr.GetInstance()
	slot2 = slot0_1.contextData.activity

	table.SerialIpairsAsync(slot2:getConfig("config_client").story, function (slot0, slot1, slot2)
		if slot0_1.contextData.bossHP < slot1[1] + ((slot0 == 1 or slot1[1] == 0) and 1 or 0) and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1[2]) then
			slot1_1:Play(slot1[2], slot2)

			return
		end

		slot2()
	end)
end

slot0_0.UpdatePage = function(slot0)
	local slot1, slot7, slot8, slot20
	slot1 = slot0.contextData.bossHP

	setText(slot0.digitbig, math.floor(slot1 / 100))

	slot6 = slot1 % 100

	setText(slot0.digitsmall, string.format("%02d", slot6) .. "%")

	slot2 = pg.TimeMgr.GetInstance()

	for slot6 = 1, 4 do
		slot7 = slot0.barList[slot6]

		setSlider(slot7:Find("Slider"), 0, 2500, math.min(math.max(slot1 - (slot6 - 1) * 2500, 0), 2500))

		slot8 = slot0.contextData.mileStones[5 - slot6]

		setActive(slot7:Find("milestone/item"), not slot8)
		setActive(slot7:Find("milestone/time"), slot8)

		if slot8 then
			setText(slot7:Find("milestone/time/Text"), slot2:STimeDescC(slot0.contextData.mileStones[5 - slot6], "%m/%d/%H:%M"))
		end
	end

	for slot6 = 1, #slot0.stageList - 1 do
		slot7 = slot0.contextData.normalStageIDs[slot6]
		slot8 = slot0.stageList[slot6]

		for slot12, slot13 in ipairs(slot0.contextData.ticketInitPools) do
			for slot17, slot18 in ipairs(slot13[1]) do
				if slot18 == slot7 then
					slot20 = slot0.contextData.stageTickets[slot7]
					slot20 = slot20 or 0

					setActive(slot8:Find("Text"), slot20 > 0)
					setText(slot8:Find("Text"), string.format("%d/%d", slot20, slot13[2]))
				end
			end
		end
	end

	setText(slot0.ptScoreTxt, slot0.contextData.ptData.count)
	setActive(slot0.awardFlash, slot0.contextData.ptData:CanGetAward())

	if slot0.bonusWindow and slot0.bonusWindow:IsShowing() then
		slot0.bonusWindow.buffer:UpdateView(slot0.contextData.ptData)
	end

	setText(slot0.ticketNum, slot0:GetEXTicket())
end

slot0_0.GetEXTicket = function(slot0)
	return getProxy(PlayerProxy):getRawData():getResource(slot0.contextData.TicketID)
end

slot0_0.ShowNormalFleet = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot9
	slot3 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

	if slot3 and slot3 ~= ChapterAutoProxy.TYPE.WORLD then
		slot0:CheckChapterAutoOccupied(slot3)

		return
	end

	if not slot0.contextData.actFleets[slot1] then
		slot0.contextData.actFleets[slot1] = slot0:CreateNewFleet(slot1)
	end

	if not slot0.contextData.actFleets[slot1 + 10] then
		slot0.contextData.actFleets[slot1 + 10] = slot0:CreateNewFleet(slot1 + 10)
	end

	slot4 = slot0.contextData.actFleets[slot1]

	if slot2 and #slot4.ships <= 0 then
		for slot8 = #slot0.contextData.normalStageIDs, 1, -1 do
			slot9 = slot0.contextData.actFleets[slot8]

			if slot8 ~= slot1 and slot9 and slot9:isLegalToFight() == true then
				slot4:updateShips(slot9.ships)

				break
			end
		end
	end

	slot5 = slot0:GetFleetEditPanel()

	slot5.buffer:SetSettings(1, 1, false)
	slot5.buffer:SetFleets({
		slot0.contextData.actFleets[slot1],
		slot0.contextData.actFleets[slot1 + 10]
	})

	slot6 = slot0.contextData.useOilLimit[slot1]

	if not slot0.contextData.activity:IsOilLimit(slot0.contextData.normalStageIDs[slot1]) then
		slot6 = {
			0,
			0
		}
	end

	slot5.buffer:SetOilLimit(slot6)

	slot0.contextData.editFleet = slot1

	slot5.buffer:UpdateView()
	slot5.buffer:Show()
end

slot0_0.ShowEXFleet = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

	if slot1 and slot1 ~= ChapterAutoProxy.TYPE.WORLD then
		slot0:CheckChapterAutoOccupied(slot1)

		return
	end

	slot2 = #slot0.contextData.normalStageIDs + 1

	if not slot0.contextData.actFleets[slot2] then
		slot0.contextData.actFleets[slot2] = slot0:CreateNewFleet(slot2)
	end

	if not slot0.contextData.actFleets[slot2 + 10] then
		slot0.contextData.actFleets[slot2 + 10] = slot0:CreateNewFleet(slot2 + 10)
	end

	slot3 = slot0:GetFleetEditPanel()

	slot3.buffer:SetSettings(1, 1, true)
	slot3.buffer:SetFleets({
		slot0.contextData.actFleets[slot2],
		slot0.contextData.actFleets[slot2 + 10]
	})

	slot4 = slot0.contextData.useOilLimit[slot2]

	if not slot0.contextData.activity:IsOilLimit(slot0.contextData.exStageID) then
		slot4 = {
			0,
			0
		}
	end

	slot3.buffer:SetOilLimit(slot4)

	slot0.contextData.editFleet = slot2

	slot3.buffer:UpdateView()
	slot3.buffer:Show()
end

slot0_0.ShowSPFleet = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

	if slot1 and slot1 ~= ChapterAutoProxy.TYPE.WORLD then
		slot0:CheckChapterAutoOccupied(slot1)

		return
	end

	slot2 = #slot0.contextData.normalStageIDs + 2

	if not slot0.contextData.actFleets[slot2] then
		slot0.contextData.actFleets[slot2] = slot0:CreateNewFleet(slot2)
	end

	if not slot0.contextData.actFleets[slot2 + 10] then
		slot0.contextData.actFleets[slot2 + 10] = slot0:CreateNewFleet(slot2 + 10)
	end

	slot3 = slot0:GetFleetEditPanel()

	slot3.buffer:SetSettings(1, 1, false)
	slot3.buffer:SetFleets({
		slot0.contextData.actFleets[slot2],
		slot0.contextData.actFleets[slot2 + 10]
	})
	slot3.buffer:SetOilLimit({
		0,
		0
	})

	slot0.contextData.editFleet = slot2

	slot3.buffer:UpdateView()
	slot3.buffer:Show()
end

slot0_0.commitEdit = function(slot0)
	slot0:emit(slot0.contextData.mediatorClass.ON_COMMIT_FLEET)
end

slot0_0.commitCombat = function(slot0)
	if slot0.contextData.editFleet <= #slot0.contextData.normalStageIDs then
		slot0:emit(slot0.contextData.mediatorClass.ON_PRECOMBAT, slot0.contextData.editFleet)
	elseif slot0.contextData.editFleet == #slot0.contextData.normalStageIDs + 1 then
		slot0:emit(slot0.contextData.mediatorClass.ON_EX_PRECOMBAT, slot0.contextData.editFleet, false)
	elseif slot0.contextData.editFleet <= #slot0.contextData.normalStageIDs + 2 then
		slot0:emit(slot0.contextData.mediatorClass.ON_SP_PRECOMBAT, slot0.contextData.editFleet, false)
	end
end

slot0_0.commitTrybat = function(slot0)
	slot0:emit(slot0.contextData.mediatorClass.ON_EX_PRECOMBAT, slot0.contextData.editFleet, true)
end

slot0_0.updateEditPanel = function(slot0)
	if slot0.fleetEditPanel then
		slot0.fleetEditPanel.buffer:UpdateView()
	end
end

slot0_0.hideFleetEdit = function(slot0)
	if slot0.fleetEditPanel then
		slot0.fleetEditPanel.buffer:Hide()
	end

	if slot0.commanderFormationPanel then
		slot0.commanderFormationPanel.buffer:Close()
	end

	slot0.contextData.editFleet = nil
end

slot0_0.openShipInfo = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.contextData.actFleets[slot2]
	slot4 = {}
	slot5 = getProxy(BayProxy)
	slot6 = ipairs
	slot7 = slot3 and slot3.ships or {}

	for slot9, slot10 in slot6(slot7) do
		table.insert(slot4, slot5:getShipById(slot10))
	end

	slot0:emit(slot0.contextData.mediatorClass.ON_FLEET_SHIPINFO, {
		shipId = slot1,
		shipVOs = slot4
	})
end

slot0_0.setCommanderPrefabs = function(slot0, slot1)
	slot0.commanderPrefabs = slot1
end

slot0_0.openCommanderPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot0_1.contextData.activityID

	slot0_1.levelCMDFormationView:setCallback(function (slot0)
		if slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
			slot0_1:emit(ActivityBossMediatorTemplate.ON_COMMANDER_SKILL, slot0.skill)
		elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
			slot0_1.contextData.eliteCommanderSelected = {
				fleetIndex = slot2_1,
				cmdPos = slot0.pos,
				mode = slot0_1.curMode
			}

			slot0_1:emit(ActivityBossMediatorTemplate.ON_SELECT_COMMANDER, slot2_1, slot0.pos)
		else
			slot0_1:emit(ActivityBossMediatorTemplate.COMMANDER_FORMATION_OP, {
				FleetType = LevelUIConst.FLEET_TYPE_ACTIVITY,
				data = slot0,
				fleetId = slot1_1.id,
				actId = slot3_1
			})
		end
	end)
	slot0_1.levelCMDFormationView:Load()
	slot0_1.levelCMDFormationView:ActionInvoke("update", slot1_1, slot0_1.commanderPrefabs)
	slot0_1.levelCMDFormationView:ActionInvoke("Show")
end

slot0_0.updateCommanderFleet = function(slot0, slot1)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updateFleet", slot1)
	end
end

slot0_0.updateCommanderPrefab = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updatePrefabs", slot0.commanderPrefabs)
	end
end

slot0_0.closeCommanderPanel = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("Hide")
	end
end

slot0_0.buildCommanderPanel = function(slot0)
	slot0.levelCMDFormationView = LevelCMDFormationView.New(slot0._tf, slot0.event, slot0.contextData)
end

slot0_0.destroyCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:Destroy()

	slot0.levelCMDFormationView = nil
end

slot0_0.ShowAwards = function(slot0)
	slot1 = slot0:GetBonusWindow()

	slot1.buffer:UpdateView(slot0.contextData.ptData)
	slot1.buffer:Show()
end

slot0_0.CreateNewFleet = function(slot0, slot1)
	return TypedFleet.New({
		id = slot1,
		ship_list = {},
		commanders = {},
		fleetType = slot1 > 10 and FleetType.Submarine or FleetType.Normal
	})
end

slot0_0.UpdateRank = function(slot0, slot1)
	local slot6
	slot1 = slot1 or {}

	for slot5 = 1, #slot0.rankList do
		slot6 = slot0.rankList[slot5]

		setActive(slot6, slot5 <= #slot1)

		if slot5 <= #slot1 then
			setText(slot6:Find("Text"), tostring(slot1[slot5].name))
		end
	end
end

slot0_0.UpdateDropItems = function(slot0_1)
	local slot1, slot2, slot6
	slot1 = ipairs
	slot2 = slot0_1.contextData.DisplayItems or {}

	for slot4, slot5 in slot1(slot2) do
		local slot7_1
		slot6 = slot0_1.barList[slot4]
		slot6 = slot6:Find("milestone/item")
		slot7_1 = Drop.New({
			type = slot0_1.contextData.DisplayItems[5 - slot4][1],
			id = slot0_1.contextData.DisplayItems[5 - slot4][2],
			count = slot0_1.contextData.DisplayItems[5 - slot4][3]
		})

		onButton(slot0_1, slot6, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end
end

slot0_0.OnStartChapterAuto = function(slot0)
	slot0:hideFleetEdit()
end

slot0_0.OnEndChapterAuto = function(slot0)
	if slot0.chapterAutoDetailPanel:isShowing() then
		slot0.chapterAutoDetailPanel:Hide()
	end
end

slot0_0.OnAddChapterAutoTimeDone = function(slot0)
	slot0:GetFleetEditPanel():RefreshChapterAutoPanel()
end

slot0_0.OnZeroHour = function(slot0)
	slot0:GetFleetEditPanel():RefreshChapterAutoPanel()
end

slot0_0.CheckChapterAutoOccupied = function(slot0_1, slot1)
	switch(slot1, {
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot3, slot1_2, slot2_2
			slot1_2 = getProxy(ChapterProxy):GetAutoChapterId()
			slot2_2 = pg.chapter_template[slot1_2].map
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("auto_drop_is_activation", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetOccupiedName()),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL, {
						chapterId = slot1_2,
						mapIdx = slot2_2
					})
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			slot0_1.chapterAutoDetailPanel:ExecuteAction("Enter", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetID())
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			local slot4, slot2_2, slot3_2
			slot2_2 = pg.activity_series_enemy_auto[getProxy(ChapterAutoProxy):GetCommissionList()[1].id].link_id
			slot3_2 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot2_2) ~= nil
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				content = i18n("auto_drop_is_activation", getProxy(ChapterAutoProxy):GetCommissionList()[1]:GetOccupiedName()),
				onYes = function ()
					if slot3_2 then
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_REMASTER, {
							id = slot2_2
						})
					else
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
					end
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end
	})
end

slot0_0.onBackPressed = function(slot0)
	if slot0.bonusWindow and slot0.bonusWindow:IsShowing() then
		slot0.bonusWindow.buffer:Hide()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:DestroyBonusWindow()
	slot0:DestroyFleetEditPanel()
	slot0:destroyCommanderPanel()

	if slot0.chapterAutoDetailPanel then
		slot0.chapterAutoDetailPanel:Destroy()

		slot0.chapterAutoDetailPanel = nil
	end
end

return slot0_0
