local slot0_0
slot0_0 = class("BillboardMediator", import("..base.ContextMediator"))
slot0_0.FETCH_RANKS = "BillboardMediator:FETCH_RANKS"
slot0_0.OPEN_RIVAL_INFO = "BillboardMediator:OPEN_RIVAL_INFO"

slot0_0.register = function(slot0_1)
	local slot2, slot3, slot1_1
	slot1_1 = getProxy(BillboardProxy)
	slot2 = slot0_1.contextData.page
	slot2 = slot2 or PowerRank.TYPE_POWER
	slot3 = slot0_1.contextData.act_id
	slot3 = slot3 or checkExist(PowerRank:getActivityByRankType(slot2), {
		"id"
	})

	slot0_1.viewComponent:updateRankList(slot2, slot1_1:getRankList(slot2, slot3), slot1_1:getPlayerRankData(slot2, slot3), slot3)
	slot0_1:bind(slot0_0.FETCH_RANKS, function (slot0, slot1, slot2)
		if slot1_1:canFetch(slot1, slot2) then
			slot0_1:sendNotification(GAME.GET_POWERRANK, {
				type = slot1,
				activityId = slot2
			})
		else
			slot0_1.viewComponent:updateRankList(slot1, slot1_1:getRankList(slot1, slot2), slot1_1:getPlayerRankData(slot1, slot2), slot2)
			slot0_1.viewComponent:filter(slot1, slot2)
		end
	end)
	slot0_1:bind(slot0_0.OPEN_RIVAL_INFO, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GET_RIVAL_INFO, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.GET_POWERRANK_DONE,
		GAME.GET_RIVAL_INFO_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.GET_POWERRANK_DONE then
		slot0.viewComponent:updateRankList(slot3.type, slot3.list, slot3.playerRankinfo, slot3.activityId)
		slot0.viewComponent:filter(slot3.type, slot3.activityId)
	elseif slot2 == GAME.GET_RIVAL_INFO_DONE then
		slot0:addSubLayers(Context.New({
			viewComponent = RivalInfoLayer,
			mediator = RivalInfoMediator,
			data = {
				rival = slot3.rival,
				type = RivalInfoLayer.TYPE_DISPLAY
			}
		}))
	end
end

return slot0_0
