local slot0_0
slot0_0 = class("NewNavalTacticsSelLessonPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewNavalTacticsLessonPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.skillPanel = slot0._tf:Find("skill")
	slot0.cancelBtn = slot0._tf:Find("cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("confirm_btn")
	slot0.toggleGroup = slot0._tf:Find("items"):GetComponent(typeof(ToggleGroup))
	slot0.lessonNameTxt = slot0._tf:Find("introl/name"):GetComponent(typeof(Text))
	slot0.lessonDescTxt = slot0._tf:Find("introl/desc"):GetComponent(typeof(Text))
	slot0.lessonExpTxt = slot0._tf:Find("introl/exp_Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf:Find("introl/timer_Text")
	slot0.lessonTimeTxt = slot1:GetComponent(typeof(Text))
	slot0.skillCard = NewNavalTacticsAdditionSkillCard.New(slot0._tf:Find("skill/info"))
	slot0.itemTpls = {
		slot0._tf:Find("items/scorll/content/item")
	}
	slot0.startPos = slot0.itemTpls[1].anchoredPosition
	slot0.space = Vector2(60, 30)
	slot0.cloumnCnt = 6

	setText(slot0._tf:Find("introl/exp_label"), i18n("tactics_class_get_exp"))
	setText(slot0._tf:Find("introl/timer_label"), i18n("tactics_class_spend_time"))
	setText(slot0.confirmBtn:Find("Image"), i18n("tactics_class_start"))
	setText(slot0.cancelBtn:Find("Image"), i18n("tactics_class_cancel"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Cancel()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot0_1.selLessonId or not slot0_1.spendTime then
			return
		end

		slot0_1.student:setLesson(slot0_1.selLessonId)
		slot0_1.student:setTime(slot0_1.spendTime)
		slot0_1:emit(NewNavalTacticsLayer.ON_LESSON_SELECTED, slot0_1.student)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.skillPanel, function ()
		if not slot0_1.canBack then
			return
		end

		slot0_1:emit(NewNavalTacticsLayer.ON_RESEL_SKILL, slot0_1.student)
	end, SFX_PANEL)
end

slot0_0.SetHideCallback = function(slot0, slot1)
	slot0.hideCallback = slot1
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.canBack = defaultValue(slot2, true)

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	if slot1 ~= slot0.student then
		slot0.selLessonId = nil
		slot0.spendTime = nil
		slot0.student = slot1

		slot0:Flush()
	else
		slot0:Flush()
	end
end

slot0_0.Cancel = function(slot0)
	slot0:emit(NewNavalTacticsMediator.ON_CANCEL_ADD_STUDENT)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)

	if slot0.hideCallback then
		slot0.hideCallback()

		slot0.hideCallback = nil
	end
end

slot0_0.Flush = function(slot0)
	slot1 = slot0.student
	slot2 = getProxy(BayProxy):RawGetShipById(slot1.shipId)

	slot0:UpdateLessons(slot1:getSkillId(slot2), slot2)
end

slot0_0.GetLessons = function(slot0)
	slot1 = getProxy(BagProxy)
	slot1 = slot1:getItemsByType(Item.LESSON_TYPE)

	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:getConfig("rarity")
		slot3 = slot1:getConfig("rarity")

		if slot2 == slot3 then
			return slot0.id < slot1.id
		else
			return slot3 < slot2
		end
	end)

	return slot1
end

slot0_0.UpdateLessons = function(slot0, slot1, slot2)
	local slot3, slot8
	slot3 = slot0:GetLessons()

	for slot7 = 1, #slot3 do
		slot8 = slot0.itemTpls[slot7]

		if not slot8 then
			slot9 = slot0.itemTpls[1]
			slot8 = Object.Instantiate(slot9.gameObject, slot9.parent).transform
			slot0.itemTpls[slot7] = slot8
		end

		setActive(slot8, true)
		slot0:UpdateLesson(slot8, slot3[slot7], slot1, slot2)
	end

	for slot7 = #slot0.itemTpls, #slot3 + 1, -1 do
		setActive(slot0.itemTpls[slot7], false)
	end

	if #slot3 > 0 then
		slot0.toggleGroup:SetAllTogglesOff()
		triggerToggle(slot0.itemTpls[1], true)
	end
end

slot0_0.UpdateLesson = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1)
	local slot5, slot7, slot6_1, slot9_1
	updateItem(slot1, Item.New({
		id = slot2_1.id,
		count = slot2_1.count
	}))
	setText(slot1:Find("icon_bg/count"), slot2_1.count)

	slot5 = Item.getConfigData(slot2_1.id)
	slot6_1 = slot5.usage_arg[1]
	slot7 = 100

	if pg.skill_data_template[slot3_1].type == slot5.usage_arg[3] then
		slot7 = slot7 + slot5.usage_arg[4]
	end

	slot9_1 = slot5.usage_arg[2] * slot7 / 100

	onToggle(slot0_1, slot1, function (slot0)
		if slot0 then
			slot0_1.selLessonId = slot2_1.id
			slot0_1.spendTime = slot6_1

			slot0_1:UpdateLessonDesc(slot2_1.id, slot9_1, slot6_1)
			slot0_1:UpdateSkill(slot3_1, slot9_1, slot4_1)
		end
	end, SFX_PANEL)
	setText(slot1:Find("addition"), slot7 == 100 and "" or "EXP" .. slot7 .. "%")
end

slot0_0.UpdatePosition = function(slot0, slot1, slot2)
	local slot4
	slot3 = math.ceil(slot2 / slot0.cloumnCnt)
	slot4 = slot2 % slot0.cloumnCnt

	if slot4 == 0 then
		slot4 = slot0.cloumnCnt
	end

	slot1.anchoredPosition = Vector2(slot0.startPos.x + (slot4 - 1) * (slot1.sizeDelta.x + slot0.space.x), slot0.startPos.y - (slot3 - 1) * (slot1.sizeDelta.y + slot0.space.y))
end

slot0_0.UpdateLessonDesc = function(slot0, slot1, slot2, slot3)
	slot4 = Item.getConfigData(slot1)
	slot0.lessonNameTxt.text = slot4.name .. "   -"
	slot0.lessonDescTxt.text = slot4.display
	slot0.lessonExpTxt.text = slot2
	slot0.lessonTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot3)
end

slot0_0.UpdateSkill = function(slot0, slot1, slot2, slot3)
	slot0.skillCard:Update(ShipSkill.New(slot3.skills[slot1], slot3.id), slot2)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end

	slot0.skillCard:Dispose()

	slot0.skillCard = nil
end

return slot0_0
