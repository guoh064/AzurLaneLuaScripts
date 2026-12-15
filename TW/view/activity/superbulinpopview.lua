slot0 = class("SuperBulinPopView", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "SuperBulinPopView"
end

slot0.didEnter = function(slot0_1)
	slot0_1.bulinAnim = slot0_1._tf:Find("Bulin"):GetComponent("SpineAnimUI")

	slot0_1.bulinAnim:SetActionCallBack(nil)
	onButton(slot0_1, slot0_1._tf, function ()
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("super_bulin"),
					onYes = slot0,
					onNo = function ()
						slot0_1:closeView()
					end
				})
			end,
			function (slot0)
				local slot1_3
				slot1_3 = slot0_1.contextData.actId

				slot0_1:closeView()
				pg.m02:sendNotification(GAME.BEGIN_STAGE, {
					warnMsg = "bulin_tip_other3",
					system = SYSTEM_SIMULATION,
					stageId = slot0_1.contextData.stageId,
					exitCallback = function ()
						local slot0, slot1
						slot0 = getProxy(ActivityProxy)
						slot1 = slot0:getActivityById(slot1_3)

						if slot1.data1 == 2 then
							return
						end

						slot1.data3 = 1

						slot0:updateActivity(slot1)
					end
				})
			end
		})
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
