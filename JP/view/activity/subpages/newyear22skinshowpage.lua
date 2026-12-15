local slot0, slot1_0
slot0 = class("NewYear22SkinShowPage", import("...base.BaseActivityPage"))
slot1_0 = {
	{
		id = 403101,
		name = "Y22_adaerbote"
	},
	{
		id = 499061,
		name = "Y22_aogusite"
	},
	{
		id = 399051,
		name = "Y22_bailong"
	},
	{
		id = 405011,
		name = "Y22_bisimai"
	},
	{
		id = 108021,
		name = "Y22_daqinghuayu"
	},
	{
		id = 205091,
		name = "Y22_hao"
	},
	{
		id = 402041,
		name = "Y22_laibixi"
	},
	{
		id = 302211,
		name = "Y22_lei"
	},
	{
		id = 402061,
		name = "Y22_magedebao"
	},
	{
		id = 699011,
		name = "Y22_makeboluo"
	},
	{
		id = 202071,
		name = "Y22_nananpudun"
	},
	{
		id = 303141,
		name = "Y22_niaohai"
	},
	{
		id = 202291,
		name = "Y22_peineiluopo"
	},
	{
		id = 408021,
		name = "Y22_U47"
	},
	{
		id = 408121,
		name = "Y22_U1206"
	},
	{
		id = 405031,
		name = "Y22_wuerlixi"
	},
	{
		id = 401461,
		name = "Y22_Z46"
	},
	{
		id = 406021,
		name = "Y22_yibei"
	},
	{
		id = 201331,
		name = "Y22_yikaluosi"
	},
	{
		id = 205011,
		name = "Y22_yilishabai"
	}
}

slot0.OnInit = function(slot0)
	slot0:findUI()
	slot0:initData()
end

slot0.findUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.paintBackTF = slot1:Find("Paints/PaintBack")
	slot1 = slot0_1._tf
	slot0_1.paintFrontTF = slot1:Find("Paints/PaintFront")
	slot1 = slot0_1._tf
	slot0_1.skinShopBtn = slot1:Find("BtnShop")
	slot1 = slot0_1._tf
	slot0_1.goBtn = slot1:Find("BtnGO")

	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.NEWYEAR_BACKHILL_2022)
	end, SFX_PANEL)
end

slot0.initData = function(slot0)
	slot0.paintCount = 20
	slot0.curPaintIndex = 1
	slot0.paintSwitchTime = 1
	slot0.paintStaticTime = 3.5
	slot0.paintStaticCountValue = 0
	slot0.paintPathPrefix = "NewYear22SkinShowPage/"
end

slot0.switchNextPaint = function(slot0_1)
	local slot1, slot3, slot8, slot2_1, slot5_1, slot6_1, slot7_1
	slot1 = slot0_1.frameTimer

	slot1:Stop()

	slot2_1 = slot0_1.curPaintIndex % slot0_1.paintCount + 1
	slot3 = slot1_0[slot2_1].name
	slot5_1 = pg.ship_data_statistics[slot1_0[slot2_1].id].name

	setImageSprite(slot0_1.paintBackTF, LoadSprite(slot0_1.paintPathPrefix .. slot3, slot3))
	setText(findTF(slot0_1.paintBackTF, "txt"), slot5_1)
	setText(findTF(slot0_1.paintBackTF, "outlineTxt"), slot5_1)

	slot6_1 = GetComponent(slot0_1.paintFrontTF, typeof(CanvasGroup))
	slot7_1 = GetComponent(slot0_1.paintBackTF, typeof(CanvasGroup))
	slot8 = LeanTween.value(go(slot0_1.paintFrontTF), 1, 0, slot0_1.paintSwitchTime)
	slot8 = slot8:setOnUpdate(System.Action_float(function (slot0)
		slot6_1.alpha = slot0
		slot7_1.alpha = 1 - slot0
	end))

	slot8:setOnComplete(System.Action(function ()
		setImageFromImage(slot0_1.paintFrontTF, slot0_1.paintBackTF)

		slot6_1.alpha = 1
		slot7_1.alpha = 0

		setText(findTF(slot0_1.paintFrontTF, "txt"), slot5_1)
		setText(findTF(slot0_1.paintFrontTF, "outlineTxt"), slot5_1)

		slot0_1.curPaintIndex = slot2_1

		slot0_1.frameTimer:Start()
	end))
end

slot0.OnFirstFlush = function(slot0)
	slot0:initPaint()
	slot0:initTimer()
end

slot0.initPaint = function(slot0)
	local slot1, slot2, slot3, slot4, slot6
	slot1 = slot0.curPaintIndex
	slot2 = (slot1 - 1) % slot0.paintCount + 1
	slot3 = pg.ship_data_statistics[slot1_0[slot2].id].name
	slot4 = slot1_0[slot1].name

	setImageSprite(slot0.paintFrontTF, LoadSprite(slot0.paintPathPrefix .. slot4, slot4))
	setText(findTF(slot0.paintFrontTF, "txt"), slot3)
	setText(findTF(slot0.paintFrontTF, "outlineTxt"), slot3)

	slot6 = pg.ship_data_statistics[slot1_0[slot2].id].name
	slot4 = slot1_0[slot2].name

	setImageSprite(slot0.paintBackTF, LoadSprite(slot0.paintPathPrefix .. slot4, slot4))
	setText(findTF(slot0.paintBackTF, "txt"), slot6)
	setText(findTF(slot0.paintBackTF, "outlineTxt"), slot6)
end

slot0.initTimer = function(slot0_1)
	local slot1_1
	slot1_1 = 0.016666666666666666
	slot0_1.paintStaticCountValue = 0
	slot0_1.frameTimer = Timer.New(function ()
		slot0_1.paintStaticCountValue = slot0_1.paintStaticCountValue + slot1_1

		if slot0_1.paintStaticTime <= slot0_1.paintStaticCountValue then
			slot0_1.paintStaticCountValue = 0

			slot0_1:switchNextPaint()
		end
	end, slot1_1, -1, false)

	slot0_1.frameTimer:Start()
end

slot0.OnDestroy = function(slot0)
	if slot0.frameTimer then
		slot0.frameTimer:Stop()

		slot0.frameTimer = nil
	end
end

return slot0
