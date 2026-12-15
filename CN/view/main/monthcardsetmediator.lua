local slot0_0
slot0_0 = class("MonthCardSetMediator", import("..base.ContextMediator"))
slot0_0.ON_SET_RATIO = "MonthCardSetMediator:ON_SET_RATIO"

slot0_0.register = function(slot0_1)
	local slot2_1
	slot2_1 = getProxy(PlayerProxy):getRawData()

	slot0_1:bind(slot0_0.ON_SET_RATIO, function (slot0, slot1)
		if slot2_1:getCardById(VipCard.MONTH).data ~= slot1 then
			slot0_1:sendNotification(GAME.MONTH_CARD_SET_RATIO, slot1)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("month_card_set_ratio_not_change"))
		end
	end)
	slot0_1.viewComponent:setPlayer(slot2_1)
	slot0_1.viewComponent:setRatio(slot2_1:getCardById(VipCard.MONTH).data)
end

slot0_0.listNotificationInterests = function(slot0)
	return {}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
end

return slot0_0
