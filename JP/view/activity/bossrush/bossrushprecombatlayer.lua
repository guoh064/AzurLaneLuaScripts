local slot0_0, slot1_0, slot2_0
slot0_0 = class("BossRushPreCombatLayer", import("view.base.BaseUI"))
slot1_0 = import("view.ship.FormationUI")
slot2_0 = {
	[99.0] = true
}

slot0_0.getUIName = function(slot0)
	return "BossRushPreCombatUI"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.tempCache = function(slot0)
	return true
end

slot0_0.init = function(slot0)
	slot0:CommonInit()

	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot0._heroInfo, slot0._gridTFs)

	slot0:Register()
end

slot0_0.CommonInit = function(slot0)
	local slot1, slot2
	slot0.eventTriggers = {}
	slot1 = slot0._tf:Find("adapt")
	slot0._startBtn = slot1:Find("right/start")
	slot0._costContainer = slot1:Find("right/start/cost_container")
	slot0._popup = slot0._costContainer:Find("popup")
	slot0._costText = slot0._popup:Find("Text")
	slot0._moveLayer = slot1:Find("moveLayer")
	slot2 = slot1:Find("middle")
	slot0._autoToggle = slot1:Find("auto_toggle")
	slot0._autoSubToggle = slot1:Find("sub_toggle_container/sub_toggle")
	slot0._fleetInfo = slot2:Find("fleet_info")
	slot0._fleetNameText = slot2:Find("fleet_info/fleet_name/Text")
	slot0._fleetNumText = slot2:Find("fleet_info/fleet_number")

	setActive(slot0._fleetInfo, slot0.contextData.system ~= SYSTEM_DUEL)

	slot0._mainGS = slot2:Find("gear_score/main/Text")
	slot0._vanguardGS = slot2:Find("gear_score/vanguard/Text")
	slot0._subGS = slot2:Find("gear_score/submarine/Text")
	slot0._bgFleet = slot2:Find("mask/grid_bg")
	slot0._bgSub = slot2:Find("mask/bg_sub")
	slot0._gridTFs = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {},
		[TeamType.Submarine] = {}
	}
	slot0._gridFrame = slot2:Find("mask/GridFrame")

	for slot6 = 1, 3 do
		slot0._gridTFs[TeamType.Main][slot6] = slot0._gridFrame:Find("main_" .. slot6)
		slot0._gridTFs[TeamType.Vanguard][slot6] = slot0._gridFrame:Find("vanguard_" .. slot6)
		slot0._gridTFs[TeamType.Submarine][slot6] = slot0._gridFrame:Find("submarine_" .. slot6)
	end

	slot0._nextPage = slot1:Find("middle/nextPage")
	slot0._prevPage = slot1:Find("middle/prevPage")
	slot0._heroContainer = slot2:Find("HeroContainer")
	slot0._checkBtn = slot2:Find("checkBtn")
	slot0._blurPanel = slot0._tf:Find("blur_panel")
	slot0.topPanel = slot0._blurPanel:Find("top")
	slot0.topPanelBg = slot0._blurPanel:Find("top_bg")
	slot0._backBtn = slot0.topPanel:Find("back_btn")
	slot0._spoilsContainer = slot1:Find("right/infomation/atlasloot/spoils/items/items_container")
	slot0._item = slot1:Find("right/infomation/atlasloot/spoils/items/item_tpl")

	SetActive(slot0._item, false)

	slot0._goals = slot1:Find("right/infomation/target/goal")
	slot0._heroInfo = slot0:getTpl("heroInfo")
	slot0._starTpl = slot0:getTpl("star_tpl")

	setText(findTF(slot1, "middle/gear_score/vanguard/line/Image/Text1"), i18n("pre_combat_vanguard"))
	setText(findTF(slot1, "middle/gear_score/main/line/Image/Text1"), i18n("pre_combat_main"))
	setText(findTF(slot1, "middle/gear_score/submarine/line/Image/text1"), i18n("pre_combat_submarine"))
	setText(slot0._costContainer:Find("title"), i18n("pre_combat_consume"))
	setText(findTF(slot1, "right/infomation/target/title/GameObject"), i18n("pre_combat_targets"))
	setText(findTF(slot1, "right/infomation/atlasloot/atlasloot/title/GameObject"), i18n("pre_combat_atlasloot"))
	setText(slot0._startBtn:Find("text"), i18n("pre_combat_start"))
	setText(slot0._startBtn:Find("text_en"), i18n("pre_combat_start_en"))

	slot0._middle = slot1:Find("middle")
	slot0._right = slot1:Find("right")

	setAnchoredPosition(slot0._middle, {
		x = -840
	})
	setAnchoredPosition(slot0._right, {
		x = 470
	})

	slot0.guideDesc = slot0._middle:Find("guideDesc")
	slot0._costTip = slot0._startBtn:Find("cost_container/popup/tip")
	slot0._continuousBtn = slot1:Find("right/multiple")

	setText(slot0._continuousBtn:Find("text"), i18n("multiple_sorties_title"))
	setText(slot0._continuousBtn:Find("text_en"), i18n("multiple_sorties_title_eng"))
