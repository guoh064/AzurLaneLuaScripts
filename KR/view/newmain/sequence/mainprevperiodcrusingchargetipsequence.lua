local slot0_0
slot0_0 = class("MainPrevPeriodCrusingChargeTipSequence")
slot0_0.TIP = true

slot0_0.Execute = function(slot0, slot1)
	if not PrevPeriodCrusingActivity.StaticExistPrevPeriodCrusingActivity() then
		slot1()

		return
	end

	if not slot0_0.TIP then
		slot1()

		return
	end

	slot0.callback = slot1

	slot0:ShowMsgBox()
end

slot0_0.ShowMsgBox = function(slot0_1)
	local slot1
	slot0_1.mediator = MainPrevPeriodCrusingChargeTipMeidator.New(slot0_1)
	slot1 = PrevPeriodCrusingChargeTipPage.New(pg.UIMgr.GetInstance().OverlayMain)

	slot1:ExecuteAction("Show", function ()
		slot0_1:OnClose()
	end)

	slot0_1.chargeTipPage = slot1
	slot0_0.TIP = false
end

slot0_0.OnClose = function(slot0)
	if slot0.callback then
		slot0.callback()
	end

	slot0.callback = nil

	if slot0.mediator then
		slot0.mediator:Dispose()

		slot0.mediator = nil
	end
end

slot0_0.OnChargeSuccess = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = Goods.Create({
		shop_id = slot1.shopId
	}, Goods.TYPE_CHARGE)

	if not slot2_1:isPassItem() then
		return
	end

	seriesAsync({
		function (slot0)
			slot0_1.chargeTipPage:OnChargeScene(slot2_1, slot0)
		end,
		function (slot0)
			MainFetchPrevPeriodCrusingSequence.New():Execute(slot0)
		end
	}, function ()
		if slot0_1.chargeTipPage and slot0_1.chargeTipPage:GetLoaded() then
			slot0_1.chargeTipPage:Destroy()

			slot0_1.chargeTipPage = nil
		end
	end)
end

slot0_0.GetCurrentCrusingAct = function(slot0)
	local slot2
	slot2 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot2 and not slot2:isEnd() then
		return slot2
	end

	return nil
end

return slot0_0
