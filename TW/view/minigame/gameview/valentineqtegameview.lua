local slot0_0
slot0_0 = class("ValentineQteGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "ValentineQteGamePage"
end

slot0_0.init = function(slot0)
	slot0.gameView = ValentineQteGamePage.New(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.gameView:SetUp(function ()
		if slot0_1:GetMGHubData().count > 0 then
			slot0_1:SendSuccess(0)
		end
	end, function ()
		if slot0_1.gameView then
			slot0_1.gameView = nil
		end

		slot0_1:emit(slot0_0.ON_BACK)
	end, slot0_1:GetMGHubData().usedtime == 0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.gameView and slot0.gameView:onBackPressed() then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.gameView then
		slot0.gameView:Destroy()

		slot0.gameView = nil
	end
end

return slot0_0
