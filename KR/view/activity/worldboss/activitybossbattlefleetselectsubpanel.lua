slot0 = class("ActivityBossBattleFleetSelectSubPanel", import("view.base.BaseSubPanel"))

slot0.getUIName = function(slot0)
	return "ActivityBossFleetSelectView"
end

slot0.InvokeParent = function(slot0, slot1, ...)
	if slot0.viewParent then
		slot0.viewParent[slot1](slot0.viewParent, ...)
	end
end

slot0.OnInit = function(slot0)
	slot0.tfShipTpl = slot0._tf:Find("panel/shiptpl")
	slot1 = slot0._tf
	slot0.tfEmptyTpl = slot1:Find("panel/emptytpl")
	slot4 = slot0._tf
	slot4 = slot4.Find
	slot0.tfFleets = {
		[FleetType.Normal] = {
			slot0._tf:Find("panel/fleet/1"),
			slot0._tf:Find("panel/fleet/2")
		},
		[FleetType.Submarine] = {
			slot4(slot4, "panel/sub/1")
		}
	}
	slot0.tfLimit = slot0._tf:Find("panel/limit_list/limit")
	slot0.tfLimitTips = slot0._tf:Find("panel/limit_list/limit_tip")
	slot0.tfLimitElite = slot0._tf:Find("panel/limit_list/limit_elite")
	slot0.tfLimitContainer = slot0._tf:Find("panel/limit_list/limit_elite/limit_list")
	slot0.rtCostLimit = slot0._tf:Find("panel/limit_list/cost_limit")
	slot0.btnBack = slot0._tf:Find("panel/btnBack")
	slot0.btnGo = slot0._tf:Find("panel/start_button")
	slot0.btnGoS = slot0._tf:Find("panel/start_button_s")
	slot0.btnAuto = slot0._tf:Find("panel/auto_button")
	slot0.btnTry = slot0._tf:Find("panel/try_button")
	slot0.btnASHelp = slot0._tf:Find("panel/title/ASvalue")
	slot0.commanderToggle = slot0._tf:Find("panel/commander_btn")
	slot0.formationToggle = slot0._tf:Find("panel/formation_btn")
	slot0.toggleMask = slot0._tf:Find("mask")
	slot0.toggleList = slot0._tf:Find("mask/list")
	slot0.toggles = {}

	for slot4 = 0, slot0.toggleList.childCount - 1 do
		table.insert(slot0.toggles, slot0.toggleList:Find("item" .. slot4 + 1))
	end

	slot0.btnSp = slot0._tf:Find("panel/sp")
	slot0.spMask = slot0._tf:Find("mask_sp")

	setActive(slot0.tfShipTpl, false)
	setActive(slot0.tfEmptyTpl, false)
	setActive(slot0.toggleMask, false)
	setActive(slot0.btnSp, false)
	setActive(slot0.spMask, false)
	setActive(slot0.tfLimitElite, false)
	setActive(slot0.tfLimitTips, false)
	setActive(slot0.tfLimit, false)
	setActive(slot0._tf:Find("panel/title/ASvalue"), false)
	setText(slot0._tf:Find("panel/formation_btn/text"), i18n("autofight_formation"))
	setText(slot0._tf:Find("panel/commander_btn/text"), i18n("autofight_cat"))
	setText(slot0._tf:Find("panel/title/Image/text"), i18n("fleet_select_title"))
	slot0:InitInteractable()

	slot0.autoPanel = ChapterAutoPanelTypeBoss.New(slot0._tf, slot0.event, slot0.contextData)
end

slot0.InitInteractable = function(slot0_1)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1:OnCombat()
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnGoS, function ()
		slot0_1:OnCombat()
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnTry, function ()
		slot0_1:OnTrybat()
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:OnCancel()
		slot0_1:OnCommit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:OnCancel()
		slot0_1:OnCommit()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.commanderToggle, function (slot0)
		if slot0 then
			slot0_1.viewParent.contextData.showCommander = slot0

			for slot4, slot5 in pairs(slot0_1.tfFleets) do
				for slot9 = 1, #slot5 do
					slot0_1:updateCommanderBtn(slot4, slot9)
				end
			end
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.formationToggle, function (slot0)
		if slot0 then
			slot0_1.viewParent.contextData.showCommander = not slot0

			for slot4, slot5 in pairs(slot0_1.tfFleets) do
				for slot9 = 1, #slot5 do
					slot0_1:updateCommanderBtn(slot4, slot9)
				end
			end
		end
	end, SFX_PANEL)
