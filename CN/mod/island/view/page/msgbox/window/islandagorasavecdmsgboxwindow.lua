local slot0_0
slot0_0 = class("IslandAgoraUpgradeMsgboxWindow", import(".IslandCommonMsgboxEXWindow"))

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)
	setText(slot0._tf:Find("cancel/Text"), i18n("island_label_furniture_exit"))
	setText(slot0._tf:Find("confirm/Text"), i18n("island_label_furniture_save"))
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:AddTimer(slot0.settings.duetime)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1:RemoveTimer()

	if slot1_1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
		slot0_1:Hide()

		return
	end

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot1_1 - slot0 <= 0 then
			slot0_1:RemoveTimer()
			slot0_1:Hide()
		else
			slot0_1.contentTxt.text = i18n("island_label_furniture_save_tip", pg.TimeMgr.GetInstance():DescCDTime(slot1_1 - slot0))
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
	slot0:RemoveTimer()
end

slot0_0.FlushBtn = function(slot0, slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveTimer()
end

return slot0_0
