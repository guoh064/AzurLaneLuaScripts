local slot0_0
slot0_0 = class("PrayPoolSuccessView", import("..base.BaseSubView"))

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4
	slot1 = {}
	slot3 = ipairs
	slot4 = getProxy(PrayProxy):getSelectedShipIDList() or {}

	for slot6, slot7 in slot3(slot4) do
		table.insertto(slot1, ResPathSupport.GetPaintingListByPaintingName(Ship.getPaintingName(slot7)))
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "PrayPoolSuccessView"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
	slot0:Show()
end

slot0_0.OnDestroy = function(slot0)
	slot0.buildMsgBox:hide()
end

slot0_0.OnBackPress = function(slot0)
	if slot0:GetLoaded() and isActive(slot0.boxTF) then
		slot0.buildMsgBox:hide()

		return true
	end
end

slot0_0.initData = function(slot0)
	slot0.prayProxy = getProxy(PrayProxy)
	slot0.poolType = slot0.prayProxy:getSelectedPoolType()
	slot0.playerProxy = getProxy(PlayerProxy)
	slot0.bagProxy = getProxy(BagProxy)
	slot0.useItem = pg.ship_data_create_material[1].use_item

	print("useitem " .. slot0.useItem)

	slot0.buildShipProxy = getProxy(BuildShipProxy)
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot5
	slot0_1.shipTF = {
		slot0_1._tf:Find("Ship1"),
		slot0_1._tf:Find("Ship2")
	}
	slot0_1.shipRarityTF = {
		slot0_1._tf:Find("Rarity1"),
		slot0_1._tf:Find("Rarity2")
	}
	slot0_1.boxTF = slot0_1._tf:Find("build_msg")
	slot0_1.buildMsgBox = slot0_0.MsgBox(slot0_1.boxTF)
	slot0_1.buildBtn = slot0_1._tf:Find("BuildBtn")
	slot0_1.buildCubeNumText = slot0_1._tf:Find("BuildInfo/CubeNum")
	slot0_1.buildGoldNumText = slot0_1._tf:Find("BuildInfo/GoldNum")
	slot0_1.curCubeNumText = slot0_1._tf:Find("CubeImg/NumText")
	slot0_1.material1 = slot0_1._tf:Find("material1")
	slot0_1.material2 = slot0_1._tf:Find("material2")
	slot0_1.ratioSpriteMap = {}
	slot1 = slot0_1._tf:Find("Ratio")

	for slot5 = 2, 6 do
		slot0_1.ratioSpriteMap[slot5] = getImageSprite(slot1:Find(tostring(slot5)))
	end

	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot0_1._tf
	slot0_1.raritySpriteMap = {
		Normal = {
			Light1 = getImageSprite(slot5:Find("Light/Normal/Light1")),
			Light2 = getImageSprite(slot5:Find("Light/Normal/Light2")),
			Light2_2 = getImageSprite(slot5:Find("Light/Normal/Light2_2")),
			Light3 = getImageSprite(slot5:Find("Light/Normal/Light3")),
			RarityBG = getImageSprite(slot5:Find("RarityBG/Normal"))
		},
		UR = {
			Light1 = getImageSprite(slot5:Find("Light/UR/Light1")),
			Light2 = getImageSprite(slot5:Find("Light/UR/Light2")),
			Light2_2 = getImageSprite(slot5:Find("Light/UR/Light2_2")),
			Light3 = getImageSprite(slot5:Find("Light/UR/Light3")),
			RarityBG = getImageSprite(slot5:Find("RarityBG/UR"))
		}
	}

	onButton(slot0_1, slot0_1.buildBtn, function ()
		local slot5, slot6, slot9, slot2_2, slot3_2, slot4_2, slot7_2, slot8_2
		slot2_2 = pg.ship_data_create_material[pg.activity_ship_create[slot0_1.poolType].create_id]
		slot3_2 = slot0_1.playerProxy
		slot3_2 = slot3_2:getData()
		slot4_2 = slot0_1.bagProxy
		slot4_2 = slot4_2:getItemCountById(slot0_1.useItem)
		slot5 = slot0_1.buildShipProxy
		slot6 = table.getCount(slot5:getRawData())
		slot7_2 = math.max(1, _.min({
			math.floor(slot3_2.gold / slot2_2.use_gold),
			math.floor(slot4_2 / slot2_2.number_1),
			MAX_BUILD_WORK_COUNT - slot6
		}))

		slot8_2 = function(slot0)
			if slot7_2 < slot0 or slot3_2.gold < slot0 * slot2_2.use_gold or slot4_2 < slot0 * slot2_2.number_1 then
				return false
			end

			return true
		end

		slot9 = slot0_1.buildMsgBox

		slot9:show(slot7_2, slot8_2, function (slot0)
			slot0_1:emit(PrayPoolConst.START_BUILD_SHIP_EVENT, slot2_2.id, slot0, 0)
		end, function (slot0)
			return i18n("build_ship_tip", slot0, slot2_2.name, slot0 * slot2_2.use_gold, slot0 * slot2_2.number_1, slot8_2(slot0) and COLOR_GREEN or COLOR_RED)
		end)
	end, SFX_UI_BUILDING_STARTBUILDING)
