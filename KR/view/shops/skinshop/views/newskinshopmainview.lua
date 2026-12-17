local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0_0 = class("NewSkinShopMainView", import("view.base.BaseEventLogic"))
slot0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
slot0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 1
slot5_0 = 2
slot6_0 = 3
slot7_0 = 4
slot8_0 = 5
slot9_0 = 6
slot10_0 = 7
slot11_0 = 8

slot12_0 = function(slot0)
	if not slot0_0.obtainBtnSpriteNames then
		slot0_0.obtainBtnSpriteNames = {
			[slot4_0] = "yigoumai_butten",
			[slot5_0] = "goumai_butten",
			[slot6_0] = "qianwanghuoqu_butten",
			[slot7_0] = "item_buy",
			[slot8_0] = "furniture_shop",
			[slot9_0] = "tiyan_btn",
			[slot10_0] = "item_buy",
			[slot11_0] = "buy_with_gift"
		}
	end

	return slot0_0.obtainBtnSpriteNames[slot0]
end

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)
	slot0_0.super.Ctor(slot0, slot2)

	slot0.contextData = slot3
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0.overlay = slot0._tf:Find("overlay")
	slot0.titleTr = slot0._tf:Find("overlay/title")
	slot0.skinNameTxt = slot0._tf:Find("overlay/title/skin_name"):GetComponent(typeof(Text))
	slot0.shipNameTxt = slot0._tf:Find("overlay/title/name"):GetComponent(typeof(Text))
	slot0.timeLimitTr = slot0._tf:Find("overlay/title/limit_time")
	slot0.timeLimitTxt = slot0.timeLimitTr:Find("Text"):GetComponent(typeof(Text))
	slot0.changeSkinUI = slot0._tf:Find("overlay/left/change_skin")
	slot0.changeSkinToggle = ChangeSkinToggle.New(findTF(slot0.changeSkinUI, "toggle_ui"))
	slot0.rightTr = slot0._tf:Find("overlay/right")
	slot0.uiTagList = UIItemList.New(slot0._tf:Find("overlay/right/container/tags_container/tags"), slot0._tf:Find("overlay/right/container/tags_container/tags/tpl"))
	slot0.charContainer = slot0._tf:Find("overlay/right/container/char_container")
	slot0.charTf = slot0._tf:Find("overlay/right/container/char_container/char")
	slot0.furnitureContainer = slot0._tf:Find("overlay/right/fur")
	slot0.charBg = slot0._tf:Find("overlay/right/container/char_container/bg/char")
	slot0.furnitureBg = slot0._tf:Find("overlay/right/container/char_container/bg/furn")
	slot0.switchPreviewBtn = slot0._tf:Find("overlay/right/switch")
	slot0.obtainBtn = slot0._tf:Find("overlay/right/price/btn")
	slot0.obtainBtnImg = slot0.obtainBtn:GetComponent(typeof(Image))
	slot0.giftTag = slot0.obtainBtn:Find("tag")
	slot0.giftItem = slot0.obtainBtn:Find("item")
	slot0.giftText = slot0._tf:Find("overlay/right/price/btn/Text"):GetComponent(typeof(Text))
	slot0.consumeTr = slot0._tf:Find("overlay/right/price/consume")
	slot0.consumeRealPriceTxt = slot0.consumeTr:Find("Text"):GetComponent(typeof(Text))
	slot0.consumePriceTxt = slot0.consumeTr:Find("originalprice/Text"):GetComponent(typeof(Text))
	slot0.experienceTr = slot0._tf:Find("overlay/right/price/timelimt")
	slot0.experienceTxt = slot0.experienceTr:Find("consume/Text"):GetComponent(typeof(Text))

	setText(slot0.consumeTr:Find("originalprice/label"), i18n("skin_original_price"))

	slot0.dynamicToggle = slot0._tf:Find("overlay/right/toggles/l2d_preview")
	slot0.showBgToggle = slot0._tf:Find("overlay/right/toggles/hideObjToggle")
	slot0.dynamicResToggle = slot0._tf:Find("overlay/right/toggles/l2d_res_state")
	slot0.dynamicResDownaload = slot0._tf:Find("overlay/right/toggles/l2d_res_state/downloaded")
	slot0.dynamicResUnDownaload = slot0._tf:Find("overlay/right/toggles/l2d_res_state/undownload")
	slot0.paintingTF = slot0._tf:Find("painting/paint")
	slot0.defaultPaintingPosition = slot0.paintingTF.anchoredPosition
	slot0.defaultPaintingScale = slot0.paintingTF.localScale
	slot0.live2dContainer = slot0._tf:Find("painting/paint/live2d")
	slot0.spTF = slot0._tf:Find("painting/paint/spinePainting")
	slot0.spBg = slot0._tf:Find("painting/paintBg/spinePainting")
	slot0.bgsGo = slot0._tf:Find("bgs").gameObject
	slot0.diffBg = slot0._tf:Find("bgs/diffBg/bg")
	slot0.defaultBg = slot0._tf:Find("bgs/default")
	slot0.downloads = {}
	slot0.obtainBtnSprites = {}
	slot0.isToggleDynamic = false
	slot0.isToggleShowBg = true
	slot0.isPreviewFurniture = false
	slot0.interactionPreview = BackYardInteractionPreview.New(slot0.furnitureContainer, Vector3(0, 0, 0))
	slot0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	slot0.purchaseView = NewSkinShopPurchaseView.New(slot0._tf, slot2)

	slot0:RegisterEvent()
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1:bind(slot0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function (slot0, slot1)
		local slot2
		slot0_1:AdjustPainting(slot1)
		setActive(slot0_1.overlay, not slot1)

		if slot0_1.live2dChar then
			slot0_1.live2dChar:setPurchaseOffset(slot1)
		end

		if slot0_1.spineChar then
			if slot1 then
				slot2 = pg.ship_skin_template[slot0_1.skinId].purchase_offset

				if slot2 and #slot2 >= 3 then
					slot0_1.spineChar:SetLocalPosition(Vector3(slot2[1], slot2[2], slot2[3]))
				end

				if slot2 and #slot2 >= 4 then
					slot0_1.spineChar:SetLocalScale(Vector3(slot2[4], slot2[4], slot2[4]))
				end
			else
				slot0_1.spineChar:SetLocalPosition(Vector3(0, 0, 0))
				slot0_1.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
			end
		end
	end)
	slot0_1:bind(slot0_0.EVT_ON_PURCHASE, function (slot0, slot1)
		slot0_1:OnClickBtn(slot0_1:GetObtainBtnState(slot1), slot1)
	end)
	onButton(slot0_1, slot0_1.changeSkinUI, function ()
		if ShipSkin.IsChangeSkin(slot0_1.skinId) then
			slot0_1.changeSkinId = ShipSkin.GetChangeSkinNextId(slot0_1.skinId)

			slot0_1:Flush(slot0_1.commodity)
		end
	end, SFX_PANEL)
