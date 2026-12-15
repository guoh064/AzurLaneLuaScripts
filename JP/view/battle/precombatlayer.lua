local slot0_0, slot1_0, slot2_0
slot0_0 = class("PreCombatLayer", import("..base.BaseUI"))
slot1_0 = import("..ship.FormationUI")
slot2_0 = {
	[99.0] = true
}
slot0_0.FORM_EDIT = "EDIT"
slot0_0.FORM_PREVIEW = "PREVIEW"
slot0_0.ObjectiveList = {
	"battle_preCombatLayer_victory",
	"battle_preCombatLayer_undefeated",
	"battle_preCombatLayer_sink_limit",
	"battle_preCombatLayer_time_hold",
	"battle_preCombatLayer_time_limit",
	"battle_preCombatLayer_boss_destruct",
	"battle_preCombatLayer_damage_before_end",
	"battle_result_defeat_all_enemys",
	"battle_preCombatLayer_destory_transport_ship"
}

slot0_0.getUIName = function(slot0)
	return "PreCombatUI"
end

slot0_0.ResUISettings = function(slot0)
	return {
		anim = true,
		order = 5,
		showType = PlayerResUI.TYPE_ALL
	}
end

slot0_0.init = function(slot0)
	slot0:CommonInit()

	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot0._heroInfo, slot0._gridTFs)

	slot0:Register()
end

slot0_0.CommonInit = function(slot0)
	local slot1
	slot0.eventTriggers = {}
	slot0._startBtn = slot0.rtAdapt:Find("right/start")
	slot0._costContainer = slot0.rtAdapt:Find("right/start/cost_container")
	slot0._popup = slot0._costContainer:Find("popup")
	slot0._costText = slot0._popup:Find("Text")
	slot0._moveLayer = slot0._tf:Find("moveLayer")
	slot1 = slot0.rtAdapt:Find("middle")
	slot0._autoToggle = slot0.rtAdapt:Find("auto_toggle")
	slot0._autoSubToggle = slot0.rtAdapt:Find("sub_toggle_container/sub_toggle")
	slot0._fleetInfo = slot1:Find("fleet_info")
	slot0._fleetNameText = slot1:Find("fleet_info/fleet_name/Text")
	slot0._fleetNumText = slot1:Find("fleet_info/fleet_number")

	setActive(slot0._fleetInfo, slot0.contextData.system ~= SYSTEM_DUEL)

	slot0._mainGS = slot1:Find("gear_score/main/Text")
	slot0._vanguardGS = slot1:Find("gear_score/vanguard/Text")
	slot0._subGS = slot1:Find("gear_score/submarine/Text")
	slot0._bgFleet = slot1:Find("mask/grid_bg")
	slot0._bgSub = slot1:Find("mask/bg_sub")
	slot0._gridTFs = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {},
		[TeamType.Submarine] = {}
	}
	slot0._gridFrame = slot1:Find("mask/GridFrame")

	for slot5 = 1, 3 do
		slot0._gridTFs[TeamType.Main][slot5] = slot0._gridFrame:Find("main_" .. slot5)
		slot0._gridTFs[TeamType.Vanguard][slot5] = slot0._gridFrame:Find("vanguard_" .. slot5)
		slot0._gridTFs[TeamType.Submarine][slot5] = slot0._gridFrame:Find("submarine_" .. slot5)
	end

	slot0._nextPage = slot0.rtAdapt:Find("middle/nextPage")
	slot0._prevPage = slot0.rtAdapt:Find("middle/prevPage")
	slot0._heroContainer = slot1:Find("HeroContainer")
	slot0._checkBtn = slot1:Find("checkBtn")
	slot0._blurPanel = slot0._tf:Find("blur_panel")
	slot0.topPanel = slot0._blurPanel:Find("top")
	slot0.topPanelBg = slot0._blurPanel:Find("top_bg")
	slot0._backBtn = slot0.topPanel:Find("back_btn")
	slot0._spoilsContainer = slot0.rtAdapt:Find("right/infomation/atlasloot/spoils/items/items_container")
	slot0._item = slot0.rtAdapt:Find("right/infomation/atlasloot/spoils/items/item_tpl")

	SetActive(slot0._item, false)

	slot0._goals = slot0.rtAdapt:Find("right/infomation/target/goal")
	slot0._heroInfo = slot0:getTpl("heroInfo")
	slot0._starTpl = slot0:getTpl("star_tpl")

	setText(slot0.rtAdapt:Find("middle/gear_score/vanguard/line/Image/Text1"), i18n("pre_combat_vanguard"))
	setText(slot0.rtAdapt:Find("middle/gear_score/main/line/Image/Text1"), i18n("pre_combat_main"))
	setText(slot0.rtAdapt:Find("middle/gear_score/submarine/line/Image/text1"), i18n("pre_combat_submarine"))
	setText(slot0._costContainer:Find("title"), i18n("pre_combat_consume"))
	setText(slot0.rtAdapt:Find("right/infomation/target/title/GameObject"), i18n("pre_combat_targets"))
	setText(slot0.rtAdapt:Find("right/infomation/atlasloot/atlasloot/title/GameObject"), i18n("pre_combat_atlasloot"))
	setText(slot0._startBtn:Find("text"), i18n("pre_combat_start"))
	setText(slot0._startBtn:Find("text_en"), i18n("pre_combat_start_en"))

	slot0._middle = slot0.rtAdapt:Find("middle")
	slot0._right = slot0.rtAdapt:Find("right")

	setAnchoredPosition(slot0._middle, {
		x = -840
	})
	setAnchoredPosition(slot0._right, {
		x = 470
	})

	slot0.guideDesc = slot0._middle:Find("guideDesc")

	if slot0.contextData.stageId then
		slot0:SetStageID(slot0.contextData.stageId)
	end