end

slot0_0.updateUI = function(slot0)
	slot0:updatePaint(slot0.prayProxy:getSelectedShipIDList())

	slot2 = nil

	setText(slot0.curCubeNumText, (slot0.bagProxy:getItemById(slot0.useItem) or {
		count = 0
	}).count)

	slot5 = pg.ship_data_create_material[pg.activity_ship_create[slot0.poolType].create_id]

	setText(slot0.buildCubeNumText, slot5.number_1)
	setText(slot0.buildGoldNumText, slot5.use_gold)
end

slot0_0.updatePaint = function(slot0_1, slot1)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot14, slot15, slot16, slot17, slot18
	for slot5_1 = 1, 2 do
		local slot12_1
		slot6 = slot1[slot5_1]
		slot7 = pg.ship_data_statistics[slot6].name
		slot8 = pg.ship_data_statistics[slot6].english_name
		slot9 = pg.ship_data_statistics[slot6].rarity
		slot10 = slot9 == ShipRarity.SSR
		slot11 = slot0_1.shipTF[slot5_1]
		slot12_1 = slot11:Find("Mask/Paint")

		slot0_1._loader:GetPaintingPrefab({
			slot12_1,
			Ship.getPaintingName(slot6),
			"build"
		}, true, function ()
			local slot2, slot3, slot4
			slot2 = GetComponent(slot12_1:Find("fitter"):GetChild(0), "MeshImage")
			slot3 = slot5_1 == 2 and slot0_1.material2
			slot3 = slot3 or slot0_1.material1
			slot4 = slot3:GetComponent(typeof(Image)).material

			slot4:SetFloat("_Range", slot5_1 == 2 and 0.9 or -0.57)
			slot4:SetFloat("_Degree", slot5_1 == 2 and -50 or 50)

			slot2.material = slot4
		end)

		slot14 = slot11:Find("Light1")
		slot15 = slot11:Find("Light2")
		slot16 = slot15:Find("Light2_2")
		slot17 = slot11:Find("Light3")

		if not slot10 then
			setImageSprite(slot14, slot0_1.raritySpriteMap.Normal.Light1)
			setImageSprite(slot15, slot0_1.raritySpriteMap.Normal.Light2)
			setImageSprite(slot16, slot0_1.raritySpriteMap.Normal.Light2_2)
			setImageSprite(slot17, slot0_1.raritySpriteMap.Normal.Light3)
			setImageColor(slot14, slot0_0.Rarity_To_Light_Color_1[slot9])
			setImageColor(slot15, slot0_0.Rarity_To_Light_Color_1[slot9])
			setImageColor(slot16, slot0_0.Rarity_To_Light_Color_1[slot9])
			setImageColor(slot17, slot0_0.Rarity_To_Light_Color_2[slot9])
		else
			setImageSprite(slot14, slot0_1.raritySpriteMap.UR.Light1)
			setImageSprite(slot15, slot0_1.raritySpriteMap.UR.Light2)
			setImageSprite(slot16, slot0_1.raritySpriteMap.UR.Light2_2)
			setImageSprite(slot17, slot0_1.raritySpriteMap.UR.Light3)
		end

		slot18 = slot0_1.shipRarityTF[slot5_1]

		setImageSprite(slot18, slot10 and slot0_1.raritySpriteMap.UR.RarityBG or slot0_1.raritySpriteMap.Normal.RarityBG)
		setText(slot11:Find("NameText"), slot7)
		setText(slot11:Find("NameEngText"), slot8)
		setImageSprite(slot18:Find("NumImg"), slot0_1.ratioSpriteMap[slot9], true)
	end
end

