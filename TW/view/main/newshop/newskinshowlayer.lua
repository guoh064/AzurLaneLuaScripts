local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("NewSkinShowLayer", import("...base.BaseUI"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3

slot0_0.getUIName = function(slot0)
	return "NewSkinShowUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/top/closeBtn")
	slot0.homeBtn = slot0._tf:Find("adapt/top/homeBtn")
	slot0.bgs = slot0._tf:Find("bgs")
	slot0.resources = slot0._tf:Find("adapt/top/resources")
	slot0.limitTime = slot0._tf:Find("adapt/top/skinTitle/limit_time")
	slot0.skinName = slot0._tf:Find("adapt/top/skinTitle/skin_name_mask/skin_name")
	slot0.shipName = slot0._tf:Find("adapt/top/skinTitle/name_mask/name")
	slot0.changeSkin = slot0._tf:Find("adapt/top/change_skin")
	slot0.sdTg = slot0._tf:Find("adapt/right/sdTg")
	slot0.hideUITg = slot0._tf:Find("adapt/right/hideUITg")
	slot0.charContainer = slot0._tf:Find("adapt/right/char_container")
	slot0.backChara = slot0.charContainer:Find("bg/back/chara")
	slot0.charTf = slot0.charContainer:Find("char")
	slot0.furnitureContainer = slot0.charContainer:Find("fur")
	slot0.dynamicToggle = slot0._tf:Find("adapt/right/functionsAndTags/dynamic")
	slot0.showBgToggle = slot0._tf:Find("adapt/right/functionsAndTags/showBg")
	slot0.dynamicResToggle = slot0._tf:Find("adapt/right/functionsAndTags/dynamic/l2d_res_state")
	slot0.tagList = UIItemList.New(slot0._tf:Find("adapt/right/functionsAndTags/tags"), slot0._tf:Find("adapt/right/functionsAndTags/tags/tag"))
	slot0.switchPreviewBtn = slot0.charContainer:Find("switch")
	slot0.painting = slot0._tf:Find("painting")
	slot0.paintingTF = slot0._tf:Find("painting/paint")
	slot0.defaultPaintingPosition = slot0.paintingTF.anchoredPosition
	slot0.defaultPaintingScale = slot0.paintingTF.localScale
	slot0.live2dContainer = slot0._tf:Find("painting/paint/live2d")
	slot0.spTF = slot0._tf:Find("painting/paint/spinePainting")
	slot0.spBg = slot0._tf:Find("painting/paintBg/spinePainting")
	slot0.equipBtn = slot0._tf:Find("adapt/equipBtn")
	slot0.noShipBtn = slot0._tf:Find("adapt/noShipBtn")

	setText(slot0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("shop_new_shop"))
	setText(slot0.equipBtn:Find("Text"), i18n("shop_new_wear"))
	setText(slot0.noShipBtn:Find("Text"), i18n("common_not_get_ship"))
	setActive(slot0.switchPreviewBtn, false)
	setActive(slot0.limitTime, false)

	slot0.changeSkinToggle = ChangeSkinToggle.New(slot0.changeSkin:Find("toggle_ui"))
	slot0.downloads = {}
	slot0.isToggleDynamic = false
	slot0.isToggleShowBg = true
	slot0.selectShipPage = ChangeShipSkinPage.New(slot0._parentTf, slot0.event)

	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1.shipSkin = slot0_1.contextData.skin
	slot0_1.skinId = slot0_1.shipSkin.id

	slot0_1:SetResource()
	slot0_1:UpdateMainView()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)

	slot1_1 = getProxy(PlayerProxy):getRawData().id

	onToggle(slot0_1, slot0_1.sdTg, function (slot0)
		setActive(slot0_1.charContainer, slot0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. slot1_1, slot0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)
	triggerToggle(slot0_1.sdTg, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. slot1_1, 0) == 1)
	onToggle(slot0_1, slot0_1.sdTg, function (slot0)
		setActive(slot0_1.charContainer, slot0)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.hideUITg, function (slot0)
		setActive(slot0_1._tf:Find("adapt/top"), not slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.equipBtn, function ()
		if slot0_1.shipSkin:CantUse() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("without_ship_to_wear"))

			return
		end

		slot0_1.selectShipPage:ExecuteAction("Show", slot0_1.shipSkin)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.noShipBtn, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("without_ship_to_wear"))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.changeSkin, function ()
		if ShipSkin.IsChangeSkin(slot0_1.skinId) then
			slot0_1.changeSkinId = ShipSkin.GetChangeSkinNextId(slot0_1.skinId)

			slot0_1:UpdateMainView()
		end
	end, SFX_PANEL)
