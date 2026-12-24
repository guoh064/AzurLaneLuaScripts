local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0
slot0_0 = class("MainBuySkinGiveGiftTipPage", import("view.base.BaseSubView"))
slot1_0 = import("view.main.MainUI.CardCarouselRect")
slot2_0 = 8
slot3_0 = {
	[299061.0] = 110
}
slot4_0 = {
	[299061.0] = 1.1
}

slot0_0.getUIName = function(slot0)
	return "MainBuySkinGiveGiftTipPage"
end

slot0_0.GetStopRemindKey = function(slot0)
	return "#BuySkinGiveGiftStopRemind#_" .. getProxy(PlayerProxy):getRawData().id .. "_" .. slot0
end

slot0_0.IsStopRemind = function(slot0)
	return PlayerPrefs.GetInt(slot0_0.GetStopRemindKey(slot0), 0) == 1
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf:Find("window")
	slot0.cancelBtn = slot1:Find("btn_confirm")
	slot0.progressText = slot1:Find("tag/Text")
	slot0.stopRemindToggle = slot1:Find("stopRemind")
	slot0.skinContainer = slot1:Find("list")
	slot0.skinTpl = slot0.skinContainer:Find("tpl")
	slot0.skinTpl.sizeDelta = slot0.skinTpl:Find("main").sizeDelta

	setActive(slot0.skinTpl, false)

	slot2 = slot0._tf:Find("material")
	slot0.perspectiveMaterial = slot2:GetComponent(typeof(UnityEngine.UI.Graphic)).material

	setActive(slot2, false)
	setText(slot0.stopRemindToggle:Find("Text"), i18n("common_stop_remind"))
	setText(slot1:Find("list/tpl/main/got/Text"), i18n("shop_new_purchased"))
	setActive(slot0._tf, false)
end

slot0_0.OnInit = function(slot0_1)
	onToggle(slot0_1, slot0_1.stopRemindToggle, function (slot0)
		PlayerPrefs.SetInt(slot0_0.GetStopRemindKey(slot0_1.activity.id), slot0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0.activity = slot1

	setText(slot0.progressText, i18n("main_buy_skin_give_gift_tip", slot1:GetOwnedSkinCount(), slot1:GetTargetCount()))
	slot0:UpdatePaintings()
end

slot0_0.UpdatePaintings = function(slot0_1)
	local slot4, slot3_1
	slot0_1:ClearCarousel()

	slot0_1.paintingsLoading = true

	pg.UIMgr.GetInstance():LoadingOn(false)
	setActive(slot0_1._tf, false)

	slot0_1.cardCarousel = slot1_0.New(slot0_1.skinContainer, slot0_1.skinTpl, slot1_0.CreateConfig({
		interval = slot2_0,
		perspectiveMaterial = slot0_1.perspectiveMaterial
	}))
	slot3_1 = slot0_1.paintings
	slot4 = {}

	for slot8, slot9_1 in ipairs(slot0_1.activity:GetSkinIds()) do
		table.insert(slot4, function (slot0)
			if slot0_1.paintings ~= slot3_1 then
				return
			end

			slot0_1:UpdatePainting(slot9_1, slot0_1.cardCarousel:AddItem(), slot0)
		end)
	end

	seriesAsync(slot4, function ()
		if slot0_1.paintings == slot3_1 and slot0_1.cardCarousel then
			slot0_0.super.Show(slot0_1)
			pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

			slot0_1.isBlurred = true

			slot0_1.cardCarousel:Start()
			slot0_1:StopPaintingLoading()
		end
	end)
end

slot0_0.UpdatePainting = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot8, slot9, slot10, slot11, slot12, slot5_1, slot6_1, slot7_1
	setImageSprite(slot2_1:Find("main/name"), LoadSprite("ui/MainBuySkinGiveGiftTipUI_atlas", table.indexof(slot0_1.activity:GetSkinIds(), slot1)), true)

	slot5_1 = pg.ship_skin_template[slot1].painting
	slot6_1 = slot0_1.paintings
	slot7_1 = slot2_1:Find("main/mask/paint")
	slot8 = slot3_0[slot1]

	if slot8 then
		setAnchoredPosition(slot7_1, {
			x = slot7_1.anchoredPosition.x + slot8
		})
	end

	slot9 = slot4_0[slot1]

	if slot9 then
		slot10 = slot7_1.localScale
		slot7_1.localScale = Vector3.New(slot10.x * slot9, slot10.y * slot9, slot10.z)
	end

	table.insert(slot6_1, {
		paint = slot7_1,
		paintingName = slot5_1
	})

	slot10 = pg.ship_skin_template[slot1].shop_id
	slot11 = pg.shop_template[slot10] ~= nil

	setActive(slot2_1:Find("main/price"), slot11)

	if slot11 then
		setText(slot2_1:Find("main/price/Text"), Goods.Create({
			shop_id = slot10
		}, Goods.TYPE_SKIN):GetPrice())
	end

	slot12 = getProxy(ShipSkinProxy)

	setActive(slot2_1:Find("main/got"), slot12:hasNonLimitSkin(slot1))
	onButton(slot0_1, slot2_1, function ()
		slot0_1:Hide()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
	setPaintingPrefabAsync(slot7_1, slot5_1, GetOrAddComponent(slot7_1:Find("fitter"), "PaintingScaler").FrameName, function ()
		if slot0_1.paintings ~= slot6_1 or IsNil(slot2_1) then
			retPaintingPrefab(slot7_1, slot5_1)

			return
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.ClearPaintings = function(slot0)
	slot1 = slot0.paintings or {}
	slot0.paintings = {}

	for slot5, slot6 in ipairs(slot1) do
		retPaintingPrefab(slot6.paint, slot6.paintingName)
	end
end

slot0_0.StopPaintingLoading = function(slot0)
	if not slot0.paintingsLoading then
		return
	end

	slot0.paintingsLoading = false

	pg.UIMgr.GetInstance():LoadingOff()
end

slot0_0.ClearCarousel = function(slot0)
	if slot0.cardCarousel then
		slot0.cardCarousel:Stop()
		slot0.cardCarousel:ClearPerspective()
	end

	slot0:ClearPaintings()

	if slot0.cardCarousel then
		slot0.cardCarousel:Dispose()

		slot0.cardCarousel = nil
	end

	slot0:StopPaintingLoading()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ClearCarousel()
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearCarousel()

	if slot0.isBlurred then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)

		slot0.isBlurred = false
	end
end

return slot0_0
