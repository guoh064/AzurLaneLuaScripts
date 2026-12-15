local slot0_0
slot0_0 = class("NewNavalTacticsSelSkillsPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewNavalTacticsSkillsPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.confrimBtn = slot0._tf:Find("frame/confirm_btn")
	slot0.skillTpl = slot0._tf:Find("frame/skill_container/content/skill")
	slot0.emptyTpl = slot0._tf:Find("frame/skill_container/content/empty")
	slot1 = slot0._tf:Find("frame/skill_container/content")
	slot0.toggleGroup = slot1:GetComponent(typeof(ToggleGroup))
	slot0.skillCards = {
		NewNavalTacticsSkillCard.New(slot0.skillTpl)
	}
	slot0.emptyTpls = {
		slot0.emptyTpl
	}

	setText(slot0.confrimBtn:Find("Image"), i18n("tactics_class_start"))
	setText(slot0._tf:Find("frame/bg/title"), i18n("nav_tactics_sel_skill_title"))
end

slot0_0.SetCancelCallback = function(slot0, slot1)
	slot0.onCancelCallback = slot1
end

slot0_0.SetHideCallback = function(slot0, slot1)
	slot0.onHideCallback = slot1
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Cancel()
		slot0_1:Hide()

		if slot0_1.onCancelCallback then
			slot0_1.onCancelCallback()

			slot0_1.onCancelCallback = nil
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confrimBtn, function ()
		if not slot0_1.selSkill or not slot0_1.selIndex then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_should_exist_skill"))

			return
		end

		if slot0_1.selSkill:IsMaxLevel() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_max_level"))

			return
		end

		slot0_1.student:setSkillIndex(slot0_1.selIndex)
		slot0_1:emit(NewNavalTacticsLayer.ON_SKILL_SELECTED, slot0_1.student)
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	if slot1 ~= slot0.student then
		slot0.skillIndex = slot2
		slot0.student = slot1
		slot0.selSkill = nil
		slot0.selIndex = nil

		slot0:UpdateSkillList(slot1)
	end
end

slot0_0.Cancel = function(slot0)
	slot0:emit(NewNavalTacticsMediator.ON_CANCEL_ADD_STUDENT)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)

	if slot0.onHideCallback then
		slot0.onHideCallback()

		slot0.onHideCallback = nil
	end
end

slot0_0.UpdateSkillList = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	slot2 = getProxy(BayProxy):RawGetShipById(slot1.shipId)
	slot3 = slot2:getSkillList()
	slot4 = #slot3
	slot5 = slot4 >= 3 and slot4 or 3

	for slot9 = 1, slot4 do
		slot0:UpdateSkill(slot9, ShipSkill.New(slot2.skills[slot3[slot9]], slot2.id))
	end

	slot6 = 0

	for slot10 = slot4 + 1, slot5 do
		slot0:UpdateEmptySkill(slot6 + 1, slot10)
	end

	slot0:ClearShipCards(slot0.skillCards, slot4)
	slot0:ClearEmtptyTpls(slot0.emptyTpls, slot6)

	if slot4 > 0 then
		slot0.toggleGroup:SetAllTogglesOff()
		triggerToggle(slot0.skillCards[1]._tf, true)
	end

	if slot0.skillIndex then
		slot0:TriggerDefault(slot3)
	end
end

slot0_0.TriggerDefault = function(slot0, slot1)
	local slot2
	slot2 = slot0.skillIndex

	if slot2 and slot2 > 0 then
		triggerToggle(slot0.skillCards[slot2]._tf, true)
		triggerButton(slot0.confrimBtn)
	end

	slot0.skillIndex = nil
end

slot0_0.UpdateSkill = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4
	slot3 = slot0_1.skillCards[slot1_1]

	if not slot3 then
		slot3 = NewNavalTacticsSkillCard.New(Object.Instantiate(slot0_1.skillTpl, slot0_1.skillTpl.parent))
		slot0_1.skillCards[slot1_1] = slot3
	end

	slot4 = slot3._tf

	slot4:SetSiblingIndex(slot1_1 - 1)
	slot3:Enable()
	slot3:Update(slot2_1)
	onToggle(slot0_1, slot3._tf, function (slot0)
		if slot0 then
			slot0_1.selSkill = slot2_1
			slot0_1.selIndex = slot1_1
		end
	end, SFX_PANEL)
end

slot0_0.ClearShipCards = function(slot0, slot1, slot2)
	for slot6 = #slot1, slot2 + 1, -1 do
		slot1[slot6]:Disable()
	end
end

slot0_0.UpdateEmptySkill = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.emptyTpls[slot1]

	if not slot3 then
		slot3 = Object.Instantiate(slot0.emptyTpl, slot0.emptyTpl.parent)
		slot0.emptyTpls[slot1] = slot3
	end

	slot3:SetSiblingIndex(slot2 - 1)
	setActive(slot3, true)
end

slot0_0.ClearEmtptyTpls = function(slot0, slot1, slot2)
	for slot6 = #slot1, slot2 + 1, -1 do
		setActive(slot1[slot6], false)
	end
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	for slot4, slot5 in ipairs(slot0.skillCards) do
		slot5:Dispose()
	end

	slot0.skillCards = nil
end

return slot0_0
