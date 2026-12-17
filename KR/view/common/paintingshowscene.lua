local slot2, slot0_0, slot1_0
slot0_0 = class("PaintingShowScene", import("..base.BaseUI"))
slot1_0 = {
	{
		-176,
		-466,
		2,
		100,
		100,
		2
	},
	{
		526,
		-107,
		2,
		100,
		100,
		2
	},
	{
		-934,
		-115,
		2,
		100,
		100,
		2
	},
	{
		-32,
		643,
		2,
		100,
		100,
		2
	}
}
slot2 = {
	ShipSkin.WITH_LIVE2D,
	ShipSkin.WITH_SPINE
}

slot0_0.getUIName = function(slot0)
	return "PaintingShowUI"
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	slot0_1._tf.sizeDelta = Vector2(Screen.width, Screen.height)
	slot0_1.ad = findTF(slot0_1._tf, "ad")
	slot0_1.paintTf = findTF(slot0_1.ad, "paint")
	slot0_1.spineContainer = findTF(slot0_1.ad, "paint/spinePainting")
	slot0_1.l2dContainner = findTF(slot0_1.ad, "paint/live2d")
	slot0_1.paintingFitter = findTF(slot0_1.ad, "paint/fitter")
	slot0_1.effectContainer = findTF(slot0_1.ad, "paint/effect")
	slot0_1.flushAnimator = GetComponent(findTF(slot0_1.ad, "flush"), typeof(Animator))
	slot0_1.flushEevent = GetComponent(findTF(slot0_1.ad, "flush"), typeof(DftAniEvent))
	slot0_1.btnClose = findTF(slot0_1.ad, "btnClose")
	slot0_1.btnDebug = findTF(slot0_1.ad, "btnDebug")
	slot0_1.effectTf = findTF(slot0_1.ad, "effect")

	warning("init tf parent pos = " .. slot0_1._tf.parent.position.x .. "," .. slot0_1._tf.parent.position.y)
	warning("init tf pos = " .. slot0_1._tf.anchoredPosition.x .. "," .. slot0_1._tf.anchoredPosition.y)
	warning("init ad pos = " .. slot0_1.ad.anchoredPosition.x .. "," .. slot0_1.ad.anchoredPosition.y)
	warning("init painting pos = " .. slot0_1.paintTf.anchoredPosition.x .. "," .. slot0_1.paintTf.anchoredPosition.y)
	warning("init l2dContainner pos = " .. slot0_1.l2dContainner.anchoredPosition.x .. "," .. slot0_1.l2dContainner.anchoredPosition.y)
	onButton(slot0_1, slot0_1.btnClose, function ()
		if not slot0_1.loading then
			slot0_1:closeView()
		end
	end)
	setActive(slot0_1.btnDebug, false)
	onButton(slot0_1, slot0_1.btnDebug, function ()
		slot0_1:startShowing()
	end)
	slot0_1.flushEevent:SetTriggerEvent(function (slot0)
		if slot0_1.triggerData then
			if not isActive(slot0_1.paintTf) then
				SetActive(slot0_1.paintTf, true)
			end

			warning("set tf pos = " .. slot0_1._tf.anchoredPosition.x .. "," .. slot0_1._tf.anchoredPosition.y)
			warning("set ad pos = " .. slot0_1.ad.anchoredPosition.x .. "," .. slot0_1.ad.anchoredPosition.y)
			warning("set painting pos = " .. slot0_1.paintTf.anchoredPosition.x .. "," .. slot0_1.paintTf.anchoredPosition.y)
			warning("set l2dContainner pos = " .. slot0_1.l2dContainner.anchoredPosition.x .. "," .. slot0_1.l2dContainner.anchoredPosition.y)
			warning("set painting pos = " .. slot0_1.triggerData.pos.x .. "," .. slot0_1.triggerData.pos.y)
			warning("set painting scale = " .. slot0_1.triggerData.scale)

			slot0_1.paintTf.anchoredPosition = slot0_1.triggerData.pos
			slot0_1.paintTf.localScale = Vector3(slot0_1.triggerData.scale, slot0_1.triggerData.scale, slot0_1.triggerData.scale)
		elseif not slot0_1.debugFlag then
			slot0_1:closeView()
		end
	end)
	slot0_1.flushEevent:SetEndEvent(function (slot0)
		if slot0_1.triggerData then
			slot0_1:movePaint(function ()
				slot0_1:flushPainting()
			end)
		end
	end)

	slot0_1.loading = false

	SetActive(slot0_1.paintTf, false)

	slot0_1.closeCallBack = slot0_1.contextData.callback
	slot0_1.skinId = slot0_1.contextData.skinId
	slot0_1.isShop = slot0_1.contextData.is_shop

	pg.UIMgr.GetInstance():BlurPanel(slot0_1.ad)

	if slot0_1.skinId then
		slot1 = pg.ship_skin_template[slot0_1.skinId]
		slot2 = slot1.ship_group * 10 + 1

		if slot1.get_showing then
			slot0_1.debugFlag = slot1.get_showing.debug == 1 and true or false
		end

		setActive(slot0_1.btnDebug, slot0_1.debugFlag)
		slot0_1:loadShowPaint(slot2, slot0_1.skinId, function ()
			slot0_1:startShowing()
		end)
	else
		onNextTick(function ()
			slot0_1:closeView()
		end)
	end