end

slot0_0.SetResource = function(slot0)
	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot3 = slot0.resources

	setText(slot3:Find("gem/Text"), slot1:getTotalGem())

	slot4 = slot0.resources

	onButton(slot0, slot4:Find("gem"), function ()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

slot0_0.UpdateMainView = function(slot0)
	slot1 = ShipSkin.IsChangeSkin(slot0.skinId)

	setActive(slot0.changeSkin, slot1)

	if slot1 then
		slot0:FlushChangeSkin()
	end

	slot0:FlushName()
	slot0:FlushSkin()
	slot0:FlushPaintingToggle()
	slot0:FlushTag()
	slot0:FlushBG()
	slot0:FlushPainting()

	slot2 = slot0.shipSkin:CantUse()

	setActive(slot0.equipBtn, not slot2)
	setActive(slot0.noShipBtn, slot2)
end

slot0_0.FlushChangeSkin = function(slot0)
	slot1 = ShipSkin.GetChangeSkinGroupId(slot0.skinId)

	if not slot0.changeSkinId then
		slot0.changeSkinId = slot0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(slot0.changeSkinId) == slot1 then
		slot0.skinId = slot0.changeSkinId
		slot0.shipSkin = ShipSkin.New({
			id = slot0.skinId
		})
	else
		slot0.changeSkinId = slot0.skinId
	end

	slot0._toggleIndex = ShipSkin.GetChangeSkinIndex(slot0.skinId)

	slot0.changeSkinToggle:setSkinData(slot0.skinId)
	setActive(slot0.changeSkin, not slot0.changeSkinToggle:IsAsmrSkin())
end

slot0_0.FlushName = function(slot0)
	local slot1
	slot1 = pg.ship_skin_template[slot0.skinId]

	setScrollText(slot0.skinName, SwitchSpecialChar(slot1.name, true))

	if slot1.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(slot0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(slot0.skinId)))
	else
		setScrollText(slot0.shipName, ShipGroup.getDefaultShipConfig(slot1.ship_group).name)
	end
end

slot0_0.FlushSkin = function(slot0)
	if pg.ship_skin_template[slot0.skinId].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(slot0.charContainer, false)

		return
	end

	setActive(slot0.charContainer, true)

	slot1 = pg.ship_skin_template[slot0.skinId]

	slot0:FlushChar(slot1.prefab, slot1.id)
	GetImageSpriteFromAtlasAsync("qicon/" .. slot1.painting, "", slot0.backChara)
end

slot0_0.FlushChar = function(slot0_1, slot1, slot2_1)
	local slot3
	if slot0_1.prefabName and slot0_1.prefabName == slot1 then
		return
	end

	slot0_1:ReturnChar()

	slot0_1.prefabName = slot1
	slot3 = slot0_1._loader
	slot0_1.requestChar = slot3:GetSpineChar(slot1, true, function (slot0)
		local slot1
		slot0_1.spineChar = tf(slot0)
		slot1 = pg.skinshop_spine_scale[slot2_1]

		if slot1 then
			slot0_1.spineChar.localScale = Vector3(slot1.skinshop_scale, slot1.skinshop_scale, 1)
		else
			slot0_1.spineChar.localScale = Vector3(0.9, 0.9, 1)
		end

		slot0_1.spineChar.localPosition = Vector3(0, 0, 0)

		pg.ViewUtils.SetLayer(slot0_1.spineChar, Layer.UI)
		setParent(slot0_1.spineChar, slot0_1.charTf)
		slot0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
	end)
end

