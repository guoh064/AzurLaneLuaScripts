local slot0_0
slot0_0 = class("MonopolyCar2024Scene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MonopolyCar2024UI"
end

slot0_0.init = function(slot0)
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateGame(getProxy(ActivityProxy):getActivityById(slot0.contextData.actId))
end

slot0_0.UpdateGame = function(slot0, slot1)
	slot0.activity = slot1

	if slot0.gameUI then
		slot0.gameUI:UpdateActivity(slot0.activity)
	else
		slot0.gameUI = slot0:NewGame()

		slot0.gameUI:Setup()
	end
end

slot0_0.UpdateStory = function(slot0)
	if not slot0.gameUI then
		return
	end

	slot0.gameUI:UpdateStory()
end

slot0_0.NewGame = function(slot0)
	return MonopolyCar2024Game.New(slot0.activity, slot0._tf:Find("adapt"), slot0.event)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.gameUI and slot0.gameUI.isBlocksRaycasts then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.gameUI then
		slot0.gameUI:Dispose()

		slot0.gameUI = nil
	end
end

return slot0_0
