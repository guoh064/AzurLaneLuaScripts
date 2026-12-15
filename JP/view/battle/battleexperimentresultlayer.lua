local slot0_0
slot0_0 = class("BattleExperimentResultLayer", import(".BattleContributionResultLayer"))

slot0_0.setPoint = function(slot0)
	slot0._contributionPoint = 0
end

slot0_0.skip = function(slot0)
	local slot1
	for slot4, slot5 in ipairs(slot0._delayLeanList) do
		LeanTween.cancel(slot5)
	end

	if slot0._stateFlag == slot0_0.STATE_RANK_ANIMA then
		-- Nothing
	elseif slot0._stateFlag == slot0_0.STATE_REPORT then
		slot1 = slot0._conditionContainer.childCount

		while slot1 > 0 do
			SetActive(slot0._conditionContainer:GetChild(slot1 - 1), true)

			slot1 = slot1 - 1
		end

		SetActive(slot0._bg:Find("jieuan01/tips"), true)

		slot0._stateFlag = slot0_0.STATE_REPORTED
	elseif slot0._stateFlag == slot0_0.STATE_REPORTED then
		slot0:displayBG()
		SetActive(slot0._bg:Find("jieuan01/tips"), false)
	end
end

slot0_0.displayBG = function(slot0_1)
	local slot1
	slot1 = rtf(slot0_1._grade)

	LeanTween.moveX(rtf(slot0_1._conditions), 1300, slot0_0.DURATION_MOVE)
	LeanTween.scale(slot0_1._grade, Vector3(0.6, 0.6, 0), slot0_0.DURATION_MOVE)
	LeanTween.moveLocal(go(slot1), slot0_1._gradeUpperLeftPos, slot0_0.DURATION_MOVE):setOnComplete(System.Action(function ()
		slot0_1:displayShips()
		slot0_1:showRightBottomPanel()
		triggerButton(slot0_1._statisticsBtn)
		slot0_1:skipAtkAnima(slot0_1._atkContainerNext)
		slot0_1:skipAtkAnima(slot0_1._atkContainer)
		setActive(slot0_1._statisticsBtn, false)

		slot0_1._stateFlag = slot0_0.STATE_DISPLAY
	end))
	setActive(slot0_1._bg:Find("jieuan01/Bomb"), false)
end

slot0_0.closeStatistics = function(slot0)
end

slot0_0.displayShips = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot15, slot17, slot18, slot19, slot20, slot21, slot23
	slot0_1._expTFs = {}
	slot0_1._nameTxts = {}
	slot0_1._initExp = {}
	slot0_1._skipExp = {}
	slot0_1._subSkipExp = {}
	slot0_1._subCardAnimaFuncList = {}
	slot1 = {}
	slot2 = slot0_1.shipVOs

	for slot6, slot7 in ipairs(slot2) do
		slot1[slot7.id] = slot7
	end

	slot3 = slot0_1.contextData.statistics

	for slot7, slot8 in ipairs(slot2) do
		if slot3[slot8.id] then
			slot3[slot8.id].vo = slot8
		end
	end

	slot4 = slot0_1.contextData.oldMainShips
	slot5 = 0

	for slot9, slot10 in ipairs(slot4) do
		slot11 = slot3[slot10.id]

		if slot11 and slot5 < slot11.output then
			slot0_1.mvpShipVO = slot10
			slot5 = slot11.output
		end
	end

	slot0_1._atkFuncs = {}
	slot0_1._commonAtkTplList = {}
	slot0_1._subAtkTplList = {}
	slot6, slot7 = nil

	SetActive(slot0_1._atkToggle, #slot4 > 6)

	if #slot4 > 6 then
		onToggle(slot0_1, slot0_1._atkToggle, function (slot0)
			SetActive(slot0_1._atkContainer, slot0)
			SetActive(slot0_1._atkContainerNext, not slot0)

			if slot0 then
				slot0_1:skipAtkAnima(slot0_1._atkContainerNext)
			else
				slot0_1:skipAtkAnima(slot0_1._atkContainer)
			end
		end, SFX_PANEL)
	end

	slot8 = {}
	slot9 = {}

	for slot13, slot14 in ipairs(slot4) do
		slot15 = slot1[slot14.id]

		if slot3[slot14.id] then
			slot17 = table.contains(ShipType.SubShipType, ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot14.configId).type)
			slot18, slot19 = nil
			slot20 = 0

			if slot13 > 6 then
				slot19 = slot0_1._atkContainerNext
				slot20 = 7
			else
				slot19 = slot0_1._atkContainer
				slot20 = 1
			end

			slot18 = cloneTplTo(slot0_1._atkTpl, slot19)
			slot21 = slot18.localPosition
			slot21.x = slot21.x + (slot13 - slot20) * 74
			slot21.y = slot21.y + (slot13 - slot20) * -124
			slot18.localPosition = slot21
			slot23 = slot18:Find("result/type")
			slot18:Find("result/mask/icon"):GetComponent(typeof(Image)).sprite = LoadSprite("herohrzicon/" .. slot14:getPainting())

			setImageSprite(slot23, GetSpriteFromAtlas("shiptype", shipType2print(slot14:getShipType())), true)
			slot0_1:setAtkAnima(slot18, slot19, slot3[slot14.id].output / slot5, slot5, slot0_1.mvpShipVO == slot14, slot3[slot14.id].output, slot3[slot14.id].kill_count)

			if slot14.id == slot3._flagShipID then
				slot0_1.flagShipVO = slot14
			end
		end
	end
end

return slot0_0
