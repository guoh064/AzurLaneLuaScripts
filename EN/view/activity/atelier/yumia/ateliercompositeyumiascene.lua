local slot0_0
slot0_0 = class("AtelierCompositeYumiaScene", import("view.activity.Atelier.base.AtelierCompositeBaseScene"))

slot0_0.getUIName = function(slot0)
	return "AtelierCompositeYumiaUI"
end

slot0_0.InitCustom = function(slot0)
	slot0.layerEmpty = slot0._tf:Find("bg/Empty")

	setText(slot0._tf:Find("bg/Empty/bg/Text"), i18n(slot0.unlockText))

	slot0.painting = slot0._tf:Find("bg/painting")
	slot0.topBar = slot0._tf:Find("Top/TopBar")
	slot0.chat = slot0._tf:Find("bg/Chat")

	setActive(slot0.chat, false)
end

slot0_0.InitStr = function(slot0)
	slot0.bundleName = "ui/AtelierCompositeYumiaUI_atlas"
	slot0.commonBundleName = "ui/AtelierCommonYumiaUI_atlas"
	slot0.chatText = {
		idle = {
			"atelier_yumia_1"
		},
		clickFormula = {
			"atelier_yumia_2",
			"atelier_yumia_3",
			"atelier_yumia_4"
		},
		showMaterialSelectWindow = {
			"atelier_yumia_2",
			"atelier_yumia_3",
			"atelier_yumia_4"
		},
		selectMaterial = {
			"atelier_yumia_5",
			"atelier_atellier6",
			"atelier_atellier7"
		},
		compositeResult = {
			"atelier_atellier8",
			"atelier_atellier9"
		},
		compositeResult2 = {
			"atelier_atellier10",
			"atelier_atellier11"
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
	slot0.tipStr = "yumia_atelier_tip22"
	slot0.unlockText = "yumia_atelier_tip1"
end

slot0_0.InitView = function(slot0)
	slot0.atelierFormulaListView = AtelierFormulaListYumiaView.New(slot0.layerFormulaPanel, slot0)
	slot0.atelierFormulaDetailView = AtelierFormulaDetailYumiaView.New(slot0.layerFormulaDetailPanel, slot0)
	slot0.atelierMaterialSelectView = AtelierMaterialSelectYumiaView.New(slot0.materialSelectPanel, slot0)
	slot0.atelierMaterialsPreview = AtelierFormulaMaterialsPreviewYumia.New(slot0.materialsPreviewPanel, slot0)
	slot0.atelierCompositeConfirmView = AtelierCompositeConfirmYumiaView.New(slot0.compositeConfirmPanel, slot0)
	slot0.atelierCompositeResultView = AtelierCompositeResultYumiaView.New(slot0.compositeResultPanel, slot0)
end

slot0_0.RefreshEmptyPanel = function(slot0)
	setActive(slot0.layerEmpty, not slot0.unlockSystem)
end

slot0_0.didEnter = function(slot0)
	slot0:UpdateAdapt()
	slot0_0.super.didEnter(slot0)
end

slot0_0.UpdateAdapt = function(slot0)
	slot3 = pg.CameraFixMgr.GetInstance()
	slot4 = math.clamp(slot3.currentWidth / slot3.currentHeight, 1.3333333333333333, 2.1666666666666665)
	slot0._tf:GetComponent(typeof(AspectRatioFitter)).aspectRatio = slot4
	slot0.top:GetComponent(typeof(AspectRatioFitter)).aspectRatio = slot4
end

slot0_0.OnClickStore = function(slot0)
	local slot2
	slot2 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(AtelierCompositeMediator)

	addSubLayer(Context.New({
		mediator = AtelierStoreBaseMediator,
		viewComponent = AtelierStoreYumiaScene,
		data = {
			activity = slot0.activity
		}
	}), slot2)
end

slot0_0.ShowFormulaList = function(slot0)
	slot0:AddIdleTimer()
	slot0.atelierFormulaListView:ShowFormulaList()
end

slot0_0.ShowFormulaDetail = function(slot0, slot1)
	slot0.contextData.formulaId = slot1:GetConfigID()

	slot0.atelierFormulaDetailView:Show(slot1)
	setActive(slot0.materialSelectPanel, false)
end

slot0_0.HideFormulaDetail = function(slot0)
	slot0:ShowTopBar(true)

	if not isActive(slot0.layerFormulaDetailPanel) then
		return
	end

	slot0.atelierMaterialSelectView:HideCandicatePanel()
	slot0.atelierFormulaDetailView:HideDescriptionView()
	setActive(slot0.layerFormulaDetailPanel, false)

	return true
end

slot0_0.ShowMaterialSelectWindow = function(slot0, slot1, slot2, slot3)
	slot0.atelierFormulaDetailView:HideDescriptionView()
	slot0.atelierFormulaDetailView:HideCompositePanel()
	slot0_0.super.ShowMaterialSelectWindow(slot0, slot1, slot2, slot3)
end

slot0_0.RefreshScrollViewPosition = function(slot0)
	slot0.atelierFormulaDetailView:RefreshScrollViewPosition()
end

slot0_0.ShowTopBar = function(slot0, slot1)
	setActive(slot0.topBar, slot1)
end

slot0_0.UpdateRyzaDrop = function(slot0_1, slot1, slot2_1, slot3)
	local slot4
	updateDrop(slot1, slot2_1)
	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), false)
	setActive(slot1:Find("bg"), false)
	setActive(slot1:Find("icon_bg/frame"), false)
	setActive(slot1:Find("icon_bg/stars"), false)

	slot4 = slot2_1:getConfig("rarity")

	if slot2_1.type == DROP_TYPE_EQUIP or slot2_1.type == DROP_TYPE_EQUIPMENT_SKIN then
		slot4 = slot4 - 1
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. ItemRarity.Rarity2Print(slot4), slot1:Find("icon_bg"))

	if slot2_1.type ~= DROP_TYPE_RYZA_DROP then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot2_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end