end

slot0_0.Register = function(slot0_1)
	local slot1
	slot1 = slot0_1._formationLogic

	slot1:AddLoadComplete(function ()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddHeroInfoModify(function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8
		setAnchoredPosition(slot0, {
			x = 0,
			y = 0
		})
		SetActive(slot0, true)

		slot0.name = "info"
		slot2 = findTF(slot0, "info")
		slot3 = findTF(slot2, "stars")
		slot4 = slot1.energy <= Ship.ENERGY_MID
		slot5 = findTF(slot2, "energy")

		if slot4 then
			slot6, slot7 = slot1:getEnergyPrint()
			slot8 = GetSpriteFromAtlas("energy", slot6)

			if not slot8 then
				warning("找不到疲劳")
			end

			setImageSprite(slot5, slot8)
		end

		setActive(slot5, slot4 and slot0_1.contextData.system ~= SYSTEM_DUEL)

		slot6 = slot1:getStar()

		for slot10 = 1, slot6 do
			cloneTplTo(slot0_1._starTpl, slot3)
		end

		slot7 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot7 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(findTF(slot2, "type"), slot7, true)
		setText(findTF(slot2, "frame/lv_contain/lv"), slot1.level)
		setActive(slot2:Find("expbuff"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddLongPress(function (slot0, slot1, slot2, slot3)
		slot0_1:emit(BossRushPreCombatMediator.OPEN_SHIP_INFO, slot1.id, slot2)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddBeginDrag(function (slot0)
		SetActive(findTF(slot0, "info"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddEndDrag(function (slot0)
		SetActive(findTF(slot0, "info"), true)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddClick(function (slot0, slot1, slot2)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_CLICK)
		slot0_1:emit(BossRushPreCombatMediator.CHANGE_FLEET_SHIP, slot0, slot2, slot1)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddShiftOnly(function (slot0)
		slot0_1:emit(BossRushPreCombatMediator.CHANGE_FLEET_SHIPS_ORDER, slot0)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddRemoveShip(function (slot0, slot1)
		slot0_1:emit(BossRushPreCombatMediator.REMOVE_SHIP, slot0, slot1)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckRemove(function (slot0, slot1, slot2, slot3, slot4)
		local slot5
		if not slot3:canRemove(slot2) then
			slot5, slot6 = slot3:getShipPos(slot2)

			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot2:getConfigTable().name, slot3.name or "", Fleet.C_TEAM_NAME[slot6]))
			slot0()
		else
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				hideNo = false,
				zIndex = -100,
				content = i18n("battle_preCombatLayer_quest_leaveFleet", slot2:getConfigTable().name),
				onYes = slot1,
				onNo = slot0
			})
		end
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToDisplayMode(function ()
		slot0_1:SetFleetStepper()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToShiftMode(function ()
		slot0_1:SetFleetStepper()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToPreviewMode(function ()
		slot0_1:SetFleetStepper()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddGridTipClick(function (slot0, slot1)
		slot0_1:emit(BossRushPreCombatMediator.CHANGE_FLEET_SHIP, nil, slot0_1._currentFleetVO, slot0)
	end)
end

slot0_0.SetPlayerInfo = function(slot0, slot1)
end

slot0_0.SetSubFlag = function(slot0, slot1)
	slot0._subUseable = slot1 or false

	slot0:UpdateSubToggle()
end

slot0_0.SetShips = function(slot0, slot1)
	slot0._shipVOs = slot1

	slot0._formationLogic:SetShipVOs(slot0._shipVOs)
end

slot0_0.SetStageIds = function(slot0_1, slot1)
	local slot9, slot2_1, slot3_1
	removeAllChildren(slot0_1._spoilsContainer)

	slot2_1 = {}

	table.Foreach(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot8, slot10, slot11, slot12, slot13, slot14
		slot2 = pg.expedition_data_template[slot1]
		slot3 = Clone(slot2.award_display)
		slot4 = checkExist(pg.expedition_activity_template[slot1], {
			"pt_drop_display"
		})

		if slot4 and type(slot4) == "table" then
			slot5 = getProxy(ActivityProxy)

			for slot9 = #slot4, 1, -1 do
				slot10, slot11, slot12, slot13 = unpack(slot4)
				slot14 = slot5:getActivityById(slot10)

				if slot14 and not slot14:isEnd() then
					if slot11 == DROP_TYPE_RESOURCE then
						table.insert(slot3, 1, {
							DROP_TYPE_ITEM,
							id2ItemId(slot12)
						})
					else
						table.insert(slot3, 1, {
							slot11,
							slot12
						})
					end
				end
			end
		end

		table.insertto(slot2_1, slot3)

		if slot0 > 1 then
			return
		end

		slot5 = function(slot0, slot1)
			if type(slot0) == "table" then
				setActive(slot1, true)
				setWidgetText(slot1, i18n(PreCombatLayer.ObjectiveList[slot0[1]], slot0[2]))
			else
				setActive(slot1, false)
			end
		end

		slot6 = {
			findTF(slot0_1._goals, "goal_tpl"),
			findTF(slot0_1._goals, "goal_sink"),
			findTF(slot0_1._goals, "goal_time")
		}
		slot8 = 1

		for slot12, slot13 in ipairs({
			slot2.objective_1,
			slot2.objective_2,
			slot2.objective_3
		}) do
			if type(slot13) ~= "string" then
				slot5(slot13, slot6[slot8])

				slot8 = slot8 + 1
			end
		end

		for slot12 = slot8, #slot6 do
			slot5("", slot6[slot12])
		end
	end)

	slot3_1 = {}

	for slot7, slot8_1 in ipairs(slot2_1) do
		if (function ()
			for slot3, slot4 in ipairs(slot3_1) do
				if slot8_1[1] == slot4[1] and slot8_1[2] == slot4[2] then
					return false
				end
			end

			return true
		end)() then
			table.insert(slot3_1, slot8_1)
		end
	end

	slot2_1 = slot3_1

	for slot7, slot8_1_1 in ipairs(slot2_1) do
		local slot10_1
		slot9 = cloneTplTo(slot0_1._item, slot0_1._spoilsContainer)
		slot10_1 = {
			id = slot8_1_1[2],
			type = slot8_1_1[1]
		}

		updateDrop(slot9, slot10_1)
		onButton(slot0_1, slot9, function ()
			local slot0, slot2
			slot0 = Item.getConfigData(slot8_1_1[2])

			if slot0 and slot2_0[slot0.type] then
				slot2 = {}

				for slot6, slot7 in ipairs(slot0.display_icon) do
					slot2[#slot2 + 1] = {
						hideName = true,
						type = slot7[1],
						id = slot7[2]
					}
				end

				slot0_1:emit(slot0_0.ON_DROP_LIST, {
					item2Row = true,
					itemList = slot2,
					content = slot0.display
				})
			else
				slot0_1:emit(slot0_0.ON_DROP, slot10_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.SetFleets = function(slot0_1, slot1)
	slot0_1._fleetVOs = {}
	slot0_1._legalFleetIdList = {}

	_.each(slot1, function (slot0)
		slot0_1._fleetVOs[slot0.id] = slot0

		table.insert(slot0_1._legalFleetIdList, slot0.id)
	end)
end

slot0_0.SetCurrentFleet = function(slot0, slot1)
	slot0._currentFleetVO = slot0._fleetVOs[slot1]

	slot0._formationLogic:SetFleetVO(slot0._currentFleetVO)

	for slot5, slot6 in ipairs(slot0._legalFleetIdList) do
		if slot0._currentFleetVO.id == slot6 then
			slot0._curFleetIndex = slot5

			break
		end
	end
end

slot0_0.CheckLegalFleet = function(slot0)
	assert(false)
end

slot0_0.UpdateFleetView = function(slot0, slot1)
	slot0:displayFleetInfo()
	slot0:updateFleetBg()
	slot0._formationLogic:UpdateGridVisibility()
	slot0._formationLogic:ResetGrid(TeamType.Vanguard, false)
	slot0._formationLogic:ResetGrid(TeamType.Main, false)
	slot0._formationLogic:ResetGrid(TeamType.Submarine, false)
	slot0:resetFormationComponent()

	if slot1 then
		slot0._formationLogic:LoadAllCharacter()
	else
		slot0._formationLogic:SetAllCharacterPos()
	end
end

slot0_0.updateFleetBg = function(slot0)
	local slot1
	slot1 = slot0._currentFleetVO:getFleetType()

	setActive(slot0._bgFleet, slot1 == FleetType.Normal)
	setActive(slot0._bgSub, slot1 == FleetType.Submarine)
end

slot0_0.resetFormationComponent = function(slot0)
	SetActive(slot0._gridTFs.main[1]:Find("flag"), #slot0._currentFleetVO:getTeamByName(TeamType.Main) ~= 0)
	SetActive(slot0._gridTFs.submarine[1]:Find("flag"), #slot0._currentFleetVO:getTeamByName(TeamType.Submarine) ~= 0)
end

slot0_0.uiStartAnimating = function(slot0)
	slot1 = 0
	slot2 = 0.3

	shiftPanel(slot0._middle, 0, nil, slot2, slot1, true, true)
	shiftPanel(slot0._right, 0, nil, slot2, slot1, true, true)
end

slot0_0.uiExitAnimating = function(slot0)
	shiftPanel(slot0._middle, -840, nil, nil, nil, true, true)
	shiftPanel(slot0._right, 470, nil, nil, nil, true, true)
end

slot0_0.didEnter = function(slot0_1)
	local slot6, slot1_1, slot2_1, slot4_1, slot5_1
	onButton(slot0_1, slot0_1._backBtn, function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:uiExitAnimating()
		LeanTween.delayedCall(0.3, System.Action(function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end))
		slot0_1:emit(BossRushPreCombatMediator.ON_UPDATE_CUSTOM_FLEET)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("blur_panel/top/option"), function ()
		slot0_1:quickExitFunc()
		slot0_1:emit(BossRushPreCombatMediator.ON_UPDATE_CUSTOM_FLEET)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._startBtn, function ()
		slot0_1:emit(BossRushPreCombatMediator.ON_START)
	end, SFX_UI_WEIGHANCHOR)
	onButton(slot0_1, slot0_1._nextPage, function ()
		slot0_1:emit(BossRushPreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex + 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._prevPage, function ()
		slot0_1:emit(BossRushPreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex - 1])
	end, SFX_PANEL)
	slot0_1:UpdateFleetView(true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = true

	setActive(slot0_1._autoToggle, true)
	onToggle(slot0_1, slot0_1._autoToggle, function (slot0)
		slot0_1:emit(BossRushPreCombatMediator.ON_AUTO, {
			isOn = not slot0,
			toggle = slot0_1._autoToggle
		})

		slot0_1.autoFlag = slot0

		slot0_1:UpdateSubToggle()
	end, SFX_PANEL, SFX_PANEL)
	onToggle(slot0_1, slot0_1._autoSubToggle, function (slot0)
		slot0_1:emit(BossRushPreCombatMediator.ON_SUB_AUTO, {
			isOn = not slot0,
			toggle = slot0_1._autoSubToggle
		})
	end, SFX_PANEL, SFX_PANEL)
	triggerToggle(slot0_1._autoToggle, ys.Battle.BattleState.IsAutoBotActive())
	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)

	slot1_1 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.actId)
	slot2_1 = slot0_1.contextData.seriesData;

	(function ()
		local slot0, slot2, slot1_2
		slot0 = slot2_1:GetType() == BossRushSeriesData.TYPE.NORMAL

		setActive(slot0_1._continuousBtn, slot0)

		if not slot0 then
			return
		end

		slot1_2 = nil
		slot1_2 = (slot1_1:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB or slot1_1:HasPlayerDefeatSeries(slot2_1.id)) and slot1_1:HasPassSeries(slot2_1.id)

		setActive(slot0_1._continuousBtn:Find("lock"), not slot1_2)

		slot2 = slot1_2 and Color.white
		slot2 = slot2 or Color.New(0.2980392156862745, 0.2980392156862745, 0.2980392156862745)

		setImageColor(slot0_1._continuousBtn, slot2)
		setTextColor(slot0_1._continuousBtn:Find("text"), slot2)
		setTextColor(slot0_1._continuousBtn:Find("text_en"), slot2)
		onButton(slot0_1, slot0_1._continuousBtn, function ()
			if slot1_2 then
				slot0_1:emit(BossRushPreCombatMediator.SHOW_CONTINUOUS_OPERATION_WINDOW, slot0_1._currentFleetVO.id)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("multiple_sorties_locked_tip"))
			end
		end, SFX_PANEL)
	end)()

	slot4_1 = slot2_1:GetExpeditionIds()
	slot5_1 = slot2_1:GetBossIcons()
	slot6 = slot0_1._tf:Find("adapt/middle/Boss")

	UIItemList.StaticAlign(slot6, slot6:GetChild(0), #slot4_1, function (slot0, slot1, slot2)
		local slot6, slot7, slot9, slot11
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot6 = pg.expedition_data_template[slot4_1[slot1 + 1]].level
		slot7 = slot2:Find("shiptpl")
		slot9 = findTF(slot7, "icon_bg/frame")

		SetCompomentEnabled(findTF(slot7, "icon_bg"), "Image", false)
		SetCompomentEnabled(slot9, "Image", false)
		setActive(slot2:Find("shiptpl/icon_bg/lv"), false)
		GetImageSpriteFromAtlasAsync("SquareIcon/" .. slot5_1[slot1 + 1][1], "", slot2:Find("shiptpl/icon_bg/icon"))

		slot11 = findTF(slot7, "ship_type")

		if slot11 then
			setActive(slot11, true)
			setImageSprite(slot11, GetSpriteFromAtlas("shiptype", shipType2print(slot5_1[slot1 + 1][2])))
		end
	end)
	slot0_1:SetFleetStepper()
	slot0_1:SetStageIds(slot0_1.contextData.stageIds)
end

slot0_0.UpdateSubToggle = function(slot0)
	if slot0.autoFlag and slot0._subUseable == true then
		setActive(slot0._autoSubToggle, true)
		triggerToggle(slot0._autoSubToggle, ys.Battle.BattleState.IsAutoSubActive())
	else
		setActive(slot0._autoSubToggle, false)
	end
end

slot0_0.displayFleetInfo = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot15, slot5_1, slot6_1, slot7_1, slot10_1, slot11_1, slot12_1, slot14_1, slot16_1
	slot1 = slot0_1._currentFleetVO:getFleetType()

	setActive(slot0_1._vanguardGS.parent, slot1 == FleetType.Normal)
	setActive(slot0_1._mainGS.parent, slot1 == FleetType.Normal)

	slot2 = math.floor(slot0_1._currentFleetVO:GetGearScoreSum(TeamType.Vanguard))
	slot3 = math.floor(slot0_1._currentFleetVO:GetGearScoreSum(TeamType.Main))

	setActive(slot0_1._subGS.parent, slot1 == FleetType.Submarine)

	slot4 = math.floor(slot0_1._currentFleetVO:GetGearScoreSum(TeamType.Submarine))
	slot5_1 = slot0_1.contextData.system

	setActive(slot0_1._costContainer, slot5_1 ~= SYSTEM_DUEL)
	slot1_0.tweenNumText(slot0_1._vanguardGS, slot2)
	slot1_0.tweenNumText(slot0_1._mainGS, slot3)
	slot1_0.tweenNumText(slot0_1._subGS, slot4)
	setText(slot0_1._fleetNameText, Fleet.DEFAULT_NAME[slot0_1._curFleetIndex])
	setText(slot0_1._fleetNumText, slot0_1._curFleetIndex)

	slot6_1 = slot0_1.contextData.seriesData
	slot7_1 = slot6_1:GetExpeditionIds()
	slot8 = slot0_1._tf:Find("adapt/middle/Boss")

	UIItemList.StaticAlign(slot8, slot8:GetChild(0), #slot7_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1 + 1 == slot0_1._curFleetIndex or slot0_1._curFleetIndex > #slot7_1 or slot0_1.contextData.mode == BossRushSeriesData.MODE.SINGLE

		setActive(slot2:Find("Select"), slot3)
		setActive(slot2:Find("Image"), slot3)
	end)

	slot9 = slot0_1.contextData.seriesData.mode
	slot10_1 = underscore.to_array(slot0_1.contextData.fleets)
	slot11_1 = table.remove(slot10_1)
	slot12_1 = false
	slot14_1 = (function ()
		local slot0, slot2, slot4, slot5, slot3_2
		slot0 = 0
		slot2 = slot6_1:GetOilLimit()
		slot3_2 = pg.battle_cost_template[slot5_1].oil_cost > 0

		slot4 = function(slot0, slot1)
			local slot2, slot3
			slot2 = 0

			if slot3_2 then
				slot2 = slot0:GetCostSum().oil

				if slot1 > 0 then
					slot2 = math.min(slot1, slot2)
					slot3 = slot12_1
					slot12_1 = slot3 and slot2 < slot1
				end
			end

			return slot2
		end

		slot5 = #slot6_1:GetExpeditionIds()
		slot0 = slot4(slot11_1, slot2[2]) * slot5

		for slot9 = 1, slot5 do
			slot0 = slot0 + slot4(slot10_1[slot9] or slot10_1[1], slot2[1])
		end

		return slot0
	end)()

	slot15 = function()
		local slot0, slot2, slot4, slot5, slot3_2
		slot0 = 0
		slot2 = slot6_1:GetOilLimit()
		slot3_2 = pg.battle_cost_template[slot5_1].oil_cost > 0

		slot4 = function(slot0, slot1)
			local slot2
			slot2 = 0

			if slot3_2 then
				slot2 = slot0:GetCostSum().oil
			end

			return slot2
		end

		slot5 = #slot6_1:GetExpeditionIds()
		slot0 = slot4(slot11_1, slot2[2]) * slot5

		for slot9 = 1, slot5 do
			slot0 = slot0 + slot4(slot10_1[slot9] or slot10_1[1], slot2[1])
		end

		return slot0
	end

	slot16_1 = 0

	if slot12_1 then
		slot16_1 = slot15()
	end

	slot1_0.tweenNumText(slot0_1._costText, slot14_1)
	setActive(slot0_1._costTip, slot12_1)

	if slot12_1 then
		onButton(slot0_1, slot0_1._costTip, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				hideNo = true,
				content = i18n("use_oil_limit_help", slot16_1, slot14_1)
			})
		end)
	end
end

slot0_0.SetFleetStepper = function(slot0)
	SetActive(slot0._nextPage, slot0._curFleetIndex < #slot0._legalFleetIdList)
	SetActive(slot0._prevPage, slot0._curFleetIndex > 1)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0._backBtn)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0._formationLogic:Destroy()

	slot0._formationLogic = nil
end

return slot0_0