slot0_0.FlushPaintingToggle = function(slot0_1)
	local slot2, slot3, slot1_1
	removeOnToggle(slot0_1.dynamicToggle)
	removeOnToggle(slot0_1.showBgToggle)

	slot1_1 = checkABExist("painting/" .. slot0_1.shipSkin:getConfig("painting") .. "_n")

	if slot0_1.isToggleShowBg and not slot1_1 then
		triggerToggle(slot0_1.showBgToggle, false)

		slot0_1.isToggleShowBg = false
	elseif slot1_1 then
		triggerToggle(slot0_1.showBgToggle, true)

		slot0_1.isToggleShowBg = true
	end

	slot2 = slot0_1.shipSkin:IsSpine() or slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsSpinePlus() or slot0_1.shipSkin:IsLive2dPlus()

	if slot2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		slot0_1.isToggleDynamic = true
	end

	if slot2 then
		slot3 = 0

		if slot0_1.shipSkin:IsSpine() then
			slot3 = 6
		elseif slot0_1.shipSkin:IsLive2d() then
			slot3 = 1
		elseif slot0_1.shipSkin:IsSpinePlus() then
			slot3 = 7
		elseif slot0_1.shipSkin:IsLive2dPlus() then
			slot3 = 9
		end

		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot3) .. "_off", slot0_1.dynamicToggle)
		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot3), slot0_1.dynamicToggle:Find("select"))
	end

	if slot0_1.isToggleDynamic and not slot2 then
		triggerToggle(slot0_1.dynamicToggle, false)

		slot0_1.isToggleDynamic = false
	elseif slot0_1.isToggleDynamic and not slot0_1.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			slot0_1.isToggleDynamic = false

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0)
			PlayerPrefs.Save()
			triggerToggle(slot0_1.dynamicToggle, false)
		else
			triggerToggle(slot0_1.dynamicToggle, true)

			slot0_1.isToggleDynamic = true
		end
	end

	if slot1_1 then
		onToggle(slot0_1, slot0_1.showBgToggle, function (slot0)
			slot0_1.isToggleShowBg = slot0

			slot0_1:FlushPainting()
			slot0_1:FlushBG()
		end, SFX_PANEL)
	end

	if slot0_1.shipSkin:IsSpine() or slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsSpinePlus() or slot0_1.shipSkin:IsLive2dPlus() then
		onToggle(slot0_1, slot0_1.dynamicToggle, function (slot0)
			if slot0 and Live2dConst.GetLive2DArm32MatchAble() and (slot0_1.shipSkin:IsLive2d() or slot0_1.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(slot0_1.dynamicToggle, false)

				return
			end

			slot0_1.isToggleDynamic = slot0

			setActive(slot0_1.showBgToggle, not slot0 and slot1_1)
			slot0_1:FlushPainting()
			slot0_1:FlushDynamicPaintingResState()
			slot0_1:RecordFlag(slot0)
		end, SFX_PANEL)
	end

	if slot0_1.isToggleDynamic then
		slot0_1:FlushDynamicPaintingResState()
	end

	setActive(slot0_1.dynamicToggle, slot2)
	setActive(slot0_1.showBgToggle, not slot0_1.isToggleDynamic and slot1_1)
end

slot0_0.FlushPainting = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetPaintingState()
	slot2 = pg.ship_skin_template[slot0.skinId].painting
	slot3 = ShipSkin.GetChangeSkinData(slot0.skinId) and true or false

	if slot1 == slot2_0 and not slot0:ExistL2dRes(slot2) or slot1 == slot3_0 and not slot0:ExistSpineRes(slot2) then
		slot1 = slot1_0
	end

	if slot0.paintingState and slot0.paintingState.state == slot1 and slot0.paintingState.id == slot0.skinId and slot0.paintingState.showBg == slot0.isToggleShowBg and not slot3 then
		return
	end

	slot0:ClearPainting()

	if slot1 == slot1_0 then
		slot0:LoadMeshPainting(slot0.isToggleShowBg)
	elseif slot1 == slot2_0 then
		slot0:LoadL2dPainting()
	elseif slot1 == slot3_0 then
		slot0:LoadSpinePainting()
	end

	slot0.paintingState = {
		state = slot1,
		id = slot0.skinId,
		showBg = slot0.isToggleShowBg
	}

	slot0:AdjustPainting(false)
end

slot0_0.GetPaintingState = function(slot0)
	if slot0.isToggleDynamic and (slot0.shipSkin:IsLive2d() or slot0.shipSkin:IsLive2dPlus()) then
		return slot2_0
	elseif slot0.isToggleDynamic and (slot0.shipSkin:IsSpine() or slot0.shipSkin:IsSpinePlus()) then
		if slot0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return slot2_0
		end

		return slot3_0
	else
		return slot1_0
	end
end

slot0_0.ExistL2dRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("live2d/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.ExistSpineRes = function(slot0, slot1)
	slot2 = HXSet.autoHxShiftPath("SpinePainting/" .. string.lower(slot1), nil, true)

	return checkABExist(slot2), slot2
end

slot0_0.FlushBG = function(slot0, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot12, slot13
	slot2 = slot0.skinId
	slot3 = pg.ship_skin_template[slot2]
	slot4 = nil
	slot4 = (slot3.skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot2))) and Ship.New({
		id = 999,
		configId = ShipGroup.getDefaultShipConfig(slot3.ship_group).id,
		skin_id = slot2
	})
	slot5 = slot4:getShipBgPrint(true)
	slot6 = pg.ship_skin_template[slot2].painting

	if (slot0.isToggleShowBg or not checkABExist("painting/" .. slot6 .. "_n")) and slot3.bg_sp ~= "" then
		slot5 = slot3.bg_sp
	end

	slot7 = slot5 ~= slot4:rarity2bgPrintForGet()

	if slot7 then
		slot8 = pg.DynamicBgMgr.GetInstance()
		slot12 = slot0.bgs
		slot13 = slot0.bgs

		slot8:LoadBg(slot0, slot5, slot12:Find("diffBg"), slot13:Find("diffBg/bg"), function (slot0)
			if slot1_1 then
				slot1_1()
			end
		end, function (slot0)
			if slot1_1 then
				slot1_1()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

		if slot1_1 then
			slot1_1()
		end
	end

	setActive(slot0.bgs:Find("diffBg"), slot7)
	setActive(slot0.bgs:Find("default"), not slot7)
end

slot0_0.FlushDynamicPaintingResState = function(slot0_1)
	local slot1, slot2, slot4, slot3_1
	if not slot0_1.isToggleDynamic then
		return
	end

	slot1 = slot0_1:GetPaintingState()
	slot2 = false
	slot3_1 = ""
	slot4 = pg.ship_skin_template[slot0_1.skinId].painting

	if slot2_0 == slot1 then
		slot2, slot3_1 = slot0_1:ExistL2dRes(slot4)
	elseif slot3_0 == slot1 then
		slot2, slot3_1 = slot0_1:ExistSpineRes(slot4)
	end

	setActive(slot0_1.dynamicResToggle, not slot2)
	removeOnButton(slot0_1.dynamicResToggle)

	if not slot2 and slot3_1 ~= "" then
		onButton(slot0_1, slot0_1.dynamicResToggle, function ()
			slot0_1:DownloadDynamicPainting(slot3_1)
		end, SFX_PANEL)
	end
end

slot0_0.DownloadDynamicPainting = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = slot0_1.skinId

	if slot0_1.downloads[slot2_1] then
		return
	end

	slot3_1 = SkinShopDownloadRequest.New()
	slot0_1.downloads[slot2_1] = slot3_1

	slot3_1:Start(slot1, function (slot0)
		if slot0 and slot0_1.paintingState and slot0_1.paintingState.id == slot0_1.skinId then
			slot0_1:FlushPainting()
			slot0_1:FlushDynamicPaintingResState()
		end

		slot3_1:Dispose()

		slot0_1.downloads[slot2_1] = nil
	end)
end

slot0_0.RecordFlag = function(slot0, slot1)
	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, slot1 and 1 or 0)
	PlayerPrefs.Save()
	slot0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, slot1)