slot0_0.MsgBox = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = {
		_go = slot0,
		__cname = "buildmsgbox",
		_tf = tf(slot0),
		inited = false
	}
	slot1_1.cancenlBtn = findTF(slot1_1._go, "window/btns/cancel_btn")
	slot1_1.confirmBtn = findTF(slot1_1._go, "window/btns/confirm_btn")
	slot1_1.closeBtn = findTF(slot1_1._go, "window/close_btn")
	slot1_1.count = 1
	slot1_1.minusBtn = findTF(slot1_1._go, "window/content/calc_panel/minus")
	slot1_1.addBtn = findTF(slot1_1._go, "window/content/calc_panel/add")
	slot1_1.maxBtn = findTF(slot1_1._go, "window/content/max")
	slot2_1 = findTF(slot1_1._go, "window/content/calc_panel/Text")
	slot1_1.valueTxt = slot2_1:GetComponent(typeof(Text))
	slot2_1 = findTF(slot1_1._go, "window/content/Text")
	slot1_1.text = slot2_1:GetComponent(typeof(Text))
	slot1_1.buildUI = slot0.parent
	slot1_1.active = false

	pg.DelegateInfo.New(slot1_1)
	setText(findTF(slot1_1.cancenlBtn, "Image/Image (1)"), i18n("text_cancel"))
	setText(findTF(slot1_1.confirmBtn, "Image/Image (1)"), i18n("text_confirm"))

	slot2_1 = function(slot0, slot1)
		slot1_1.valueTxt.text = slot0

		if slot1 then
			slot1_1.text.text = slot1(slot0)
		else
			slot1_1.text.text = ""
		end
	end

	slot1_1.init = function(slot0_2)
		slot0_2.inited = true

		onButton(slot0_2, slot0_2._tf, function ()
			slot0_2:hide()
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.cancenlBtn, function ()
			slot0_2:hide()
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.confirmBtn, function ()
			if slot0_2.onConfirm then
				slot0_2.onConfirm(slot0_2.count)
			end

			slot0_2:hide()
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.closeBtn, function ()
			slot0_2:hide()
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.minusBtn, function ()
			if slot0_2:verifyCount(slot0_2.count - 1) then
				slot0_2.count = math.max(slot0_2.count - 1, 1)

				slot2_1(slot0_2.count, slot0_2.updateText)
			end
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.addBtn, function ()
			if slot0_2:verifyCount(slot0_2.count + 1) then
				slot0_2.count = math.min(slot0_2.count + 1, slot0_2.max)

				slot2_1(slot0_2.count, slot0_2.updateText)
			end
		end, SFX_PANEL)
		onButton(slot0_2, slot0_2.maxBtn, function ()
			if slot0_2:verifyCount(slot0_2.max) then
				slot0_2.count = slot0_2.max

				slot2_1(slot0_2.count, slot0_2.updateText)
			end
		end, SFX_PANEL)
	end

	slot1_1.verifyCount = function(slot0, slot1)
		if slot0.verify then
			return slot0.verify(slot1)
		end

		return true
	end

	slot1_1.isActive = function(slot0)
		return slot0.active
	end

	slot1_1.show = function(slot0, slot1, slot2, slot3, slot4)
		slot0.verify = slot2
		slot0.onConfirm = slot3
		slot0.active = true
		slot0.max = slot1 or 1
		slot0.count = 1
		slot0.updateText = slot4

		slot2_1(slot0.count, slot4)
		setActive(slot1_1._go, true)

		if not slot0.inited then
			slot0:init()
		end

		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	end

	slot1_1.hide = function(slot0)
		if slot0:isActive() then
			slot0.onConfirm = nil
			slot0.active = false
			slot0.updateText = nil
			slot0.count = 1
			slot0.max = 1
			slot0.verify = nil

			setActive(slot1_1._go, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.buildUI)
		end
	end

	slot1_1.close = function(slot0)
		slot0:hide()
		pg.DelegateInfo.Dispose(slot0)
	end

	return slot1_1
end

slot0_0.Rarity_To_Light_Color_1 = {
	[2] = Color(0.5568627450980392, 0.5568627450980392, 0.5568627450980392, 1),
	[3] = Color(0.1568627450980392, 0.26666666666666666, 0.615686274509804, 1),
	[4] = Color(0.32941176470588235, 0.1568627450980392, 0.615686274509804, 1),
	[5] = Color(1, 0.8313725490196079, 0.3137254901960784, 1)
}
slot0_0.Rarity_To_Light_Color_2 = {
	[2] = Color(0.6235294117647059, 0.6549019607843137, 0.7411764705882353, 1),
	[3] = Color(0.34901960784313724, 0.5294117647058824, 0.996078431372549, 1),
	[4] = Color(0.9058823529411765, 0.615686274509804, 0.996078431372549, 1),
	[5] = Color(0.996078431372549, 0.8705882352941177, 0.3215686274509804, 1)
}

return slot0_0
