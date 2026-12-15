local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("FiveAnniversaryPage", import("...base.BaseActivityPage"))
slot1_0 = 42
slot2_0 = {}
slot3_0 = 3.5
slot4_0 = 1
slot5_0 = 6
slot6_0 = SCENE.BACKHILL_CAMPUSFESTIVAL_2022

slot0.OnInit = function(slot0)
	local slot1
	slot0.hideIndex = {}
	slot0.scrollAble = false
	slot1 = findTF(slot0._tf, "BtnList")

	if PLATFORM_CODE == PLATFORM_CH then
		slot2_0 = {
			2,
			3,
			5,
			8
		}
	elseif PLATFORM_CODE == PLATFORM_CHT then
		slot2_0 = {
			1,
			2,
			3,
			4,
			5,
			6,
			7,
			8,
			9,
			10,
			11
		}
	else
		slot2_0 = {
			1,
			2,
			3,
			4,
			5,
			6,
			7,
			8,
			9,
			10
		}
	end

	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_CHT then
		slot0.hideIndex = {}
		slot0.scrollAble = true
		slot1.anchoredPosition = Vector2(-11, -20)
		slot1.sizeDelta = Vector2(1437, 90)
	elseif PLATFORM_CODE == PLATFORM_US then
		slot0.hideIndex = {
			1,
			2,
			5,
			6
		}
		slot0.scrollAble = false
		slot1.anchoredPosition = Vector2(678, -20)
		slot1.sizeDelta = Vector2(1186, 90)
	else
		slot0.hideIndex = {
			5,
			6
		}
		slot0.scrollAble = false
		slot1.anchoredPosition = Vector2(115, -20)
		slot1.sizeDelta = Vector2(1186, 90)
	end

	slot0:findUI()
	slot0:initData()
end

slot0.findUI = function(slot0)
	local slot1
	slot0.paintBackTF = slot0._tf:Find("Paints/PaintBack")
	slot0.paintFrontTF = slot0._tf:Find("Paints/PaintFront")
	slot0.skinShopBtn = slot0._tf:Find("BtnShop")
	slot0.btnContainer = slot0._tf:Find("BtnList/Viewport/Content")
	slot1 = slot0.btnContainer.childCount / 3
	slot0.btnList1 = {}

	for slot5 = 0, slot1 - 1 do
		slot0.btnList1[slot5 + 1] = slot0.btnContainer:GetChild(slot5)
	end

	slot0.btnList2 = {}

	for slot5 = slot1, 2 * slot1 - 1 do
		slot0.btnList2[#slot0.btnList2 + 1] = slot0.btnContainer:GetChild(slot5)
	end

	slot0.btnList3 = {}

	for slot5 = slot1 * 2, 3 * slot1 - 1 do
		slot0.btnList3[#slot0.btnList3 + 1] = slot0.btnContainer:GetChild(slot5)
	end

	for slot5 = 1, slot1 * 3 do
		if table.contains(slot0.hideIndex, (slot5 - 1) % slot5_0 + 1) or not slot0.scrollAble and slot5_0 < slot5 then
			setActive(slot0.btnContainer:GetChild(slot5 - 1), false)
		end
	end

	slot0.gridLayoutGroupCom = GetComponent(slot0.btnContainer, "GridLayoutGroup")
end

slot0.initData = function(slot0)
	slot0.paintCount = #slot2_0
	slot0.curPaintIndex = 1
	slot0.paintSwitchTime = slot4_0
	slot0.paintStaticTime = slot3_0
	slot0.paintStaticCountValue = 0
	slot0.paintPathPrefix = "clutter/"
	slot0.paintNamePrefix = "fivea"
	slot0.btnCount = slot0.btnContainer.childCount / 3
	slot0.btnSpeed = 50
	slot0.btnSizeX = slot0.gridLayoutGroupCom.cellSize.x
	slot0.btnMarginX = slot0.gridLayoutGroupCom.spacing.x
	slot0.moveLength = (slot0.btnCount - #slot0.hideIndex) * (slot0.btnSizeX + slot0.btnMarginX)
	slot0.startAnchoredPosX = slot0.btnContainer.anchoredPosition.x
end

slot0.switchNextPaint = function(slot0_1)
	local slot1, slot3, slot5, slot2_1
	slot1 = slot0_1.frameTimer

	slot1:Stop()

	slot2_1 = slot0_1.curPaintIndex % slot0_1.paintCount + 1
	slot3 = slot0_1.paintNamePrefix .. slot2_0[slot2_1]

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

slot0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:initPaint()
	slot0_1:initBtnList(slot0_1.btnList1)
	slot0_1:initBtnList(slot0_1.btnList2)
	slot0_1:initBtnList(slot0_1.btnList3)
	slot0_1:initTimer()
end

slot0.initPaint = function(slot0)
	local slot2, slot3
	slot2 = (slot0.curPaintIndex - 1) % slot0.paintCount + 1
	slot3 = slot0.paintNamePrefix .. slot2_0[slot2]

	setImageSprite(slot0.paintFrontTF, LoadSprite(slot0.paintPathPrefix .. slot3, slot3))

	slot3 = slot0.paintNamePrefix .. slot2_0[slot2]

	setImageSprite(slot0.paintBackTF, LoadSprite(slot0.paintPathPrefix .. slot3, slot3))
end

slot0.initBtnList = function(slot0, slot1)
	for slot5 = 1, #slot1 do
		slot0:initBtnEvent(slot1[slot5], slot5)
	end
end

slot0.initBtnEvent = function(slot0_1, slot1, slot2)
	if slot2 == 1 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.GO_PRAY_POOL)
		end, SFX_PANEL)
	elseif slot2 == 2 then
		onButton(slot0_1, slot1, function ()
			if PLATFORM_CODE == PLATFORM_CHT then
				slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, 41327)
			else
				slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, ActivityConst.ACTIVITY_TYPE_RETURN_AWARD_ID5)
			end
		end, SFX_PANEL)
	elseif slot2 == 3 then
		onButton(slot0_1, slot1, function ()
			if PLATFORM_CODE == PLATFORM_CHT then
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SIXTH_ANNIVERSARY_JP)
			else
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, slot6_0)
			end
		end, SFX_PANEL)
	elseif slot2 == 4 then
		onButton(slot0_1, slot1, function ()
			if PLATFORM_CODE == PLATFORM_CHT then
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SIXTH_ANNIVERSARY_JP_DARK)
			else
				slot0_1:emit(ActivityMediator.GO_MINI_GAME, slot1_0)
			end
		end, SFX_PANEL)
	elseif slot2 == 5 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SUMMARY)
		end, SFX_PANEL)
	elseif slot2 == 6 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		end, SFX_PANEL)
	end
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

	if slot0_1.scrollAble then
		slot0_1.frameTimer2 = Timer.New(function ()
			local slot0
			slot0 = slot0_1.btnContainer.anchoredPosition.x - slot0_1.btnSpeed * slot1_1

			if slot0_1.moveLength <= slot0_1.startAnchoredPosX - slot0 then
				slot0 = slot0_1.btnContainer.anchoredPosition.x + slot0_1.moveLength
			end

			slot0_1.btnContainer.anchoredPosition = Vector3(slot0, 0, 0)
		end, slot1_1, -1, false)

		slot0_1.frameTimer2:Start()
	end
end

slot0.OnDestroy = function(slot0)
	if slot0.frameTimer then
		slot0.frameTimer:Stop()

		slot0.frameTimer = nil
	end

	if slot0.frameTimer2 then
		slot0.frameTimer2:Stop()

		slot0.frameTimer2 = nil
	end
end

return slot0