end

slot0_0.Flush = function(slot0, slot1)
	if not slot1 then
		slot0:FlushStyle(true)

		return
	end

	slot0:FlushStyle(false)

	slot0.skinId = slot1:getSkinId()
	slot3 = ShipSkin.IsChangeSkin(slot0.skinId)

	slot0:FlushChangeSkin(slot1)

	if not (slot0.commodity and slot0.commodity.id == slot1.id) then
		slot0:FlushName(slot1)
		slot0:FlushPreviewBtn(slot1)
		slot0:FlushTimeline(slot1)
		slot0:FlushTag(slot1)
		slot0:SwitchPreview(slot1, slot0.isPreviewFurniture, false)
		slot0:FlushPaintingToggle(slot1)
		slot0:FlushBG(slot1)
		slot0:FlushPainting(slot1)
	elseif slot3 then
		slot0:FlushBG(slot1)
		slot0:FlushPainting(slot1)
		slot0:FlushTag(slot1)
		slot0:SwitchPreview(slot1, slot0.isPreviewFurniture, false)
	else
		slot0:FlushBG(slot1)
		slot0:FlushPainting(slot1)
	end

	slot0:FlushPrice(slot1)
	slot0:FlushObtainBtn(slot1)

	slot0.commodity = slot1
end

slot0_0.FlushChangeSkin = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.skinId
	slot3 = ShipSkin.IsChangeSkin(slot2)

	setActive(slot0.changeSkinUI, slot3 and true or false)

	if slot3 then
		slot4 = ShipSkin.GetChangeSkinGroupId(slot2)

		if not slot0.changeSkinId then
			slot0.changeSkinId = slot2
		elseif ShipSkin.GetChangeSkinGroupId(slot0.changeSkinId) == slot4 then
			slot0.skinId = slot0.changeSkinId
		else
			slot0.changeSkinId = slot0.skinId
		end

		slot0.changeSkinToggle:setSkinData(slot0.skinId)
		setActive(slot0.changeSkinUI, not slot0.changeSkinToggle:IsAsmrSkin())
	end
end

slot0_0.FlushStyle = function(slot0, slot1)
	setActive(slot0.paintingTF.parent, not slot1)
	setActive(slot0.defaultBg, slot1)
	setActive(slot0.diffBg.parent, not slot1)
	setActive(slot0.titleTr, not slot1)
	setActive(slot0.rightTr, not slot1)
end

slot0_0.getUIName = function(slot0)
	return "NewSkinShopMainView"
end

slot0_0.FlushBgWithAnim = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1._tf
	slot2_1 = slot2_1:GetComponent(typeof(CanvasGroup))
	slot2_1.blocksRaycasts = false

	parallelAsync({
		function (slot0)
			slot0_1:DoSwitchBgAnim(1, 0.3, 0.8, LeanTweenType.linear, slot0)
		end,
		function (slot0)
			slot0_1:FlushBG(slot1_1, slot0)
		end
	}, function ()
		local slot0
		slot0 = slot0_1

		slot0:DoSwitchBgAnim(1, 1, 0.01, LeanTweenType.linear, function ()
			slot2_1.blocksRaycasts = true
		end)
	end)
end

slot0_0.DoSwitchBgAnim = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6_1
	slot0:ClearSwitchBgAnim()

	slot6_1 = GetOrAddComponent(slot0.bgsGo, typeof(CanvasGroup))
	slot6_1.alpha = slot1

	LeanTween.value(slot0.bgsGo, slot1, slot2, slot3):setOnUpdate(System.Action_float(function (slot0)
		slot6_1.alpha = slot0
	end)):setEase(slot4):setOnComplete(System.Action(slot5))
end

slot0_0.ClearSwitchBgAnim = function(slot0)
	if LeanTween.isTweening(slot0.bgsGo) then
		LeanTween.cancel(slot0.bgsGo)
	end

	GetOrAddComponent(slot0.bgsGo, typeof(CanvasGroup)).alpha = 1
