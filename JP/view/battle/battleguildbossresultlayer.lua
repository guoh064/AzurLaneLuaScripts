local slot0_0
slot0_0 = class("BattleGuildBossResultLayer", import(".BattleResultLayer"))

slot0_0.showRightBottomPanel = function(slot0_1)
	local slot1
	slot0_0.super.showRightBottomPanel(slot0_1)
	SetActive(slot0_1._rightBottomPanel, false)

	slot1 = slot0_1._blurConatiner:Find("activitybossConfirmPanel")

	setActive(slot1, true)
	onButton(slot0_1, slot1:Find("statisticsBtn"), function ()
		triggerButton(slot0_1._statisticsBtn)
	end, SFX_PANEL)
	setText(slot1:Find("confirmBtn/Image"), i18n("text_confirm"))
	onButton(slot0_1, slot1:Find("confirmBtn"), function ()
		triggerButton(slot0_1._confirmBtn)
	end, SFX_CONFIRM)
	setText(slot1:Find("confirmBtn/Image"), i18n("text_confirm"))
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	slot0:setPoint()
end

slot0_0.setGradeLabel = function(slot0)
	local slot2
	slot2 = slot0._tf:Find("grade/Xyz/bg14")

	setActive(slot0._tf:Find("grade/Xyz/bg13"), false)
	LoadImageSpriteAsync("battlescore/grade_label_clear", slot2, false)
end

slot0_0.rankAnimaFinish = function(slot0_1)
	setActive(slot0_1._conditionBGNormal, false)
	setActive(slot0_1._conditionBGContribute, true)
	slot0_1:setCondition(i18n("battle_result_total_damage"), slot0_1.contextData.statistics.specificDamage, COLOR_BLUE)
	slot0_1:setCondition(i18n("battle_result_contribution"), slot0_1._contributionPoint, COLOR_YELLOW)
	table.insert(slot0_1._delayLeanList, LeanTween.delayedCall(1, System.Action(function ()
		slot0_1._stateFlag = slot0_0.STATE_REPORTED

		SetActive(slot0_1._bg:Find("jieuan01/tips"), true)
	end)).id)

	slot0_1._stateFlag = slot0_0.STATE_REPORT
end

slot0_0.setCondition = function(slot0, slot1, slot2, slot3)
	local slot5, slot8, slot4_1
	slot4_1 = cloneTplTo(slot0._conditionContributeTpl, slot0._conditionContainer)

	setActive(slot4_1, false)

	slot5 = nil
	slot4_1:Find("text"):GetComponent(typeof(Text)).text = setColorStr(slot1, "#FFFFFFFF")
	slot4_1:Find("value"):GetComponent(typeof(Text)).text = setColorStr(slot2, slot3)
	slot8 = slot0._conditionContainer.childCount - 1

	if slot8 > 0 then
		table.insert(slot0._delayLeanList, LeanTween.delayedCall(slot0_0.CONDITIONS_FREQUENCE * slot8, System.Action(function ()
			setActive(slot4_1, true)
		end)).id)
	else
		setActive(slot4_1, true)
	end
end

slot0_0.setActId = function(slot0, slot1)
end

slot0_0.showRewardInfo = function(slot0)
	slot0._stateFlag = slot0_0.STATE_REWARD

	SetActive(slot0._bg:Find("jieuan01/tips"), false)
	slot0:displayBG()
end

slot0_0.setPoint = function(slot0)
	slot0._contributionPoint = 0
	slot1 = pg.guildset.guild_damage_resource.key_value

	for slot5, slot6 in ipairs(slot0.contextData.drops) do
		if slot6.configId == slot1 then
			slot0._contributionPoint = slot6.count
		end
	end

	setActive(slot0._tf:Find("blur_container/activitybossConfirmPanel/playAgain"), false)
end

