local slot0_0
slot0_0 = class("EducateCalendarLayer", import(".base.EducateBaseUI"))

slot0_0.getUIName = function(slot0)
	return "EducateCalendarUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.calendarTF = slot1:Find("anim_root/calendar")
	slot1 = slot0_1.calendarTF
	slot0_1.monthTF = slot1:Find("month")
	slot2 = slot0_1.monthTF

	setText(slot2:Find("Text"), i18n("word_month"))

	slot1 = slot0_1.calendarTF
	slot0_1.weekTF = slot1:Find("week/week")
	slot1 = getProxy(EducateProxy)
	slot0_1.curTime = slot1:GetCurTime()
	slot1 = slot0_1._tf
	slot1 = slot1:Find("anim_root")
	slot0_1.anim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("anim_root")
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetEndEvent(function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot1 = slot0_1.animEvent

	slot1:SetTriggerEvent(function ()
		local slot0, slot2
		slot0 = EducateHelper.GetTimeAfterWeeks(slot0_1.curTime, 1)
		slot2 = i18n("word_which_week", slot0.week)

		setText(slot0_1.monthTF, EducateHelper.GetShowMonthNumber(slot0.month))
		setText(slot0_1.weekTF, slot2)
	end)
end

slot0_0.didEnter = function(slot0)
	local slot2
	slot0:OverlayPanel(slot0._tf, {
		groupDelta = 1
	})

	slot2 = i18n("word_which_week", slot0.curTime.week)

	setText(slot0.monthTF, EducateHelper.GetShowMonthNumber(slot0.curTime.month))
	setText(slot0.weekTF, slot2)
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.contextData.onExit then
		slot0.contextData.onExit()
	end
end

return slot0_0