end

slot0_0.UpdateRyzaItem = function(slot0, slot1, slot2, slot3)
	AtelierTools.UpdateYumiaItem(slot1, slot2)
end

slot0_0.GetAtelierCompositEffect = function(slot0)
	return "youmiya_lianjinhecheng"
end

slot0_0.GetAtelierCompositEffectPos = function(slot0)
	return Vector2(0, 100)
end

slot0_0.AddIdleTimer = function(slot0_1)
	local slot1_1
	slot1_1 = GetComponent(slot0_1._tf, typeof(Animation))

	if slot1_1:IsPlaying("anim_composite_in") then
		slot0_1:RemoveIdleTimer()

		slot0_1.idleTimer = FrameTimer.New(function ()
			if not slot1_1:IsPlaying("anim_composite_in") then
				slot0_1:DispalyChat(slot0_1.chatText.idle)
				slot0_1:AddChatTimer()

				return
			end
		end, 1, -1)

		slot0_1.idleTimer:Start()
	else
		slot0_1:AddChatTimer()
	end
end

slot0_0.AddChatTimer = function(slot0_1)
	slot0_1:RemoveIdleTimer()

	slot0_1.idleTimer = Timer.New(function ()
		slot0_1:DispalyChat(slot0_1.chatText.idle)
		slot0_1:AddIdleTimer()
	end, 8 + math.random() * 4)

	slot0_1.idleTimer:Start()
end

slot0_0.DispalyChat = function(slot0, slot1)
	if GetComponent(slot0._tf, typeof(Animation)):IsPlaying("anim_composite_in") then
		return
	end

	slot0_0.super.DispalyChat(slot0, slot1)
	slot0.painting:Find("root"):GetComponent("Animation"):Play("anim_composite_formulalist_talk")
end

slot0_0.GetSoundPath = function(slot0)
	return "event:/cv/" .. 1130001 .. "/"
end

slot0_0.PlaySoundEffect = function(slot0, slot1)
end

slot0_0.ClearSound = function(slot0)
end

slot0_0.PlayGuide = function(slot0)
end

return slot0_0
