local slot0_0
slot0_0 = class("AtelierCompositeBaseScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "AtelierCompositeUI"
end

slot0_0.InitStr = function(slot0)
	slot0.bundleName = "ui/AtelierCompositeUI_atlas"
	slot0.commonBundleName = "ui/AtelierCommonUI_atlas"
	slot0.chatText = {
		idle = {
			"ryza_atellier1"
		},
		clickFormula = {
			"ryza_atellier2",
			"ryza_atellier3",
			"ryza_atellier4"
		},
		showMaterialSelectWindow = {
			"ryza_atellier2",
			"ryza_atellier3",
			"ryza_atellier4"
		},
		selectMaterial = {
			"ryza_atellier5",
			"ryza_atellier6",
			"ryza_atellier7"
		},
		compositeResult = {
			"ryza_atellier8",
			"ryza_atellier9"
		},
		compositeResult2 = {
			"ryza_atellier10",
			"ryza_atellier11"
		}
	}
	slot0.soundStr = {
		formulaDetailUnlock = "event:/ui/ryza_atellier_ui_3",
		showMaterialSelectWindow = "event:/ui/ryza_atellier_ui_1",
		compositeConfirm = "event:/ui/ryza_atellier_ui_6",
		selectMaterial = "event:/ui/ryza_atellier_ui_2",
		formulaDetail = "event:/ui/ryza_atellier_ui_5",
		clickFormula = "event:/ui/ryza_atellier_ui_1",
		formulaDetailFill = "event:/ui/ryza_atellier_ui_4"
	}
	slot0.helpStr = "ryza_composite_help_tip"
	slot0.tipStr = "ryza_composite_words"
	slot0.unlockText = "ryza_tip_composite_unlock"
end

slot0_0.InitView = function(slot0)
	slot0.atelierFormulaListView = AtelierFormulaListView.New(slot0.layerFormulaPanel, slot0)
	slot0.atelierFormulaDetailView = AtelierFormulaDetailView.New(slot0.layerFormulaDetailPanel, slot0)
	slot0.atelierMaterialSelectView = AtelierMaterialSelectView.New(slot0.materialSelectPanel, slot0)
	slot0.atelierMaterialsPreview = AtelierFormulaMaterialsPreview.New(slot0.materialsPreviewPanel, slot0)
	slot0.atelierCompositeConfirmView = AtelierCompositeConfirmView.New(slot0.compositeConfirmPanel, slot0)
	slot0.atelierCompositeResultView = AtelierCompositeResultView.New(slot0.compositeResultPanel, slot0)
end

slot0_0.OnClickStore = function(slot0)
	local slot2
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(AtelierCompositeMediator)

	addSubLayer(Context.New({
		mediator = AtelierStoreBaseMediator,
		viewComponent = AtelierStoreBaseScene,
		data = {
			activity = slot0.activity
		}
	}), slot2)
end

slot0_0.preload = function(slot0_1, slot1)
	local slot2
	slot0_1:InitStr()

	slot2 = {}

	for slot6, slot7_1 in ipairs({
		slot0_1.bundleName,
		slot0_1.commonBundleName
	}) do
		table.insert(slot2, function (slot0)
			slot0_1._loader:StoreBundle(slot7_1, slot0)
		end)
	end

	parallelAsync(slot2, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1
	slot0:InitStr()

	slot1 = slot0_0.super.getResource(slot0)

	for slot6, slot7 in ipairs({
		slot0.bundleName,
		slot0.commonBundleName,
		"ui/laisha_ui_huo_o",
		"ui/laisha_ui_huo_6",
		"ui/laisha_ui_bing_o",
		"ui/laisha_ui_bing_6",
		"ui/laisha_ui_lei_o",
		"ui/laisha_ui_lei_6",
		"ui/laisha_ui_feng_o",
		"ui/laisha_ui_feng_6",
		"ui/laisha_ui_sairen_o",
		"ui/laisha_ui_sairen_6",
		"ui/laisha_ui_wupinshanguang",
		"ui/laisha_ui_jiesuo",
		"ui/laisha_ui_lianjie01",
		"ui/laisha_ui_lianjie02",
		"ui/laisha_ui_lianjie_qiehuan",
		"ui/laisha_ui_wupinzhiru",
		"ui/laisha_ui_baoshi",
		"ui/" .. slot0:GetAtelierCompositEffect()
	}) do
		if noEmptyStr(slot7) and not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	slot0.top = slot0._tf:Find("Top")
	slot0.layerFormulaPanel = slot0._tf:Find("FormulaList")
	slot0.layerFormulaOverlayPanel = slot0._tf:Find("FormulaDetail/Overlay")
	slot0.layerFormulaDetailPanel = slot0._tf:Find("FormulaDetail")
	slot0.scrollView = slot0._tf:Find("FormulaDetail/ScrollView")
	slot0.materialSelectPanel = slot0._tf:Find("FormulaDetail/Overlay/AvaliableMaterials")
	slot0.materialsPreviewPanel = slot0._tf:Find("FormulaMaterialsPreview")
	slot0.compositeConfirmPanel = slot0._tf:Find("CompositeConfirmWindow")
	slot0.compositeResultPanel = slot0._tf:Find("CompositeResultWindow")

	slot0:InitCustom()
	setActive(slot0.layerEmpty, false)
end

slot0_0.InitCustom = function(slot0)
	slot0.layerEmpty = slot0._tf:Find("Empty")

	setText(slot0._tf:Find("Empty/Bar/Text"), i18n(slot0.unlockText))

	slot0.painting = slot0._tf:Find("Painting")
	slot0.chat = slot0.painting:Find("Chat")

	setActive(slot0.chat, false)
	pg.ViewUtils.SetSortingOrder(slot0._tf:Find("Mask/BG"):GetChild(0), -1)
end

slot0_0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1

	slot0.atelierFormulaListView:SetContextData(slot1)
	slot0.atelierFormulaDetailView:SetContextData(slot1)
	slot0.atelierMaterialSelectView:SetContextData(slot1)
	slot0.atelierMaterialsPreview:SetContentData(slot1)
	slot0.atelierCompositeConfirmView:SetContentData(slot1)
	slot0.atelierCompositeResultView:SetContentData(slot1)
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1

	slot0.atelierFormulaListView:SetActivity(slot1)
	slot0.atelierFormulaDetailView:SetActivity(slot1)
	slot0.atelierMaterialSelectView:SetActivity(slot1)
	slot0.atelierMaterialsPreview:SetActivity(slot1)
	slot0.atelierCompositeConfirmView:SetActivity(slot1)
	slot0.atelierCompositeResultView:SetActivity(slot1)
end

slot0_0.SetEnabled = function(slot0, slot1)
	slot0.unlockSystem = slot1
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:RefreshEmptyPanel()
	slot0_1.atelierFormulaListView:didEnter()
	slot0_1.atelierFormulaDetailView:didEnter()
	slot0_1.atelierMaterialSelectView:didEnter()
	slot0_1.atelierMaterialsPreview:didEnter()
	slot0_1.atelierCompositeConfirmView:didEnter()
	slot0_1.atelierCompositeResultView:didEnter()
	onButton(slot0_1, slot0_1._tf:Find("Top/TopBar/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/TopBar/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/TopBar/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n(slot0_1.helpStr)
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/TopBar/StoreHouse"), function ()
		slot0_1:OnClickStore()
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.top)

	if slot0_1.unlockSystem then
		if slot0_1.contextData.formulaId then
			slot0_1:ShowFormulaDetail(slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId])
		else
			slot0_1:DispalyChat(slot0_1.chatText.idle)
			slot0_1:ShowFormulaList()
		end
	end

	slot0_1:PlayGuide()
end

slot0_0.PlayGuide = function(slot0)
	if slot0.unlockSystem and PlayerPrefs.GetInt(string.format("first_enter_ryza_atelier_%s_%s", getProxy(PlayerProxy):getRawData().id, slot0.activity.id), 0) == 0 then
		triggerButton(slot0._tf:Find("Top/TopBar/Help"))
		PlayerPrefs.SetInt(string.format("first_enter_ryza_atelier_%s_%s", getProxy(PlayerProxy):getRawData().id, slot0.activity.id), 1)
	end
end

slot0_0.willExit = function(slot0)
	slot0:LoadingOff()
	slot0:HideChat()
	slot0:ClearSound()
	slot0.atelierMaterialsPreview:HideMaterialsPreview()
	slot0.atelierCompositeResultView:HideCompositeResult()
	slot0.atelierCompositeConfirmView:HideCompositeConfirmWindow()
	slot0.atelierMaterialSelectView:HideCandicatePanel()
	slot0:HideFormulaDetail()
	slot0:HideFormulaList()
	slot0.atelierFormulaListView:willExit()

	slot0.atelierFormulaListView = nil

	slot0.atelierFormulaDetailView:willExit()

	slot0.atelierFormulaDetailView = nil

	slot0.atelierMaterialSelectView:willExit()

	slot0.atelierMaterialSelectView = nil

	slot0.atelierMaterialsPreview:willExit()

	slot0.atelierMaterialsPreview = nil

	slot0.atelierCompositeConfirmView:willExit()

	slot0.atelierCompositeConfirmView = nil

	slot0.atelierCompositeResultView:willExit()

	slot0.atelierCompositeResultView = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)

	if slot0.nodePools then
		for slot4, slot5 in pairs(slot0.nodePools) do
			slot5:ClearItems()
		end
	end
end

slot0_0.UpdateRyzaDrop = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5
	updateDrop(slot1, slot2_1)
	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), false)
	setActive(slot1:Find("bg"), false)
	setActive(slot1:Find("icon_bg/frame"), false)
	setActive(slot1:Find("icon_bg/stars"), false)

	slot4 = slot2_1:getConfig("rarity")

	if slot2_1.type == DROP_TYPE_EQUIP or slot2_1.type == DROP_TYPE_EQUIPMENT_SKIN then
		slot4 = slot4 - 1
	end

	slot5 = "icon_frame_" .. slot4

	if slot3 then
		slot5 = slot5 .. "_small"
	end

	slot0_1._loader:GetImageSprite(slot0_1.commonBundleName, slot5, slot1)

	if slot2_1.type ~= DROP_TYPE_RYZA_DROP then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot2_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end
