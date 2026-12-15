local slot0_0
slot0_0 = class("ChallengePreCombatMediator", import("..base.ContextMediator"))
slot0_0.ON_START = "ChallengePreCombatMediator:ON_START"
slot0_0.ON_SWITCH_SHIP = "ChallengePreCombatMediator:ON_SWITCH_SHIP"
slot0_0.ON_AUTO = "ChallengePreCombatMediator:ON_AUTO"
slot0_0.ON_SUB_AUTO = "ChallengePreCombatMediator:ON_SUB_AUTO"

slot0_0.register = function(slot0_1)
	local slot3, slot1_1
	slot1_1 = slot0_1.contextData.mode
	slot3 = getProxy(ChallengeProxy):getUserChallengeInfo(slot1_1)

	slot0_1:bind(slot0_0.ON_AUTO, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_SUB_AUTO, function (slot0, slot1)
		slot0_1:onAutoSubBtn(slot1)
	end)
	slot0_1:bind(slot0_0.ON_START, function (slot0)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			system = SYSTEM_CHALLENGE,
			mode = slot1_1
		})
	end)
	slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getData())
	slot0_1.viewComponent:setSubFlag(#slot3:getSubmarineFleet():getShipsByTeam(TeamType.Submarine, false) > 0)
	slot0_1.viewComponent:updateChallenge(slot3)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.BEGIN_STAGE_ERRO,
		GAME.BEGIN_STAGE_DONE,
		ChallengeProxy.CHALLENGE_UPDATED
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getData())
	elseif slot2 == GAME.BEGIN_STAGE_ERRO then
		if slot3 == 3 then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideNo = true,
				content = i18n("battle_preCombatMediator_timeout"),
				onYes = function ()
					slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
				end
			})
		end
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	end
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle
	})
end

slot0_0.onAutoSubBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle
	})
end

return slot0_0
