local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("AwardInfoLayer", import("..base.BaseUI"))
slot0_0.TITLE = {
	COMMANDER = "commander",
	RYZA = "ryza",
	ITEM = "item",
	SHIP = "ship",
	REVERT = "revert",
	ESCORT = "escort"
}
slot1_0 = 0.15
slot2_0 = 340
slot3_0 = 564

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/item_duang5"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.getUIName = function(slot0)
	return "AwardInfoUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.awards = _.select(slot0_1.contextData.items or {}, function (slot0)
		return slot0.type ~= DROP_TYPE_ICON_FRAME and slot0.type ~= DROP_TYPE_CHAT_FRAME and slot0.type ~= DROP_TYPE_LIVINGAREA_COVER
	end)
	slot0_1._itemsWindow = slot0_1._tf:Find("items")
	slot0_1.spriteMask = slot0_1._itemsWindow:Find("SpriteMask")
	slot0_1.title = slot0_1.contextData.title or slot0_0.TITLE.ITEM

	for slot4, slot5 in pairs(slot0_0.TITLE) do
		setActive(slot0_1._itemsWindow:Find("titles/title_" .. slot5), slot0_1.title == slot5)
	end

	if slot0_1.title == slot0_0.TITLE.COMMANDER then
		slot2 = slot0_1._itemsWindow

		eachChild(slot2:Find("titles/title_commander"), function (slot0)
			setActive(slot0, slot0.name == slot0_1.contextData.titleExtra)
		end)
	end

	slot1 = {
		items_scroll = slot0_1._itemsWindow:Find("items_scroll/content"),
		ships = slot0_1._itemsWindow:Find("ships")
	}

	if slot0_1.title == slot0_0.TITLE.SHIP then
		slot0_1.container = slot1.ships
	else
		slot0_1.container = slot1.items_scroll

		scrollTo(slot0_1.container, nil, 1)

		slot0_1.windowLayout = slot0_1._itemsWindow:Find("items_scroll"):GetComponent(typeof(LayoutElement))
	end

	GetOrAddComponent(slot0_1.container, "CanvasGroup").alpha = 1

	for slot5, slot6 in pairs(slot1) do
		setActive(slot0_1._itemsWindow:Find(slot5), slot0_1.container == slot6)
	end

	setLocalScale(slot0_1._itemsWindow, Vector3(0.5, 0.5, 0.5))

	slot0_1.itemTpl = slot0_1._itemsWindow:Find("item_tpl")
	slot0_1.shipTpl = slot0_1._itemsWindow:Find("ship_tpl")
	slot0_1.extraBouns = slot0_1._itemsWindow:Find("titles/extra_bouns")

	setActive(slot0_1.extraBouns, slot0_1.contextData.extraBonus)

	slot0_1.continueBtn = slot0_1._tf:Find("items/close")
	slot2 = slot0_1._tf:Find("decorations")

	if slot0_1.title == slot0_0.TITLE.SHIP then
		setLocalScale(slot2, Vector3.New(1.25, 1.25, 1))
	else
		setLocalScale(slot2, Vector3.one)
	end

	slot0_1.blinks = {}
	slot0_1.tweenItems = {}
	slot0_1.shipCardTpl = slot0_1._tf:Find("ShipCardTpl")

	slot0_1._tf:SetAsLastSibling()

	slot0_1.metaRepeatAwardTF = slot0_1._tf:Find("MetaShipRepeatAward")
end

slot0_0.doAnim = function(slot0_1, slot1_1)
	local slot2
	slot2 = LeanTween.scale(rtf(slot0_1._itemsWindow), Vector3(1, 1, 1), 0.15)
	slot2 = slot2:setEase(LeanTweenType.linear)

	slot2:setOnComplete(System.Action(function ()
		if slot0_1.exited then
			return
		end

		slot1_1()
	end))
end