end

slot0.SetFleets = function(slot0, slot1)
	slot0.fleets = {
		[FleetType.Normal] = {},
		[FleetType.Submarine] = {}
	}

	for slot5, slot6 in pairs(slot1) do
		slot6:RemoveUnusedItems()

		if slot6:isSubmarineFleet() then
			if #slot0.fleets[FleetType.Submarine] < slot0:getLimitNums(FleetType.Submarine) then
				table.insert(slot0.fleets[FleetType.Submarine], slot6)
			end
		elseif #slot0.fleets[FleetType.Normal] < slot0:getLimitNums(FleetType.Normal) then
			table.insert(slot0.fleets[FleetType.Normal], slot6)
		end
	end
end

slot0.SetOilLimit = function(slot0, slot1)
	local slot3
	slot2 = _.any(slot1, function (slot0)
		return slot0 > 0
	end)

	setActive(slot0.rtCostLimit, slot2)
	setText(slot0.rtCostLimit:Find("text"), i18n("formationScene_use_oil_limit_tip_worldboss"))

	if slot2 then
		slot3 = 0
		slot3 = slot1[1]

		setActive(slot0.rtCostLimit:Find("cost_noraml/Text"), slot3 > 0)

		if slot3 > 0 then
			setText(slot0.rtCostLimit:Find("cost_noraml/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_surface"), slot3))
		end

		setActive(slot0.rtCostLimit:Find("cost_boss/Text"), 0 > 0)

		slot3 = slot1[2]

		setActive(slot0.rtCostLimit:Find("cost_sub/Text"), slot3 > 0)

		if slot3 > 0 then
			setText(slot0.rtCostLimit:Find("cost_sub/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_submarine"), slot3))
		end
	end
end

slot0.SetSettings = function(slot0, slot1, slot2, slot3)
	slot0.groupNum = slot1
	slot0.submarineNum = slot2
	slot0.showTryBtn = slot3
end

slot0.UpdateView = function(slot0)
	local slot1
	slot0:clearFleets()
	slot0:UpdateFleets()

	slot1 = not LOCK_COMMANDER and pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "CommanderCatMediator")

	triggerToggle(slot0.viewParent.contextData.showCommander and slot1 and slot0.commanderToggle or slot0.formationToggle, true)
	setActive(slot0.commanderToggle, slot1)
	setActive(slot0.btnTry, slot0.showTryBtn)
	slot0:UpdateAutoBtn()
end

slot0.UpdateAutoBtn = function(slot0_1)
	local slot1, slot3, slot2_1, slot4_1
	slot0_1.expeditionId = slot0_1.viewParent.contextData.normalStageIDs[slot0_1.viewParent.contextData.editFleet]
	slot1 = pg.expedition_auto_statistics[slot0_1.expeditionId]
	slot2_1 = ChapterAutoProxy.IsSystemOpen()

	setActive(slot0_1.btnAuto, slot1)
	setActive(slot0_1.btnGoS, slot1)
	setActive(slot0_1.btnGo, not slot1)

	if not slot1 then
		return
	end

	slot3 = getProxy(ChapterAutoProxy)
	slot4_1 = slot3
	slot3 = slot3.GetRecord(slot4_1, ChapterAutoProxy.TYPE.BOSS, slot0_1.expeditionId)
	slot4_1 = slot2_1 and slot3 > 0

	setGray(slot0_1.btnAuto, not slot4_1, true)
	onButton(slot0_1, slot0_1.btnAuto, function ()
		local slot0
		if slot4_1 then
			slot0 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

			if not slot0 then
				slot0_1:ShowChapterAutoPanel()
			else
				slot0_1:CheckChapterAutoOccupied(slot0)
			end
		elseif slot2_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_chapter_unlock_tip_worldboss"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_unlock_tip"))
		end
	end, SFX_PANEL)
end

slot0.ShowChapterAutoPanel = function(slot0)
	slot0.autoPanel:ExecuteAction("Enter", slot0.expeditionId)
end

slot0.RefreshChapterAutoPanel = function(slot0)
	if slot0.autoPanel:isShowing() then
		slot0.autoPanel:ExecuteAction("RefreshView")
	end
