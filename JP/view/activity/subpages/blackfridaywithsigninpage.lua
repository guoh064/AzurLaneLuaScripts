local slot0_0
slot0_0 = class("BlackFridayWithSignInPage", import(".BlackFridayPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.signInUIlist = UIItemList.New(slot0._tf:Find("AD/signIn"), slot0._tf:Find("AD/signIn/award"))
	slot0.toggles = {
		slot0._tf:Find("AD/toggles/skin"),
		slot0._tf:Find("AD/toggles/sign")
	}
	slot0.lockSignBtn = slot0._tf:Find("AD/toggles/sign/lock")
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.lockSignBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
	end, SFX_PANEL)

	slot0.signInActId = slot0.activity:getConfig("config_client")[2]

	slot0:FlushSignInInfo()

	if slot0.contextData.showByNextAct then
		slot0.contextData.showByNextAct = nil

		triggerToggle(slot0.toggles[2], true)
	end
end

slot0_0.GetSignInAct = function(slot0)
	return getProxy(ActivityProxy):getActivityById(slot0.signInActId)
end

slot0_0.ClientSignInActIsEnd = function(slot0)
	local slot3, slot4
	slot1 = pg.activity_template[slot0.signInActId]
	slot3 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1.time[2])
	slot4 = pg.TimeMgr.GetInstance():GetServerTime()

	return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1.time[3]) < slot4 or slot4 < slot3
end

slot0_0.FlushSignInInfo = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot7_1
	slot1 = slot0_1:GetSignInAct()
	slot3 = pg.activity_template[slot0_1.signInActId]
	slot4 = slot0_1:ClientSignInActIsEnd()
	slot5 = not (slot1 and not slot1:isEnd()) and slot4

	if slot5 then
		triggerToggle(slot0_1.toggles[1], true)
		setToggleEnabled(slot0_1.toggles[2], false)
	end

	setActive(slot0_1.lockSignBtn, slot5)

	slot7_1 = pg.activity_7_day_sign[slot3.config_id].front_drops

	slot0_1.signInUIlist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot7_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.signInUIlist:align(#slot7_1)
end

slot0_0.FlushSignAwardsState = function(slot0)
	local slot1, slot2_1, slot3_1, slot4_1
	slot2_1 = slot0
	slot1 = slot0.GetSignInAct(slot2_1)
	slot2_1 = slot1 and not slot1:isEnd()
	slot3_1 = slot2_1 and slot1.data1 or 0
	slot4_1 = slot0:ClientSignInActIsEnd()

	slot0.signInUIlist:each(function (slot0, slot1)
		if not slot4_1 and not slot2_1 then
			setActive(slot1:Find("got"), true)
		else
			setActive(slot1:Find("got"), slot0 + 1 <= slot3_1)
		end
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:FlushSignAwardsState()
end

return slot0_0