slot0_0.playAnim = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	for slot6_1 = 1, #slot0_1.awards do
		table.insert(slot2, function (slot0)
			setActive(slot0_1.container:GetChild(slot6_1 - 1), true)

			if slot0_1.windowLayout then
				if slot6_1 > 5 and slot0_1.windowLayout.preferredHeight ~= slot3_0 then
					slot0_1.windowLayout.preferredHeight = slot3_0

					slot0_1:updateSpriteMaskScale()
				end

				if slot6_1 % 5 == 1 then
					scrollTo(slot0_1.container, nil, 0)
				end
			end

			slot0_1.tweeningId = LeanTween.delayedCall(slot1_0, System.Action(slot0)).uniqueId
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1.tweeningId = nil

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot3
	setActive(slot0_1.spriteMask, true)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:checkPaintingRes(function ()
			if slot0_1.tweeningId then
				LeanTween.cancel(slot0_1.tweeningId)

				slot0_1.tweeningId = nil
			end

			slot0_1:emit(slot0_0.ON_CLOSE)
		end)
	end, SFX_CANCEL, {
		noShip = not slot0_1.hasShip
	})
	onButton(slot0_1, slot0_1.continueBtn, function ()
		triggerButton(slot0_1._tf)
	end)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_GETITEM)

	slot1 = {}

	table.insert(slot1, function (slot0)
		slot0_1:doAnim(slot0)
	end)
	slot0_1:displayAwards()

	if slot0_1.contextData.animation then
		eachChild(slot0_1.container, function (slot0)
			setActive(slot0, false)
		end)

		GetOrAddComponent(slot0_1.container, "CanvasGroup").alpha = 0

		table.insert(slot1, function (slot0)
			GetOrAddComponent(slot0_1.container, "CanvasGroup").alpha = 1

			slot0_1:playAnim(slot0)
		end)
	end

	if slot0_1.windowLayout then
		slot2 = slot0_1.windowLayout

		if not slot0_1.contextData.animation and true then
			slot3 = #slot0_1.awards > 5 and slot3_0

			if not slot3 then
				slot3 = slot2_0
			end
		end

		slot2.preferredHeight = slot3

		slot0_1:updateSpriteMaskScale()
	end

	seriesAsync(slot1, function ()
		if slot0_1.exited then
			return
		end

		if slot0_1.contextData.closeOnCompleted then
			triggerButton(slot0_1._tf)
		end

		if slot0_1.enterCallback then
			slot0_1.enterCallback()

			slot0_1.enterCallback = nil
		end
	end)

	if slot0_1.contextData.auto then
		slot0_1:AddCloseTimer()
	end
end

slot0_0.RemoveCloseTimer = function(slot0)
	if slot0.closeTimer then
		slot0.closeTimer:Stop()

		slot0.closeTimer = nil
	end
end

slot0_0.AddCloseTimer = function(slot0_1)
	slot0_1:RemoveCloseTimer()

	slot0_1.closeTimer = Timer.New(function ()
		slot0_1:RemoveCloseTimer()
		triggerButton(slot0_1._tf)
	end, slot0_1.contextData.auto or 2, 1)

	slot0_1.closeTimer:Start()
end

slot0_0.onUIAnimEnd = function(slot0, slot1)
	slot0.enterCallback = slot1
end

slot0_0.onBackPressed = function(slot0)
	if LeanTween.isTweening(go(slot0._itemsWindow)) then
		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0._tf)
end

slot4_0 = function(slot0, slot1)
	slot2 = pg.ship_data_statistics[slot1.id]
	slot3 = Ship.New({
		configId = slot1.id
	})
	slot3.virgin = slot1.virgin

	setScrollText(findTF(slot0, "content/info/name_mask/name"), slot3:GetColorName())
	flushShipCard(slot0, slot3)
	setActive(findTF(slot0, "content/front/new"), slot1.virgin)
end

