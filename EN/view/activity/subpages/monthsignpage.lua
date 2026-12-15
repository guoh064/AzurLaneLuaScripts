local slot0_0
slot0_0 = class("MonthSignPage", import("...base.BaseActivityPage"))
slot0_0.SHOW_RE_MONTH_SIGN = "show re month sign award"
slot0_0.MILESTONE_SPECIAL_DATA = "month_sign_milestone_day"
slot0_0.MONTH_SIGN_SHOW = {}
slot0_0.MONTH_SIGN_SP_DAYS = {
	30,
	60,
	120,
	240,
	300
}

slot0_0.getResource = function(slot0, slot1)
	local slot2
	slot2 = {
		"ui/MonthSignReSignUI",
		"weaponframes",
		"shiptype",
		"ui/iconcolorful"
	}

	table.insertto(slot2, slot0_0.super.getResource(slot0))

	return slot2
end

slot0_0.OnInit = function(slot0_1)
	local slot4, slot6
	slot0_1.bg = slot0_1._tf:Find("bg")
	slot0_1.items = slot0_1._tf:Find("items")
	slot0_1.item = slot0_1.items:Find("item")
	slot0_1.spDay = slot0_1._tf:Find("sp_day")
	slot0_1.spDayEffects = {}
	slot0_1.monthSignReSignUI = MonthSignReSignUI.New(slot0_1._tf, slot0_1.event, nil)

	slot4 = function(slot0, slot1, slot2)
		if not slot0_1.monthSignReSignUI:GetLoaded() then
			slot0_1.monthSignReSignUI:Load()
		end

		slot0_1.monthSignReSignUI:ActionInvoke("setAwardShow", slot1, slot2)
	end

	slot0_1:bind(slot0_0.SHOW_RE_MONTH_SIGN, slot4)

	for slot4, slot5 in ipairs(MonthSignPage.MONTH_SIGN_SP_DAYS) do
		slot6 = slot0_1.spDay:Find(slot5 .. "days")
		slot0_1.spDayEffects[slot5] = slot6

		setActive(slot6, false)
	end

	setActive(slot0_1.spDay, false)
	setText(slot0_1._tf:Find("login/Text"), i18n("yearly_sign_in"))
	setText(slot0_1._tf:Find("login/count/Text"), i18n("word_date"))
	changeToScrollText(slot0_1._tf:Find("timer/Text"), i18n("monthsign_timer"))
end

