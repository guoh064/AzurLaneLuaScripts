local slot0_0
slot0_0 = class("BattleContributionResultLayer", import(".BattleActivityBossResultLayer"))

slot0_0.setActId = function(slot0, slot1)
	slot0._actID = slot1
	slot0._resourceID = pg.activity_event_worldboss[pg.activity_template[slot1].config_id].damage_resource
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	slot0:setPoint()
end

slot0_0.setPoint = function(slot0)
	slot0._contributionPoint = 0

	for slot4, slot5 in ipairs(slot0.contextData.drops) do
		if slot5.configId == slot0._resourceID then
			slot0._contributionPoint = slot5.count
		end
	end
end

slot0_0.setGradeLabel = function(slot0)
	local slot2
	slot2 = slot0._tf:Find("grade/Xyz/bg14")

	setActive(slot0._tf:Find("grade/Xyz/bg13"), false)
	LoadImageSpriteAsync("battlescore/grade_label_clear", "", slot2, false)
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

return slot0_0
