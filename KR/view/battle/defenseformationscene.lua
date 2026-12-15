local slot0_0
slot0_0 = class("DefenseFormationScene", import("..base.BaseUI"))
slot0_0.RADIUS = 60
slot0_0.LONGPRESS_Y = 30
slot0_0.INTERVAL = math.pi / 2 / 6
slot0_0.MAX_FLEET_NUM = 6
slot0_0.MAX_SHIPP_NUM = 5
slot0_0.TOGGLE_DETAIL = "_detailToggle"
slot0_0.TOGGLE_FORMATION = "_formationToggle"
slot0_0.BUFF_TYEP = {
	blue = "blue",
	pink = "pink",
	cyan = "cyan"
}

slot0_0.getUIName = function(slot0)
	return "ExerciseFormationUI"
end

slot0_0.init = function(slot0)
	slot0.eventTriggers = {}
	slot0._blurLayer = slot0._tf:Find("blur_panel")
	slot0.backBtn = slot0._blurLayer:Find("top/back_btn")
	slot0._bottomPanel = slot0._blurLayer:Find("bottom")
	slot0._detailToggle = slot0._bottomPanel:Find("toggle_list/detail_toggle")
	slot0._formationToggle = slot0._bottomPanel:Find("toggle_list/formation_toggle")
	slot0._starTpl = slot0._tf:Find("star_tpl")
	slot1 = slot0._tf
	slot0._heroInfoTpl = slot1:Find("heroInfo")
	slot0._gridTFs = {
		vanguard = {},
		main = {}
	}
	slot0._gridFrame = slot0.rtAdapr:Find("GridFrame")

	for slot4 = 1, 3 do
		slot0._gridTFs[TeamType.Main][slot4] = slot0._gridFrame:Find("main_" .. slot4)
		slot0._gridTFs[TeamType.Vanguard][slot4] = slot0._gridFrame:Find("vanguard_" .. slot4)
	end

	slot0._heroContainer = slot0.rtAdapr:Find("HeroContainer")
	slot0._fleetInfo = slot0._blurLayer:Find("fleet_info")
	slot0._fleetNameText = slot0._fleetInfo:Find("fleet_name/Text")
	slot0._buffPanel = slot0.rtAdapr:Find("buff_list")
	slot0._buffGroup = slot0._buffPanel:Find("buff_group")
	slot0._buffModel = slot0:getTpl("buff_model", slot0._buffPanel)
	slot0._propertyFrame = slot0._blurLayer:Find("property_frame")
	slot0._cannonPower = slot0._propertyFrame:Find("cannon/Text")
	slot0._torpedoPower = slot0._propertyFrame:Find("torpedo/Text")
	slot0._AAPower = slot0._propertyFrame:Find("antiaircraft/Text")
	slot0._airPower = slot0._propertyFrame:Find("air/Text")
	slot0._cost = slot0._propertyFrame:Find("cost/Text")
	slot0._mainGS = slot0.rtAdapr:Find("gear_score/main/Text")
	slot0._vanguardGS = slot0.rtAdapr:Find("gear_score/vanguard/Text")
	slot0._airDominanceFrame = slot0._propertyFrame:Find("ac")

	if slot0._airDominanceFrame then
		setActive(slot0._airDominanceFrame, false)
	end

	slot0._attrFrame = slot0._blurLayer:Find("attr_frame")
	slot0._cardTpl = slot0._tf:Find("RectShipCardTpl")
	slot0._cards = {
		[TeamType.Main] = {},
		[TeamType.Vanguard] = {}
	}

	setActive(slot0._attrFrame, false)
	setActive(slot0._cardTpl, false)
	setAnchoredPosition(slot0._bottomPanel, {
		y = -90
	})

	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot0._heroInfoTpl, slot0._gridTFs)

	slot0:Register()
end