end

slot0_0.LoadMeshPainting = function(slot0_1, slot1)
	local slot3, slot6, slot2_1, slot4_1, slot5_1
	slot2_1 = findTF(slot0_1.paintingTF, "fitter")
	slot3 = GetOrAddComponent(slot2_1, "PaintingScaler")
	slot3.FrameName = "chuanwu"
	slot3.Tween = 1
	slot4_1 = pg.ship_skin_template[slot0_1.skinId].painting
	slot5_1 = slot4_1

	if not slot1 and checkABExist("painting/" .. slot4_1 .. "_n") then
		slot4_1 = slot4_1 .. "_n"
	end

	if not checkABExist("painting/" .. slot4_1) then
		return
	end

	slot6 = pg.UIMgr.GetInstance()

	slot6:LoadingOn()
	assert(not slot0_1.requestPaint)

	slot6 = slot0_1._loader
	slot0_1.requestPaint = slot6:GetPainting(slot4_1, true, function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(slot0, slot2_1, false)
		ShipExpressionHelper.SetExpression(slot2_1:GetChild(0), slot5_1)

		slot0_1.paintingName = slot4_1

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot0_1.skinId then
			slot0_1:ClearMeshPainting()
		end
	end)
end

slot0_0.ClearMeshPainting = function(slot0)
	local slot1
	slot1 = slot0.paintingTF:Find("fitter")

	if slot0.paintingName and slot1.childCount > 0 then
		slot2 = slot1:GetChild(0).gameObject
	end

	slot0.paintingName = nil

	if slot0.requestPaint then
		slot0._loader:CancelRequest(slot0.requestPaint)

		slot0.requestPaint = nil
	end