end

slot0.HideChapterAutoPanel = function(slot0)
	slot0.autoPanel:ExecuteAction("Hide")
end

slot0.CheckChapterAutoOccupied = function(slot0, slot1)
	switch(slot1, {
		[ChapterAutoProxy.TYPE.WORLD] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.RUSH] = function ()
			local slot3, slot1_2, slot2_2
			slot1_2 = pg.activity_series_enemy_auto[getProxy(ChapterAutoProxy):GetCommissionList()[1].id].link_id
			slot2_2 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot1_2) ~= nil
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					if slot2_2 then
						pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_REMASTER, {
							id = slot1_2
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

slot0.getLimitNums = function(slot0, slot1)
	local slot3
	slot2 = 0
	slot3 = FleetType.Normal

	if slot1 == slot3 then
		slot2 = slot0.groupNum
	else
		slot3 = FleetType.Submarine

		if slot1 == slot3 then
			slot2 = slot0.submarineNum
		end
	end

	return slot2 or 0
end

slot0.UpdateFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.tfFleets) do
		for slot9 = 1, #slot5 do
			slot0:updateFleet(slot4, slot9)
		end
	end
end

slot0.updateFleet = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot13, slot16, slot4_1
	slot0_1:updateCommanderBtn(slot1, slot2)

	slot4_1 = slot0_1
	slot3 = slot2 <= slot0_1.getLimitNums(slot4_1, slot1)
	slot4_1 = slot3 and slot0_1.fleets[slot1][slot2]
	slot5 = slot0_1.tfFleets[slot1][slot2]
	slot6 = findTF(slot5, "bg/name")
	slot7 = slot5:Find(TeamType.Main)
	slot8 = slot5:Find(TeamType.Vanguard)
	slot9 = slot5:Find(TeamType.Submarine)
	slot10 = slot5:Find("btn_recom")
	slot11 = slot5:Find("btn_clear")
	slot13 = slot5:Find("commander")

	setActive(slot5:Find("selected"), false)
	setText(slot6, "")

	if slot7 then
		slot16 = slot3 and slot4_1

		setActive(slot7, slot16)
	end

	if slot8 then
		slot16 = slot3 and slot4_1

		setActive(slot8, slot16)
	end

	if slot9 then
		setActive(slot9, slot3 and slot4_1)
	end

	if slot3 and slot4_1 then
		setText(slot6, Fleet.DEFAULT_NAME_BOSS_ACT[slot4_1.id] or "")

		if slot1 == FleetType.Submarine then
			slot0_1:updateShips(slot9, slot4_1.subShips, slot4_1.id, TeamType.Submarine)
		else
			slot0_1:updateShips(slot7, slot4_1.mainShips, slot4_1.id, TeamType.Main)
			slot0_1:updateShips(slot8, slot4_1.vanguardShips, slot4_1.id, TeamType.Vanguard)
		end

		slot0_1:updateCommanders(slot13, slot4_1)
		onButton(slot0_1, slot10, function ()
			slot0_1:emit(slot0_1.viewParent.contextData.mediatorClass.ON_FLEET_RECOMMEND, slot4_1.id)
		end)
		onButton(slot0_1, slot11, function ()
			slot0_1:emit(slot0_1.viewParent.contextData.mediatorClass.ON_FLEET_CLEAR, slot4_1.id)
		end, SFX_UI_CLICK)
	end
end

slot0.updateShips = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5, slot12, slot13, slot15
	removeAllChildren(slot1)

	slot5 = getProxy(BayProxy)

	for slot9_1 = 1, 3 do
		local slot10_1, slot14_1
		slot10_1 = slot5:getShipById(slot2_1[slot9_1])
		slot12 = cloneTplTo(slot10_1 and slot0_1.tfShipTpl or slot0_1.tfEmptyTpl, slot1)

		setActive(slot12, true)

		if slot10_1 then
			updateShip(slot12, slot10_1)
			setActive(slot12:Find("event_block"), slot10_1:getFlag("inEvent"))
		end

		setActive(slot12:Find("ship_type"), false)

		slot13 = GetOrAddComponent(slot12, typeof(UILongPressTrigger))
		slot14_1 = slot13.onLongPressed

		slot14_1:RemoveAllListeners()

		slot14_1 = function()
			slot0_1:emit(slot0_1.viewParent.contextData.mediatorClass.ON_OPEN_DOCK, {
				fleet = slot2_1,
				shipVO = slot10_1,
				fleetIndex = slot3_1,
				teamType = slot4_1
			})
		end

		onButton(slot0_1, slot12, slot14_1)

		slot15 = slot13.onLongPressed

		slot15:AddListener(function ()
			if slot10_1 then
				slot0_1:OnLongPressShip(slot2_1[slot9_1], slot3_1)
			else
				slot14_1()
			end
		end)
	end