slot0_0.Register = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1._formationLogic

	slot1_1:AddHeroInfoModify(function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7
		slot2 = slot1:getConfigTable()
		slot3 = pg.ship_data_template[slot1.configId]
		slot4 = slot0:Find("info")
		slot5 = slot4:Find("stars")
		slot6 = slot1:getStar()

		for slot10 = 1, slot6 do
			cloneTplTo(slot0_1._starTpl, slot5)
		end

		slot7 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot7 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(slot4:Find("type"), slot7, true)
		setText(slot4:Find("frame/lv_contain/lv"), slot1.level)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddLongPress(function (slot0, slot1, slot2)
		slot0_1:emit(DefenseFormationMedator.OPEN_SHIP_INFO, slot1.id, slot2, slot0_0.TOGGLE_FORMATION)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddClick(function (slot0, slot1)
		slot0_1:emit(DefenseFormationMedator.CHANGE_FLEET_SHIP, slot0, slot1)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddBeginDrag(function (slot0)
		local slot1
		slot1 = slot0:Find("info")

		setButtonEnabled(slot0_1.backBtn, false)
		setToggleEnabled(slot0_1._detailToggle, false)
		SetActive(slot1, false)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddEndDrag(function (slot0)
		local slot1
		slot1 = slot0:Find("info")

		setButtonEnabled(slot0_1.backBtn, true)
		setToggleEnabled(slot0_1._detailToggle, true)
		SetActive(slot1, true)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddShiftOnly(function (slot0)
		slot0_1:emit(DefenseFormationMedator.CHANGE_FLEET_SHIPS_ORDER, slot0)
	end)

	slot1_1 = slot0_1._formationLogic

	slot1_1:AddRemoveShip(function (slot0, slot1)
		slot0_1:emit(DefenseFormationMedator.REMOVE_SHIP, slot0, slot1)
	end)

	slot1_1 = function(slot0)
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("defense_formation_tip_npc"),
			onYes = slot0,
			onNo = slot0
		})
	end

	slot2 = slot0_1._formationLogic

	slot2:AddCheckRemove(function (slot0_2, slot1_2, slot2, slot3, slot4)
		local slot5
		if not slot3:canRemove(slot2) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot2:getName(), "", Fleet.C_TEAM_NAME[slot4]))
			slot0_2()
		elseif table.getCount(slot3.mainShips) == 1 and slot4 == TeamType.Main or table.getCount(slot3.vanguardShips) == 1 and slot4 == TeamType.Vanguard then
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				content = i18n("exercise_clear_fleet_tip"),
				onYes = function ()
					if not getProxy(FleetProxy):getFleetById(1):ExistActNpcShip() then
						slot1_2()
					else
						slot1_1(slot0_2)
					end
				end,
				onNo = slot0_2
			})
		else
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				hideNo = false,
				zIndex = -30,
				content = i18n("ship_formationUI_quest_remove", slot2:getName()),
				onYes = slot1_2,
				onNo = slot0_2
			})
		end
	end)

	slot2 = slot0_1._formationLogic

	slot2:AddGridTipClick(function (slot0, slot1)
		slot0_1:emit(DefenseFormationMedator.CHANGE_FLEET_SHIP, nil, slot0)
	end)
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1

	slot0._formationLogic:SetShipVOs(slot1)
end

slot0_0.SetFleet = function(slot0, slot1)
	slot0._currentFleetVO = slot1

	slot0._formationLogic:SetFleetVO(slot1)
end

slot0_0.UpdateFleetView = function(slot0, slot1)
	slot0:displayFleetInfo()
	slot0._formationLogic:ResetGrid(TeamType.Vanguard)
	slot0._formationLogic:ResetGrid(TeamType.Main)
	slot0:resetFormationComponent()
	slot0:updateAttrFrame()

	if slot1 then
		slot0._formationLogic:LoadAllCharacter()
	else
		slot0._formationLogic:SetAllCharacterPos()
	end
end

