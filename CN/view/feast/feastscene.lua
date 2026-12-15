local slot0_0
slot0_0 = class("FeastScene", import("view.base.BaseUI"))
slot0_0.PAGE_INVITATION = 1
slot0_0.ON_TASK_UPDATE = "FeastScene:ON_TASK_UPDATE"
slot0_0.ON_ACT_UPDATE = "FeastScene:ON_ACT_UPDATE"
slot0_0.ON_SKIP_GIVE_GIFT = "FeastScene:ON_SKIP_GIVE_GIFT"
slot0_0.ON_BACK_FEAST = "FeastScene:ON_BACK_FEAST"
slot0_0.ON_MAKE_TICKET = "FeastScene:ON_MAKE_TICKET"
slot0_0.ON_GOT_TICKET = "FeastScene:ON_GOT_TICKET"
slot0_0.ON_GOT_GIFT = "FeastScene:ON_GOT_GIFT"
slot0_0.GO_INTERACTION = "FeastScene:GO_INTERACTION"
slot0_0.GO_INVITATION = "FeastScene:GO_INVITATION"

slot0_0.getUIName = function(slot0)
	return "FeastUI"
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.PlayBGM = function(slot0)
	pg.CriMgr.GetInstance():StopBGM()
end

slot0_0.init = function(slot0)
	slot0.mainCG = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.backBtn = slot0._tf:Find("main/return")
	slot0.invitationBtn = slot0._tf:Find("btns/invitation")
	slot0.invitationBtnTip = slot0.invitationBtn:Find("tip")
	slot0.taskBtn = slot0._tf:Find("btns/task")
	slot0.taskBtnTip = slot0.taskBtn:Find("tip")
	slot0.invitationPage = FeastInvitationPage.New(slot0._tf, slot0.event)
	slot0.taskPage = FeastTaskPage.New(slot0._tf, slot0.event)
	slot0.helpBtn = slot0._tf:Find("main/help")
	slot0.homeBtn = slot0._tf:Find("main/home")
	slot0.buffUIlist = UIItemList.New(slot0._tf:Find("main/buffs"), slot0._tf:Find("main/buffs/tpl"))

	setText(slot0.invitationBtn:Find("Text"), i18n("feast_invitation_btn_label"))
	setText(slot0.taskBtn:Find("Text"), i18n("feast_task_btn_label"))
end

slot0_0.didEnter = function(slot0)
	slot0:BlockEvents()
	slot0:SetUpCourtYard()
end

slot0_0.OnCourtYardLoaded = function(slot0_1)
	slot0_1:UnBlockEvents()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.invitationBtn, function ()
		slot0_1.invitationPage:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1.taskPage:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.feast_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	slot0_1:bind(FeastScene.ON_TASK_UPDATE, function ()
		slot0_1:UpdateTips()
	end)
	slot0_1:bind(FeastScene.ON_ACT_UPDATE, function ()
		slot0_1:UpdateTips()
	end)
	slot0_1:bind(FeastScene.ON_GOT_GIFT, function ()
		slot0_1:UpdateTips()
	end)
	slot0_1:bind(FeastScene.ON_GOT_TICKET, function ()
		slot0_1:UpdateTips()
	end)
	slot0_1:bind(FeastScene.GO_INTERACTION, function ()
		if slot0_1.taskPage and slot0_1.taskPage:GetLoaded() and slot0_1.taskPage:isShowing() then
			slot0_1.taskPage:Hide()
		end
	end)
	slot0_1:bind(FeastScene.GO_INVITATION, function ()
		if slot0_1.taskPage and slot0_1.taskPage:GetLoaded() and slot0_1.taskPage:isShowing() then
			slot0_1.taskPage:Hide()
		end

		slot0_1.invitationPage:ExecuteAction("Show")
	end)
	slot0_1:bind(FeastScene.ON_ACT_UPDATE, function ()
		slot0_1:UpdateBuffs()
	end)
	slot0_1:bind(FeastScene.ON_BACK_FEAST, function ()
		if slot0_1.invitationPage and slot0_1.invitationPage:GetLoaded() and slot0_1.invitationPage:isShowing() then
			slot0_1.invitationPage:Hide()
		end
	end)
	slot0_1:PlayEnterStory()
	slot0_1:UpdateTips()
	slot0_1:UpdateBuffs()

	if slot0_1.contextData.page and slot0_1.contextData.page == slot0_0.PAGE_INVITATION then
		triggerButton(slot0_1.invitationBtn)
	end
end

slot0_0.UpdateBuffs = function(slot0_1)
	local slot1_1
	slot1_1 = getProxy(FeastProxy):GetBuffList()

	slot0_1.buffUIlist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]

			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, {
					type = DROP_TYPE_BUFF,
					id = slot3_2.id
				})
			end, SFX_PANEL)
		end
	end)
	slot0_1.buffUIlist:align(#slot1_1)
end

slot0_0.PlayEnterStory = function(slot0)
	local slot3
	slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FEAST):getConfig("config_client")[6]

	if slot3 and slot3 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot3) then
		pg.NewStoryMgr.GetInstance():Play(slot3)
	end
end

slot0_0.UpdateTips = function(slot0)
	setActive(slot0.invitationBtnTip, getProxy(FeastProxy):ShouldTipInvitation())
	setActive(slot0.taskBtnTip, getProxy(FeastProxy):ShouldTipTask())
end

slot0_0.SetUpCourtYard = function(slot0)
	slot0.contextData.mode = CourtYardConst.SYSTEM_FEAST

	slot0:emit(FeastMediator.SET_UP, 1)
end

slot0_0.BlockEvents = function(slot0)
	slot0.mainCG.blocksRaycasts = false
end

slot0_0.UnBlockEvents = function(slot0)
	slot0.mainCG.blocksRaycasts = true
end

slot0_0.onBackPressed = function(slot0)
	if slot0.invitationPage and slot0.invitationPage:GetLoaded() and slot0.invitationPage:isShowing() then
		slot0.invitationPage:onBackPressed()

		return
	end

	if slot0.taskPage and slot0.taskPage:GetLoaded() and slot0.taskPage:isShowing() then
		slot0.taskPage:Hide()

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	if slot0.invitationPage then
		slot0.invitationPage:Destroy()

		slot0.invitationPage = nil
	end

	if slot0.taskPage then
		slot0.taskPage:Destroy()

		slot0.taskPage = nil
	end
end

return slot0_0
