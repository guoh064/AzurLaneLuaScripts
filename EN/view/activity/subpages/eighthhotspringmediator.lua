local slot0_0
slot0_0 = class("EighthHotSpringMediator", import("view.activity.BackHills.NewYearFestival.NewYearHotSpringMediator"))

slot0_0.register = function(slot0_1)
	local slot2, slot1_1
	slot0_1:bind(slot0_0.UNLOCK_SLOT, function (slot0, slot1_2)
		local slot2, slot3_2
		slot2 = slot0_1.activity
		slot2, slot3_2 = slot2:GetUpgradeCost()

		MsgboxMediator.ShowMsgBox({
			type = MSGBOX_TYPE_NORMAL,
			content = i18n("eighth_spring_cost", slot3_2),
			contextSprites = {
				{
					path = "props/eighthwenquanshoupai",
					name = "eighthwenquanshoupai"
				}
			},
			onYes = function ()
				if slot0_1.activity:GetCoins() < slot3_2 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("eighth_spring_not_enough"))

					return
				end

				slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
					activity_id = slot1_2,
					cmd = SpringActivity.OPERATION_UNLOCK
				})
			end
		})
	end)
	slot0_1:bind(slot0_0.OPEN_CHUANWU, function (slot0, slot1, slot2)
		slot0_1:OnSelShips(slot1, slot2)
	end)

	slot1_1 = getProxy(ActivityProxy)
	slot1_1 = slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)
	slot0_1.activity = slot1_1
	slot2 = slot0_1.viewComponent

	slot2:SetActivity(slot1_1)
	slot0_1:bind(slot0_0.OPEN_INFO, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = NewYearHotSpringShipSelectMediator,
			viewComponent = NewYearHotSpringShipSelectLayer,
			data = {
				actId = slot1_1.id
			}
		}))
	end)
end

return slot0_0
