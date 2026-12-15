slot0 = class("ShipRotateLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ShipRotateUI"
end

slot0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
end

slot0.didEnter = function(slot0_1)
	slot0_1:SetPainting(slot0_1.skin and slot0_1.skin.id or slot0_1.shipGroup:GetSkin(slot0_1.showTrans).id, slot0_1.showTrans)
	slot0_1.paintingView:setBGCallback(function ()
		slot0_1:closeView()
	end)
	slot0_1.paintingView:Start()
	setActive(slot0_1._tf:Find("Enc"), true)
end

slot0.willExit = function(slot0)
	slot0.paintingView:Dispose()
	slot0:RecyclePainting()
end

slot0.initData = function(slot0)
	slot0.paintingName = nil
	slot0.shipGroup = slot0.contextData.shipGroup
	slot0.showTrans = slot0.contextData.showTrans
	slot0.skin = slot0.contextData.skin
end

slot0.findUI = function(slot0)
	slot0.painting = slot0._tf:Find("paint")
	slot0.paintingFitter = findTF(slot0.painting, "fitter")
	slot0.paintingInitPos = slot0.painting.transform.localPosition
	slot0.paintingView = ShipProfilePaintingView.New(slot0._tf, slot0.painting, true)
end

slot0.SetPainting = function(slot0, slot1, slot2)
	slot0:RecyclePainting()

	slot3 = pg.ship_skin_template[slot1].painting

	setPaintingPrefabAsync(slot0.painting, slot3, "chuanwu")

	slot0.paintingName = slot3
	slot4 = slot0.painting.localEulerAngles

	setLocalEulerAngles(slot0.painting, {
		z = 90,
		x = slot4.x,
		y = slot4.y
	})
end

slot0.RecyclePainting = function(slot0)
	if slot0.paintingName then
		retPaintingPrefab(slot0.painting, slot0.paintingName)
	end
end

return slot0