end

slot0_0.FlushBG = function(slot0, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9
	slot3 = slot0.skinId
	slot4 = pg.ship_skin_template[slot3]
	slot5 = nil
	slot5 = (slot4.skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot3))) and Ship.New({
		id = 999,
		configId = ShipGroup.getDefaultShipConfig(slot4.ship_group).id,
		skin_id = slot3
	})
	slot6 = slot5:getShipBgPrint(true)
	slot7 = pg.ship_skin_template[slot3].painting

	if (slot0.isToggleShowBg or not checkABExist("painting/" .. slot7 .. "_n")) and slot4.bg_sp ~= "" then
		slot6 = slot4.bg_sp
	end

	slot8 = slot6 ~= slot5:rarity2bgPrintForGet()

	if slot8 then
		slot9 = pg.DynamicBgMgr.GetInstance()

		slot9:LoadBg(slot0, slot6, slot0.diffBg.parent, slot0.diffBg, function (slot0)
			if slot2_1 then
				slot2_1()
			end
		end, function (slot0)
			if slot2_1 then
				slot2_1()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

		if slot2_1 then
			slot2_1()
		end
	end

	setActive(slot0.diffBg, slot8)
	setActive(slot0.defaultBg, not slot8)
end

slot0_0.FlushName = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.skinId
	slot3 = pg.ship_skin_template[slot2]
	slot0.skinNameTxt.text = SwitchSpecialChar(slot3.name, true)

	if slot3.skin_type == ShipSkin.SKIN_TYPE_TB then
		slot0.shipNameTxt.text = NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(slot2))
	else
		slot0.shipNameTxt.text = ShipGroup.getDefaultShipConfig(slot3.ship_group).name
	end
end

slot0_0.FlushPaintingToggle = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	removeOnToggle(slot0_1.dynamicToggle)
	removeOnToggle(slot0_1.showBgToggle)

	slot2_1 = ShipSkin.New({
		id = slot0_1.skinId
	})
	slot3_1 = checkABExist("painting/" .. slot2_1:getConfig("painting") .. "_n")

	if slot0_1.isToggleShowBg and not slot3_1 then
		triggerToggle(slot0_1.showBgToggle, false)

		slot0_1.isToggleShowBg = false
	elseif slot3_1 then
		triggerToggle(slot0_1.showBgToggle, true)

		slot0_1.isToggleShowBg = true
	end

	slot4 = slot2_1:IsSpine() or slot2_1:IsLive2d()

	if slot4 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		slot0_1.isToggleDynamic = true
	end

	if slot0_1.isToggleDynamic and not slot4 then
		triggerToggle(slot0_1.dynamicToggle, false)

		slot0_1.isToggleDynamic = false
	elseif slot0_1.isToggleDynamic and not slot0_1.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if slot2_1:IsLive2d() and Live2dConst.GetLive2DArm32MatchAble() then
			slot0_1.isToggleDynamic = false

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0)
			PlayerPrefs.Save()
			triggerToggle(slot0_1.dynamicToggle, false)
		else
			triggerToggle(slot0_1.dynamicToggle, true)

			slot0_1.isToggleDynamic = true
		end
	end

	if slot3_1 then
		onToggle(slot0_1, slot0_1.showBgToggle, function (slot0)
			slot0_1.isToggleShowBg = slot0

			slot0_1:FlushPainting(slot1_1)
			slot0_1:FlushBG(slot1_1)
		end, SFX_PANEL)
	end

	if slot2_1:IsSpine() or slot2_1:IsLive2d() then
		onToggle(slot0_1, slot0_1.dynamicToggle, function (slot0)
			if slot0 and Live2dConst.GetLive2DArm32MatchAble() and slot2_1:IsLive2d() then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(slot0_1.dynamicToggle, false)

				return
			end

			slot0_1.isToggleDynamic = slot0

			setActive(slot0_1.dynamicResToggle, slot0)
			setActive(slot0_1.showBgToggle, not slot0 and slot3_1)
			slot0_1:FlushPainting(slot1_1)
			slot0_1:FlushDynamicPaintingResState(slot1_1)
			slot0_1:RecordFlag(slot0)
		end, SFX_PANEL)
	end

	if slot0_1.isToggleDynamic then
		slot0_1:FlushDynamicPaintingResState(slot1_1)
	end

	setActive(slot0_1.dynamicToggle, slot4)
	setActive(slot0_1.dynamicResToggle, slot0_1.isToggleDynamic)
	setActive(slot0_1.showBgToggle, not slot0_1.isToggleDynamic and slot3_1)
end

slot0_0.RecordFlag = function(slot0, slot1)
	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, slot1 and 1 or 0)
	PlayerPrefs.Save()
	slot0:emit(NewSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, slot1)
end

