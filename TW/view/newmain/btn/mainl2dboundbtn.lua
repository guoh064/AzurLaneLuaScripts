local slot0_0
slot0_0 = class("MainL2dBoundBtn", import(".MainBaseBtn"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)
	setActive(slot0_1._tf, false)
	slot0_1:bind(GAME.ROTATE_PAINTING_INDEX, function ()
		slot0_1:FlushL2d()
	end)
end

slot0_0.OnClick = function(slot0)
	Live2dConst.l2d_bound_open = not tobool(Live2dConst.l2d_bound_open)

	slot0:FlushL2d()
	pg.TipsMgr.GetInstance():ShowTips(i18n(Live2dConst.l2d_bound_open and "l2d_tip_on" or "l2d_tip_off"))
end

slot0_0.Flush = function(slot0, slot1)
	slot0:FlushL2d()
end

slot0_0.IsFixed = function(slot0)
	return true
end

slot0_0.FlushL2d = function(slot0)
	local slot1, slot5
	slot1 = getProxy(PlayerProxy):getRawData():GetFlagShip()
	slot3 = MainPaintingView.GetAssistantStatus(slot1) == MainPaintingView.STATE_L2D
	slot5 = slot1:GetSkinConfig().ship_l2d_id

	if pg.ship_l2d_tips[slot1:GetSkinConfig().id] and slot3 and slot5 and type(slot5) == "table" and #slot5 > 0 then
		setActive(slot0._tf, true)
		setActive(findTF(slot0._tf, "on"), not Live2dConst.l2d_bound_open)
		setActive(findTF(slot0._tf, "off"), Live2dConst.l2d_bound_open)
	else
		Live2dConst.l2d_bound_open = false

		setActive(slot0._tf, false)
	end

	slot0:emit(NewMainScene.L2D_BOUND_CHANGE)
end

return slot0_0
