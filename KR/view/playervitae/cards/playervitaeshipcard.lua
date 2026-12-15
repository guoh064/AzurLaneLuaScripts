local slot0_0, slot1_0
slot0_0 = class("PlayerVitaeShipCard", import(".PlayerVitaeBaseCard"))

slot0_0.OnInit = function(slot0_1)
	local slot2, slot1_1
	slot0_1.bgImage = slot0_1._tf:Find("bg"):GetComponent(typeof(Image))
	slot0_1.paintingTr = slot0_1._tf:Find("ship_icon/painting")
	slot0_1.paintingDefaultAngle = slot0_1.paintingTr.localEulerAngles
	slot0_1.detailTF = slot0_1._tf:Find("detail")
	slot0_1.lvTxtTF = slot0_1.detailTF:Find("top/level")
	slot0_1.lvTxt = slot0_1.lvTxtTF:GetComponent(typeof(Text))
	slot0_1.shipType = slot0_1.detailTF:Find("top/type")
	slot0_1.propsTr = slot0_1.detailTF:Find("info")
	slot0_1.nameTxt = slot0_1.detailTF:Find("name_mask/name")
	slot0_1.frame = slot0_1._tf:Find("front/frame")
	slot2 = slot0_1._tf
	slot0_1.UIlist = UIItemList.New(slot2:Find("front/stars"), slot0_1._tf:Find("front/stars/star_tpl"))
	slot0_1.shipState = slot0_1._tf:Find("front/flag")
	slot0_1.proposeMark = slot0_1._tf:Find("front/propose")
	slot0_1.otherBg = slot0_1._tf:Find("front/bg_other")
	slot0_1.editTr = slot0_1._tf:Find("mask")
	slot0_1.changskinBtn = slot0_1.editTr:Find("skin")
	slot0_1.changskinBtnTag = slot0_1.changskinBtn:Find("Tag")
	slot0_1.randomTr = slot0_1._tf:Find("mask1")
	slot0_1.randomSkinBtn = slot0_1.randomTr:Find("random_skin")
	slot0_1.randomShipBtn = slot0_1.randomTr:Find("random_ship")
	slot0_1.tipTime = 0
	slot0_1.nativeTr = slot0_1._tf:Find("mask_2")
	slot1_1 = slot0_1.editTr:Find("tpl")

	eachChild(slot0_1.editTr, function (slot0)
		if string.find(slot0.gameObject.name, "tpl") and slot0 ~= slot1_1 then
			Object.Destroy(slot0.gameObject)
		end
	end)

	slot0_1.btns = {
		PlayerVitaeSpineBtn.New(slot1_1, PlayerVitaeBaseBtn.VEC_TYPE),
		PlayerVitaeBGBtn.New(slot1_1, PlayerVitaeBaseBtn.VEC_TYPE),
		PlayerVitaeLive2dBtn.New(slot1_1, PlayerVitaeBaseBtn.VEC_TYPE)
	}

	onButton(slot0_1, slot0_1.changskinBtn, function ()
		slot0_1:emit(PlayerVitaeMediator.CHANGE_SKIN, slot0_1.displayShip)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.inEdit then
			return
		end

		if not slot0_1.canClick then
			if slot0_1:ShouldTip() then
				slot0_1:SetNextTipTime()
				pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_forbidden"))
			end

			return
		end

		slot0_1:emit(PlayerVitaeMediator.CHANGE_PAINT, slot0_1.displayShip)
	end, SFX_PANEL)

	slot0_1.eventTrigger = GetOrAddComponent(slot0_1._go, typeof(EventTriggerListener))

	slot0_1:RegisterEvent()
	setText(slot0_1.randomSkinBtn:Find("Text"), i18n("random_ship_skin_label"))
	setText(slot0_1.randomShipBtn:Find("Text"), i18n("random_ship_label"))
	setText(slot0_1.changskinBtn:Find("Text"), i18n("random_flag_ship_changskinBtn_label"))

	slot0_1.canDragFlag = true
end

slot0_0.DisableDrag = function(slot0)
	slot0.canDragFlag = false
end

slot0_0.EnableDrag = function(slot0)
	slot0.canDragFlag = true
end

slot0_0.CanDrag = function(slot0)
	return not slot0.inEdit and slot0.canDragFlag
end

slot0_0.ShouldTip = function(slot0)
	return slot0.tipTime <= pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.SetNextTipTime = function(slot0)
	slot0.tipTime = pg.TimeMgr.GetInstance():GetServerTime() + 3
end

