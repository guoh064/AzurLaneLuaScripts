local slot0_0
slot0_0 = class("BossSingleContinuousOperationMediator", import("view.base.ContextMediator"))
slot0_0.CONTINUE_OPERATION = "BossSingleContinuousOperationMediator:CONTINUE_OPERATION"
slot0_0.ON_REENTER = "BossSingleContinuousOperationMediator:ON_REENTER"

slot0_0.register = function(slot0_1)
	slot0_1:bind(GAME.PAUSE_BATTLE, function ()
		slot0_1:sendNotification(GAME.PAUSE_BATTLE)
	end)
	slot0_1:bind(slot0_0.ON_REENTER, function ()
		slot0_1:sendNotification(slot0_0.ON_REENTER, {
			autoFlag = slot0_1.contextData.autoFlag
		})
	end)
	slot0_1:bind(BattleMediator.HIDE_ALL_BUTTONS, function (slot0, slot1)
		local slot2
		slot0_1:sendNotification(BattleMediator.HIDE_ALL_BUTTONS, slot1)

		if not slot1 then
			slot2 = ys.Battle.BattleState.GetInstance()

			if not slot2.IsAutoBotActive(SYSTEM_BOSS_SINGLE) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("multiple_sorties_auto_on"))
				slot0_1:sendNotification(GAME.AUTO_BOT, {
					isActiveBot = false
				})
				slot0_1:sendNotification(GAME.AUTO_SUB, {
					isActiveSub = false
				})
				slot2:ActiveBot(slot2.IsAutoBotActive(SYSTEM_BOSS_SINGLE))
			end
		end
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		NewBattleResultMediator.ON_ENTER_BATTLE_RESULT,
		NewBattleResultMediator.ON_COMPLETE_BATTLE_RESULT
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == NewBattleResultMediator.ON_ENTER_BATTLE_RESULT then
		slot0:sendNotification(NewBattleResultMediator.SET_SKIP_FLAG, true)
		slot0.viewComponent:OnEnterBattleResult()
	elseif slot2 == NewBattleResultMediator.ON_COMPLETE_BATTLE_RESULT then
		slot0.viewComponent:AnimatingSlider()
	end
end

slot0_0.remove = function(slot0)
end

return slot0_0
