local slot0_0
slot0_0 = class("ReversePacmanInterviewScene", import("view.base.BaseUI"))
slot0_0.ON_SELECTED_ROLE = "ReversePacmanInterviewScene::ON_SELECTED_ROLE"
slot0_0.ON_CLOSE_RESUME = "ReversePacmanInterviewScene::ON_CLOSE_RESUME"

slot0_0.getUIName = function(slot0)
	return "ReversePacmanInterviewUI"
end

slot0_0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiHomeBtn, function ()
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:onBackPressed()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["20260908gameplay_hire"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiShopBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiResumeBtn, function ()
		slot0_1:ShowRoleListPanel(false)

		if slot0_1.resumeView == nil then
			slot0_1.resumeView = ReversePacmanResumeScene.New(slot0_1.uiResumePanel, slot0_1)
		end

		slot0_1.resumeView:didEnter(slot0_1.selectedID)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiGetCurrencyBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTaskScene,
			mediator = ReversePacmanTaskMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiUnlockBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanTaskScene,
			mediator = ReversePacmanTaskMediator
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiHireBtn, function ()
		local slot0
		if not ReversePacmanTools.IsHireRole(slot0_1.selectedID) then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("reverse_pacman_hire_tip"),
				onYes = function ()
					slot0_1:emit(ReversePacmanInterviewMediator.CMD_HIRE, slot0_1.selectedID)
				end
			})

			return
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCurrencyBtn, function ()
		local slot0
		slot0 = ReversePacmanTools.GetInterviewItemID()

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = ReversePacmanItemPopScene,
			mediator = ReversePacmanItemPopMediator,
			data = {
				dropType = DROP_TYPE_VITEM,
				dropID = slot0,
				count = ReversePacmanTools.GetItemCnt(slot0),
				limitItemGuideID = ReversePacmanTools.GetActivity():getConfig("config_client").invite_link or 238
			}
		}))
	end, SFX_PANEL)

	slot0_1.interviewList = ReversePacmanInterviewRoleList.New(slot0_1.uiRolePanel, slot0_1)
	slot0_1.nameView = ReversePacmanInterviewRoleName.New(slot0_1.uiNamePanel, slot0_1)

	setText(slot0_1.uiFrontText, i18n("reverse_pacman_owned"))
	setImageSprite(slot0_1.uiCurrencyImage, GetSpriteFromAtlas(Drop.New({
		type = DROP_TYPE_VITEM,
		id = ReversePacmanTools.GetInterviewItemID()
	}):getIcon(), ""))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot7_1
	slot0_1:BlurPanel(slot0_1._tf)

	slot7_1 = slot0_1.OnCloseResume
	slot0_1.eventIDList = {
		slot0_1:bind(slot0_0.ON_SELECTED_ROLE, handler(slot0_1, slot0_1.OnSelectedRole)),
		slot0_1:bind(slot0_0.ON_CLOSE_RESUME, handler(slot0_1, slot7_1))
	}

	slot0_1.interviewList:didEnter()
	slot0_1:ShowRoleListPanel(true)
	slot0_1:RefreshCurrency()

	slot1 = ReversePacmanTools.GetUnreadyHireStory()

	if #slot1 > 0 then
		slot2 = {}

		for slot6, slot7_1 in ipairs(slot1) do
			table.insert(slot2, function (slot0)
				slot0_1:OnRoleHireSuccess(slot7_1, slot0)
			end)
		end

		seriesAsync(slot2, function ()
		end)
	end

	slot0_1:RefreshTips()
end

slot0_0.RefreshCurrency = function(slot0)
	setText(slot0.uiInterviewCntText, i18n("reverse_pacman_count", ReversePacmanTools.GetItemCnt(ReversePacmanTools.GetInterviewItemID())))
end

slot0_0.RefreshPainting = function(slot0_1)
	local slot2, slot3, slot4, slot7
	slot0_1.paintingDefaultAngle = slot0_1.uiPaintingTf.localEulerAngles

	if slot0_1.shipVO then
		retPaintingPrefab(slot0_1.uiPaintingTf, slot0_1.shipVO:getPainting())
	end

	slot2 = pg.activity_chasing_character[slot0_1.selectedID]
	slot3 = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2.skin_id].ship_group).id
	slot4 = Ship.New({
		id = slot3,
		configId = slot3,
		skin_id = slot2.skin_id
	})
	slot7 = slot4:getPainting()

	setPaintingPrefabAsync(slot0_1.uiPaintingTf, slot7, "chuanwu", function ()
		slot0_1:RefreshPaintingColor()
	end, {
		skinID = slot4:getSkinId(),
		rotateZ = slot0_1.paintingDefaultAngle.z
	})