slot0_0.RegisterEvent = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.eventTrigger
	slot2_1 = PlayerVitaeShipsPage.GetSlotMaxCnt()

	slot1:AddBeginDragFunc(function ()
		if not slot0_1:CanDrag() then
			return
		end

		if not slot0_1.canClick then
			if slot0_1:ShouldTip() then
				slot0_1:SetNextTipTime()
				pg.TipsMgr.GetInstance():ShowTips(i18n("random_ship_forbidden"))
			end

			return
		end

		LeanTween.scale(slot0_1.paintingTr, Vector3(1.1, 1.1, 0), 0.3)
		slot0_1._tf:SetSiblingIndex(slot2_1 - 1)
		slot0_1:emit(PlayerVitaeShipsPage.ON_BEGIN_DRAG_CARD, slot0_1.slotIndex)
		setButtonEnabled(slot0_1._tf, false)
	end)
	slot1:AddDragFunc(function (slot0, slot1)
		local slot2
		if not slot0_1:CanDrag() then
			return
		end

		if not slot0_1.canClick then
			return
		end

		slot2 = slot0_1:Change2RectPos(slot0_1._tf.parent, slot1.position)
		slot0_1._tf.localPosition = Vector3(slot2.x, slot0_1._tf.localPosition.y, 0)

		slot0_1:emit(PlayerVitaeShipsPage.ON_DRAGING_CARD, slot2)
	end)
	slot1:AddDragEndFunc(function (slot0, slot1)
		if not slot0_1:CanDrag() then
			return
		end

		if not slot0_1.canClick then
			return
		end

		LeanTween.scale(slot0_1.paintingTr, Vector3(1, 1, 0), 0.3)
		slot0_1:emit(PlayerVitaeShipsPage.ON_DRAG_END_CARD)
		setButtonEnabled(slot0_1._tf, true)
	end)
end

slot0_0.Change2RectPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, GameObject.Find("OverlayCamera"):GetComponent("Camera"))
end

slot0_0.OnUpdate = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot7, slot8
	slot0.canClick = slot4 ~= PlayerVitaeShipsPage.RANDOM_FLAG_SHIP_PAGE
	slot0.slotIndex = slot1
	slot0.typeIndex = slot2
	slot0.shipIds = slot3
	slot0.pageType = slot4
	slot0.native = slot5
	slot7 = getProxy(BayProxy):GetShipPhantom(slot3[slot2])

	if not slot0.displayShip or slot0.displayShipSkinId ~= slot7:getSkinId() or slot0.displayShip.id ~= slot7.id then
		slot0:UpdateShip(slot7)
	end

	slot8 = not HXSet.isHxSkin() and getProxy(ShipSkinProxy):HasFashion(slot7)

	setActive(slot0.changskinBtn, slot8)
	setActive(slot0.nativeTr, slot0.canClick and slot0.native)

	if slot8 then
		slot0:updatePaintingTag(slot7)
	end
end

slot0_0.Refresh = function(slot0)
	slot0:OnUpdate(slot0.slotIndex, slot0.typeIndex, slot0.shipIds, slot0.pageType, slot0.native)

	if isActive(slot0.editTr) then
		slot0:UpdateBtns()
	end
end

slot0_0.UpdateShip = function(slot0, slot1)
	local slot2, slot4, slot6, slot7, slot3_1
	slot0.displayShip = slot1
	slot0.displayShipSkinId = slot1:getSkinId()
	slot0.lvTxt.text = "Lv." .. slot1.level
	slot2 = slot1:getMaxStar()
	slot3_1 = slot1:getStar()

	slot0.UIlist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("star"), slot1 < slot3_1)
		end
	end)
	slot0.UIlist:align(slot2)
	setScrollText(slot0.nameTxt, slot1:GetColorName())

	slot6 = slot1:getPainting()

	setPaintingPrefabAsync(slot0.paintingTr, slot6, "biandui", nil, {
		skinID = slot1:getSkinId(),
		rotateZ = slot0.paintingDefaultAngle.z
	})

	slot4 = slot1:rarity2bgPrint()

	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. slot4, "", slot0.bgImage)
	setImageSprite(slot0.shipType, GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType())))

	slot6, slot7 = slot1:GetFrameAndEffect(true)

	setRectShipCardFrame(slot0.frame, slot4, slot6)
	setFrameEffect(slot0.otherBg, slot7)
	setProposeMarkIcon(slot0.proposeMark, slot1)
	slot0:UpdateProps(slot1)
end

