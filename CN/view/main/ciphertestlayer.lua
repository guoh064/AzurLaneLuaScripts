slot0 = class("CipherTestLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "CipherTest"
end

slot0.init = function(slot0)
	slot0.nextBtn = slot0._tf:Find("Next")
	slot0.gcBtn = slot0._tf:Find("GC")
	slot0.live2dContainer = slot0._tf:Find("Painting/Live2D")
	slot0.l2dList = slot0:GetL2DList()
	slot0.curIndex = 0
	slot0.live2dChar = nil
	slot0.skinID = nil
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:ClearL2dPainting()

		slot0_1.curIndex = slot0_1.curIndex + 1
		slot0_1.curL2D = slot0_1.l2dList[slot0_1.curIndex]

		slot0_1:LoadL2dPainting(slot0_1.curL2D)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.gcBtn, function ()
		gcAll()
	end, SFX_PANEL)
end

slot0.willExit = function(slot0)
end

slot0.GetL2DList = function(slot0)
	local slot1
	slot1 = {}

	for slot6, slot7 in ipairs(pg.ship_skin_template.all) do
		if ShipSkin.New({
			id = slot7
		}):IsLive2d() then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0.LoadL2dPainting = function(slot0_1, slot1)
	local slot4, slot5_1
	slot4 = Live2DPainting.GenerateData({
		ship = Ship.New({
			id = 999,
			configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot1].ship_group).id,
			skin_id = slot1
		}),
		position = Vector3(0, 0, -1),
		parent = slot0_1.live2dContainer
	})
	slot4.shopPreView = true
	slot5_1 = pg.UIMgr.GetInstance()

	slot5_1:LoadingOn()

	slot5_1 = nil
	slot5_1 = Live2DPainting.New(slot4, function (slot0)
		slot0:IgonreReactPos(true)
		slot0_1:ClearL2dPainting()
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.live2dChar = slot5_1
	end)
end

slot0.ClearL2dPainting = function(slot0)
	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end
end

return slot0
