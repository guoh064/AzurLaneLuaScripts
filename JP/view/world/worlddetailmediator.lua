local slot0_0
slot0_0 = class("WorldDetailMediator", import("..base.ContextMediator"))
slot0_0.OnShipInfo = "WorldDetailMediator:OnShipInfo"
slot0_0.OnCmdSkill = "WorldDetailMediator.OnCmdSkill"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.OnShipInfo, function (slot0, slot1, slot2)
		local slot3, slot5
		slot3 = WorldConst.FetchWorldShip(slot1)
		slot0_1.contextData.fleetId = slot3.fleetId
		slot0_1.contextData.toggle = slot2
		slot5 = nowWorld():GetFleet(slot3.fleetId):GetShipVOs(true)

		slot0_1:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
			shipId = slot3.id,
			shipVOs = slot5
		})
	end)
	slot0_1:bind(slot0_0.OnCmdSkill, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				isWorld = true,
				skill = slot1
			}
		}))
	end)
	slot0_1.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
	slot0_1.viewComponent:setFleets(nowWorld():GetFleets())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		PlayerProxy.UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	slot3 = slot1:getBody()

	if slot1:getName() == PlayerProxy.UPDATED then
		slot0.viewComponent:setPlayerInfo(getProxy(PlayerProxy):getRawData())
	end
end

return slot0_0
