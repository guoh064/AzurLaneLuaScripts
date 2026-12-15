local slot0_0
slot0_0 = class("PaintingShowNewSkinScene", import("view.common.PaintingShowScene"))

slot0_0.AddSubLayers = function(slot0, slot1)
	pg.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = getProxy(ContextProxy):getCurrentContext():getContextByMediator(LatestSkinShopMediator),
		context = slot1
	})
end

slot0_0.closeView = function(slot0_1)
	if slot0_1.loading then
		return
	end

	slot0_1:ClearPainting()

	if not slot0_1.skinLayerAdded then
		slot0_1.skinLayerAdded = true

		slot0_1:AddSubLayers(Context.New({
			mediator = NewSkinMediator,
			viewComponent = NewSkinLayer,
			data = {
				skinId = slot0_1.contextData.skinId,
				timeLimit = slot0_1.contextData.timeLimit
			}
		}))
	end

	seriesAsync({
		function (slot0)
			onDelayTick(slot0, 1)
		end
	}, function ()
		slot0_0.super.closeView(slot0_1)
	end)
end

return slot0_0