slot0_0.displayShips = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot16, slot18, slot19, slot20, slot21, slot22, slot23, slot24, slot25, slot26, slot27, slot28, slot31, slot32, slot33, slot34, slot35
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

	slot4, slot5 = nil

	if slot3.mvpShipID and slot3.mvpShipID ~= 0 then
		slot4 = slot3[slot3.mvpShipID]
		slot5 = slot4.output
	else
		slot5 = 0
	end

	slot6 = slot0_1.contextData.oldMainShips
	slot0_1._atkFuncs = {}
	slot7, slot8 = nil

	SetActive(slot0_1._atkToggle, #slot6 > 6)

	if #slot6 > 6 then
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

	slot9 = {}
	slot10 = {}

	for slot14, slot15 in ipairs(slot6) do
		slot16 = slot1[slot15.id] or slot15

		if slot3[slot15.id] then
			local slot36_1
			slot18 = table.contains(ShipType.SubShipType, ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot15.configId).type)
			slot19, slot20 = nil
			slot21 = 0

			if slot14 > 6 then
				slot20 = slot0_1._atkContainerNext
				slot21 = 7
			else
				slot20 = slot0_1._atkContainer
				slot21 = 1
			end

			slot19 = cloneTplTo(slot0_1._atkTpl, slot20)
			slot22 = slot19.localPosition
			slot22.x = slot22.x + (slot14 - slot21) * 74
			slot22.y = slot22.y + (slot14 - slot21) * -124
			slot19.localPosition = slot22
			slot23 = findTF(slot19, "result/stars")
			slot24 = findTF(slot19, "result/stars/star_tpl")
			slot25 = slot15:getStar()
			slot26 = slot15:getMaxStar()

			while slot26 > 0 do
				slot27 = cloneTplTo(slot24, slot23)

				SetActive(slot27:Find("empty"), slot25 < slot26)
				SetActive(slot27:Find("star"), slot26 <= slot25)

				slot26 = slot26 - 1
			end

			slot28 = slot19:Find("result/type")
			slot19:Find("result/mask/icon"):GetComponent(typeof(Image)).sprite = LoadSprite("herohrzicon/" .. slot15:getPainting())

			setImageSprite(slot28, GetSpriteFromAtlas("shiptype", shipType2print(slot15:getShipType())), true)
			slot0_1:setAtkAnima(slot19, slot20, slot3[slot15.id].output / slot5, slot5, slot4 and slot15.id == slot4.id, slot3[slot15.id].output, slot3[slot15.id].kill_count)

			slot31 = nil
			slot32 = false

			if slot4 and slot15.id == slot4.id then
				slot32 = true
				slot0_1.mvpShipVO = slot15
				slot33, slot34, slot35 = nil

				if slot0_1.contextData.score > 1 then
					slot33, slot35, slot34 = ShipWordHelper.GetWordAndCV(slot0_1.mvpShipVO.skinId, ShipWordHelper.WORD_TYPE_MVP, nil, nil, slot0_1.mvpShipVO:getCVIntimacy())
				else
					slot33, slot35, slot34 = ShipWordHelper.GetWordAndCV(slot0_1.mvpShipVO.skinId, ShipWordHelper.WORD_TYPE_LOSE)
				end

				if slot35 then
					slot0_1:stopVoice()

					slot36_1 = pg.CriMgr.GetInstance()

					slot36_1:PlaySoundEffect_V3(slot35, function (slot0)
						slot0_1._currentVoice = slot0
					end)
				end
			end

			if slot15.id == slot3._flagShipID then
				slot0_1.flagShipVO = slot15
			end

			slot33 = nil
			slot34 = slot0_1.shipBuff and slot0_1.shipBuff[slot15:getGroupId()]

			if slot0_1.expBuff or slot34 then
				slot33 = slot0_1.expBuff and slot0_1.expBuff:getConfig("name") or slot34 and i18n("Word_Ship_Exp_Buff")
			end

			slot36_1 = nil

			if not slot18 then
				slot36_1 = BattleResultShipCard.New(cloneTplTo(slot0_1._extpl, slot0_1._expContainer))

				table.insert(slot0_1._shipResultCardList, slot36_1)

				if slot8 then
					slot8:ConfigCallback(function ()
						slot36_1:Play()
					end)
				else
					slot36_1:Play()
				end

				slot8 = slot36_1
			else
				slot36_1 = BattleResultShipCard.New(cloneTplTo(slot0_1._extpl, slot0_1._subExpContainer))

				table.insert(slot0_1._subShipResultCardList, slot36_1)

				if not slot7 then
					slot0_1._subFirstExpCard = slot36_1
				else
					slot7:ConfigCallback(function ()
						slot36_1:Play()
					end)
				end

				slot7 = slot36_1
			end

			slot36_1:SetShipVO(slot15, slot16, slot32, slot33)
		end
	end

	if slot8 then
		slot8:ConfigCallback(function ()
			slot0_1._stateFlag = slot0_0.STATE_DISPLAYED

			if not slot0_1._subFirstExpCard then
				slot0_1:skip()
			end
		end)
	end

	if slot7 then
		slot7:ConfigCallback(function ()
			slot0_1._stateFlag = slot0_0.STATE_SUB_DISPLAYED

			slot0_1:skip()
		end)
	end
end

return slot0_0
