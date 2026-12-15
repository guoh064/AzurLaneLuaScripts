local slot0_0
slot0_0 = class("IslandShipStatusMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandShipStatusMsgboxUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.buffDesc = slot0._tf:Find("Text"):GetComponent(typeof(Text))
end

slot0_0.OnShow = function(slot0)
	slot0_0.super.OnShow(slot0)
	slot0:FlushBuff()
end

slot0_0.FlushBuff = function(slot0)
	local slot1
	slot1 = slot0.settings.buff

	if not slot1 then
		return
	end

	slot0.buffDesc.text = ""

	slot0:AddTimer(slot1)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1:RemoveTimer()

	slot2_1 = slot1_1:GetEndTime()

	if slot2_1 <= 0 then
		return
	end

	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 <= 0 then
			slot0_1:RemoveTimer()

			slot0_1.buffDesc.text = ""
		else
			slot0_1.buffDesc.text = slot1_1:GetName() .. ":" .. pg.TimeMgr.GetInstance():DescCDTime(slot1)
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

return slot0_0
