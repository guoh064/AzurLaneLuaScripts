local slot0_0
slot0_0 = class("RacingMiniGameView", import("view.miniGame.MiniGameTemplateView"))
slot0_0.canSelectStage = false

slot0_0.getUIName = function(slot0)
	return "RacingMiniGameUI"
end

slot0_0.getGameController = function(slot0)
	return RacingMiniGameController
end

slot0_0.getShowSide = function(slot0)
	return false
end

slot0_0.initPageUI = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = slot0_1._tf
	slot0_1.rtTitlePage = slot1:Find("TitlePage")
	slot1 = slot0_1.rtTitlePage
	slot1 = slot1:Find("countdown")
	slot2 = slot1:Find("bg")
	slot2 = slot2:GetComponent(typeof(DftAniEvent))

	slot2:SetEndEvent(function ()
		slot0_1:openUI()
		slot0_1.gameController:StartGame()
		pg.BgmMgr.GetInstance():ContinuePlay()
	end)

	slot2 = slot0_1.rtTitlePage
	slot2 = slot2:Find("pause")

	onButton(slot0_1, slot2:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CONFIRM)

	slot3 = slot0_1.rtTitlePage
	slot3 = slot3:Find("exit")

	onButton(slot0_1, slot3:Find("window/btn_cancel"), function ()
		slot0_1:openUI()
		slot0_1.gameController:ResumeGame()
	end, SFX_CANCEL)
	onButton(slot0_1, slot3:Find("window/btn_confirm"), function ()
		slot0_1:openUI()
		slot0_1.gameController:EndGame()
	end, SFX_CONFIRM)

	slot4 = slot0_1.rtTitlePage
	slot4 = slot4:Find("result")

	onButton(slot0_1, slot4:Find("window/btn_finish"), function ()
		slot0_1:closeView()
	end, SFX_CONFIRM)
end

slot0_0.didEnter = function(slot0)
	slot0:initPageUI()
	slot0:initControllerUI()

	slot0.gameController = slot0:getGameController().New(slot0, slot0._tf)

	slot0.gameController:ResetGame()
	slot0.gameController:ReadyGame(getProxy(MiniGameProxy):GetRank(slot0:GetMGData().id))
	pg.BgmMgr.GetInstance():StopPlay()
	slot0:openUI("countdown")
end

slot0_0.initOpenUISwich = function(slot0_1)
	slot0_0.super.initOpenUISwich(slot0_1)

	slot0_1.openSwitchDic.main = nil

	slot0_1.openSwitchDic.result = function()
		local slot0, slot1, slot2, slot3, slot4
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-streamers")

		slot0 = slot0_1:GetMGData().id
		slot1 = slot0_1.gameController.point
		slot2 = getProxy(MiniGameProxy):GetHighScore(slot0) / 100
		slot3 = slot0_1.rtTitlePage:Find("result")

		setActive(slot3:Find("window/now/new"), slot2 < slot1)

		if slot2 <= slot1 then
			slot2 = slot1

			getProxy(MiniGameProxy):UpdataHighScore(slot0, math.floor(slot1 * 100))
		end

		setText(slot3:Find("window/high/Text"), string.format("%.2fm", slot2))
		setText(slot3:Find("window/now/Text"), string.format("%.2fm", slot1))

		slot4 = slot0_1:GetMGHubData()

		slot0_1:emit(BaseMiniGameMediator.GAME_FINISH_TRACKING, {
			game_id = slot0,
			hub_id = slot4.id,
			isComplete = slot0_1.gameController.result
		})

		if (not slot0_1:getShowSide() or slot0_1.stageIndex == slot4.usedtime + 1) and slot4.count > 0 then
			slot0_1:SendSuccess(0)
		end
	end

	slot0_1.openSwitchDic.countdown = function()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_COUNTDOWN)
	end
end

slot0_0.willExit = function(slot0)
	slot0.gameController:willExit()
end

return slot0_0
