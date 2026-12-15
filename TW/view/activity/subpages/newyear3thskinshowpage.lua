slot0 = class("NewYear3thSkinShowPage", import("...base.BaseActivityPage"))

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
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SPRING_FESTIVAL_BACKHILL_2022)
	end, SFX_PANEL)
end

slot0.initData = function(slot0)
	slot0.paintCount = 20
	slot0.curPaintIndex = 1
	slot0.paintSwitchTime = 1
	slot0.paintStaticTime = 3.5
	slot0.paintStaticCountValue = 0
	slot0.paintPathPrefix = "newyear3thskinshowpage/"
	slot0.paintNamePrefix = "NewYearSkin"
end

slot0.switchNextPaint = function(slot0_1)
	local slot1, slot3, slot5, slot2_1
	slot1 = slot0_1.frameTimer

	slot1:Stop()

	slot2_1 = slot0_1.curPaintIndex % slot0_1.paintCount + 1
	slot3 = slot0_1.paintNamePrefix .. slot2_1

	setImageSprite(slot0_1.paintBackTF, LoadSprite(slot0_1.paintPathPrefix .. slot3, slot3))

	slot5 = LeanTween.value(go(slot0_1.paintFrontTF), 1, 0, slot0_1.paintSwitchTime)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		setImageAlpha(slot0_1.paintFrontTF, slot0)
		setImageAlpha(slot0_1.paintBackTF, 1 - slot0)
	end))

	slot5:setOnComplete(System.Action(function ()
		setImageFromImage(slot0_1.paintFrontTF, slot0_1.paintBackTF)
		setImageAlpha(slot0_1.paintFrontTF, 1)
		setImageAlpha(slot0_1.paintBackTF, 0)

		slot0_1.curPaintIndex = slot2_1

		slot0_1.frameTimer:Start()
	end))
end

slot0.OnFirstFlush = function(slot0)
	slot0:initPaint()
	slot0:initTimer()
end

slot0.initPaint = function(slot0)
	slot1 = slot0.curPaintIndex
	slot3 = slot0.paintNamePrefix .. slot1

	setImageSprite(slot0.paintFrontTF, LoadSprite(slot0.paintPathPrefix .. slot3, slot3))

	slot3 = slot0.paintNamePrefix .. (slot1 - 1) % slot0.paintCount + 1

	setImageSprite(slot0.paintBackTF, LoadSprite(slot0.paintPathPrefix .. slot3, slot3))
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
