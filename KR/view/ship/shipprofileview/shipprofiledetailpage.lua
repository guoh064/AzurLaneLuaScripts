slot0 = class("ShipProfileDetailPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ShipProfileDetailPage"
end

slot0.OnLoaded = function(slot0)
	slot0.detailRightBlurRect = slot0._tf:Find("bg")
	slot0.propertyTF = slot0._tf:Find("bg/property_panel/frame")
	slot0.skillRect = slot0._tf:Find("bg/skill_panel/frame/skills_rect")
	slot0.skillPanel = slot0.skillRect:Find("skills")
	slot0.skillTpl = slot0.skillRect:Find("skilltpl")
	slot0.skillArrLeft = slot0._tf:Find("bg/skill_panel/frame/arrow1")
	slot0.skillArrRight = slot0._tf:Find("bg/skill_panel/frame/arrow2")
end

slot0.OnInit = function(slot0)
end

slot0.EnterAnim = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = LeanTween.moveX(rtf(slot0._tf), 0, slot1)
	slot3 = slot3:setEase(LeanTweenType.easeInOutSine)

	slot3:setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0.ExistAnim = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = LeanTween.moveX(rtf(slot0_1._tf), 1000, slot1)
	slot3 = slot3:setEase(LeanTweenType.easeInOutSine)

	slot3:setOnComplete(System.Action(function ()
		if slot2_1 then
			slot2_1()
		end

		slot0_1:Hide()
	end))
end

slot0.Update = function(slot0, slot1, slot2, slot3)
	slot0:Show()

	slot0.shipGroup = slot1
	slot0.showTrans = slot2

	slot0:InitSkills()
	slot0:InitProperty()

	if slot3 then
		slot3()
	end
end

slot0.InitProperty = function(slot0)
	slot0.propertyPanel = PropertyPanel.New(slot0.propertyTF)

	slot0.propertyPanel:initProperty(slot0.shipGroup.shipConfig.id)

	if slot0.showTrans and slot0.shipGroup.trans then
		slot0.propertyPanel:initRadar(slot0.shipGroup.groupConfig.trans_radar_chart)
	end
end

slot0.InitSkills = function(slot0_1)
	local slot2, slot4, slot5, slot10, slot3_1
	slot2 = 0
	slot3_1 = Clone(pg.ship_data_template[slot0_1.shipGroup:getShipConfigId(slot0_1.showTrans)].buff_list_display)

	if not slot0_1.showTrans then
		_.each(slot0_1.shipGroup.groupConfig.trans_skill, function (slot0)
			table.removebyvalue(slot3_1, slot0)
		end)
	end

	slot4 = slot0_1.skillPanel.childCount
	slot5 = #slot3_1 < 3 and 3 or #slot3_1

	for slot9 = slot4 + 1, slot5 do
		cloneTplTo(slot0_1.skillTpl, slot0_1.skillPanel)
	end

	slot4 = slot0_1.skillPanel.childCount

	for slot9 = 1, slot4 do
		slot10 = slot0_1.skillPanel:GetChild(slot9 - 1)

		if slot9 <= #slot3_1 then
			slot0_1:UpdateSkill(slot10, slot3_1[slot9])
		else
			setActive(slot10:Find("icon"), false)
			setActive(slot10:Find("add"), true)
		end

		setActive(slot10, slot9 <= slot5)
	end

	setActive(slot0_1.skillArrLeft, #slot3_1 > 3)
	setActive(slot0_1.skillArrRight, #slot3_1 > 3)

	if #slot3_1 > 3 then
		onScroll(slot0_1, slot0_1.skillRect, function (slot0)
			setActive(slot0_1.skillArrLeft, slot0.x > 0.01)
			setActive(slot0_1.skillArrRight, slot0.x < 0.99)
		end)
	else
		GetComponent(slot0_1.skillRect, typeof(ScrollRect)).onValueChanged:RemoveAllListeners()
	end

	setAnchoredPosition(slot0_1.skillPanel, {
		x = 0
	})
end

slot0.UpdateSkill = function(slot0_1, slot1, slot2)
	local slot4_1
	if slot0_1.shipGroup:isBluePrintGroup() then
		for slot6, slot7 in ipairs(slot0_1.shipGroup:getBluePrintChangeSkillList()) do
			if slot7[1] == slot2 then
				slot2 = slot7[2]

				break
			end
		end
	end

	slot4_1 = getSkillConfig(slot2)

	LoadImageSpriteAsync("skillicon/" .. slot4_1.icon, "", findTF(slot1, "icon"))
	setActive(slot1:Find("icon"), true)
	setActive(slot1:Find("add"), false)
	onButton(slot0_1, slot1, function ()
		slot0_1:emit(ShipProfileScene.SHOW_SKILL_INFO, slot4_1.id, {
			id = slot4_1.id,
			level = pg.skill_data_template[slot4_1.id].max_level
		})
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
end

return slot0
