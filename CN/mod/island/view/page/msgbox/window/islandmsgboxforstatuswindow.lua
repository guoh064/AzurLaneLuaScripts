local slot0_0
slot0_0 = class("IslandMsgBoxForStatusWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandCommonMsgBoxForStatus"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.uiItemList = UIItemList.New(slot0._tf:Find("scrollrect/list"), slot0._tf:Find("scrollrect/list/tpl"))
	slot0.timers = {}
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:FlushItems(slot0.settings)
end

slot0_0.FlushBtn = function(slot0, slot1)
	setActive(slot0.cancelBtn, false)
end

slot0_0.FlushItems = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot1.statusList

	assert(slot2_1)
	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]
			slot4 = "#303a3c"

			if slot3:IsRed() then
				slot4 = "#ff7e7e"
			elseif slot3:IsBlue() then
				slot4 = "#5dcbff"
			end

			setText(slot2:Find("label/Text"), setColorStr(slot3:GetName(), slot4))
			setText(slot2:Find("Text"), slot3:GetDesc())
			slot0_1:AddTimer(slot3:GetEndTime(), slot2:Find("time/Text"), slot3.id)
		end
	end)
	slot0_1.uiItemList:align(#slot2_1)
end

slot0_0.AddTimer = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:RemoveTimer(slot3_1)

	if slot1_1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
		setText(slot2_1, i18n("island_buff_lasttime", pg.TimeMgr.GetInstance():DescCDTime(0)))

		return
	end

	slot0_1.timers[slot3_1] = Timer.New(function ()
		local slot0
		slot0 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot0 > 0 then
			setText(slot2_1, i18n("island_buff_lasttime", pg.TimeMgr.GetInstance():DescCDTime(slot0)))
		else
			slot0_1:RemoveTimer(slot3_1)
			setText(slot2_1, i18n("island_buff_lasttime", pg.TimeMgr.GetInstance():DescCDTime(0)))
		end
	end, 1, -1)

	slot0_1.timers[slot3_1]:Start()
	slot0_1.timers[slot3_1].func()
end

slot0_0.RemoveTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.RemoveTimers = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0_0.OnHide = function(slot0)
	slot0_0.super.OnHide(slot0)
	slot0:RemoveTimers()
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveTimers()
end

return slot0_0