end

slot0_0.RefreshPaintingColor = function(slot0)
end

slot0_0.RefreshName = function(slot0)
	slot0.nameView:RefreshUI(slot0.selectedID)
end

slot0_0.RefreshBtns = function(slot0)
	local slot1, slot4
	slot1 = slot0.selectedID
	slot2 = pg.activity_chasing_character[slot1]
	slot3 = ReversePacmanTools.IsUnlockRole(slot1)

	setActive(slot0.uiUnlockBtn, not slot3)
	setActive(slot0.uiResumeBtn, slot3)

	if not slot3 then
		setActive(slot0.uiGetCurrencyBtn, false)
		setActive(slot0.uiAlreadyHireGo, false)
		setActive(slot0.uiHireBtn, false)

		return
	end

	slot4 = ReversePacmanTools.IsHireRole(slot1)

	setActive(slot0.uiAlreadyHireGo, slot4)

	if slot4 then
		setActive(slot0.uiGetCurrencyBtn, false)
		setActive(slot0.uiHireBtn, false)

		return
	end

	slot5 = ReversePacmanTools.GetItemCnt(slot2.need[1]) < slot2.need[2]

	setActive(slot0.uiGetCurrencyBtn, slot5)

	if slot5 then
		setActive(slot0.uiHireBtn, false)

		return
	end

	setActive(slot0.uiHireBtn, not slot4)
end

slot0_0.RefreshShopBtn = function(slot0)
	local slot1
	slot1 = slot0:GetShopGoodsID()

	if slot1 == nil then
		setActive(slot0.uiShopBtn, false)

		return
	end

	setActive(slot0.uiShopBtn, pg.TimeMgr.GetInstance():inTime(pg.shop_template[slot1].time))
end

slot0_0.GetShopGoodsID = function(slot0)
	slot2 = ReversePacmanTools.GetActivity():getConfig("config_client").skin_shop_showtime or {}

	for slot6, slot7 in ipairs(slot2) do
		if pg.shop_template[slot7].effect_args[1] == slot0.selectedID then
			return slot7
		end
	end
end

slot0_0.ShowRoleListPanel = function(slot0, slot1)
	local slot2
	setActive(slot0.uiRolePanel, slot1)

	slot2 = ReversePacmanTools.IsUnlockRole(slot0.selectedID)

	setActive(slot0.uiResumeBtn, slot1 and slot2)
	setActive(slot0.uiResumePanel, not slot1)
end

slot0_0.RefreshTips = function(slot0)
end

slot0_0.OnSelectedRole = function(slot0, slot1, slot2)
	slot0.selectedID = slot2

	slot0:RefreshPainting()
	slot0:RefreshName()
	slot0:RefreshBtns()
	slot0:RefreshShopBtn()
end

slot0_0.OnCloseResume = function(slot0)
	slot0:ShowRoleListPanel(true)
end

slot0_0.OnRoleHireSuccess = function(slot0_1, slot1_1, slot2_1)
	local slot5
	slot0_1:RefreshTips()
	slot0_1:RefreshCurrency()
	slot0_1:ShowHireProcess()

	slot5 = pg.NewStoryMgr.GetInstance()

	slot5:Play(pg.activity_chasing_character[slot1_1].love_level_show[1][1], function ()
		slot0_1:HideHireProcess(slot1_1)
		slot0_1:RefreshPaintingColor()
		existCall(slot2_1)
	end, true)
end

slot0_0.OnSelectedOption = function(slot0)
end

slot0_0.ShowHireProcess = function(slot0)
end

slot0_0.HideHireProcess = function(slot0, slot1)
	setActive(slot0.uiStoryAdaptTf, false)
	slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
		viewComponent = ReversePacmanHireSuccessScene,
		mediator = ReversePacmanHireSuccessMediator,
		data = {
			roleID = slot1
		}
	}))
	slot0.interviewList:OnClickToggle(nil, nil, slot0.selectedID)
end

slot0_0.willExit = function(slot0)
	if slot0.shipVO then
		retPaintingPrefab(slot0.uiPaintingTf, slot0.shipVO:getPainting())
	end

	for slot4, slot5 in ipairs(slot0.eventIDList) do
		slot0:disconnect(slot5)
	end

	slot0.eventIDList = nil

	slot0:UnOverlayPanel(slot0._tf)
	slot0.interviewList:willExit()

	slot0.interviewList = nil

	slot0.nameView:willExit()

	slot0.nameView = nil

	if slot0.resumeView then
		slot0.resumeView:willExit()

		slot0.resumeView = nil
	end
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.uiRolePanel.gameObject.activeSelf then
		slot0:ShowRoleListPanel(true)
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

return slot0_0
