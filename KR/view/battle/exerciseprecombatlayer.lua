local slot1, slot0_0
slot0_0 = class("ExercisePreCombatLayer", import("view.battle.PreCombatLayer"))
slot1 = import("..ship.FormationUI")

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

slot0_0.CommonInit = function(slot0)
	slot0_0.super.CommonInit(slot0)

	slot0._ticket = slot0._costContainer:Find("ticket")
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

	slot1:AddHeroInfoModify(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9
		slot2:SetLocalScale(Vector3(0.65, 0.65, 1))
		SetActive(slot0, true)

		slot3 = findTF(slot0, "info")
		slot4 = findTF(slot3, "stars")
		slot5 = slot1.energy <= Ship.ENERGY_MID
		slot6 = findTF(slot3, "energy")

		if slot5 then
			slot7, slot8 = slot1:getEnergyPrint()
			slot9 = GetSpriteFromAtlas("energy", slot7)

			if not slot9 then
				warning("找不到疲劳")
			end

			setImageSprite(slot6, slot9)
		end

		setActive(slot6, slot5 and slot0_1.contextData.system ~= SYSTEM_DUEL)

		slot7 = slot1:getStar()

		for slot11 = 1, slot7 do
			cloneTplTo(slot0_1._starTpl, slot4)
		end

		slot8 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot8 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(findTF(slot3, "type"), slot8, true)
		setText(findTF(slot3, "frame/lv_contain/lv"), slot1.level)
		setActive(slot3:Find("expbuff"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddLongPress(function (slot0, slot1, slot2)
		slot0_1:emit(ExercisePreCombatMediator.OPEN_SHIP_INFO, slot1.id, slot2)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddClick(function (slot0, slot1, slot2)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_CLICK)
		slot0_1:emit(ExercisePreCombatMediator.CHANGE_FLEET_SHIP, slot0, slot2, slot1)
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

	slot1:AddShiftOnly(function (slot0)
		slot0_1:emit(ExercisePreCombatMediator.CHANGE_FLEET_SHIPS_ORDER, slot0)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddRemoveShip(function (slot0, slot1)
		slot0_1:emit(ExercisePreCombatMediator.REMOVE_SHIP, slot0, slot1)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckRemove(function (slot0, slot1, slot2, slot3, slot4)
		local slot5
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			hideNo = false,
			zIndex = -100,
			content = i18n("battle_preCombatLayer_quest_leaveFleet", slot2:getConfigTable().name),
			onYes = slot1,
			onNo = slot0
		})
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToDisplayMode(function ()
		slot0_1._currentForm = slot0_0.FORM_EDIT
		slot0_1._checkBtn:GetComponent("Button").interactable = true

		setActive(slot0_1._checkBtn:Find("save"), true)
		setActive(slot0_1._checkBtn:Find("edit"), false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToShiftMode(function ()
		slot0_1._checkBtn:GetComponent("Button").interactable = false
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddSwitchToPreviewMode(function ()
		slot0_1._currentForm = slot0_0.FORM_PREVIEW
		slot0_1._checkBtn:GetComponent("Button").interactable = true

		setActive(slot0_1._checkBtn:Find("save"), false)
		setActive(slot0_1._checkBtn:Find("edit"), true)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddGridTipClick(function (slot0, slot1)
		slot0_1:emit(ExercisePreCombatMediator.CHANGE_FLEET_SHIP, nil, slot1, slot0)
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:disableAllStepper()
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
						slot0_1:emit(ExercisePreCombatMediator.ON_COMMIT_EDIT, function ()
							pg.TipsMgr.GetInstance():ShowTips(i18n("battle_preCombatLayer_save_success"))
							slot0_3()
						end)
					end,
					onNo = slot0_3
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
						slot0_1:emit(ExercisePreCombatMediator.ON_COMMIT_EDIT, function ()
							slot0_1._formationLogic:SwitchToPreviewMode()
							pg.TipsMgr.GetInstance():ShowTips(i18n("battle_preCombatLayer_save_success"))
							slot0_3()
						end)
					end
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(ExercisePreCombatMediator.ON_START, slot0_1._currentFleetVO.id)
		end)
	end, SFX_UI_WEIGHANCHOR)
	onButton(slot0_1, slot0_1._nextPage, function ()
		slot0_1:emit(ExercisePreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex + 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._prevPage, function ()
		slot0_1:emit(ExercisePreCombatMediator.ON_CHANGE_FLEET, slot0_1._legalFleetIdList[slot0_1._curFleetIndex - 1])
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._checkBtn, function ()
		if slot0_1._currentForm == slot0_0.FORM_EDIT then
			slot0_1:emit(ExercisePreCombatMediator.ON_COMMIT_EDIT, function ()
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

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	if slot0_1.contextData.system == SYSTEM_DUEL then
		setActive(slot0_1._autoToggle, false)
		setActive(slot0_1._autoSubToggle, false)
	else
		setActive(slot0_1._autoToggle, true)
		onToggle(slot0_1, slot0_1._autoToggle, function (slot0)
			slot0_1:emit(ExercisePreCombatMediator.ON_AUTO, {
				isOn = not slot0,
				toggle = slot0_1._autoToggle
			})

			if slot0 and slot0_1._subUseable == true then
				setActive(slot0_1._autoSubToggle, true)
				onToggle(slot0_1, slot0_1._autoSubToggle, function (slot0)
					slot0_1:emit(ExercisePreCombatMediator.ON_SUB_AUTO, {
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
	end

	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)

	if slot0_1._currentForm == slot0_0.FORM_PREVIEW and slot0_1.contextData.system == SYSTEM_DUEL and #slot0_1._currentFleetVO.mainShips <= 0 then
		triggerButton(slot0_1._checkBtn)
	end
end

slot0_0.disableAllStepper = function(slot0)
	SetActive(slot0._nextPage, false)
	SetActive(slot0._prevPage, false)
end

slot0_0.willExit = function(slot0)
	local slot1
	if slot0._currentForm == slot0_0.FORM_EDIT then
		slot1 = getProxy(FleetProxy)
		slot0.contextData.EdittingFleet = slot1.EdittingFleet

		slot1:abortEditting()
	end

	slot0_0.super.willExit(slot0)

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end
end

return slot0_0
