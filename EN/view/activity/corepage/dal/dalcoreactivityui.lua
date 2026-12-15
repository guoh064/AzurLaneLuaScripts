local slot0_0
slot0_0 = class("DALCoreActivityUI", import("view.activity.CorePage.SailingShip3.SailingShip3CoreActivityUI"))
slot0_0.finishtime = 50245

slot0_0.getUIName = function(slot0)
	return "DALCoreActivityUI"
end

slot0_0.loadingQueue = function(slot0)
end

slot0_0.init = function(slot0, ...)
	slot0_0.super.init(slot0, ...)
	slot0:OnSetTime()
end

slot0_0.didEnter = function(slot0_1)
	slot0_0.super.didEnter(slot0_1)

	if not slot0_1.contextData.activeScenario then
		slot0_1._tf:GetComponent(typeof(Animation)).enabled = true
	end

	onButton(slot0_1, slot0_1.btnBack, function ()
		local slot0
		slot0 = slot0_1.pageDic[slot0_1.activity.id]

		if slot0:IsShowingPopWindow() then
			slot0:ClosePopWindow()
		else
			slot0_1:emit(slot0_0.ON_BACK)
		end
	end, SOUND_BACK)
end

slot0_0.ONToggleName = function(slot0, slot1, slot2)
	setText(slot1:Find("on/name"), i18n("dal_main_sheet" .. slot2:getConfig("is_show")))
	setText(slot1:Find("off/name"), i18n("dal_main_sheet" .. slot2:getConfig("is_show")))
	setText(slot1:Find("on/name_1"), i18n("dal_main_sheet" .. slot2:getConfig("is_show") .. "_en"))
	setText(slot1:Find("off/name_1"), i18n("dal_main_sheet" .. slot2:getConfig("is_show") .. "_en"))
end

slot0_0.selectActivity = function(slot0, slot1)
	slot0_0.super.selectActivity(slot0, slot1)
	SetActive(slot0._tf:Find("adapt/Main"), slot1.id == 50241)
	SetActive(slot0._tf:Find("adapt/tab_bg"), slot1.id ~= 50253)
	SetActive(slot0._tf:Find("adapt/Favorability_tan_bg"), slot1.id == 50253)
end

slot0_0.OnplayAnimation = function(slot0, slot1)
end

slot0_0.OnSetTime = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy)
	slot2 = pg.TimeMgr.GetInstance()

	setText(slot0._tf:Find("adapt/top/btn_home/text_tip/timetext"), i18n("activity_remain_time"))
	setText(slot0._tf:Find("adapt/top/btn_home/text_tip/time"), math.floor((slot1:getActivityById(slot0.finishtime).stopTime - slot2:GetServerTime()) / 86400) .. i18n("word_date"))
end

return slot0_0
