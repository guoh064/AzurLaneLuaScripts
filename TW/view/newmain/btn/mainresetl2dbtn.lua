local slot0_0
slot0_0 = class("MainResetL2dBtn", import(".MainBaseBtn"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)
	slot0_1:bind(GAME.ROTATE_PAINTING_INDEX, function ()
		slot0_1:FlushL2d()
	end)
end

slot0_0.OnClick = function(slot0)
	slot0:emit(NewMainScene.RESET_L2D)
end

slot0_0.Flush = function(slot0, slot1)
	slot0:FlushL2d()
end

slot0_0.FlushL2d = function(slot0)
	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowL2dResetInMainScene) then
		setActive(slot0._tf, false)

		return
	end

	setActive(slot0._tf, MainPaintingView.GetAssistantStatus(getProxy(PlayerProxy):getRawData():GetFlagShip()) == MainPaintingView.STATE_L2D)
end

return slot0_0