slot0_0.displayAwards = function(slot0_1)
	local slot5, slot6, slot7, slot8, slot9, slot10
	assert(#slot0_1.awards ~= 0, "items数量不能为0")
	removeAllChildren(slot0_1.container)

	for slot4 = 1, #slot0_1.awards do
		if slot0_1.title ~= slot0_0.TITLE.SHIP then
			cloneTplTo(slot0_1.itemTpl, slot0_1.container)
		else
			setActive(cloneTplTo(slot0_1.shipCardTpl, cloneTplTo(slot0_1.shipTpl, slot0_1.container), "ship_tpl"), true)
		end
	end

	if slot0_1.title ~= slot0_0.TITLE.SHIP then
		for slot4 = 1, #slot0_1.awards do
			local slot6_1
			slot5 = slot0_1.container:GetChild(slot4 - 1):Find("bg")
			slot6_1 = slot0_1.awards[slot4]

			if slot6_1.type == DROP_TYPE_SHIP then
				slot0_1.hasShip = true
			end

			updateDrop(slot5, slot6_1, {
				fromAwardLayer = true
			})
			setActive(findTF(slot5, "icon_bg/bonus"), slot6_1.riraty)
			setActive(findTF(slot5, "icon_bg/bonus_catchup"), slot6_1.catchupTag)
			setActive(findTF(slot5, "icon_bg/bonus_event"), slot6_1.catchupActTag)

			slot7 = findTF(slot5, "name")
			slot8 = findTF(slot5, "name_mask")

			setActive(slot7, false)
			setActive(slot8, true)
			setScrollText(findTF(slot5, "name_mask/name"), slot6_1.name or getText(slot7))
			onButton(slot0_1, slot5, function ()
				if slot0_1.tweeningId then
					return
				end

				slot0_1:emit(AwardInfoMediator.ON_DROP, slot6_1)
			end, SFX_PANEL)
		end
	else
		for slot4 = 1, #slot0_1.awards do
			slot5 = slot0_1.container:GetChild(slot4 - 1):Find("ship_tpl")
			slot6 = slot0_1.awards[slot4]

			slot4_0(slot5, slot6)

			slot7 = slot6.reMetaSpecialItemVO

			if slot7 then
				local slot8_1
				slot8_1 = cloneTplTo(slot0_1.metaRepeatAwardTF, slot5)

				setLocalPosition(slot8_1, Vector3.zero)
				setLocalScale(slot8_1, Vector3.zero)

				slot9 = slot8_1:Find("item_tpl/bg")

				updateDrop(slot9, slot7)
				setActive(slot9:Find("name"), false)
				setActive(slot9:Find("name_mask"), true)

				slot10 = slot9:Find("name_mask/name")
				slot10 = slot10:GetComponent("ScrollText")

				slot10:SetText(slot7.cfg.name)
				slot0_1:managedTween(LeanTween.delayedCall, function ()
					local slot0
					slot0 = slot0_1
					slot0 = slot0:managedTween(LeanTween.value, nil, go(slot8_1), 0, 1, 0.3)
					slot0 = slot0:setOnUpdate(System.Action_float(function (slot0)
						setLocalScale(slot8_1, {
							x = slot0,
							y = slot0
						})
					end))

					slot0:setOnComplete(System.Action(function ()
						setLocalScale(slot8_1, Vector3.one)
					end))
				end, 0.3, nil)
			end

			if #slot0_1.awards > 5 then
				if slot4 <= 5 then
					slot5.anchoredPosition = Vector2.New(-50, 0)
				else
					slot5.anchoredPosition = Vector2.New(50, 0)
				end
			end
		end
	end
end

slot0_0.ShowOrHideSpriteMask = function(slot0, slot1)
	if isActive(slot0.spriteMask) == slot1 then
		return
	end

	setActive(slot0.spriteMask, slot1)
end

slot0_0.willExit = function(slot0)
	slot0:RemoveCloseTimer()
	setActive(slot0.spriteMask, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.title ~= slot0_0.TITLE.SHIP then
		for slot4 = 0, slot0.container.childCount - 1 do
			clearDrop(slot0.container:GetChild(slot4):Find("bg"))
		end
	end

	if slot0.blinks and #slot0.blinks > 0 then
		for slot4, slot5 in pairs(slot0.blinks) do
			if not IsNil(slot5) then
				Destroy(slot5)
			end
		end
	end

	if slot0.contextData.removeFunc then
		slot0.contextData.removeFunc()

		slot0.contextData.removeFunc = nil
	end
end

slot0_0.updateSpriteMaskScale = function(slot0_1)
	onNextTick(function ()
		if slot0_1.exited then
			return
		end

		setLocalScale(slot0_1.spriteMask, Vector3(slot0_1.spriteMask.rect.width / WHITE_DOT_SIZE * PIXEL_PER_UNIT, slot0_1.spriteMask.rect.height / WHITE_DOT_SIZE * PIXEL_PER_UNIT, 1))
	end)
end

slot0_0.checkPaintingRes = function(slot0, slot1)
	PaintingGroupConst.PaintingDownload({
		isShowBox = false,
		paintingNameList = PaintingGroupConst.GetPaintingNameListForAwardList(slot0.awards),
		finishFunc = slot1
	})
end

return slot0_0