end

slot0.updateCommanderBtn = function(slot0, slot1, slot2)
	local slot3, slot4, slot7, slot8, slot9, slot10, slot13
	slot3 = slot2 <= slot0:getLimitNums(slot1)
	slot4 = slot3 and slot0.fleets[slot1][slot2]
	slot5 = slot0.tfFleets[slot1][slot2]
	slot7 = slot5:Find("btn_clear")
	slot8 = slot5:Find("btn_recom")
	slot9 = slot5:Find("blank")
	slot10 = slot5:Find("commander")

	setActive(slot5:Find("btn_select"), false)

	slot13 = slot3 and not slot0.viewParent.contextData.showCommander

	setActive(slot7, slot13)

	slot13 = slot3 and not slot0.viewParent.contextData.showCommander

	setActive(slot8, slot13)

	slot13 = slot3 and slot4 and slot0.viewParent.contextData.showCommander

	setActive(slot10, slot13)
	setActive(slot9, not slot3 or slot3 and not slot4 and slot0.viewParent.contextData.showCommander)
end

slot0.updateCommanders = function(slot0_1, slot1, slot2_1)
	local slot7, slot8, slot9, slot10
	for slot6 = 1, 2 do
		slot7 = slot2_1:getCommanderByPos(slot6)
		slot8 = slot1:Find("pos" .. slot6)
		slot9 = slot8:Find("add")
		slot10 = slot8:Find("info")

		setActive(slot9, not slot7)
		setActive(slot10, slot7)

		if slot7 then
			setImageSprite(slot10:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot7:getRarity())))
			GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot7:getPainting(), "", slot10:Find("mask/icon"))
		end

		onButton(slot0_1, slot9, function ()
			slot0_1:InvokeParent("openCommanderPanel", slot2_1, slot2_1.id)
		end, SFX_PANEL)
		onButton(slot0_1, slot10, function ()
			slot0_1:InvokeParent("openCommanderPanel", slot2_1, slot2_1.id)
		end, SFX_PANEL)
	end
end

slot0.clearFleets = function(slot0_1)
	for slot4, slot5 in pairs(slot0_1.tfFleets) do
		_.each(slot5, function (slot0)
			slot0_1:clearFleet(slot0)
		end)
	end
end

slot0.clearFleet = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:Find(TeamType.Main)
	slot3 = slot1:Find(TeamType.Vanguard)
	slot4 = slot1:Find(TeamType.Submarine)

	if slot2 then
		removeAllChildren(slot2)
	end

	if slot3 then
		removeAllChildren(slot3)
	end

	if slot4 then
		removeAllChildren(slot4)
	end
end

slot0.OnShow = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		groupDelta = -1,
		groupName = "ActivityBossSceneTemplate"
	})
end

slot0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.viewParent._tf)
	triggerToggle(slot0.commanderToggle, false)
	slot0:HideChapterAutoPanel()
end

slot0.OnCancel = function(slot0)
	slot0:InvokeParent("hideFleetEdit")
end

slot0.OnCommit = function(slot0)
	slot0:InvokeParent("commitEdit")
end

slot0.OnCombat = function(slot0)
	slot0:InvokeParent("commitEdit")
	slot0:InvokeParent("commitCombat")
end

slot0.OnTrybat = function(slot0)
	slot0:InvokeParent("commitEdit")
	slot0:InvokeParent("commitTrybat")
end

slot0.OnLongPressShip = function(slot0, slot1, slot2)
	slot0:InvokeParent("openShipInfo", slot1, slot2)
end

slot0.OnDestroy = function(slot0)
	if slot0.autoPanel then
		slot0.autoPanel:Destroy()

		slot0.autoPanel = nil
	end
end

return slot0