end

slot0_0.LoadL2dPainting = function(slot0_1)
	local slot1, slot3, slot4
	slot1 = slot0_1.skinId
	slot3 = nil
	slot3 = (pg.ship_skin_template[slot1].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot1))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot1].ship_group).id,
		skin_id = slot1
	})
	slot4 = Live2DPainting.GenerateData({
		ship = slot3,
		position = Vector3(0, 0, -1),
		parent = slot0_1.live2dContainer,
		offset = slot3:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.live2dChar = Live2DPainting.New(slot4, function (slot0)
		slot0:IgonreReactPos(true)

		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot0_1.skinId then
			slot0_1:ClearL2dPainting()
		end

		slot0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.ClearL2dPainting = function(slot0)
	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end
end

slot0_0.LoadSpinePainting = function(slot0_1)
	local slot1, slot4, slot3_1
	slot1 = slot0_1.skinId
	slot3_1 = nil
	slot3_1 = (pg.ship_skin_template[slot1].skin_type ~= ShipSkin.SKIN_TYPE_TB or VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(slot1))) and Ship.New({
		noChangeSkin = true,
		configId = ShipGroup.getDefaultShipConfig(pg.ship_skin_template[slot1].ship_group).id,
		skin_id = slot1
	})
	slot4 = SpinePainting.GenerateData({
		ship = slot3_1,
		position = Vector3(0, 0, 0),
		parent = slot0_1.spTF,
		effectParent = slot0_1.spBg,
		offset = slot3_1:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.spinePainting = SpinePainting.New(slot4, function (slot0)
		if slot0_1.paintingState and slot0_1.paintingState.id ~= slot0_1.skinId then
			slot0_1:ClearSpinePainting()
		end

		slot0_1:InitSpecialTouch(slot3_1, slot0_1.spTF)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.ClearSpinePainting = function(slot0)
	if slot0.spinePainting and slot0.spinePainting._tf then
		slot1 = slot0.spinePainting._tf:Find("shop_hx")

		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil

		if slot0.dragEvent then
			ClearEventTrigger(slot0.dragEvent)
		end
	end
end

slot0_0.InitSpecialTouch = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot1:getPainting()
	slot4 = findTF(slot2:GetChild(0), "hitArea")

	if not slot4 then
		return
	end

	eachChild(slot4, function (slot0_2)
		local slot1
		if slot0_1:getDragTouchAble(slot0_2.name, slot3_1, false) then
			slot0_1.dragEvent = GetOrAddComponent(slot0_2, typeof(EventTriggerListener))
			slot1 = slot0_1.dragEvent

			slot1:AddPointDownFunc(function (slot0, slot1)
				slot0_1.dragActive = true
				slot0_1.dragStart = slot1.position
			end)

			slot1 = slot0_1.dragEvent

			slot1:AddPointUpFunc(function (slot0, slot1)
				local slot2
				if slot0_1.dragActive then
					slot0_1.dragActive = false
					slot0_1.dragOffset = Vector2(slot0_1.dragStart.x - slot1.position.x, slot0_1.dragStart.y - slot1.position.y)

					if math.abs(slot0_1.dragOffset.x) < 200 or math.abs(slot0_1.dragOffset.y) < 200 then
						slot0_1.dragUp = slot1.position

						if slot0_1.spinePainting:isInAction() then
							return
						end

						slot2 = nil

						if slot0_1:getDragTouchAble(slot0_2.name, slot3_1, true) then
							slot2 = slot0_1.spinePainting:readyDragAction(slot0_2.name)
						end
					end
				end
			end)

			slot1 = slot0_1.dragEvent

			slot1:AddDragFunc(function (slot0, slot1)
				if slot0_1.dragActive then
					slot0_1.dragOffset = Vector2(slot0_1.dragStart.x - slot1.position.x, slot0_1.dragStart.y - slot1.position.y)

					if math.abs(slot0_1.dragOffset.x) > 200 or math.abs(slot0_1.dragOffset.y) > 200 then
						slot0_1.dragActive = false

						slot0_1.spinePainting:readyDragAction(slot0_2.name)
					end
				end
			end)
		else
			onButton(slot0_1, slot0_2, function ()
				local slot0
				if slot0_1.spinePainting:isInAction() then
					return
				end

				slot0 = pg.AssistantInfo.getPaintingTouchEvents(slot0_2.name)

				if slot0_1:getDragTouchAble(slot0_2.name, slot3_1, true) then
					slot0_1.spinePainting:readyDragAction(slot0_2.name)
				end
			end)
		end
	end)
end

slot0_0.getDragTouchAble = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = SpinePaintingConst.ship_drag_datas[slot2]

	if not slot4 then
		return false
	end

	if slot4.drag_data and slot4.click_trigger ~= slot3 then
		return false
	end

	if slot4.hit_area then
		return table.contains(slot4.hit_area, slot1)
	end

	return false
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

slot0_0.ReturnChar = function(slot0)
	if not IsNil(slot0.spineChar) then
		slot0.spineChar.gameObject:GetComponent("SpineAnimUI"):SetActionCallBack(nil)

		slot0.spineChar = nil
		slot0.prefabName = nil
	end

	if slot0.requestChar then
		slot0._loader:CancelRequest(slot0.requestChar)

		slot0.requestChar = nil
	end
end

slot0_0.FlushTag = function(slot0_1)
	local slot4, slot5, slot9, slot3_1
	slot3_1 = Clone(pg.ship_skin_template[slot0_1.skinId].tag)
	slot4 = false

	for slot8 = #slot3_1, 1, -1 do
		slot9 = slot3_1[slot8]

		if slot9 == 1 or slot9 == 6 or slot9 == 7 or slot9 == 9 then
			slot4 = true

			table.remove(slot3_1, slot8)
		end
	end

	slot5 = checkABExist("painting/" .. slot0_1.shipSkin:getConfig("painting") .. "_n")

	slot0_1.tagList:make(function (slot0, slot1, slot2_2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot3_1[slot1 + 1]

			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(slot3_1[slot1 + 1]), function (slot0)
				if slot0_1.exited then
					return
				end

				slot2_2:GetComponent(typeof(Image)).sprite = slot0
			end)
		end
	end)
	slot0_1.tagList:align(#slot3_1)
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

slot0_0.IsShowSelectShipView = function(slot0)
	return slot0.selectShipPage and slot0.selectShipPage:GetLoaded() and slot0.selectShipPage:isShowing()
end

slot0_0.CloseSelectShipView = function(slot0)
	slot0.selectShipPage:Hide()
end

slot0_0.willExit = function(slot0)
	pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end

	for slot4, slot5 in pairs(slot0.downloads) do
		slot5:Dispose()
	end

	slot0.downloads = {}

	slot0:ClearPainting()
	slot0:ReturnChar()
	slot0.selectShipPage:Destroy()

	slot0.selectShipPage = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onBackPressed = function(slot0)
	if slot0:IsShowSelectShipView() then
		slot0:CloseSelectShipView()

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

return slot0_0