slot0_0.ExistL2dRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.ExistSpineRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("SpinePainting/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.FlushDynamicPaintingResState = function(slot0_1, slot1_1)
	local slot2, slot3, slot5, slot4_1
	if not slot0_1.isToggleDynamic then
		return
	end

	slot2 = slot0_1:GetPaintingState(slot1_1)
	slot3 = false
	slot4_1 = ""
	slot5 = pg.ship_skin_template[slot0_1.skinId].painting

	if slot2_0 == slot2 then
		slot3, slot4_1 = slot0_1:ExistL2dRes(slot5)
	elseif slot3_0 == slot2 then
		slot3, slot4_1 = slot0_1:ExistSpineRes(slot5)
	end

	setActive(slot0_1.dynamicResDownaload, slot3)
	setActive(slot0_1.dynamicResUnDownaload, not slot3)
	removeOnButton(slot0_1.dynamicResUnDownaload)

	if not slot3 and slot4_1 ~= "" then
		onButton(slot0_1, slot0_1.dynamicResUnDownaload, function ()
			slot0_1:DownloadDynamicPainting(slot4_1, slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.DownloadDynamicPainting = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = slot0_1.skinId

	if slot0_1.downloads[slot3_1] then
		return
	end

	slot4_1 = SkinShopDownloadRequest.New()
	slot0_1.downloads[slot3_1] = slot4_1

	slot4_1:Start(slot1, function (slot0)
		if slot0 and slot0_1.paintingState and slot0_1.paintingState.id == slot2_1.id then
			slot0_1:FlushPainting(slot2_1)
			slot0_1:FlushDynamicPaintingResState(slot2_1)
		end

		slot4_1:Dispose()

		slot0_1.downloads[slot3_1] = nil
	end)
end

slot0_0.GetPaintingState = function(slot0, slot1)
	local slot2
	slot2 = ShipSkin.New({
		id = slot0.skinId
	})

	if slot0.isToggleDynamic and slot2:IsLive2d() then
		return slot2_0
	elseif slot0.isToggleDynamic and slot2:IsSpine() then
		if slot2:getConfig("spine_use_live2d") == 1 then
			return slot2_0
		end

		return slot3_0
	else
		return slot1_0
	end
end

slot0_0.FlushPainting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0:GetPaintingState(slot1)
	slot3 = pg.ship_skin_template[slot0.skinId].painting
	slot4 = ShipSkin.GetChangeSkinData(slot0.skinId) and true or false

	if slot2 == slot2_0 and not slot0:ExistL2dRes(slot3) or slot2 == slot3_0 and not slot0:ExistSpineRes(slot3) then
		slot2 = slot1_0
	end

	if slot0.paintingState and slot0.paintingState.state == slot2 and slot0.paintingState.id == slot1.id and slot0.paintingState.showBg == slot0.isToggleShowBg and slot0.paintingState.purchaseFlag == slot1.buyCount and not slot4 then
		return
	end

	slot0:ClearPainting()

	if slot2 == slot1_0 then
		slot0:LoadMeshPainting(slot1, slot0.isToggleShowBg)
	elseif slot2 == slot2_0 then
		slot0:LoadL2dPainting(slot1)
	elseif slot2 == slot3_0 then
		slot0:LoadSpinePainting(slot1)
	end

	slot0.paintingState = {
		state = slot2,
		id = slot1.id,
		showBg = slot0.isToggleShowBg,
		purchaseFlag = slot1.buyCount
	}

	slot0:AdjustPainting(false)
end

slot0_0.ClearPainting = function(slot0)
	local slot1
	slot1 = slot0.paintingState

	if not slot1 then
		return
	end

	if slot1.state == slot1_0 then
		slot0:ClearMeshPainting()
	elseif slot1.state == slot2_0 then
		slot0:ClearL2dPainting()
	elseif slot1.state == slot3_0 then
		slot0:ClearSpinePainting()
	end

	slot0.paintingState = nil
end

slot0_0.LoadMeshPainting = function(slot0_1, slot1_1, slot2)
	local slot4, slot7, slot3_1, slot5_1, slot6_1
	slot3_1 = findTF(slot0_1.paintingTF, "fitter")
	slot4 = GetOrAddComponent(slot3_1, "PaintingScaler")
	slot4.FrameName = "chuanwu"
	slot4.Tween = 1
	slot5_1 = pg.ship_skin_template[slot0_1.skinId].painting
	slot6_1 = slot5_1

	if not slot2 and checkABExist("painting/" .. slot5_1 .. "_n") then
		slot5_1 = slot5_1 .. "_n"
	end

	if not checkABExist("painting/" .. slot5_1) then
		return
	end

	slot7 = pg.UIMgr.GetInstance()

	slot7:LoadingOn()
	assert(not slot0_1.requestPaint)

	slot7 = slot0_1:GetLoader()
	slot0_1.requestPaint = slot7:GetPainting(slot5_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(slot0, slot3_1, false)
		ShipExpressionHelper.SetExpression(slot3_1:GetChild(0), slot6_1)

		slot0_1.paintingName = slot5_1

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearMeshPainting()
		end

		slot0_1:CheckShowShopHx(slot0.transform:Find("shop_hx"), slot1_1)
	end)
end

slot0_0.ClearMeshPainting = function(slot0)
	local slot1
	slot1 = slot0.paintingTF:Find("fitter")

	if slot0.paintingName and slot1.childCount > 0 then
		slot0:RevertShopHx(slot1:GetChild(0).gameObject.transform:Find("shop_hx"))
	end

	slot0.paintingName = nil

	if slot0.requestPaint then
		slot0:GetLoader():Cancel(slot0.requestPaint)

		slot0.requestPaint = nil
	end
end

slot0_0.LoadL2dPainting = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot2 = slot0_1.skinId
	slot4 = nil
	slot4 = (pg.ship_skin_template[slot2].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot2))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2].ship_group).id,
		skin_id = slot2
	})
	slot5 = Live2DPainting.GenerateData({
		ship = slot4,
		position = Vector3(0, 0, -1),
		parent = slot0_1.live2dContainer,
		offset = slot4:GetSkinConfig().shop_offset
	})
	slot5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.live2dChar = Live2DPainting.New(slot5, function (slot0)
		slot0:IgonreReactPos(true)
		slot0_1:CheckShowShopHxForL2d(slot0, slot1_1)

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearL2dPainting()
		end

		slot0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.ClearL2dPainting = function(slot0)
	if slot0.live2dChar then
		slot0:RevertShopHxForL2d(slot0.live2dChar)
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end
end

slot0_0.LoadSpinePainting = function(slot0_1, slot1_1)
	local slot2, slot4, slot5
	slot2 = slot0_1.skinId
	slot4 = nil
	slot4 = (pg.ship_skin_template[slot2].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot2))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot2].ship_group).id,
		skin_id = slot2
	})
	slot5 = SpinePainting.GenerateData({
		ship = slot4,
		position = Vector3(0, 0, 0),
		parent = slot0_1.spTF,
		effectParent = slot0_1.spBg,
		offset = slot4:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.spinePainting = SpinePainting.New(slot5, function (slot0)
		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot1_1.id then
			slot0_1:ClearSpinePainting()
		end

		slot0_1:CheckShowShopHx(slot0._tf:Find("shop_hx"), slot1_1)
		pg.UIMgr.GetInstance():LoadingOff()
		slot0:SetShopHx()
	end)
end

slot0_0.ClearSpinePainting = function(slot0)
	if slot0.spinePainting and slot0.spinePainting._tf then
		slot1 = slot0.spinePainting._tf:Find("shop_hx")

		slot0:RevertShopHx(slot0.shopHx)
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end
end

slot0_0.CheckShowShopHxForL2d = function(slot0, slot1, slot2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	slot1:changeParamaterValue("shophx", slot2.buyCount <= 0 and 1 or 0)
end

slot0_0.RevertShopHxForL2d = function(slot0, slot1)
	slot1:changeParamaterValue("shophx", 0)
end

slot0_0.CheckShowShopHx = function(slot0, slot1, slot2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	if not IsNil(slot1) and slot2.buyCount <= 0 then
		setActive(slot1, true)
	end
end

slot0_0.RevertShopHx = function(slot0, slot1)
	if not IsNil(slot1) then
		setActive(slot1, false)
	end
end

slot0_0.FlushPreviewBtn = function(slot0_1, slot1_1)
	local slot2
	slot2 = Goods.ExistFurniture(slot1_1.id)

	removeOnButton(slot0_1.switchPreviewBtn)

	if not slot2 and slot0_1.isPreviewFurniture then
		slot0_1.isPreviewFurniture = false
	end

	setActive(slot0_1.switchPreviewBtn, slot2)

	if slot2 then
		onButton(slot0_1, slot0_1.switchPreviewBtn, function ()
			if slot0_1:IsSwitchTweening() then
				return
			end

			slot0_1.isPreviewFurniture = not slot0_1.isPreviewFurniture

			slot0_1:SwitchPreview(slot1_1, slot0_1.isPreviewFurniture, true)
			slot0_1:FlushPrice(slot1_1)
			slot0_1:FlushObtainBtn(slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.IsSwitchTweening = function(slot0)
	return LeanTween.isTweening(go(slot0.furnitureBg)) or LeanTween.isTweening(go(slot0.charBg))
end

slot0_0.ClearSwitchTween = function(slot0)
	if slot0:IsSwitchTweening() then
		LeanTween.cancel(go(slot0.furnitureBg))
		LeanTween.cancel(go(slot0.charBg))
	end
end

slot0_0.StartSwitchAnim = function(slot0, slot1, slot2, slot3, slot4_1)
	local slot11, slot5_1, slot6_1, slot7_1, slot8_1
	slot0:ClearSwitchTween()

	slot5_1 = slot1:GetComponent(typeof(CanvasGroup))
	slot6_1 = slot2:GetComponent(typeof(CanvasGroup))
	slot7_1 = slot5_1.alpha
	slot8_1 = slot6_1.alpha
	slot11 = LeanTween.moveLocal(go(slot1), slot2.anchoredPosition3D, slot3)

	slot11:setOnComplete(System.Action(function ()
		slot5_1.alpha = slot8_1
	end))

	slot11 = LeanTween.moveLocal(go(slot2), slot1.anchoredPosition3D, slot3)

	slot11:setOnComplete(System.Action(function ()
		slot6_1.alpha = slot7_1

		slot4_1()
	end))
end

slot0_0.SwitchPreview = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = slot0_1.skinId

	if pg.ship_skin_template[slot4].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(slot0_1.charContainer, false)

		return
	end

	setActive(slot0_1.charContainer, true)

	slot5 = slot0_1.furnitureBg
	slot6 = slot0_1.charBg

	slot0_1:StartSwitchAnim(slot5, slot6, slot3 and 0.3 or 0, function ()
		setActive(slot0_1.charTf, not slot2_1)
		setActive(slot0_1.furnitureContainer, slot2_1)
	end)

	if not slot2_1 then
		slot5:SetAsFirstSibling()
		slot6:SetSiblingIndex(2)

		slot7 = pg.ship_skin_template[slot4]

		slot0_1:FlushChar(slot7.prefab, slot7.id)
	else
		slot6:SetAsFirstSibling()
		slot5:SetSiblingIndex(2)

		slot8 = Goods.GetFurnitureConfig(slot1.id)

		slot0_1.interactionPreview:Flush(slot4, Goods.Id2FurnitureId(slot1.id), slot8.scale[2] or 1, slot8.position[2])
	end
end

slot0_0.GetObtainBtnState = function(slot0, slot1)
	if slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return slot9_0
	elseif slot0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(slot1.id)) then
			return slot4_0
		else
			return slot8_0
		end
	elseif slot1.type == Goods.TYPE_ACTIVITY or slot1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return slot6_0
	elseif slot1.buyCount > 0 then
		return slot4_0
	elseif slot1:isDisCount() and slot1:IsItemDiscountType() then
		return slot7_0
	elseif slot1:CanUseVoucherType() or slot1:ExistExclusiveDiscountItem() then
		return slot10_0
	elseif #slot1:GetGiftList() > 0 then
		return slot11_0
	else
		return slot5_0
	end
end

slot0_0.GetMode = function(slot0)
	return slot0.contextData.mode or NewSkinShopScene.MODE_OVERVIEW
end

slot0_0.FlushPrice = function(slot0, slot1)
	local slot2, slot3, slot7
	slot2 = slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	slot3 = slot1.type == Goods.TYPE_ACTIVITY or slot1.type == Goods.TYPE_ACTIVITY_EXTRA

	if slot2 then
		if slot0:GetMode() == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			slot7 = slot1

			slot0:UpdateExperiencePrice4Item(slot7)
		else
			slot7 = slot1

			slot0:UpdateExperiencePrice(slot7)
		end
	elseif slot0.isPreviewFurniture then
		slot0:UpdateFurniturePrice(slot1)
	elseif not slot3 then
		slot0:UpdateCommodityPrice(slot1)
	end

	slot7 = slot2 and not slot3

	setActive(slot0.experienceTr, slot7)
	setActive(slot0.consumeTr, slot1.type == Goods.TYPE_SKIN and not slot2 and not slot3)
end

slot0_0.UpdateExperiencePrice4Item = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1_1:getConfig("resource_num")
	slot3 = getProxy(BagProxy)
	slot4 = _.detect(slot3:GetSkinExperienceItems(), function (slot0)
		return slot0:CanUseForShop(slot1_1.id)
	end)
	slot5 = slot4 and slot4.count
	slot5 = slot5 or 0
	slot0.experienceTxt.text = (slot2 > slot5 and "<color=" .. COLOR_RED .. ">" or "") .. slot5 .. (slot5 < slot2 and "</color>" or "") .. "/" .. slot2
end

slot0_0.UpdateExperiencePrice = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getConfig("resource_num")
	slot3 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	slot0.experienceTxt.text = (slot3 < slot2 and "<color=" .. COLOR_RED .. ">" or "") .. slot3 .. (slot3 < slot2 and "</color>" or "") .. "/" .. slot2
end

slot0_0.UpdateCommodityPrice = function(slot0, slot1)
	slot2 = slot1:GetPrice()
	slot3 = slot1:getConfig("resource_num")
	slot0.consumeRealPriceTxt.text = slot2
	slot0.consumePriceTxt.text = slot3

	setActive(tf(go(slot0.consumePriceTxt)).parent, slot2 ~= slot3)
end

slot0_0.UpdateFurniturePrice = function(slot0, slot1)
	slot3 = Furniture.New({
		id = Goods.Id2FurnitureId(slot1.id)
	})
	slot4 = slot3:getConfig("gem_price")
	slot0.consumePriceTxt.text = slot4
	slot5 = slot3:getPrice(PlayerConst.ResDiamond)
	slot0.consumeRealPriceTxt.text = slot5

	setActive(tf(go(slot0.consumePriceTxt)).parent, slot4 ~= slot5)
end

slot0_0.FlushObtainBtn = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = slot0_1:GetObtainBtnState(slot1_1)

	if not slot0_1.obtainBtnSprites[slot2_1] then
		slot3 = LoadSprite("ui/skinshopui_atlas", slot12_0(slot2_1))
		slot0_1.obtainBtnSprites[slot2_1] = slot3
	end

	slot0_1.obtainBtnImg.sprite = slot3

	slot0_1.obtainBtnImg:SetNativeSize()
	setActive(slot0_1.giftTag, slot2_1 == slot11_0)
	setActive(slot0_1.giftItem, slot2_1 == slot11_0)

	if slot2_1 == slot11_0 then
		slot0_1:FlushGift(slot1_1)
	else
		slot0_1.giftText.text = ""
	end

	onButton(slot0_1, slot0_1.obtainBtn, function ()
		local slot0, slot1_2
		slot0 = {}
		slot1_2 = SkinCouponActivity.StaticEncoreActTip(slot1_1.id)

		if tobool(slot1_2) then
			table.insert(slot0, function (slot0_3)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function ()
						if slot1_2 and not slot1_2:isEnd() then
							slot0_1:emit(NewSkinShopMediator.OPEN_ACTIVITY, slot1_2.id)
						end
					end,
					onNo = function ()
						slot0_3()
					end
				})
			end)
		end

		seriesAsync(slot0, function ()
			if slot2_1 == slot5_0 or slot2_1 == slot7_0 or slot2_1 == slot11_0 then
				slot0_1.purchaseView:ExecuteAction("Show", slot1_1)
			else
				slot0_1:OnClickBtn(slot2_1, slot1_1)
			end
		end)
	end, SFX_PANEL)
end

slot0_0.OnClickBtn = function(slot0, slot1, slot2)
	if slot1 == slot5_0 or slot1 == slot7_0 or slot1 == slot11_0 then
		slot0:OnPurchase(slot2)
	elseif slot1 == slot10_0 then
		slot0:OnItemPurchase(slot2)
	elseif slot1 == slot6_0 then
		slot0:OnActivity(slot2)
	elseif slot1 == slot8_0 then
		slot0:OnBackyard(slot2)
	elseif slot1 == slot9_0 then
		if slot0:GetMode() == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			slot0:OnExperience4Item(slot2)
		else
			slot0:OnExperience(slot2)
		end
	end
end

slot0_0.FlushGift = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetGiftList()
	slot3 = slot2[1]

	updateDrop(slot0.giftItem, {
		type = slot3.type,
		id = slot3.id,
		count = slot3.count
	})

	slot0.giftText.text = #slot2 > 1 and "+" .. #slot2 - 1 .. "..." or ""
end

slot0_0.OnItemPurchase = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot7
	if slot1_1.type ~= Goods.TYPE_SKIN then
		return
	end

	slot2 = slot1_1:GetVoucherIdList()
	slot3 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(slot1_1.id)

	if #slot2 <= 0 and #slot3 <= 0 then
		return
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot4, slot9)
	end

	for slot8, slot9 in ipairs(slot3) do
		table.insert(slot4, slot9.id)
	end

	slot5 = slot0_1.skinId
	slot7 = SwitchSpecialChar(pg.ship_skin_template[slot5].name, true)

	slot0_1.voucherMsgBox:ExecuteAction("Show", {
		itemList = slot4,
		meshImageItemList = {},
		skinId = slot5,
		skinName = slot7,
		price = slot1_1:GetPrice(),
		onYes = function (slot0)
			if slot0 then
				slot0_1:emit(NewSkinShopMediator.ON_ITEM_PURCHASE, slot0, slot1_1.id)
			else
				slot0_1:emit(NewSkinShopMediator.ON_SHOPPING, slot1_1.id, 1)
			end
		end
	})
end

slot0_0.OnPurchase = function(slot0, slot1)
	if slot1.type ~= Goods.TYPE_SKIN then
		return
	end

	if slot1:isDisCount() and slot1:IsItemDiscountType() then
		slot0:emit(NewSkinShopMediator.ON_SHOPPING_BY_ACT, slot1.id, 1)
	else
		slot0:emit(NewSkinShopMediator.ON_SHOPPING, slot1.id, 1)
	end
end

slot0_0.OnActivity = function(slot0, slot1)
	local slot3, slot4, slot5
	slot2 = slot1:getConfig("time")
	slot3 = slot1:getConfig("activity")
	slot4 = getProxy(ActivityProxy):getActivityById(slot3)

	if slot3 == 0 and pg.TimeMgr.GetInstance():inTime(slot2) or slot4 and not slot4:isEnd() then
		if slot1.type == Goods.TYPE_ACTIVITY then
			slot0:emit(NewSkinShopMediator.GO_SHOPS_LAYER, slot1:getConfig("activity"))
		elseif slot1.type == Goods.TYPE_ACTIVITY_EXTRA then
			slot5 = slot1:getConfig("scene")

			if slot5 and #slot5 > 0 then
				slot0:emit(NewSkinShopMediator.OPEN_SCENE, slot5)
			else
				slot0:emit(NewSkinShopMediator.OPEN_ACTIVITY, slot3)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

slot0_0.OnBackyard = function(slot0, slot1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		slot2 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", slot2.name, slot2.level))

		return
	end

	slot0:emit(NewSkinShopMediator.ON_BACKYARD_SHOP)
end

slot0_0.OnExperience = function(slot0_1, slot1_1)
	local slot3, slot6, slot7, slot8, slot9, slot11, slot4_1
	slot3 = getProxy(ShipSkinProxy):getSkinById(slot0_1.skinId)

	if slot3 and not slot3:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	slot4_1 = slot1_1:getConfig("resource_num")
	slot6, slot7, slot8, slot9 = pg.TimeMgr.GetInstance():parseTimeFrom(slot1_1:getConfig("time_second") * slot4_1)
	slot11 = pg.MsgboxMgr.GetInstance()

	slot11:ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", slot4_1, pg.ship_skin_template[slot0_1.skinId].name, slot6, slot7),
		onYes = function ()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < slot4_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			slot0_1:emit(NewSkinShopMediator.ON_SHOPPING, slot1_1.id, 1)
		end
	})
end

slot0_0.OnExperience4Item = function(slot0_1, slot1_1)
	local slot3, slot6, slot7, slot8, slot9, slot13, slot4_1, slot12_1
	slot3 = getProxy(ShipSkinProxy):getSkinById(slot0_1.skinId)

	if slot3 and not slot3:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	slot4_1 = slot1_1:getConfig("resource_num")
	slot6, slot7, slot8, slot9 = pg.TimeMgr.GetInstance():parseTimeFrom(slot1_1:getConfig("time_second") * slot4_1)
	slot12_1 = _.detect(getProxy(BagProxy):GetSkinExperienceItems(), function (slot0)
		return slot0:CanUseForShop(slot1_1.id)
	end)
	slot13 = pg.MsgboxMgr.GetInstance()

	slot13:ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", slot4_1, pg.ship_skin_template[slot0_1.skinId].name, slot6, slot7),
		onYes = function ()
			if not slot12_1 or slot12_1.count < slot4_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			slot0_1:emit(NewSkinShopMediator.ON_ITEM_EXPERIENCE, slot12_1.id, slot1_1.id, 1)
		end
	})