slot0_0.SetFleetNameLabel = function(slot0)
	setText(slot0._fleetNameText, i18n("exercise_formation_title"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1._currentDragDelegate then
			LuaHelper.triggerEndDrag(slot0_1._currentDragDelegate)
		end

		if slot0_1._attrFrame.gameObject.activeSelf then
			triggerToggle(slot0_1._formationToggle, true)
		else
			slot0_1:emit(DefenseFormationMedator.COMMIT_FLEET, function ()
				slot0_1:emit(slot0_0.ON_BACK)
			end)
		end
	end, SOUND_BACK)
	onToggle(slot0_1, slot0_1._detailToggle, function (slot0)
		if slot0_1._currentDragDelegate then
			LuaHelper.triggerEndDrag(slot0_1._currentDragDelegate)
		end

		if slot0 then
			slot0_1:displayAttrFrame()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._formationToggle, function (slot0)
		if slot0_1._currentDragDelegate then
			LuaHelper.triggerEndDrag(slot0_1._currentDragDelegate)
		end

		if slot0 then
			slot0_1:hideAttrFrame()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._attrFrame, function ()
		triggerToggle(slot0_1._formationToggle, true)
	end, SFX_PANEL)
	slot0_1:UpdateFleetView(true)

	if slot0_1.contextData.toggle ~= nil then
		triggerToggle(slot0_1[slot0_1.contextData.toggle], true)
	end

	shiftPanel(slot0_1._bottomPanel, nil, 0, nil, 0.5, true, true)
end

slot0_0.resetFormationComponent = function(slot0)
	removeAllChildren(slot0._buffGroup)

	for slot5, slot6 in ipairs({}) do
		slot7 = cloneTplTo(slot0._buffModel, slot0._buffGroup)

		tf(slot7):SetAsFirstSibling()
		SetActive(slot7:Find("dot_list/" .. slot6.type), true)

		slot7:Find("buff_describe"):GetComponent(typeof(Text)).text = slot6.describe
	end

	SetActive(slot0._gridTFs.main[1]:Find("flag"), #slot0._currentFleetVO:getTeamByName(TeamType.Main) ~= 0)
end

slot0_0.shiftCard = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0._cards[slot3]

	if #slot4 > 0 then
		slot5 = slot4[slot2]
		slot4[slot2] = slot4[slot1]
		slot4[slot1] = slot5
	end

	slot0._shiftIndex = slot2
end

slot0_0.sortCardSiblingIndex = function(slot0)
	local slot1, slot2
	slot1 = slot0._cards[TeamType.Main]
	slot2 = slot0._cards[TeamType.Vanguard]

	if #slot1 > 0 or #slot2 > 0 then
		for slot6 = 1, #slot1 do
			slot1[slot6].tr:SetSiblingIndex(slot6)
		end

		for slot6 = 1, #slot2 do
			slot2[slot6].tr:SetSiblingIndex(slot6)
		end
	end
end

slot0_0.displayFleetInfo = function(slot0)
	local slot2, slot3, slot4
	slot1 = slot0._currentFleetVO:GetPropertiesSum()
	slot2 = slot0._currentFleetVO:GetGearScoreSum(TeamType.Vanguard)
	slot3 = slot0._currentFleetVO:GetGearScoreSum(TeamType.Main)
	slot4 = slot0._currentFleetVO:GetCostSum()

	slot0.tweenNumText(slot0._cannonPower, slot1.cannon)
	slot0.tweenNumText(slot0._torpedoPower, slot1.torpedo)
	slot0.tweenNumText(slot0._AAPower, slot1.antiAir)
	slot0.tweenNumText(slot0._airPower, slot1.air)
	slot0.tweenNumText(slot0._cost, slot4.oil)
	slot0.tweenNumText(slot0._vanguardGS, slot2)
	slot0.tweenNumText(slot0._mainGS, slot3)
	setActive(slot0.rtAdapr:Find("gear_score"), true)
	slot0:SetFleetNameLabel()
end

slot0_0.hideAttrFrame = function(slot0)
	SetActive(slot0._attrFrame, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._blurLayer, slot0._tf)
end

slot0_0.displayAttrFrame = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._blurLayer)
	SetActive(slot0._attrFrame, true)
	slot0:initAttrFrame()
end

slot0_0.initAttrFrame = function(slot0)
	local slot9
	slot1 = {
		[TeamType.Main] = "main",
		[TeamType.Vanguard] = "vanguard"
	}
	slot3 = false

	for slot7, slot8 in pairs({
		[TeamType.Main] = slot0._currentFleetVO.mainShips,
		[TeamType.Vanguard] = slot0._currentFleetVO.vanguardShips
	}) do
		slot9 = slot0._cards[slot7]

		if #slot9 == 0 then
			slot10 = slot0._attrFrame:Find(slot1[slot7] .. "/list")

			for slot14 = 1, 3 do
				table.insert(slot9, FormationCard.New(cloneTplTo(slot0._cardTpl, slot10).gameObject))
			end

			slot3 = true
		end
	end

	if slot3 then
		slot0:updateAttrFrame()
	end
end

slot0_0.updateAttrFrame = function(slot0)
	local slot7
	for slot5, slot6 in pairs({
		[TeamType.Main] = slot0._currentFleetVO.mainShips,
		[TeamType.Vanguard] = slot0._currentFleetVO.vanguardShips
	}) do
		slot7 = slot0._cards[slot5]

		if #slot7 > 0 then
			for slot11 = 1, 3 do
				if slot11 <= #slot6 then
					slot12 = slot0.shipVOs[slot6[slot11]]

					slot7[slot11]:update(slot12)
					slot7[slot11]:updateProps(slot0:getCardAttrProps(slot12))
				else
					slot7[slot11]:update(nil)
				end

				slot0:attachOnCardButton(slot7[slot11], slot5)
			end
		end
	end

	slot0:updateUltimateTitle()
	setActive(slot0._attrFrame:Find(TeamType.Submarine), false)
end

slot0_0.updateUltimateTitle = function(slot0)
	local slot1, slot2
	slot1 = slot0._cards[TeamType.Main]

	if #slot1 > 0 then
		for slot5 = 1, #slot1 do
			setActive(slot1[slot5].shipState, slot5 == 1)
		end
	end

	slot2 = slot0._cards[TeamType.Vanguard]

	if #slot2 > 0 then
		for slot6 = 1, #slot2 do
			setActive(slot2[slot6].shipState, false)
		end
	end
end

slot0_0.getCardAttrProps = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getProperties()
	slot3 = slot1:getShipCombatPower()
	slot4 = slot1:getBattleTotalExpend()

	return {
		{
			i18n("word_attr_durability"),
			tostring(math.floor(slot2.durability))
		},
		{
			i18n("word_attr_luck"),
			"" .. tostring(math.floor(slot4))
		},
		{
			i18n("word_synthesize_power"),
			"<color=#ffff00>" .. slot3 .. "</color>"
		}
	}
end

slot0_0.attachOnCardButton = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = GetOrAddComponent(slot1_1.go, "EventTriggerListener")
	slot0_1.eventTriggers[slot3_1] = true

	slot3_1:RemovePointClickFunc()
	slot3_1:RemoveBeginDragFunc()
	slot3_1:RemoveDragFunc()
	slot3_1:RemoveDragEndFunc()
	slot3_1:AddPointClickFunc(function (slot0, slot1)
		if not slot0_1.carddrag and slot0 == slot1_1.go then
			if slot1_1.shipVO then
				slot0_1:emit(DefenseFormationMedator.OPEN_SHIP_INFO, slot1_1.shipVO.id, slot0_1._currentFleetVO, slot0_0.TOGGLE_DETAIL)
			else
				slot0_1:emit(DefenseFormationMedator.CHANGE_FLEET_SHIP, slot1_1.shipVO, slot2_1)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
		end
	end)

	if slot1_1.shipVO then
		local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot12_1, slot13_1
		slot4_1 = slot0_1._cards[slot2_1]
		slot5_1 = slot1_1.tr.parent
		slot5_1 = slot5_1:GetComponent("ContentSizeFitter")
		slot6_1 = slot1_1.tr.parent
		slot6_1 = slot6_1:GetComponent("HorizontalLayoutGroup")
		slot7_1 = slot1_1.tr.rect.width * 0.5
		slot8_1 = nil
		slot9_1 = 0
		slot10_1 = {}

		slot12_1 = function()
			for slot3 = 1, #slot4_1 do
				slot4_1[slot3].tr.anchoredPosition = slot10_1[slot3]
			end
		end

		slot13_1 = Timer.New(function ()
			for slot3 = 1, #slot4_1 do
				if slot4_1[slot3] ~= slot1_1 then
					slot4_1[slot3].tr.anchoredPosition = slot4_1[slot3].tr.anchoredPosition * 0.5 + Vector2(slot10_1[slot3].x, slot10_1[slot3].y) * 0.5
				end
			end

			if slot8_1 and slot9_1 <= Time.realtimeSinceStartup then
				slot3_1:OnDrag(slot8_1)

				slot8_1 = nil
			end
		end, 0.03333333333333333, -1)

		slot3_1:AddBeginDragFunc(function ()
			if slot0_1.carddrag then
				return
			end

			slot0_1._currentDragDelegate = slot3_1
			slot0_1.carddrag = slot1_1
			slot5_1.enabled = false
			slot6_1.enabled = false

			slot1_1.tr:SetSiblingIndex(#slot4_1)

			for slot3 = 1, #slot4_1 do
				if slot4_1[slot3] == slot1_1 then
					slot0_1._shiftIndex = slot3
				end

				slot10_1[slot3] = slot4_1[slot3].tr.anchoredPosition
			end

			slot13_1:Start()
			LeanTween.scale(slot1_1.paintingTr, Vector3(1.1, 1.1, 0), 0.3)
		end)
		slot3_1:AddDragFunc(function (slot0, slot1)
			local slot2, slot3
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot2 = slot1_1.tr.localPosition
			slot2.x = slot0_1:change2ScrPos(slot1_1.tr.parent, slot1.position).x
			slot1_1.tr.localPosition = slot2

			if Time.realtimeSinceStartup < slot9_1 then
				slot8_1 = slot1

				return
			end

			slot3 = 1

			for slot7 = 1, #slot4_1 do
				if slot4_1[slot7] ~= slot1_1 and slot4_1[slot7].shipVO and slot1_1.tr.localPosition.x > slot4_1[slot7].tr.localPosition.x + (slot3 < slot0_1._shiftIndex and 1.1 or -1.1) * slot7_1 then
					slot3 = slot3 + 1
				end
			end

			if slot0_1._shiftIndex ~= slot3 then
				slot0_1._formationLogic:Shift(slot0_1._shiftIndex, slot3, slot2_1)
				slot0_1:shiftCard(slot0_1._shiftIndex, slot3, slot2_1)

				slot9_1 = Time.realtimeSinceStartup + 0.15
			end
		end)
		slot3_1:AddDragEndFunc(function (slot0, slot1)
			local slot3
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot0_1._currentDragDelegate = nil
			slot3_1.enabled = false
			slot3 = LeanTween.value(slot1_1.go, slot1_1.tr.anchoredPosition.x, slot10_1[slot0_1._shiftIndex].x, math.min(math.abs(slot1_1.tr.anchoredPosition.x - slot10_1[slot0_1._shiftIndex].x) / 200, 1) * 0.3)
			slot3 = slot3:setEase(LeanTweenType.easeOutCubic)
			slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot1 = slot1_1.tr.anchoredPosition
				slot1.x = slot0
				slot1_1.tr.anchoredPosition = slot1
			end))

			slot3:setOnComplete(System.Action(function ()
				slot12_1()

				slot5_1.enabled = true
				slot6_1.enabled = true
				slot0_1._shiftIndex = nil

				slot13_1:Stop()
				slot0_1:updateUltimateTitle()
				slot0_1._formationLogic:SortSiblingIndex()
				slot0_1:sortCardSiblingIndex()
				slot0_1:emit(DefenseFormationMedator.CHANGE_FLEET_SHIPS_ORDER, slot0_1._currentFleetVO)
				LeanTween.scale(slot1_1.paintingTr, Vector3(1, 1, 0), 0.3)

				slot3_1.enabled = true
				slot0_1.carddrag = nil
			end))
		end)
	end
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, GameObject.Find("OverlayCamera"):GetComponent("Camera"))
end

slot0_0.tweenNumText = function(slot0_1, slot1, slot2)
	local slot7
	slot7 = slot1

	LeanTween.value(go(slot0_1), 0, math.floor(slot7), slot2 or 0.7):setOnUpdate(System.Action_float(function (slot0)
		setText(slot0_1, math.floor(slot0))
	end))
end

slot0_0.GetFleetCount = function(slot0)
	return 1
end

slot0_0.recyclePainting = function(slot0)
	for slot4, slot5 in pairs(slot0._cards) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:clear()
		end
	end
end

slot0_0.willExit = function(slot0)
	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end

	if slot0._attrFrame.gameObject.activeSelf then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._blurLayer, slot0._tf)
	end

	pg.TimeMgr.GetInstance():RemoveTimer(slot0.ActiveToggletimer1)

	slot0.ActiveToggletimer1 = nil

	pg.TimeMgr.GetInstance():RemoveTimer(slot0.ActiveToggletimer)

	slot0.ActiveToggletimer = nil

	slot0._formationLogic:Destroy()
	slot0:recyclePainting()
end

return slot0_0
