slot0 = class("AuctionGameMainSettlementMediator", import("view.base.ContextMediator"))

slot0.register = function(slot0)
	local slot1
	slot1 = getProxy(ContextProxy):getContextByMediator(AuctionGameMainMediator)

	if slot1 then
		getProxy(ContextProxy):RemoveContext(slot1)
	end
end

slot0.remove = function(slot0)
end

return slot0