end

slot0_0.startShowing = function(slot0)
	local slot1, slot2, slot3, slot4, slot9, slot10, slot11, slot12, slot13
	if not slot0.l2dFlag then
		slot1 = pg.ship_skin_template[slot0.skinId]
		slot2 = slot1.get_showing.data and slot1.get_showing.data
		slot2 = slot2 or slot1_0
		slot3, slot4 = nil

		if slot0.paintOffset then
			slot3 = Vector2(slot0.paintOffset[1], slot0.paintOffset[2])
			slot4 = slot0.paintOffset[3]
		else
			slot3 = Vector2(0, 0)
			slot4 = 1
		end

		slot0.showDatas = {}

		for slot8 = 1, #slot2 do
			slot9 = slot2[slot8]
			slot10 = Vector2(slot9[1] + slot3.x, slot9[2] + slot3.y)
			slot11 = slot9[3] * slot4
			slot12, slot13 = nil

			if #slot9 >= 4 then
				slot12 = Vector3(slot9[1] + slot3.x + slot9[4], slot9[2] + slot3.y + slot9[5], 0)
				slot13 = slot9[6]
			end

			table.insert(slot0.showDatas, {
				pos = slot10,
				scale = slot11,
				move = slot12,
				move_time = slot13
			})
		end

		slot0:flushPainting()
	end
end

slot0_0.flushPainting = function(slot0)
	if #slot0.showDatas > 0 then
		slot0.triggerData = table.remove(slot0.showDatas, 1)

		slot0.flushAnimator:SetTrigger("active")
	else
		slot0.triggerData = nil

		slot0.flushAnimator:SetTrigger("active")
	end
end

slot0_0.movePaint = function(slot0, slot1_1)
	local slot2, slot3, slot4
	slot2 = slot0.triggerData.move
	slot3 = slot0.triggerData.move_time

	if slot2 and slot3 then
		slot4 = LeanTween.moveLocal(go(slot0.paintTf), slot2, slot3)

		slot4:setOnComplete(System.Action(function ()
			if slot1_1 then
				slot1_1()
			end
		end))
	elseif slot1_1 then
		slot1_1()
	end
end

