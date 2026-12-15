local slot0_0
slot0_0 = class("VoteMediator", import("..base.ContextMediator"))
slot0_0.ON_VOTE = "VoteMediator:ON_VOTE"
slot0_0.ON_FILTER = "VoteMediator:ON_FILTER"
slot0_0.ON_SCHEDULE = "VoteMediator:ON_SCHEDULE"
slot0_0.OPEN_EXCHANGE = "VoteMediator:OPEN_EXCHANGE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_VOTE, function (slot0, slot1, slot2, slot3)
		slot0_1:sendNotification(GAME.ON_NEW_VOTE, {
			voteId = slot1,
			gid = slot2,
			count = slot3
		})
	end)
	slot0_1:bind(slot0_0.ON_FILTER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			viewComponent = CustomIndexLayer,
			mediator = CustomIndexMediator,
			data = slot1
		}))
	end)
	slot0_1:bind(slot0_0.ON_SCHEDULE, function ()
		slot0_1:addSubLayers(Context.New({
			mediator = VoteScheduleMediator,
			viewComponent = VoteScheduleScene
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_EXCHANGE, function ()
		local slot0
		slot0 = getProxy(VoteProxy):GetOpeningNonFunVoteGroup()

		if not slot0 then
			return
		end

		slot0_1:addSubLayers(Context.New({
			mediator = VoteExchangeMediator,
			viewComponent = VoteExchangeScene,
			data = {
				voteGroup = slot0
			}
		}))
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.ON_NEW_VOTE_DONE,
		GAME.ACT_NEW_PT_DONE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.ON_NEW_VOTE_DONE then
		slot0.viewComponent:updateMainview(false)
		pg.TipsMgr.GetInstance():ShowTips(i18n("vote_success"))
		slot0:DisplayAwards(slot3.awards)
	elseif slot2 == GAME.ACT_NEW_PT_DONE then
		slot0:DisplayAwards(slot3.awards)
	end
end

slot0_0.DisplayAwards = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = nil

	slot2_1 = function()
		local slot1
		if #slot0_1.cache <= 0 then
			return
		end

		slot1 = slot0_1.viewComponent

		slot1:emit(BaseUI.ON_ACHIEVE, slot0_1.cache[1], function ()
			table.remove(slot0_1.cache, 1)
			slot2_1()
		end)
	end

	if not slot0_1.cache then
		slot0_1.cache = {}
	end

	table.insert(slot0_1.cache, slot1)

	if #slot0_1.cache == 1 then
		slot2_1()
	end
end

return slot0_0