end

slot0_0.Register = function(slot0_1)
	local slot1
	slot1 = slot0_1._formationLogic

	slot1:AddLoadComplete(function ()
		if slot0_1._currentForm ~= slot0_0.FORM_EDIT then
			slot0_1._formationLogic:SwitchToPreviewMode()
		end
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddHeroInfoModify(function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot15, slot16
		setAnchoredPosition(slot0, {
			x = 0,
			y = 0
		})
		SetActive(slot0, true)

		slot0.name = "info"
		slot2 = slot0:Find("info")
		slot3 = slot2:Find("stars")
		slot4 = slot1.energy <= Ship.ENERGY_MID
		slot5 = slot2:Find("energy")

		if slot4 then
			slot6, slot7 = slot1:getEnergyPrint()
			slot8 = GetSpriteFromAtlas("energy", slot6)

			if not slot8 then
				warning("找不到疲劳")
			end

			slot10 = slot5

			setImageSprite(slot10, slot8)
		end

		slot7 = pg.battle_cost_template[slot0_1.contextData.system]

		setActive(slot5, slot4 and slot7.enter_energy_cost > 0)

		slot8 = slot1:getStar()

		for slot12 = 1, slot8 do
			cloneTplTo(slot0_1._starTpl, slot3)
		end

		slot9 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot9 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(slot2:Find("type"), slot9, true)
		setText(slot2:Find("frame/lv_contain/lv"), slot1.level)

		if slot7.ship_exp_award > 0 then
			slot12 = getProxy(ActivityProxy):getBuffShipList()[slot1:getGroupId()]
			slot13 = slot2:Find("expbuff")

			setActive(slot13, slot12 ~= nil)

			if slot12 then
				slot15 = slot12 % 100
				slot16 = tostring(slot12 / 100)

				if slot15 > 0 then
					slot16 = slot16 .. "." .. tostring(slot15)
				end

				setText(slot13:Find("text"), string.format("EXP +%s%%", slot16))
			end
		else
			setActive(slot2:Find("expbuff"), false)
		end
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddLongPress(function (slot0, slot1, slot2, slot3)
		slot0_1:emit(PreCombatMediator.OPEN_SHIP_INFO, slot1.id, slot2)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddBeginDrag(function (slot0)
		SetActive(slot0:Find("info"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddEndDrag(function (slot0)
		SetActive(slot0:Find("info"), true)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddClick(function (slot0, slot1, slot2)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_CLICK)
		slot0_1:emit(PreCombatMediator.CHANGE_FLEET_SHIP, slot0, slot2, slot1)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddShiftOnly(function (slot0)
		slot0_1:emit(PreCombatMediator.CHANGE_FLEET_SHIPS_ORDER, slot0)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddRemoveShip(function (slot0, slot1)
		slot0_1:emit(PreCombatMediator.REMOVE_SHIP, slot0, slot1)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckRemove(function (slot0, slot1, slot2, slot3, slot4)
		local slot5
		if not slot3:canRemove(slot2) then
			slot5, slot6 = slot3:getShipPos(slot2)

			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot2:getConfigTable().name, slot3.name, Fleet.C_TEAM_NAME[slot6]))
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
		slot0_1._currentForm = slot0_0.FORM_EDIT
		slot0_1._checkBtn:GetComponent("Button").interactable = true

		slot0_1:SetFleetStepper()
		setActive(slot0_1._checkBtn:Find("save"), true)
		setActive(slot0_1._checkBtn:Find("edit"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToShiftMode(function ()
		slot0_1:SetFleetStepper()

		slot0_1._checkBtn:GetComponent("Button").interactable = false
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToPreviewMode(function ()
		slot0_1._currentForm = slot0_0.FORM_PREVIEW
		slot0_1._checkBtn:GetComponent("Button").interactable = true

		slot0_1:SetFleetStepper()
		setActive(slot0_1._checkBtn:Find("save"), false)
		setActive(slot0_1._checkBtn:Find("edit"), true)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddGridTipClick(function (slot0, slot1)
		slot0_1:emit(PreCombatMediator.CHANGE_FLEET_SHIP, nil, slot0_1._currentFleetVO, slot0)
	end)
end

slot0_0.SetPlayerInfo = function(slot0, slot1)
end

slot0_0.SetSubFlag = function(slot0, slot1)
	slot0._subUseable = slot1 or false
end

slot0_0.SetShips = function(slot0, slot1)
	slot0._shipVOs = slot1

	slot0._formationLogic:SetShipVOs(slot0._shipVOs)
end

slot0_0.SetStageID = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14, slot11_1
	removeAllChildren(slot0_1._spoilsContainer)

	slot0_1._stageID = slot1
	slot2 = pg.expedition_data_template[slot1]
	slot3 = Clone(slot2.award_display)
	slot4 = checkExist(pg.expedition_activity_template[slot1], {
		"pt_drop_display"
	})

	if slot4 and type(slot4) == "table" then
		slot5 = getProxy(ActivityProxy)

		for slot9_1 = #slot4, 1, -1 do
			slot10, slot11_1, slot12, slot13 = unpack(slot4)
			slot14 = slot5:getActivityById(slot10)

			if slot14 and not slot14:isEnd() then
				if slot11_1 == DROP_TYPE_RESOURCE then
					table.insert(slot3, 1, {
						DROP_TYPE_ITEM,
						id2ItemId(slot12)
					})
				else
					table.insert(slot3, 1, {
						slot11_1,
						slot12
					})
				end
			end
		end
	end

	if slot0_1.contextData.system ~= SYSTEM_BOSS_EXPERIMENT then
		for slot8, slot9_1 in ipairs(slot3) do
			slot10 = cloneTplTo(slot0_1._item, slot0_1._spoilsContainer)
			slot11_1 = {
				id = slot9_1[2],
				type = slot9_1[1]
			}

			updateDrop(slot10, slot11_1)
			onButton(slot0_1, slot10, function ()
				local slot0, slot2
				slot0 = Item.getConfigData(slot9_1[2])

				if slot0 and slot2_0[slot0.type] then
					slot2 = {}

					for slot6, slot7 in ipairs(slot0.display_icon) do
						slot2[#slot2 + 1] = {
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
					slot0_1:emit(slot0_0.ON_DROP, slot11_1)
				end
			end, SFX_PANEL)
		end
	end

	slot5 = function(slot0, slot1)
		if type(slot0) == "table" then
			setActive(slot1, true)
			setWidgetText(slot1, i18n(slot0_0.ObjectiveList[slot0[1]], slot0[2]))
		else
			setActive(slot1, false)
		end
	end

	slot6 = {
		slot0_1._goals:Find("goal_tpl"),
		slot0_1._goals:Find("goal_sink")
	}
	slot7 = slot0_1._goals
	slot6[MULTRES] = slot7:Find("goal_time")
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

	slot9 = slot2.guide_desc and #slot2.guide_desc > 0

	setActive(slot0_1.guideDesc, slot9)

	if slot9 then
		setText(slot0_1.guideDesc, slot2.guide_desc)
	end
end

slot0_0.SetFleets = function(slot0_1, slot1)
	local slot2
	slot2 = _.filter(_.values(slot1), function (slot0)
		return slot0:getFleetType() == FleetType.Normal
	end)
	slot0_1._fleetVOs = {}

	_.each(slot2, function (slot0)
		slot0_1._fleetVOs[slot0.id] = slot0
	end)
	slot0_1:CheckLegalFleet()
end

slot0_0.SetCurrentFleet = function(slot0, slot1)
	slot0._currentFleetVO = slot0._fleetVOs[slot1]

	slot0._formationLogic:SetFleetVO(slot0._currentFleetVO)
	slot0:CheckLegalFleet()

	for slot5, slot6 in ipairs(slot0._legalFleetIdList) do
		if slot0._currentFleetVO.id == slot6 then
			slot0._curFleetIndex = slot5

			break
		end
	end
end

slot0_0.CheckLegalFleet = function(slot0)
	slot0._legalFleetIdList = {}

	for slot4, slot5 in pairs(slot0._fleetVOs) do
		if #slot5.ships > 0 and slot5.id ~= FleetProxy.PVP_FLEET_ID then
			table.insert(slot0._legalFleetIdList, slot5.id)
		end
	end

	table.sort(slot0._legalFleetIdList)
end

slot0_0.UpdateFleetView = function(slot0, slot1)
	slot0:displayFleetInfo()
	slot0:updateFleetBg()
	slot0._formationLogic:UpdateGridVisibility()
	slot0._formationLogic:ResetGrid(TeamType.Vanguard, slot0._currentForm ~= slot0_0.FORM_EDIT)
	slot0._formationLogic:ResetGrid(TeamType.Main, slot0._currentForm ~= slot0_0.FORM_EDIT)
	slot0._formationLogic:ResetGrid(TeamType.Submarine, slot0._currentForm ~= slot0_0.FORM_EDIT)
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

slot0_0.quickExitFunc = function(slot0)
	if slot0._currentForm == slot0_0.FORM_EDIT then
		slot0:emit(PreCombatMediator.ON_ABORT_EDIT)
	end

	slot0_0.super.quickExitFunc(slot0)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._backBtn, function ()
		local slot0
		slot0 = {}

		if slot0_1._currentForm == slot0_0.FORM_EDIT then
			table.insert(slot0, function (slot0_3)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					hideNo = false,
					zIndex = -100,
					content = i18n("battle_preCombatLayer_save_confirm"),
					onYes = function ()
						slot0_1:emit(PreCombatMediator.ON_COMMIT_EDIT, function ()
							pg.TipsMgr.GetInstance():ShowTips(i18n("battle_preCombatLayer_save_success"))
							slot0_3()
						end)
					end,
					onNo = function ()
						slot0_1:emit(PreCombatMediator.ON_ABORT_EDIT)
						slot0_3()
					end
				})
			end)
		end

		seriesAsync(slot0, function ()
			GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

			slot0_1:uiExitAnimating()
			LeanTween.delayedCall(0.3, System.Action(function ()
				slot0_1:emit(slot0_0.ON_CLOSE)
			end))
		end)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._startBtn, function ()
		local slot0
		slot0 = {}

		if slot0_1._currentForm == slot0_0.FORM_EDIT then
			table.insert(slot0, function (slot0_3)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					hideNo = false,
					zIndex = -100,
					content = i18n("battle_preCombatLayer_save_march"),
					onYes = function ()
						slot0_1:emit(PreCombatMediator.ON_COMMIT_EDIT, function ()
							pg.TipsMgr.GetInstance():ShowTips(i18n("battle_preCombatLayer_save_success"))
							slot0_3()
						end)
					end
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(PreCombatMediator.ON_START, slot0_1._currentFleetVO.id)
		end)
	end, SFX_UI_WEIGHANCHOR)
	onButton(slot0_1, slot0_1._nextPage, function ()
		slot0_1:emit(PreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex + 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._prevPage, function ()
		slot0_1:emit(PreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex - 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._checkBtn, function ()
		if slot0_1._currentForm == slot0_0.FORM_EDIT then
			slot0_1:emit(PreCombatMediator.ON_COMMIT_EDIT, function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("battle_preCombatLayer_save_success"))
				slot0_1._formationLogic:SwitchToPreviewMode()
			end)
		elseif slot0_1._currentForm == slot0_0.FORM_PREVIEW then
			slot0_1._formationLogic:SwitchToDisplayMode()
		else
			assert("currentForm error")
		end
	end, SFX_PANEL)

	slot0_1._currentForm = slot0_1.contextData.form
	slot0_1.contextData.form = nil

	slot0_1:UpdateFleetView(true)

	if slot0_1._currentForm == slot0_0.FORM_EDIT then
		slot0_1._formationLogic:SwitchToDisplayMode()
	else
		slot0_1._formationLogic:SwitchToPreviewMode()
	end

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)
	setActive(slot0_1._autoToggle, true)
	onToggle(slot0_1, slot0_1._autoToggle, function (slot0)
		slot0_1:emit(PreCombatMediator.ON_AUTO, {
			isOn = not slot0,
			toggle = slot0_1._autoToggle
		})

		if slot0 and slot0_1._subUseable == true then
			setActive(slot0_1._autoSubToggle, true)
			onToggle(slot0_1, slot0_1._autoSubToggle, function (slot0)
				slot0_1:emit(PreCombatMediator.ON_SUB_AUTO, {
					isOn = not slot0,
					toggle = slot0_1._autoSubToggle
				})
			end, SFX_PANEL, SFX_PANEL)
			triggerToggle(slot0_1._autoSubToggle, ys.Battle.BattleState.IsAutoSubActive())
		else
			setActive(slot0_1._autoSubToggle, false)
		end
	end, SFX_PANEL, SFX_PANEL)
	triggerToggle(slot0_1._autoToggle, ys.Battle.BattleState.IsAutoBotActive())
	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)
end

slot0_0.displayFleetInfo = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1 = slot0._currentFleetVO:getFleetType()

	setActive(slot0._vanguardGS.parent, slot1 == FleetType.Normal)
	setActive(slot0._mainGS.parent, slot1 == FleetType.Normal)

	slot2 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Vanguard))
	slot3 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Main))

	setActive(slot0._subGS.parent, slot1 == FleetType.Submarine)

	slot4 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Submarine))
	slot5 = slot0._currentFleetVO:GetCostSum()
	slot6 = slot0.contextData.system

	setActive(slot0._costContainer, slot6 ~= SYSTEM_DUEL)
	slot1_0.tweenNumText(slot0._costText, pg.battle_cost_template[slot6].oil_cost == 0 and 0 or slot5.oil)
	slot1_0.tweenNumText(slot0._vanguardGS, slot2)
	slot1_0.tweenNumText(slot0._mainGS, slot3)
	slot1_0.tweenNumText(slot0._subGS, slot4)
	setText(slot0._fleetNameText, slot1_0.defaultFleetName(slot0._currentFleetVO))
	setText(slot0._fleetNumText, slot0._currentFleetVO.id)
end

slot0_0.SetFleetStepper = function(slot0)
	if slot0.contextData.system == SYSTEM_DUEL or slot0._currentForm == slot0_0.FORM_EDIT then
		SetActive(slot0._nextPage, false)
		SetActive(slot0._prevPage, false)
	else
		SetActive(slot0._nextPage, slot0._curFleetIndex < #slot0._legalFleetIdList)
		SetActive(slot0._prevPage, slot0._curFleetIndex > 1)
	end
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
