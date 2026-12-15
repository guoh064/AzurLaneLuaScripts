local slot0_0
slot0_0 = class("LoveLetterSelectCharConfirmMediator", import("view.base.ContextMediator"))
slot0_0.SELECT_CHAR = "LoveLetterSelectCharConfirmMediator.SELECT_CHAR"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.SELECT_CHAR, function (slot0, slot1)
		if slot0_1.contextData.isRepair then
			slot0_1:sendNotification(GAME.USE_ITEM, {
				count = 1,
				id = slot0_1.contextData.itemVO.id,
				arg = {
					slot1
				}
			})
		else
			slot0_1:sendNotification(GAME.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.contextData.actId,
				arg1 = slot1
			})
		end
	end)
	slot0_1.viewComponent:SetLoveLetter(slot0_1.contextData.groupId)
	slot0_1.viewComponent:SetActivity(slot0_1.contextData.actId)
end

slot0_0.initNotificationHandleDic = function(slot0)
	slot0.handleDic = {
		[ActivityProxy.ACTIVITY_OPERATION_DONE] = function (slot0, slot1)
			if slot1:getBody() == slot0.contextData.actId then
				slot0.viewComponent:closeView()
			end
		end,
		[GAME.USE_ITEM_DONE] = function (slot0, slot1)
			pg.TipsMgr.GetInstance():ShowTips(i18n("loveletter2018_ui_tips"))
			slot0.viewComponent:closeView()
		end
	}
end

return slot0_0
