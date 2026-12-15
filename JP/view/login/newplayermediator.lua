local slot0_0
slot0_0 = class("NewPlayerMediator", import("..base.ContextMediator"))
slot0_0.ON_CREATE = "NewPlayerMediator:ON_CREATE"
slot0_0.ON_SKILLINFO = "NewPlayerMediator:ON_SKILLINFO"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_CREATE, function (slot0, slot1, slot2)
		slot0_1:sendNotification(GAME.CREATE_NEW_PLAYER, {
			nickname = slot1,
			shipId = slot2
		})
	end)
	slot0_1:bind(slot0_0.ON_SKILLINFO, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = SkillInfoMediator,
			viewComponent = SkillInfoLayer,
			data = {
				fromNewShip = true,
				skillId = slot1
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CREATE_NEW_PLAYER_DONE,
		GAME.LOAD_PLAYER_DATA_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.CREATE_NEW_PLAYER_DONE then
		slot0.facade:sendNotification(GAME.LOAD_PLAYER_DATA, {
			isNewPlayer = true,
			id = slot3
		})
	elseif slot2 == GAME.LOAD_PLAYER_DATA_DONE then
		slot0:sendNotification(GAME.GO_SCENE, SCENE.MAINUI)
	end
end

return slot0_0
