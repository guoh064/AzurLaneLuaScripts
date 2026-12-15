local slot0_0
slot0_0 = class("ChapterAutoTotalRewardMediator", import("view.base.ContextMediator"))
slot0_0.GET_NEW_SHIP = "ChapterAutoTotalRewardMediator:GET_NEW_SHIP"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_NEW_SHIP, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot1,
				canSkipBatch = not slot2,
				skipBatchType = NewShipMediator.SKIP_TYPE.CHAPTER_AUTO_AWARD
			},
			onRemoved = slot3
		}))
	end)
end

return slot0_0
