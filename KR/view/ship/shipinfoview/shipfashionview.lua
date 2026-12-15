slot0 = class("ShipFashionView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "ShipFashionView"
end

slot0.getFashionResList = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = slot0.isShareSkinFlag and slot0:GetShareSkins(slot1) or slot0.shareData:GetGroupSkinList(slot1.groupId)

	for slot7, slot8 in ipairs(slot3) do
		table.insertto(slot2, ResPathSupport.GetPaintingListByPaintingName(slot8.painting))
	end

	return slot2
end

slot0.OnInit = function(slot0)
	slot0:InitFashion()
end

slot0.InitFashion = function(slot0_1)
	local slot1
	slot0_1.mainPanel = slot0_1._parentTf.parent
	slot0_1.stylePanel = slot0_1._tf
	slot1 = slot0_1.stylePanel
	slot0_1.styleScroll = slot1:Find("style_scroll")
	slot1 = slot0_1.styleScroll
	slot0_1.styleContainer = slot1:Find("view_port")
	slot1 = slot0_1.styleContainer
	slot0_1.styleCard = slot1:GetChild(0)
	slot0_1.hideObjToggleTF = findTF(slot0_1._tf, "btns/hideObjToggle")

	setActive(slot0_1.hideObjToggleTF, false)

	slot0_1.hideObjToggle = GetComponent(slot0_1.hideObjToggleTF, typeof(Toggle))

	setText(findTF(slot0_1.hideObjToggleTF, "Label"), i18n("paint_hide_other_obj_tip"))

	slot0_1.shareBtn = findTF(slot0_1._tf, "share_btn")
	slot1 = slot0_1._tf
	slot0_1.phantomBtn = slot1:Find("phantom_btn")

	onButton(slot0_1, slot0_1.phantomBtn, function ()
		local slot0
		slot0 = getProxy(TechnologyProxy):getBluePrintById(slot0_1:GetShipVO().groupId)

		slot0_1:emit(ShipMainMediator.OPEN_PHANTOM_LAYER, slot0 and slot0:getConfig("blueprint_version") or nil)
	end, SFX_PANEL)
	setParent(slot0_1.phantomBtn, slot0_1._tf.parent)
	setActive(slot0_1.stylePanel, true)
	setActive(slot0_1.styleCard, false)

	slot0_1.fashionSkins = {}
	slot0_1.fashionCellMap = {}
	slot0_1.fashionGroup = 0
	slot0_1.fashionSkinId = 0
	slot0_1.onSelected = false
	slot0_1.isShareSkinFlag = false

	slot0_1:RegisterShareToggle()
	slot0_1:bind(ShipMainMediator.ON_NEXTSHIP_PREPARE, function (slot0, slot1)
		slot0_1._lastSelectCard = nil

		if slot0_1.isShareSkinFlag and slot1 and #slot0_1:GetShareSkins(slot1) <= 0 then
			slot0_1.isShareSkinFlag = false
		end
	end)
end

slot0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0.GetShipVO = function(slot0)
	if slot0.shareData and slot0.shareData.shipVO then
		return slot0.shareData.shipVO
	end

	return nil
end

slot0.SetSkinList = function(slot0, slot1)
	slot0.skinList = slot1
end

slot0.UpdateUI = function(slot0)
	triggerToggle(slot0.shareBtn, slot0.isShareSkinFlag)
	setActive(slot0.shareBtn, #slot0:GetShareSkins(slot0:GetShipVO()) > 0)
	setActive(slot0.phantomBtn, slot0:GetShipVO():isBluePrintShip())
end

slot0.OnSelected = function(slot0, slot1)
	if slot1 then
		slot0:OverlayPanel(slot0._parentTf, {
			pbList = {
				slot0.stylePanel:Find("style_desc"),
				slot0.stylePanel:Find("frame")
			},
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
	else
		slot0:UnOverlayPanel(slot0._parentTf, slot0.mainPanel)
	end

	slot0.onSelected = slot1
end

slot0.GetShareSkins = function(slot0, slot1)
	slot2 = getProxy(ShipSkinProxy)

	return _.map(slot2:GetShareSkinsForShip(slot1), function (slot0)
		return pg.ship_skin_template[slot0.id]
	end)
end

slot0.UpdateAllFashion = function(slot0_1, slot1_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getFashionResList(slot0_1:GetShipVO()), function ()
		if slot0_1.exited then
			return
		end

		slot0_1:updateAllFashion(slot1_1)
	end)
end

slot0.updateAllFashion = function(slot0_1, slot1)
	local slot3, slot4, slot8, slot11, slot13, slot2_1
	slot2_1 = slot0_1:GetShipVO()
	slot3 = slot2_1.groupId
	slot0_1.fashionSkins = slot0_1.isShareSkinFlag and slot0_1:GetShareSkins(slot2_1) or slot0_1.shareData:GetGroupSkinList(slot3)

	if slot0_1.fashionGroup ~= slot3 or slot1 then
		slot0_1.fashionGroup = slot3

		slot0_1:ResetFashion()

		for slot7 = slot0_1.styleContainer.childCount, #slot0_1.fashionSkins - 1 do
			cloneTplTo(slot0_1.styleCard, slot0_1.styleContainer)
		end

		for slot7 = #slot0_1.fashionSkins, slot0_1.styleContainer.childCount - 1 do
			slot8 = slot0_1.styleContainer:GetChild(slot7)

			if slot0_1.fashionCellMap[slot8] then
				slot0_1.fashionCellMap[slot8]:clear()
			end

			setActive(slot8, false)
		end

		for slot7, slot8 in ipairs(slot0_1.fashionSkins) do
			local slot9_1, slot10_1, slot12_1, slot15_1
			slot9_1 = slot7
			slot10_1 = slot0_1.fashionSkins[slot7]
			slot11 = slot0_1.styleContainer:GetChild(slot7 - 1)
			slot12_1 = slot0_1.fashionCellMap[slot11]

			if not slot12_1 then
				slot12_1 = ShipSkinCard.New(slot11.gameObject)
				slot0_1.fashionCellMap[slot11] = slot12_1
			end

			slot13 = slot0_1:GetShipVO():getRemouldSkinId() == slot10_1.id and slot0_1:GetShipVO():isRemoulded()

			slot12_1:updateData(slot0_1:GetShipVO(), slot10_1, slot0_1:GetShipVO():proposeSkinOwned(slot10_1) or table.contains(slot0_1.skinList, slot10_1.id) or slot13 or slot10_1.skin_type == ShipSkin.SKIN_TYPE_OLD or getProxy(ShipSkinProxy):hasSkin(slot10_1.id))

			slot15_1 = slot0_1:GetShipVO():useSkin(slot10_1.id)

			slot12_1:updateUsing(slot15_1)
			onButton(slot0_1, slot12_1.changeSkinTF, function (slot0)
				local slot1
				slot1 = ShipSkin.GetChangeSkinNextId(slot10_1.id)

				if slot15_1 then
					ShipSkin.SetStoreChangeSkinId(slot1, slot2_1:GetShipPhantomMark())
					pg.m02:sendNotification(GAME.CHANGE_SKIN_UPDATE, slot0_1:GetShipVO():GetShipPhantomMark())
				end
			end, SFX_PANEL)
			onButton(slot0_1, slot11, function ()
				slot0_1:clickCell(slot12_1, slot10_1)

				slot0_1._lastSelectCard = slot9_1
			end)
			setActive(slot11, true)
		end
	else
		for slot7, slot8 in ipairs(slot0_1.fashionSkins) do
			slot11 = slot0_1:GetShipVO():getRemouldSkinId() == slot8.id and slot0_1:GetShipVO():isRemoulded()

			slot0_1.fashionCellMap[slot0_1.styleContainer:GetChild(slot7 - 1)]:updateData(slot0_1:GetShipVO(), slot8, slot0_1:GetShipVO():proposeSkinOwned(slot8) or table.contains(slot0_1.skinList, slot8.id) or slot11 or slot8.skin_type == ShipSkin.SKIN_TYPE_OLD or getProxy(ShipSkinProxy):hasSkin(slot8.id))
		end
	end

	slot0_1.fashionSkinId = slot0_1:GetShipVO():getSkinId()
	slot4 = slot0_1.styleContainer:GetChild(0)

	for slot8, slot9 in ipairs(slot0_1.fashionSkins) do
		if slot9.id == slot0_1.fashionSkinId then
			slot4 = slot0_1.styleContainer:GetChild(slot8 - 1)

			break
		end
	end

	if slot0_1._lastSelectCard then
		slot4 = slot0_1.styleContainer:GetChild(slot0_1._lastSelectCard - 1)
		slot0_1._lastSelectCard = nil
	end

	triggerButton(slot4)
end

slot0.clickCell = function(slot0_1, slot1_1, slot2)
	local slot4, slot6, slot7, slot9, slot3_1
	if ShipViewConst.currentPage ~= ShipViewConst.PAGE.FASHION then
		return
	end

	slot0_1.clickCellTime = Time.realtimeSinceStartup
	slot0_1.fashionSkinId = slot2.id

	slot0_1:UpdateFashionDetail(slot2)
	slot0_1:emit(ShipViewConst.LOAD_PAINTING, slot2.painting)

	slot6 = slot0_1:GetShipVO():rarity2bgPrintForGet()
	slot7 = slot0_1:GetShipVO():isBluePrintShip()

	slot0_1:emit(ShipViewConst.LOAD_PAINTING_BG, slot6, slot7, slot0_1:GetShipVO():isMetaShip())

	for slot6, slot7 in ipairs(slot0_1.fashionSkins) do
		slot9 = slot0_1.fashionCellMap[slot0_1.styleContainer:GetChild(slot6 - 1)]

		slot9:updateSelected(slot7.id == slot0_1.fashionSkinId)
		slot9:updateUsing(slot0_1:GetShipVO():useSkin(slot7.id))
	end

	slot3_1 = slot2.painting
	slot4 = checkABExist("painting/" .. slot3_1 .. "_n")

	setActive(slot0_1.hideObjToggle, slot4)

	if slot4 then
		slot0_1.hideObjToggle.isOn = PlayerPrefs.GetInt("paint_hide_other_obj_" .. slot3_1, 0) ~= 0

		onToggle(slot0_1, slot0_1.hideObjToggleTF, function (slot0)
			PlayerPrefs.SetInt("paint_hide_other_obj_" .. slot3_1, slot0 and 1 or 0)
			slot1_1:flushSkin()
			slot0_1:emit(ShipViewConst.LOAD_PAINTING, slot3_1, true)
		end, SFX_PANEL)
	end
end

slot0.UpdateFashion = function(slot0, slot1)
	if ShipViewConst.currentPage ~= ShipViewConst.PAGE.FASHION or not slot0.shareData:HasFashion() then
		return
	end

	slot0:UpdateAllFashion(slot1)
end

slot0.ResetFashion = function(slot0)
	slot0.fashionSkinId = 0
end

slot0.UpdateFashionDetail = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6, slot10, slot2_1, slot7_1, slot6_1, slot8_1, slot9_1, slot11_1
	slot2_1 = slot0_1.fashionDetailWrapper

	if not slot2_1 then
		slot2_1 = {
			name = findTF(slot0_1.stylePanel, "style_desc/name_bg/name"),
			descTxt = findTF(slot0_1.stylePanel, "style_desc/desc_frame/desc/Text"),
			character = findTF(slot0_1.stylePanel, "style_desc/character"),
			confirm = findTF(slot0_1.stylePanel, "confirm_button"),
			cancel = findTF(slot0_1.stylePanel, "cancel_button")
		}
		slot2_1.diamond = findTF(slot2_1.confirm, "diamond")
		slot2_1.using = findTF(slot2_1.confirm, "using")
		slot2_1.experience = findTF(slot2_1.confirm, "experience")
		slot2_1.change = findTF(slot2_1.confirm, "change")
		slot2_1.buy = findTF(slot2_1.confirm, "buy")
		slot2_1.activity = findTF(slot2_1.confirm, "activity")
		slot2_1.cantbuy = findTF(slot2_1.confirm, "cantbuy")
		slot2_1.prefab = "unknown"
		slot0_1.fashionDetailWrapper = slot2_1
	end

	setText(slot2_1.name, slot1_1.name)
	setText(slot2_1.descTxt, SwitchSpecialChar(slot1_1.desc, true))

	slot3 = slot2_1.descTxt:GetComponent(typeof(Text))

	if #slot3.text > 50 then
		slot3.alignment = TextAnchor.MiddleLeft
	else
		slot3.alignment = TextAnchor.MiddleCenter
	end

	if slot2_1.prefab ~= slot1_1.prefab then
		local slot5_1
		slot4 = slot2_1.character:Find(slot2_1.prefab)

		if not IsNil(slot4) then
			PoolMgr.GetInstance():ReturnSpineChar(slot2_1.prefab, slot4.gameObject)
		end

		slot2_1.prefab = slot1_1.prefab
		slot5_1 = slot2_1.prefab
		slot0_1.spineChar = SpineAnimChar.New()
		slot6 = slot0_1.spineChar

		slot6:SetPaint(slot5_1)

		slot6 = slot0_1.spineChar

		slot6:Load(true, function (slot0)
			if slot2_1.prefab ~= slot5_1 then
				slot0:Dispose()
			else
				slot0:SetName(slot5_1)
				slot0:SetLocalPosition(Vector3.zero)
				slot0:SetLocalScale(Vector3(0.5, 0.5, 1))
				slot0:SetParent(slot2_1.character)
				slot0:SetAction(slot1_1.show_skin or "stand", 0)
			end
		end)
	end

	slot4 = slot0_1:GetShipVO():getRemouldSkinId() == slot1_1.id and slot0_1:GetShipVO():isRemoulded()
	slot5 = (slot0_1:GetShipVO():proposeSkinOwned(slot1_1) or table.contains(slot0_1.skinList, slot1_1.id) or slot4) and 1 or 0
	slot7_1 = 0

	if slot1_1.shop_id > slot7_1 then
		slot7_1 = slot1_1.shop_id
		slot6_1 = ShopConst.GetShopConfig(slot7_1)

		if not slot6_1 then
			slot6_1 = nil
		end
	end

	slot7_1 = slot6_1 and not pg.TimeMgr.GetInstance():inTime(slot6_1.time)
	slot8_1 = slot1_1.id == slot0_1:GetShipVO():getSkinId()
	slot9_1 = slot1_1.id == slot0_1:GetShipVO():getConfig("skin_id") or slot5 >= 1 or slot1_1.skin_type == ShipSkin.SKIN_TYPE_OLD or getProxy(ShipSkinProxy):hasSkin(slot1_1.id)
	slot10 = getProxy(ShipSkinProxy):getSkinById(slot1_1.id)
	slot11_1 = getProxy(ShipSkinProxy):InForbiddenSkinListAndShow(slot1_1.id)

	setActive(slot2_1.using, false)
	setActive(slot2_1.change, false)
	setActive(slot2_1.buy, false)
	setActive(slot2_1.experience, false)

	if slot8_1 and slot10 and slot10:isExpireType() then
		setGray(slot2_1.confirm, false)
		setActive(slot2_1.experience, true)
	elseif slot8_1 then
		setGray(slot2_1.confirm, false)
		setActive(slot2_1.using, true)
	elseif slot9_1 and ShipSkin.IsShareSkin(slot0_1:GetShipVO(), slot1_1.id) and not ShipSkin.CanUseShareSkinForShip(slot0_1:GetShipVO(), slot1_1.id) then
		setActive(slot2_1.change, true)
		setGray(slot2_1.confirm, true)
	elseif slot9_1 then
		setActive(slot2_1.change, true)
		setGray(slot2_1.confirm, false)
	elseif slot6_1 then
		setActive(slot2_1.buy, true)
		setGray(slot2_1.confirm, slot7_1 or slot11_1)
	else
		setActive(slot2_1.change, true)
		setGray(slot2_1.confirm, true)
	end

	onButton(slot0_1, slot2_1.confirm, function ()
		local slot0, slot3
		if slot8_1 then
			if ShipSkin.IsChangeSkin(slot1_1.id) then
				if slot0_1.clickCellTime and Time.realtimeSinceStartup - slot0_1.clickCellTime <= 0.35 then
					return
				end

				slot0_1:SilentTriggerToggleFalse()
				slot0_1:emit(ShipViewConst.SWITCH_TO_PAGE, ShipViewConst.PAGE.DETAIL)
			end
		elseif slot9_1 then
			if not ShipSkin.IsShareSkin(slot0_1:GetShipVO(), slot1_1.id) or ShipSkin.CanUseShareSkinForShip(slot0_1:GetShipVO(), slot1_1.id) then
				slot0_1:emit(ShipMainMediator.CHANGE_SKIN, slot0_1:GetShipVO().id, slot1_1.id == slot0_1:GetShipVO():getConfig("skin_id") and 0 or slot1_1.id)
			end
		elseif slot6_1 then
			if slot7_1 or slot11_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_skin_out_of_stock"))
			else
				slot0 = Goods.Create({
					shop_id = slot6_1.id
				}, Goods.TYPE_SKIN)

				if slot0:isDisCount() and slot0:IsItemDiscountType() then
					slot0_1:emit(ShipMainMediator.BUY_ITEM_BY_ACT, slot6_1.id, 1)
				else
					slot3 = pg.MsgboxMgr.GetInstance()

					slot3:ShowMsgBox({
						content = i18n("text_buy_fashion_tip", slot0:GetPrice(), slot1_1.name),
						onYes = function ()
							slot0_1:emit(ShipMainMediator.BUY_ITEM, slot6_1.id, 1)
						end
					})
				end
			end
		end
	end)
	onButton(slot0_1, slot2_1.cancel, function ()
		if slot0_1.clickCellTime and Time.realtimeSinceStartup - slot0_1.clickCellTime <= 0.35 then
			return
		end

		slot0_1:SilentTriggerToggleFalse()
		slot0_1:emit(ShipViewConst.SWITCH_TO_PAGE, ShipViewConst.PAGE.DETAIL)
	end)
end

slot0.SilentTriggerToggleFalse = function(slot0)
	slot0.fashionGroup = false
	slot0.isShareSkinFlag = false

	removeOnToggle(slot0.shareBtn)
	triggerToggle(slot0.shareBtn, false)
	slot0:RegisterShareToggle()
end

slot0.RegisterShareToggle = function(slot0_1)
	onToggle(slot0_1, slot0_1.shareBtn, function (slot0)
		slot0_1.fashionGroup = false
		slot0_1.isShareSkinFlag = slot0

		slot0_1:UpdateFashion()
	end, SFX_PANEL)
end

slot0.OnOpenSkinCouponMultiMsgBox = function(slot0, slot1)
	slot0.skinCouponMultiMsgBox = slot0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, slot0)

	slot0.skinCouponMultiMsgBox:ExecuteAction("Show", slot1 or {})
end

slot0.OnDestroy = function(slot0)
	if slot0.skinCouponMultiMsgBox then
		slot0.skinCouponMultiMsgBox:Destroy()

		slot0.skinCouponMultiMsgBox = nil
	end

	setParent(slot0.phantomBtn, slot0._tf)

	if slot0.fashionDetailWrapper then
		slot1 = slot0.fashionDetailWrapper

		if slot1.character:Find(slot1.prefab) and slot0.spineChar then
			slot0.spineChar:Dispose()

			slot0.spineChar = nil
		end
	end

	slot0.fashionDetailWrapper = nil

	for slot4, slot5 in pairs(slot0.fashionCellMap) do
		slot5:clear()
	end

	slot0.fashionCellMap = {}
	slot0.fashionSkins = {}
	slot0.fashionGroup = 0
	slot0.fashionSkinId = 0
	slot0.shareData = nil
end

return slot0
