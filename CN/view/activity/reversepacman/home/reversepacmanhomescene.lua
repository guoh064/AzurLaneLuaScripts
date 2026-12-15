local slot0_0
slot0_0 = class("ReversePacmanHomeScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ReversePacmanHomeUI"
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.PlayBGM = function(slot0)
	pg.CriMgr.GetInstance():StopBGM()
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiHomeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["20260908gameplay_main_window"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiTechnologyBtn, function ()
		if not ReversePacmanTools.HasHireRole() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_no_char"))

			return
		end

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTechnologyScene,
			mediator = ReversePacmanTechnologyMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBattleBtn, function ()
		if not ReversePacmanTools.HasHireRole() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("reverse_pacman_no_char"))

			return
		end

		slot0_1:emit(ReversePacmanHomeMediator.GO_GAME_SCENE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiTaskBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTaskScene,
			mediator = ReversePacmanTaskMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiInterviewBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanInterviewScene,
			mediator = ReversePacmanInterviewMediator
		}))
	end, SFX_PANEL)
end

slot0_0.didEnter = function(slot0)
	slot0:BlockEvents()
	slot0:SetUpCourtYard()
	slot0:RefreshTips()
	slot0:RefreshBtns()

	if slot0.contextData.technologyType then
		if not ReversePacmanTools.HasHireRole() then
			return
		end

		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTechnologyScene,
			mediator = ReversePacmanTechnologyMediator,
			data = {
				toggleType = slot0.contextData.technologyType
			}
		}))
	end

	pg.NewStoryMgr.GetInstance():Play(ReversePacmanTools.GetActivity():getConfig("config_client").story[1])
end

slot0_0.OnCourtYardLoaded = function(slot0)
	slot0:UnBlockEvents()

	if slot0.contextData.openTaskID then
		slot0.contextData.openTaskID = nil

		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTaskScene,
			mediator = ReversePacmanTaskMediator,
			data = {
				taskID = slot0.contextData.openTaskID
			}
		}))

		return
	end

	if slot0.contextData.openInterview then
		slot0.contextData.openInterview = nil

		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanInterviewScene,
			mediator = ReversePacmanInterviewMediator
		}))

		return
	end

	if #ReversePacmanTools.GetUnreadyHireStory() > 0 then
		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanInterviewScene,
			mediator = ReversePacmanInterviewMediator
		}))
	end
end

slot0_0.SetUpCourtYard = function(slot0)
	slot0.contextData.mode = CourtYardConst.SYSTEM_REVERSE_PACMAN

	slot0:emit(ReversePacmanHomeMediator.SET_UP, 1)
end

slot0_0.BlockEvents = function(slot0)
	slot0.uiMainCanvasGrop.blocksRaycasts = false
end

slot0_0.UnBlockEvents = function(slot0)
	slot0.uiMainCanvasGrop.blocksRaycasts = true
end

slot0_0.RefreshBtns = function(slot0)
	slot1 = ReversePacmanTools.HasHireRole()

	setGray(slot0.uiTechnologyBtn, not slot1)
	setGray(slot0.uiBattleBtn, not slot1)
end

slot0_0.RefreshTips = function(slot0)
	slot1 = ReversePacmanTools.GetActivity()

	setActive(slot0.uiTechnologyTipGo, slot1:GetTechnologyTip())
	setActive(slot0.uiBattleTipGo, slot1:GetGameTip())
	setActive(slot0.uiTaskTipGo, slot1:GetTaskTip())
	setActive(slot0.uiInterviewTipGo, slot1:GetHireTip())
end

slot0_0.willExit = function(slot0)
end

return slot0_0