end

slot0_0.UpdateRyzaItem = function(slot0, slot1, slot2, slot3)
	local slot5
	slot4 = "icon_frame_" .. slot2:GetRarity()

	if slot3 then
		slot4 = slot4 .. "_small"
	end

	slot0._loader:GetImageSprite(slot0.commonBundleName, slot4, slot1)
	slot0._loader:GetImageSprite(slot2:GetIconPath(), "", slot1:Find("Icon"))

	if not IsNil(slot1:Find("Lv")) then
		setText(slot1:Find("Lv/Text"), slot2:GetLevel())
	end

	slot5 = slot2:GetProps()

	for slot10, slot11 in ipairs(CustomIndexLayer.Clone2Full(slot1:Find("List"), #slot5)) do
		slot0._loader:GetImageSprite(slot0.commonBundleName, "element_" .. AtelierFormulaCircle.ELEMENT_NAME[slot5[slot10]], slot11)
	end

	if not IsNil(slot1:Find("Text")) then
		setText(slot1:Find("Text"), slot2.count)
	end
end

slot0_0.OnClickFormula = function(slot0, slot1)
	slot0:HideFormulaList()
	slot0:ShowFormulaDetail(slot1)
	slot0:DispalyChat(slot0.chatText.clickFormula)
	slot0:PlaySoundEffect(slot0.soundStr.clickFormula)
end

slot0_0.OnClickFormulaBack = function(slot0)
	slot0:HideFormulaDetail()

	slot0.contextData.formulaId = nil

	slot0:ShowFormulaList()
end

slot0_0.ShowMaterialSelectWindow = function(slot0, slot1, slot2, slot3)
	slot0:DispalyChat(slot0.chatText.showMaterialSelectWindow)
	slot0:PlaySoundEffect(slot0.soundStr.showMaterialSelectWindow)
	slot0.atelierMaterialSelectView:ShowCandicatePanel(slot1, slot2, slot3)
end

slot0_0.ShowCompositeConfirmWindow = function(slot0, slot1)
	slot0.atelierCompositeConfirmView:ShowCompositeConfirmWindow(slot1)
end

slot0_0.OnSelectMaterial = function(slot0, slot1, slot2)
	slot0:DispalyChat(slot0.chatText.selectMaterial)
	slot0:PlaySoundEffect(slot0.soundStr.selectMaterial)
	slot0.atelierFormulaDetailView:FillNode(slot1, slot2)
end

slot0_0.RefreshEmptyPanel = function(slot0)
	setActive(slot0.layerEmpty, not slot0.unlockSystem)
	setActive(slot0.painting, slot0.unlockSystem)
end

slot0_0.ShowFormulaList = function(slot0)
	slot0:AddIdleTimer()
	slot0.atelierFormulaListView:ShowFormulaList()
end

slot0_0.HideFormulaList = function(slot0)
	if not slot0.layerFormulaPanel then
		return
	end

	slot0:RemoveIdleTimer()
	setParent(slot0.layerFormulaPanel, slot0._tf)
	setActive(slot0.layerFormulaPanel, false)

	return true
end

slot0_0.ShowFormulaDetail = function(slot0, slot1)
	slot0.contextData.formulaId = slot1:GetConfigID()

	slot0.atelierFormulaDetailView:Show(slot1)
	setParent(slot0.layerFormulaOverlayPanel, slot0.top)
	slot0.layerFormulaOverlayPanel:SetSiblingIndex(0)
	setParent(slot0.painting, slot0.layerFormulaOverlayPanel)
	setActive(slot0.materialSelectPanel, false)
end

slot0_0.HideFormulaDetail = function(slot0)
	if not isActive(slot0.layerFormulaDetailPanel) then
		return
	end

	slot0.atelierMaterialSelectView:HideCandicatePanel()
	setParent(slot0.painting, slot0._tf)
	slot0.painting:SetSiblingIndex(1)
	setParent(slot0.layerFormulaOverlayPanel, slot0.layerFormulaDetailPanel)
	setActive(slot0.layerFormulaDetailPanel, false)

	return true
end

slot0_0.ShowMaterialsPreview = function(slot0)
	slot0.atelierMaterialsPreview:ShowMaterialsPreview(slot0.atelierFormulaDetailView.nodeList)
end

slot0_0.DispalyChat = function(slot0_1, slot1)
	local slot5, slot6, slot3_1
	slot0_1:HideChat()
	setActive(slot0_1.chat, true)

	slot0_1.chatTween = LeanTween.delayedCall(go(slot0_1.chat), 4, System.Action(function ()
		slot0_1:HideChat()
	end)).uniqueId
	slot3_1 = slot1[math.random(#slot1)]
	slot6 = pg.gametip[slot0_1.tipStr].tip
	slot5 = _.detect(slot6, function (slot0)
		return slot0[1] == slot3_1
	end)

	setText(slot0_1.chat:Find("Text"), slot5 and slot5[2])
	slot0_1:PlaySound(slot0_1:GetSoundPath() .. slot3_1)
end

slot0_0.GetSoundPath = function(slot0)
	return "event:/cv/" .. 1090001 .. "/"
end

slot0_0.PlaySoundEffect = function(slot0, slot1)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1)
end

slot0_0.ShowItemDetail = function(slot0, slot1)
	slot0:emit(AtelierMaterialDetailMediator.SHOW_DETAIL, slot1)
end

slot0_0.LoadingOn = function(slot0)
	if slot0.animating then
		return
	end

	slot0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0_0.LoadingOff = function(slot0)
	if not slot0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	slot0.animating = false
end

slot0_0.PlaySound = function(slot0_1, slot1, slot2_1)
	local slot3
	if not slot0_1.playbackInfo or slot1 ~= slot0_1.prevCvPath or slot0_1.playbackInfo.channelPlayer == nil then
		slot0_1:StopSound()

		slot3 = pg.CriMgr.GetInstance()

		slot3:PlaySoundEffect_V3(slot1, function (slot0)
			if slot0 then
				slot0_1.playbackInfo = slot0

				slot0_1.playbackInfo:SetIgnoreAutoUnload(true)

				if slot2_1 then
					slot2_1(slot0_1.playbackInfo.cueInfo)
				end
			elseif slot2_1 then
				slot2_1()
			end
		end)

		slot0_1.prevCvPath = slot1

		if slot0_1.playbackInfo == nil then
			return nil
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot0_1.playbackInfo then
		slot0_1.playbackInfo:PlaybackStop()
		slot0_1.playbackInfo:SetStartTimeAndPlay()

		if slot2_1 then
			slot2_1(slot0_1.playbackInfo.cueInfo)
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot2_1 then
		slot2_1()
	end

	return nil
end

slot0_0.StopSound = function(slot0)
	if slot0.playbackInfo then
		pg.CriMgr.GetInstance():StopPlaybackInfoForce(slot0.playbackInfo)
		slot0.playbackInfo:SetIgnoreAutoUnload(false)
	end
end

slot0_0.ClearSound = function(slot0)
	slot0:StopSound()

	if slot0.playbackInfo then
		slot0.playbackInfo:Dispose()

		slot0.playbackInfo = nil
	end
end

slot0_0.HideChat = function(slot0)
	if slot0.chatTween then
		LeanTween.cancel(slot0.chatTween)

		slot0.chatTween = nil
	end

	setActive(slot0.chat, false)
end

slot0_0.AddIdleTimer = function(slot0_1)
	slot0_1:RemoveIdleTimer()

	slot0_1.idleTimer = Timer.New(function ()
		slot0_1:DispalyChat(slot0_1.chatText.idle)
		slot0_1:AddIdleTimer()
	end, 8 + math.random() * 4)

	slot0_1.idleTimer:Start()
end

slot0_0.RemoveIdleTimer = function(slot0)
	if not slot0.idleTimer then
		return
	end

	slot0.idleTimer:Stop()

	slot0.idleTimer = nil
end

slot0_0.GetAtelierCompositEffect = function(slot0)
	return "laisha_lianjin"
end

slot0_0.GetAtelierCompositEffectPos = function(slot0)
	return Vector2.zero
end

slot0_0.OnCompositeResult = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot0_1:LoadingOn()
	slot0_1:DispalyChat(slot0_1.chatText.compositeResult)

	slot2_1 = 1.5
	slot3_1 = 0.5

	if slot0_1.CompositeResult then
		slot0_1._loader:CancelRequest(slot0_1.CompositeResult)

		slot0_1.CompositeResult = nil
	end

	slot4 = slot0_1._loader
	slot0_1.CompositeResult = slot4:GetPrefab("ui/" .. slot0_1:GetAtelierCompositEffect(), "", true, function (slot0_2)
		local slot1, slot3
		slot1 = pg.UIMgr.GetInstance()

		slot1:OverlayPanel(tf(slot0_2))

		slot3 = slot0_1

		setAnchoredPosition(slot0_2, slot3:GetAtelierCompositEffectPos())

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1._tf, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.top, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.compositeConfirmPanel, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			local slot0
			slot0 = slot0_1.atelierCompositeConfirmView

			slot0:HideCompositeConfirmWindow()
			setCanvasGroupAlpha(slot0_1.compositeConfirmPanel, 1)

			slot0 = slot0_1

			slot0:CleanNodeInstance()

			slot0 = slot0_1.atelierCompositeResultView

			slot0:ShowCompositeResult(slot1_1)

			slot0 = slot0_1

			slot0:DispalyChat(slot0_1.chatText.compositeResult2)

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1._tf, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.top, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(slot0_1.compositeResultPanel, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1

			slot0:managedTween(LeanTween.delayedCall, function ()
				slot0_1:LoadingOff()
				pg.UIMgr.GetInstance():UnOverlayPanel(tf(slot0_2), slot0_1._tf)
				slot0_1._loader:CancelRequest(slot0_1.CompositeResult)

				slot0_1.CompositeResult = nil
			end, go(slot0_1.compositeResultPanel), slot3_1, nil)
		end, go(slot0_1.compositeResultPanel), slot2_1, nil)
	end)
end

slot0_0.OnReceiveFormualRequest = function(slot0, slot1)
	slot0.atelierMaterialSelectView:HideCandicatePanel()
	slot0.atelierCompositeConfirmView:HideCompositeConfirmWindow()
	slot0.atelierCompositeResultView:HideCompositeResult()
	slot0.atelierMaterialsPreview:HideMaterialsPreview()
	slot0:HideFormulaList()
	slot0:ShowFormulaDetail(slot0.activity:GetFormulas()[slot1])
end

slot0_0.CleanNodeInstance = function(slot0)
	local slot1
	slot1 = slot0.activity:GetFormulas()[slot0.contextData.formulaId]

	if not slot1:IsAvaliable() then
		slot0:HideFormulaDetail()

		slot0.contextData.formulaId = nil

		slot0:ShowFormulaList()

		return
	end

	_.each(slot0.atelierFormulaDetailView.nodeList, function (slot0)
		slot0.Instance = nil
		slot0.Change = true
	end)
	slot0:ShowFormulaDetail(slot1)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.animating then
		return true
	end

	if slot0.atelierMaterialsPreview:HideMaterialsPreview() then
		return true
	end

	if slot0.atelierCompositeResultView:HideCompositeResult() then
		return true
	end

	if slot0.atelierCompositeConfirmView:HideCompositeConfirmWindow() then
		return true
	end

	if slot0.atelierMaterialSelectView:HideCandicatePanel() then
		return true
	end

	if slot0:HideFormulaDetail() then
		slot0.contextData.formulaId = nil

		slot0:ShowFormulaList()

		return true
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

return slot0_0
