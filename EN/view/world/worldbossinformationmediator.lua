local slot0_0
slot0_0 = class("WorldBossInformationMediator", import("..base.ContextMediator"))
slot0_0.RETREAT_FLEET = "WorldBossInformationMediator:RETREAT_FLEET"
slot0_0.OnOpenSublayer = "WorldBossInformationMediator:OpenSublayer"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.RETREAT_FLEET, function ()
		slot0_1:sendNotification(GAME.WORLD_RETREAT_FLEET)
	end)
	slot0_1:bind(slot0_0.OnOpenSublayer, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(slot1, slot2, slot3)
	end)
	slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED,
		GAME.WORLD_MAP_OP_DONE,
		GAME.BEGIN_STAGE_DONE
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
	elseif slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.COMBATLOAD, slot3)
	end
end

return slot0_0
