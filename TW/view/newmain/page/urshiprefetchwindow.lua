local slot0_0, slot1_0, slot2_0
slot0_0 = class("UrShipRefetchWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "UrShipReFetchWindow"
end

slot0_0.OnLoaded = function(slot0)
	slot0.shipTpl = slot0._tf:Find("window/content/ships/itemtpl")
	slot0.contentTxt = slot0._tf:Find("window/content/Text"):GetComponent(typeof(Text))
	slot0.cntTxt = slot0._tf:Find("window/content/count"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("window/confirm_btn")

	setText(slot0._tf:Find("window/top/bg/infomation/title"), i18n("title_info"))
	setText(slot0.confirmBtn:Find("pic"), i18n("word_take"))
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:UpdateUrShipAndContent(slot1)
	slot0:RegisterEvent(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot1_0 = function(slot0)
	slot2 = pg.ship_data_create_exchange[slot0:getConfig("config_id")]

	return slot0.data1, math.min(slot2.exchange_available_times, slot0.data2 + 1) * slot2.exchange_request, slot2.exchange_ship_id[1]
end

slot2_0 = function(slot0)
	return slot0.stopTime - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.UpdateUrShipAndContent = function(slot0, slot1)
	local slot3, slot4, slot5, slot6
	slot3 = getProxy(ActivityProxy):getActivityById(slot1)
	slot4, slot5, slot6 = slot1_0(slot3)

	updateDrop(slot0.shipTpl, {
		type = DROP_TYPE_SHIP,
		id = slot6
	})

	slot0.contentTxt.text = i18n("urdraw_tip")

	slot0:AddTimer(slot3, slot4, slot5)
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTimeTxt(slot2_0(slot1_1), slot2_1, slot3_1)
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.UpdateTimeTxt = function(slot0, slot1, slot2, slot3)
	if slot1 == 0 then
		pg.m02:sendNotification(MainUrShipReFetchSequence.ON_TIME_UP)

		return
	end

	slot4, slot5, slot6, slot7 = pg.TimeMgr.GetInstance():parseTimeFrom(slot1)
	slot0.cntTxt.text = i18n("urdraw_complement", slot2 .. "/" .. slot3, slot4 == 0 and slot5 == 0 and slot6 == 0 and slot7 > 0 and slot7 .. i18n("word_second") or slot4 .. i18n("word_date") .. slot5 .. i18n("word_hour") .. slot6 .. i18n("word_minute"))
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.RegisterEvent = function(slot0, slot1_1)
	onButton(slot0, slot0.confirmBtn, function ()
		pg.m02:sendNotification(GAME.GRAFTING_ACT_OP, {
			cmd = 2,
			id = slot1_1
		})
	end, SFX_CONFIRM)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	removeOnButton(slot0.confirmBtn)
	slot0:RemoveTimer()
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
