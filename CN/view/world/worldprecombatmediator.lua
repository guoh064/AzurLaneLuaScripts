local slot0_0
slot0_0 = class("WorldPreCombatMediator", import("..base.ContextMediator"))
slot0_0.OnSwitchShip = "WorldPreCombatMediator.OnSwitchShip"
slot0_0.OnMapOp = "WorldPreCombatMediator.OnMapOp"
slot0_0.OnAuto = "WorldPreCombatMediator.OnAuto"
slot0_0.OnSubAuto = "WorldPreCombatMediator.OnSubAuto"
slot0_0.OnStartBattle = "WorldPreCombatMediator.OnStartBattle"
slot0_0.OnOpenSublayer = "OpenSublayer"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnSwitchShip, function (slot0, slot1, slot2, slot3)
		nowWorld():GetFleet(slot1):SwitchShip(slot2, slot3)
	end)
	slot0_1:bind(slot0_0.OnAuto, function (slot0, slot1)
		slot0_1:onAutoBtn(slot1)
	end)
	slot0_1:bind(slot0_0.OnSubAuto, function (slot0, slot1)
		slot0_1:onSubAuto(slot1)
	end)
	slot0_1:bind(slot0_0.OnMapOp, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_MAP_OP, slot1)
	end)
	slot0_1:bind(slot0_0.OnStartBattle, function (slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8
		if slot3:GetLimitDamageLevel() < slot2.damageLevel then
			slot4 = pg.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				hideYes = true,
				content = i18n("world_low_morale")
			})
		else
			slot4 = slot0_1
			slot5 = slot4
			slot4 = slot4.sendNotification
			slot6 = GAME.BEGIN_STAGE
			slot7 = {
				system = SYSTEM_WORLD,
				stageId = slot1
			}
			slot8 = slot3:GetHP() and slot3:GetHP() / slot3:GetMaxHP()
			slot7.hpRate = slot8 or nil

			slot4(slot5, slot6, slot7)
		end
	end)
	slot0_1:bind(slot0_0.OnOpenSublayer, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(slot1, slot2, slot3)
	end)
	slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
end

slot0_0.onAutoBtn = function(slot0, slot1)
	slot0:sendNotification(GAME.AUTO_BOT, {
		isActiveBot = slot1.isOn,
		toggle = slot1.toggle,
		system = SYSTEM_WORLD
	})
end

slot0_0.onSubAuto = function(slot0, slot1)
	slot4 = slot1.system

	slot0:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = slot1.isOn,
		toggle = slot1.toggle,
		system = SYSTEM_WORLD
	})
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.WORLD_MAP_OP_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
	elseif slot2 == GAME.WORLD_MAP_OP_DONE then
		-- Nothing
	end
end

return slot0_0