slot0_0.loadShowPaint = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7, slot8, slot9
	slot0_1.loading = true
	slot0_1.flagShip = Ship.New({
		configId = slot1,
		skin_id = slot2
	})
	slot4 = slot0_1.flagShip
	slot5 = MainPaintingView.GetAssistantStatus(slot4)
	slot6 = slot4:GetSkinConfig().tag
	slot7 = pg.ship_skin_template[slot0_1.skinId]

	if slot5 == MainPaintingView.STATE_SPINE_PAINTING then
		slot0_1.spinePainting = SpinePainting.New(SpinePainting.GenerateData({
			ship = slot4,
			position = Vector3(0, 0, 0),
			parent = slot0_1.spineContainer,
			effectParent = slot0_1.effectContainer
		}), function (slot0_2)
			local slot7
			for slot5, slot6 in ipairs(slot0_2:GetSpineTransform():GetComponent(typeof(ItemList)).prefabItem:ToTable()) do
				slot7 = GetComponent(slot6, typeof(Canvas))

				if slot7 then
					RemoveComponent(slot7, typeof(Canvas))
				end
			end

			if slot0_2:getAnimationExist("get") then
				slot0_2:SetOnceAction("get", nil, function ()
					slot0_2:SetAction(slot0_2:getIdleName(), 0)
				end, true)
			end

			slot0_2:SetShopHx(slot0_1.isShop)

			slot0_1.loading = false

			slot3_1()
		end)
	elseif slot5 == MainPaintingView.STATE_PAINTING then
		slot0_1.paintOffset = slot7.get_showing.paint_offset and slot7.get_showing.paint_offset or nil

		if (table.contains(slot6, ShipSkin.WITH_LIVE2D) or table.contains(slot6, ShipSkin.WITH_SPINE)) and not slot0_1.paintOffset then
			slot0_1.paintingFitter.localScale = Vector3(1.1, 1.1, 1.1)
		end

		slot8 = slot4:getPainting()
		slot9 = slot0_1._loader

		slot9:GetPaintingPrefab({
			slot0_1.paintTf,
			slot8,
			"mainNormal"
		}, true, function (slot0)
			local slot1
			slot0_1.loading = false
			slot1 = findTF(slot0, "shop_hx")

			if not IsNil(slot1) and slot0_1.isShop then
				setActive(slot1, HXSet.isHx())
			end

			slot3_1()
		end)
	elseif slot5 == MainPaintingView.STATE_L2D then
		if not isActive(slot0_1.paintTf) then
			SetActive(slot0_1.paintTf, true)
		end

		warning("set l2d painting pos = " .. slot0_1.paintTf.anchoredPosition.x .. "," .. slot0_1.paintTf.anchoredPosition.y)
		warning("set l2d l2dContainner pos = " .. slot0_1.l2dContainner.anchoredPosition.x .. "," .. slot0_1.l2dContainner.anchoredPosition.y)

		slot0_1.live2dChar = Live2DPainting.New(Live2DPainting.GenerateData({
			ship = slot4,
			position = Vector3(0, 0, -1),
			parent = slot0_1.l2dContainner,
			shopPreView = slot0_1.isShop
		}), function (slot0)
			slot0_1:updateL2dSortMode(slot0)
			slot0:IgonreReactPos(true)

			slot0_1.loading = false

			slot3_1()
		end)
	else
		slot0_1.paintOffset = slot7.get_showing.paint_offset and slot7.get_showing.paint_offset or nil

		if (table.contains(slot6, ShipSkin.WITH_LIVE2D) or table.contains(slot6, ShipSkin.WITH_SPINE)) and not slot0_1.paintOffset then
			slot0_1.paintingFitter.localScale = Vector3(1.1, 1.1, 1.1)
		end

		slot8 = slot4:getPainting()
		slot9 = slot0_1._loader

		slot9:GetPaintingPrefab({
			slot0_1.paintTf,
			slot8,
			"mainNormal"
		}, true, function ()
			slot0_1.loading = false
		end)
	end
end

slot0_0.updateL2dSortMode = function(slot0, slot1)
	slot1._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

slot0_0.StaticGetPaintingName = function(slot0)
	local slot1, slot3
	slot1 = slot0

	if HXSet.isHx() then
		return slot1
	end

	slot3 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(slot0) == slot0_0.PAINTING_VARIANT_EX

	if slot3 and not checkABExist("painting/" .. slot1 .. "_ex") then
		return slot1
	end

	return slot3 and slot1 .. "_ex" or slot1
end

slot0_0.closeView = function(slot0)
	if slot0.loading then
		return
	end

	slot0_0.super.closeView(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.loading then
		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.GetSkinShowAble = function(slot0)
	local slot1
	slot1 = pg.ship_skin_template[slot0]
	slot2 = false

	if slot1.get_showing.show and slot1.get_showing.show == 1 then
		slot2 = true
	end

	return slot2
end

slot0_0.willExit = function(slot0)
	slot0.flushEevent:SetTriggerEvent(nil)
	slot0.flushEevent:SetEndEvent(nil)

	if LeanTween.isTweening(go(slot0.paintTf)) then
		LeanTween.cancel(go(slot0.paintTf))
	end

	slot0:ClearPainting()

	if slot0.closeCallBack then
		slot0.closeCallBack()

		slot0.closeCallBack = nil
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.ad, slot0._tf)
end

slot0_0.ClearPainting = function(slot0)
	if slot0.live2dChar then
		slot0.live2dChar:Dispose()

		slot0.live2dChar = nil
	end

	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end
end

return slot0_0
