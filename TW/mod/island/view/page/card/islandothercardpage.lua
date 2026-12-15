local slot0_0
slot0_0 = class("IslandOtherCardPage", import(".IslandSelfCardPage"))

slot0_0.OnShow = function(slot0, slot1)
	slot0.userId = slot1

	slot0_0.super.OnShow(slot0)
end

slot0_0.GetContext = function(slot0_1)
	return Context.New({
		mediator = IslandOtherCardMediator,
		viewComponent = IslandOtherCardAttach,
		data = {
			isIslandPage = true,
			container = slot0_1._tf,
			onClose = function ()
				slot0_1:Hide()
			end,
			userId = slot0_1.userId
		}
	})
end

return slot0_0
