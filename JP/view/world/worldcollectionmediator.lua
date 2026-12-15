local slot0_0
slot0_0 = class("WorldCollectionMediator", import("..base.ContextMediator"))
slot0_0.ON_ACHIEVE_STAR = "WorldCollectionMediator.ON_ACHIEVE_STAR"
slot0_0.ON_ACHIEVE_OVERVIEW = "WorldCollectionMediator.ON_ACHIEVE_OVERVIEW"
slot0_0.ON_MAP = "WorldCollectionMediator.ON_MAP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_ACHIEVE_STAR, function (slot0, slot1)
		slot0_1:sendNotification(GAME.WORLD_ACHIEVE, {
			list = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_ACHIEVE_OVERVIEW, function (slot0)
		slot0_1:sendNotification(WorldMediator.OnOpenMarkMap, {
			mode = "Achievement"
		})
	end)
	slot0_1:bind(slot0_0.ON_MAP, function (slot0, slot1)
		slot0_1:sendNotification(slot0_0.ON_MAP, {
			entrance = slot1,
			mapTypes = {
				"complete_chapter",
				"base_chapter"
			}
		})
	end)
	slot0_1.viewComponent:SetAchievementList(nowWorld():GetAtlas():GetAchEntranceList())
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.WORLD_ACHIEVE_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody()

	if slot1:getName() == GAME.WORLD_ACHIEVE_DONE then
		slot4 = slot0_1.viewComponent

		slot4:emit(BaseUI.ON_ACHIEVE, slot3_1.drops, function ()
			slot0_1.viewComponent:flushAchieveUpdate(slot3_1.list)
		end)
	end
end

return slot0_0