slot0_0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_month_sign[slot0.activity.data2]

	if not slot0.config then
		return true
	end

	slot0.monthDays = pg.TimeMgr.GetInstance():CalcMonthDays(slot0.activity.data1, slot0.activity.data2)

	if tonumber(pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "%m")) == pg.activity_template[ActivityConst.MONTH_SIGN_ACTIVITY_ID].config_client[1] then
		slot0.specialTag = true
		slot0.specialDay = pg.activity_template[ActivityConst.MONTH_SIGN_ACTIVITY_ID].config_client[2]
		slot0.isShowFrame = pg.activity_template[ActivityConst.MONTH_SIGN_ACTIVITY_ID].config_client[3]
	end
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_1.list = UIItemList.New(slot0_1.items, slot0_1.item)

	slot0_1.list:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot1 + 1
			slot4_2 = _.map(slot0_1.config["day" .. slot3], function (slot0)
				return Drop.Create(slot0)
			end)

			updateDrop(slot2, slot4_2[1])
			onButton(slot0_1, slot2, function ()
				if #slot4_2 == 1 then
					slot0_1:emit(BaseUI.ON_DROP, slot4_2[1])
				else
					slot0_1:emit(BaseUI.ON_DROP_LIST, {
						content = "",
						item2Row = true,
						itemList = slot4_2
					})
				end
			end, SFX_PANEL)
			setText(slot2:Find("day/Text"), "Day " .. slot3)
			setActive(slot2:Find("got"), slot3 <= #slot0_1.activity.data1_list)
			setActive(slot2:Find("today"), slot3 == #slot0_1.activity.data1_list)

			if slot0_1.specialTag and slot3 == slot0_1.specialDay then
				slot5 = slot2:Find("icon_bg/SpecialFrame")

				if slot0_1.isShowFrame == 1 then
					setActive(slot5, false)
				else
					setActive(slot5, true)
				end
			end
		end
	end)
	slot0_1:UpdateLoginInfo()
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	if slot0:isDirtyRes() then
		return
	end

	slot0:UpdateLoginInfo()
	slot0.list:align(slot0.monthDays)

	if slot0.specialTag then
		slot1 = slot0._tf:Find("DayNumText")
		slot2 = slot0.specialDay - #slot0.activity.data1_list

		if slot2 < 0 then
			slot2 = 0
		end

		setText(slot1, slot2)

		GetComponent(slot0._tf:Find("ProgressBar"), "Slider").value = #slot0.activity.data1_list
	end

	slot1 = slot0.activity:getSpecialData("month_sign_awards")

	if slot1 and #slot1 > 0 then
		slot2 = getProxy(PlayerProxy):getPlayerId()

		if not table.contains(MonthSignPage.MONTH_SIGN_SHOW, slot0.activity.id .. ":" .. slot2) then
			table.insert(MonthSignPage.MONTH_SIGN_SHOW, slot0.activity.id .. ":" .. slot2)

			if not slot0.monthSignReSignUI:GetLoaded() then
				slot0.monthSignReSignUI:Load()
			end

			slot0.monthSignReSignUI:ActionInvoke("setAwardShow", slot1)
		elseif slot0.monthSignReSignUI then
			slot0.monthSignReSignUI:ActionInvoke("setAwardShow", slot1)
		end
	end
end

slot0_0.showReMonthSign = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.spEffectLT then
		LeanTween.cancel(slot0.spEffectLT)

		slot0.spEffectLT = nil
	end

	removeAllChildren(slot0.items)

	slot0.monthSignPageTool = nil

	slot0.monthSignReSignUI:Destroy()

	slot0.monthSignReSignUI = nil
end

slot0_0.UseSecondPage = function(slot0, slot1)
	return tonumber(pg.TimeMgr.GetInstance():CurrentSTimeDesc("%m", true)) == pg.activity_template[slot1.id].config_client[1]
end

slot0_0.isDirtyRes = function(slot0)
	if slot0.specialTag and slot0:getUIName() ~= slot0.activity:getConfig("page_info").ui_name2 then
		return true
	end
end

slot0_0.UpdateLoginInfo = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LOGIN_RECORD)
	slot2 = slot0._tf:Find("login")

	setActive(slot2, slot1 and not slot1:isEnd())

	if slot1 and not slot1:isEnd() then
		slot3, slot4, slot5 = unpack(slot1:getConfig("time"))

		setText(slot2:Find("month"), string.format("%02d/%02d/%02d-%02d/%02d/%02d", slot4[1][1] % 100, slot4[1][2], slot4[1][3], slot5[1][1] % 100, slot5[1][2], slot5[1][3]))
		setText(slot2:Find("count/day"), slot1:getData1())
	end
end

slot0_0.TryShowSpEffect = function(slot0_1, slot1_1)
	local slot3, slot6, slot7
	slot3 = slot0_1.spDayEffects[slot0_1.activity:getSpecialData(slot0_0.MILESTONE_SPECIAL_DATA)]
	slot6 = slot0_1:GetEffectLeftTime(slot3:Find("heidi"):GetComponent(typeof("UnityEngine.ParticleSystem")))

	slot0_1.activity:setSpecialData(slot0_0.MILESTONE_SPECIAL_DATA, nil)
	setActive(slot0_1.spDay, true)

	if slot0_1.spEffectLT then
		LeanTween.cancel(slot0_1.spEffectLT)

		slot0_1.spEffectLT = nil
	end

	setActive(slot3, true)

	slot7 = LeanTween.value(go(slot3), 0, 1, slot6)
	slot0_1.spEffectLT = slot7:setOnComplete(System.Action(function ()
		slot0_1.spEffectLT = nil

		slot0_1:HideSPEffect(slot1_1)
	end)).uniqueId
end

slot0_0.GetEffectLeftTime = function(slot0, slot1)
	slot2 = slot1.main

	return slot2.startDelay.constantMax + slot2.duration + slot2.startLifetime.constantMax
end

slot0_0.HideSPEffect = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.spDayEffects) do
		if slot6 then
			setActive(slot6, false)
		end
	end

	setActive(slot0.spDay, false)
	existCall(slot1)
end

slot0_0.ShouldPlaySpEffect = function(slot0)
	local slot1, slot2
	if not slot0 then
		return false
	end

	if slot0:getConfig("type") ~= ActivityConst.ACTIVITY_TYPE_MONTHSIGN then
		return false
	end

	slot2 = slot0
	slot1 = slot0.getSpecialData(slot2, slot0_0.MILESTONE_SPECIAL_DATA)

	return slot1 and table.contains(slot0_0.MONTH_SIGN_SP_DAYS, slot1)
end

return slot0_0
