slot0 = class("SailingShip3SkinActPage", import("view.activity.CorePage.CorePreviewTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_1.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.btnList

	onButton(slot0_1, slot3:Find("activity"), function ()
		slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
			mediator = SailingShip3SkinMediator,
			viewComponent = SailingShip3SkinLayer
		}))
	end)
end

slot0.OnUpdateFlush = function(slot0)
	setActive(slot0._tf:Find("AD/redDot"), SailingShip3SkinLayer.ShouldShowTip())
end

return slot0
