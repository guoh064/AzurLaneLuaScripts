slot0 = class("CommissionInfoClassItem", import(".CommissionInfoItem"))

slot0.OnFlush = function(slot0)
	local slot1, slot2, slot3, slot4_1
	slot1 = getProxy(NavalAcademyProxy):getStudents()
	slot2 = getProxy(NavalAcademyProxy):getSkillClassNum()
	slot3 = table.getCount(slot1)
	slot4_1 = 0

	_.each(_.values(slot1), function (slot0)
		if slot0:getFinishTime() <= pg.TimeMgr.GetInstance():GetServerTime() then
			slot4_1 = slot4_1 + 1
		end
	end)

	slot0.finishedCounter.text = slot4_1
	slot0.ongoingCounter.text = slot3 - slot4_1
	slot0.leisureCounter.text = slot2 - slot3

	setActive(slot0.finishedCounterContainer, slot4_1 > 0)
	setActive(slot0.ongoingCounterContainer, slot4_1 < slot3)
	setActive(slot0.leisureCounterContainer, slot3 < slot2)
	setActive(slot0.goBtn, slot4_1 == 0)
	setActive(slot0.finishedBtn, slot4_1 > 0)

	slot0.list = slot1
end

slot0.UpdateListItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot9
	slot4 = slot2
	slot5 = slot3:Find("unlock/name_bg")

	if slot4 then
		slot0:UpdateStudent(slot4, slot3)

		slot6 = Vector2(267, 45)
		slot5.sizeDelta = slot6
	else
		slot0:UpdateEmpty(slot3)

		slot6 = Vector2(400, 45)
		slot5.sizeDelta = slot6
	end

	slot6 = slot4 and slot4:getFinishTime() <= pg.TimeMgr.GetInstance():GetServerTime()

	setActive(slot3:Find("unlock"), true)
	setActive(slot3:Find("lock"), false)
	setActive(slot3:Find("unlock/leisure"), not slot4)

	slot9 = slot3

	setActive(slot3.Find(slot9, "unlock/ongoging"), slot4 and not slot6)

	slot9 = slot3

	setActive(slot3.Find(slot9, "unlock/finished"), slot4 and slot6)
end

slot0.UpdateStudent = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6
	slot5 = slot1_1:getShipVO()
	slot6 = nil

	setText(slot2_1:Find("unlock/name_bg/Text"), shortenString(slot1_1:getSkillName(), 7))

	if pg.TimeMgr.GetInstance():GetServerTime() < slot1_1:getFinishTime() then
		slot0_1:AddTimer(slot1_1, slot2_1)

		slot6 = slot2_1:Find("unlock/ongoging/shipicon")
	else
		onButton(slot0_1, slot2_1:Find("unlock/finished/finish_btn"), function ()
			slot0_1:emit(CommissionInfoMediator.FINISH_CLASS, slot1_1.id, Student.CANCEL_TYPE_AUTO)
		end, SFX_PANEL)
		onButton(slot0_1, slot2_1, function ()
			triggerButton(slot2_1:Find("unlock/finished/finish_btn"))
		end, SFX_PANEL)

		slot6 = slot2_1:Find("unlock/finished/shipicon")
	end

	updateShip(slot6, slot5)
end

slot0.AddTimer = function(slot0_1, slot1_1, slot2)
	local slot3_1, slot4_1
	slot0_1:RemoveTimer(slot1_1)

	slot3_1 = slot2:Find("unlock/ongoging/time"):GetComponent(typeof(Text))
	slot4_1 = slot1_1:getFinishTime()
	slot0_1.timers[slot1_1.id] = Timer.New(function ()
		local slot0
		slot0 = slot4_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 <= 0 then
			slot0_1:RemoveTimer(slot1_1)
			slot0_1:Update()
		else
			slot3_1.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.timers[slot1_1.id]:Start()
	slot0_1.timers[slot1_1.id]:func()
end

slot0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1.id] then
		slot0.timers[slot1.id]:Stop()

		slot0.timers[slot1.id] = nil
	end
end

slot0.UpdateEmpty = function(slot0_1, slot1)
	setText(slot1:Find("unlock/name_bg/Text"), i18n("commission_idle"))
	onButton(slot0_1, slot1:Find("unlock/leisure/go_btn"), function ()
		slot0_1:emit(CommissionInfoMediator.ON_ACTIVE_CLASS)
	end, SFX_PANEL)
	onButton(slot0_1, slot1, function ()
		slot0_1:OnSkip()
	end, SFX_PANEL)
end

slot0.GetList = function(slot0)
	return slot0.list, getProxy(NavalAcademyProxy):getSkillClassNum()
end

slot0.OnSkip = function(slot0)
	slot0:emit(CommissionInfoMediator.ON_ACTIVE_CLASS)
end

slot0.OnFinishAll = function(slot0)
	slot0:emit(CommissionInfoMediator.FINISH_CLASS_ALL)
end

return slot0