end

slot0_0.FlushTag = function(slot0_1, slot1)
	local slot4_1
	slot4_1 = pg.ship_skin_template[slot0_1.skinId].tag

	slot0_1.uiTagList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot4_1[slot1 + 1]), function (slot0)
				local slot1
				if slot0_1.exited then
					return
				end

				slot1 = slot2_2:Find("icon"):GetComponent(typeof(Image))
				slot1.sprite = slot0

				slot1:SetNativeSize()
			end)
		end
	end)
	slot0_1.uiTagList:align(#slot4_1)
end

slot0_0.FlushChar = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if slot0_1.prefabName and slot0_1.prefabName == slot1_1 then
		return
	end

	slot0_1:ReturnChar()

	slot0_1.spineChar = SpineAnimChar.New()
	slot3 = slot0_1.spineChar

	slot3:SetPaint(slot1_1)

	slot3 = slot0_1.spineChar

	slot3:Load(true, function (slot0)
		local slot1
		slot0_1.prefabName = slot1_1
		slot1 = pg.skinshop_spine_scale[slot2_1]

		if slot1 then
			slot0_1.spineChar:SetLocalScale(Vector3(slot1.skinshop_scale, slot1.skinshop_scale, 1))
		else
			slot0_1.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		slot0_1.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		slot0_1.spineChar:SetLayer(Layer.UI)
		slot0_1.spineChar:SetParent(slot0_1.charTf)
		slot0_1.spineChar:SetAction("normal", 0)
	end)
end

slot0_0.FlushTimeline = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot0.skinId
	slot3 = false
	slot4 = nil

	if slot1:IsActivityExtra() and slot1:ShowMaintenanceTime() then
		local slot5_1, slot6_1
		slot5_1, slot6_1 = slot1:GetMaintenanceMonthAndDay()

		slot4 = function()
			return i18n("limit_skin_time_before_maintenance", slot5_1, slot6_1)
		end

		slot3 = true
	elseif slot1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local slot5_1_1
		slot5_1_1 = getProxy(ShipSkinProxy):getSkinById(slot2)
		slot3 = slot5_1_1 and slot5_1_1:isExpireType() and not slot5_1_1:isExpired()

		if slot3 then
			slot4 = function()
				return skinTimeStamp(slot5_1_1:getRemainTime())
			end
		end
	else
		slot5, slot6 = pg.TimeMgr.GetInstance():inTime(slot1:getConfig("time"))
		slot3 = slot6

		if slot3 then
			local slot7_1
			slot7_1 = pg.TimeMgr.GetInstance()
			slot7_1 = slot7_1:Table2ServerTime(slot6)

			slot4 = function()
				return skinCommdityTimeStamp(slot7_1)
			end
		end
	end

	setActive(slot0.timeLimitTr, slot3)
	slot0:ClearTimer()

	if slot3 then
		slot0:AddTimer(slot4)
	end
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1.timeLimitTxt.text = slot1_1()
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.ReturnChar = function(slot0)
	if slot0.spineChar then
		slot0.spineChar:Dispose()

		slot0.spineChar = nil
		slot0.prefabName = nil
	end
end

slot0_0.ClosePurchaseView = function(slot0)
	if slot0.purchaseView and slot0.purchaseView:GetLoaded() then
		slot0.purchaseView:Hide()
	end
end

slot0_0.AdjustPainting = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0.paintingTF
	slot3 = pg.ship_skin_newmainui_shift[slot0.skinId]

	if slot3 then
		slot4 = slot3.skin_shop_shift

		if slot1 then
			slot2.anchoredPosition = Vector2(slot4[1] - 440, slot4[2] + slot0.defaultPaintingPosition.y)
		else
			slot2.anchoredPosition = Vector2(slot4[1] + slot0.defaultPaintingPosition.x, slot4[2] + slot0.defaultPaintingPosition.y)
		end

		slot5 = slot4[4]
		slot2.localScale = Vector3(slot5, slot5, 1)
	else
		slot2.anchoredPosition = Vector2(slot0.defaultPaintingPosition.x, slot0.defaultPaintingPosition.y)
		slot2.localScale = slot0.defaultPaintingScale
	end
end

slot0_0.Dispose = function(slot0)
	slot0.exited = true

	pg.DelegateInfo.Dispose(slot0)
	slot0:ClearSwitchBgAnim()
	pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end

	if slot0.voucherMsgBox then
		slot0.voucherMsgBox:Destroy()

		slot0.voucherMsgBox = nil
	end

	if slot0.purchaseView then
		slot0.purchaseView:Destroy()

		slot0.purchaseView = nil
	end

	for slot4, slot5 in pairs(slot0.downloads) do
		slot5:Dispose()
	end

	slot0.downloads = {}

	slot0:ClearPainting()

	for slot4, slot5 in pairs(slot0.obtainBtnSprites) do
		slot0.obtainBtnSprites[slot5] = nil
	end

	slot0.obtainBtnSprites = nil

	if slot0.interactionPreview then
		slot0.interactionPreview:Dispose()

		slot0.interactionPreview = nil
	end

	slot0:ClearSwitchTween()
	slot0:disposeEvent()
	slot0:ClearTimer()
	slot0:ReturnChar()
end

return slot0_0
