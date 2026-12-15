local slot0_0, slot1_0
slot0_0 = class("PreCombatLayerSubmarine", import(".PreCombatLayer"))
slot1_0 = import("..ship.FormationUI")

slot0_0.init = function(slot0)
	slot0:CommonInit()

	slot1 = slot0._tf:Find("adapt/middle")

	SetActive(slot1:Find("gear_score/main"), false)
	SetActive(slot1:Find("gear_score/vanguard"), false)
	SetActive(slot1:Find("gear_score/submarine"), true)
	setActive(slot0._bgFleet, false)
	setActive(slot0._bgSub, true)

	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot0._heroInfo, slot0._gridTFs)

	slot0:Register()
end

slot0_0.SetFleets = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = _.filter(_.values(slot1), function (slot0)
		return slot0:getFleetType() == FleetType.Submarine
	end)
	slot0_1._fleetVOs = {}
	slot0_1._fleetIDList = {}
	slot3_1 = 0

	_.each(slot2, function (slot0)
		slot0_1._fleetVOs[slot0.id] = slot0

		if #slot0.ships > 0 then
			table.insert(slot0_1._fleetIDList, slot0.id)

			slot3_1 = slot3_1 + 1
		end
	end)

	if slot3_1 == 0 then
		table.insert(slot0_1._fleetIDList, slot2[1].id)
	end

	table.sort(slot0_1._fleetIDList, function (slot0, slot1)
		return slot0 < slot1
	end)
end

slot0_0.SetCurrentFleet = function(slot0, slot1)
	slot0._currentFleetVO = slot0._fleetVOs[slot1 or slot0._fleetIDList[1]]

	slot0._formationLogic:SetFleetVO(slot0._currentFleetVO)
end

slot0_0.UpdateFleetView = function(slot0, slot1)
	slot0:displayFleetInfo()
	slot0._formationLogic:UpdateGridVisibility()
	slot0._formationLogic:ResetGrid(TeamType.Submarine, slot0._currentForm ~= slot0_0.FORM_EDIT)

	if slot1 then
		slot0._formationLogic:LoadAllCharacter()
	else
		slot0._formationLogic:SetAllCharacterPos()
	end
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
		local slot0
		slot0 = slot0_1:getNextFleetID()

		if slot0 then
			slot0_1:emit(PreCombatMediator.ON_CHANGE_FLEET, slot0, true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._prevPage, function ()
		local slot0
		slot0 = slot0_1:getPrevFleetID()

		if slot0 then
			slot0_1:emit(PreCombatMediator.ON_CHANGE_FLEET, slot0, true)
		end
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
	setActive(slot0_1._autoToggle, false)
	setActive(slot0_1._autoSubToggle, false)
	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)
end

slot0_0.getNextFleetID = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0._fleetIDList) do
		if slot6 == slot0._currentFleetVO.id then
			slot1 = slot5

			break
		end
	end

	return slot0._fleetIDList[slot1 + 1]
end

slot0_0.getPrevFleetID = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0._fleetIDList) do
		if slot6 == slot0._currentFleetVO.id then
			slot1 = slot5

			break
		end
	end

	return slot0._fleetIDList[slot1 - 1]
end

slot0_0.displayFleetInfo = function(slot0)
	local slot1, slot2
	slot1 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Submarine))
	slot2 = slot0._currentFleetVO:GetCostSum()

	setActive(slot0._popup, true)
	slot1_0.tweenNumText(slot0._costText, slot2.oil)
	slot1_0.tweenNumText(slot0._subGS, slot1)
	setText(slot0._fleetNameText, slot1_0.defaultFleetName(slot0._currentFleetVO))
	setText(slot0._fleetNumText, slot0._currentFleetVO.id - 10)
end

slot0_0.SetFleetStepper = function(slot0)
	if slot0._currentForm == slot0_0.FORM_EDIT then
		SetActive(slot0._nextPage, false)
		SetActive(slot0._prevPage, false)
	else
		setActive(slot0._nextPage, slot0:getNextFleetID() ~= nil)
		setActive(slot0._prevPage, slot0:getPrevFleetID() ~= nil)
	end
end

return slot0_0