slot0_0.updatePaintingTag = function(slot0)
	local slot1
	slot1 = slot0.displayShip

	if slot1 then
		setActive(slot0.changskinBtnTag, #PaintingGroupConst.GetPaintingNameListByShipVO(slot1) > 0)
	end
end

slot0_0.UpdateProps = function(slot0, slot1)
	local slot2, slot5, slot10
	slot2 = slot1:getShipCombatPower()
	slot3, slot4 = slot1:getIntimacyDetail()
	slot5 = {
		{
			i18n("word_lv"),
			slot1.level
		},
		{
			i18n("attribute_intimacy"),
			slot4
		}
	}
	slot9 = "</color>"
	slot5[3] = {
		i18n("word_synthesize_power"),
		"<color=#ffff00>" .. slot2 .. slot9
	}

	for slot9 = 0, 2 do
		slot10 = slot0.propsTr:GetChild(slot9)

		if slot9 < #slot5 then
			slot10.gameObject:SetActive(true)

			slot10:GetChild(0):GetComponent("Text").text = slot5[slot9 + 1][1]
			slot10:GetChild(1):GetComponent("Text").text = slot5[slot9 + 1][2]
		else
			slot10.gameObject:SetActive(false)
		end
	end
end

slot0_0.EditCard = function(slot0, slot1)
	if not slot0.displayShip then
		return
	end

	setActive(slot0.editTr, slot1)
	slot0:UpdateBtns()

	slot0.inEdit = slot1

	setActive(slot0.nativeTr, slot0.canClick and slot0.native and not slot0.inEdit)
end

slot0_0.UpdateBtns = function(slot0)
	local slot1, slot2, slot8
	slot1 = slot0.displayShip
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.btns) do
		slot8 = slot7:IsActive(slot1)

		if slot8 then
			slot2 = slot2 + 1
		end

		slot7:Update(slot8, slot2, slot1)
	end
end

slot0_0.EditCardForRandom = function(slot0, slot1)
	if not slot0.displayShip then
		return
	end

	setActive(slot0.randomTr, slot1)

	if slot1 then
		slot0:UpdateRandomBtns()
	else
		removeOnButton(slot0.randomSkinBtn)
		removeOnButton(slot0.randomShipBtn)
		slot0:ClearRandomFlagValue()
	end

	slot0.inEdit = slot1
	slot0.inRandomEdit = slot1
end

slot1_0 = function(slot0, slot1, slot2_1, slot3_1)
	local slot4_1, slot5_1
	slot4_1 = slot1:Find("on")
	slot5_1 = slot1:Find("off")

	onButton(slot0, slot1, function ()
		slot2_1 = not slot2_1

		setActive(slot4_1, slot2_1)
		setActive(slot5_1, not slot2_1)
		slot3_1(slot2_1)
	end, SFX_PANEL)
	setActive(slot4_1, slot2_1)
	setActive(slot5_1, not slot2_1)
end

slot0_0.UpdateRandomBtns = function(slot0_1)
	local slot2, slot3, slot1_1, slot4_1, slot5_1
	slot1_1 = function(slot0, slot1)
		return (slot0 and 1 or 0) + (slot1 and 2 or 0)
	end

	slot2 = slot0_1.slotIndex
	slot2 = slot2 or 1
	slot3 = getProxy(PlayerProxy):getRawData()
	slot4_1 = slot3:IsOpenRandomFlagShipSkinInPos(slot2)
	slot5_1 = slot3:IsOpenRandomFlagShipInPos(slot2)

	slot1_0(slot0_1, slot0_1.randomSkinBtn, slot4_1, function (slot0)
		slot4_1 = slot0
		slot0_1.randomFlagValue = slot1_1(slot4_1, slot5_1)
	end)
	slot1_0(slot0_1, slot0_1.randomShipBtn, slot5_1, function (slot0)
		slot5_1 = slot0
		slot0_1.randomFlagValue = slot1_1(slot4_1, slot5_1)
	end)

	slot0_1.randomFlagValue = slot1_1(slot4_1, slot5_1)

	setActive(slot0_1.randomShipBtn, slot3:CanRandomFlagShipInPos(slot2))
end

slot0_0.GetRandomFlagValue = function(slot0)
	assert(slot0.inRandomEdit)

	if slot0.randomFlagValue then
		return slot0.randomFlagValue
	else
		return getProxy(PlayerProxy):getRawData():RawGetRandomShipAndSkinValueInpos(slot0.slotIndex)
	end
end

slot0_0.ClearRandomFlagValue = function(slot0)
	slot0.randomFlagValue = nil
end

slot0_0.Disable = function(slot0)
	slot0_0.super.Disable(slot0)

	slot0.inEdit = false
	slot0.inRandomEdit = false
end

slot0_0.OnDispose = function(slot0)
	local slot1
	slot1 = slot0.displayShip

	if slot1 then
		retPaintingPrefab(slot0.paintingTr, slot1:getPainting())
	end

	ClearEventTrigger(slot0.eventTrigger)

	for slot5, slot6 in ipairs(slot0.btns) do
		slot6:Dispose()
	end

	slot0.btns = nil

	slot0:Disable()
end

return slot0_0
