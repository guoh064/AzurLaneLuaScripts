local slot0_0
slot0_0 = class("GuildRequestMediator", import("..base.ContextMediator"))
slot0_0.ACCPET = "GuildRequestMediator:ACCPET"
slot0_0.REJECT = "GuildRequestMediator:REJECT"

slot0_0.register = function(slot0_1)
	local slot1, slot2
	slot1 = getProxy(GuildProxy)
	slot0_1.guild = slot1:getData()
	slot2 = slot1:getSortRequest()

	if not slot2 or slot1.requestCount > 0 then
		slot0_1:sendNotification(GAME.GUILD_GET_REQUEST_LIST, slot0_1.guild.id)
		slot1:ResetRequestCount()
	else
		slot0_1.viewComponent:setRequest(slot2)
		slot0_1.viewComponent:initRequests()
	end

	slot0_1:bind(slot0_0.ACCPET, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUIDL_REQUEST_ACCEPT, slot1)
	end)
	slot0_1:bind(slot0_0.REJECT, function (slot0, slot1)
		slot0_1:sendNotification(GAME.GUIDL_REQUEST_REJECT, slot1)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GuildProxy.REQUEST_DELETED,
		GAME.GUILD_GET_REQUEST_LIST_DONE,
		GuildProxy.REQUEST_COUNT_UPDATED
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GuildProxy.REQUEST_DELETED then
		slot0.viewComponent:deleteRequest(slot3)
	elseif slot2 == GAME.GUILD_GET_REQUEST_LIST_DONE then
		slot0.viewComponent:setRequest(slot3)

		if not slot0.viewComponent.isInit then
			slot0.viewComponent.isInit = true

			slot0.viewComponent:initRequests()
		else
			slot0.viewComponent:SetTotalCount()
		end
	elseif slot2 == GuildProxy.REQUEST_COUNT_UPDATED then
		slot0:sendNotification(GAME.GUILD_GET_REQUEST_LIST, slot0.guild.id)
		getProxy(GuildProxy):ResetRequestCount()
	end
end

return slot0_0
