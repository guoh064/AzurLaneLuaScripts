local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0 = class("Spring23AnniversaryPage", import("...base.BaseActivityPage"))
slot1_0 = 42
slot2_0 = {}
slot3_0 = 3.5
slot4_0 = 1
slot5_0 = 6
slot6_0 = SCENE.NEWYEAR_BACKHILL_2023
slot7_0 = "spring23a"

slot0.OnInit = function(slot0)
	local slot1
	slot0.hideIndex = {}
	slot0.scrollAble = false
	slot1 = findTF(slot0._tf, "BtnList")

	setActive(slot1, false)

	if PLATFORM_CODE == PLATFORM_CH then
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
			11,
			12,
			13,
			14,
			15,
			16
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
			11,
			12,
			13,
			14,
			15,
			16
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
			10,
			11,
			12,
			13,
			14,
			15,
			16
		}
	end

	if PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_CHT then
		slot0.hideIndex = {}
		slot0.scrollAble = true
		slot1.anchoredPosition = Vector2(-11, -20)
		slot1.sizeDelta = Vector2(1437, 90)
	elseif PLATFORM_CODE == PLATFORM_US then
		slot0.hideIndex = {}
		slot0.scrollAble = false
		slot1.anchoredPosition = Vector2(678, -20)
		slot1.sizeDelta = Vector2(1186, 90)
	else
		slot0.hideIndex = {}
		slot0.scrollAble = false
		slot1.anchoredPosition = Vector2(115, -20)
		slot1.sizeDelta = Vector2(1186, 90)
	end

	slot0:findUI()
end

slot0.findUI = function(slot0)
	local slot1
	slot0.paintBackTF = slot0._tf:Find("Paints/PaintBack")
	slot0.paintFrontTF = slot0._tf:Find("Paints/PaintFront")
	slot0.skinShopBtn = slot0._tf:Find("BtnShop")
	slot0.btnGo = slot0._tf:Find("BtnGo")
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
	local slot1, slot6, slot7, slot8, slot10, slot11
	slot0.displayDatas = slot0.activity:getConfig("config_client").display_link
	slot1 = {}

	if slot0.displayDatas and #slot0.displayDatas then
		for slot5 = 1, #slot0.displayDatas do
			slot6 = slot0.displayDatas[slot5]
			slot7 = slot6[1]
			slot8 = slot6[2]

			if slot8 and slot8 ~= 0 then
				slot10, slot11 = pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot8).time)

				if not slot10 then
					table.insert(slot1, slot7)
				end
			end
		end
	end

	if slot1 and #slot1 > 0 then
		for slot5 = #slot2_0, 1, -1 do
			if table.contains(slot1, slot2_0[slot5]) then
				table.remove(slot2_0, slot5)
			end
		end
	end

	slot0.paintCount = #slot2_0
	slot0.curPaintIndex = math.random(1, #slot2_0)
	slot0.paintSwitchTime = slot4_0
	slot0.paintStaticTime = slot3_0
	slot0.paintStaticCountValue = 0
	slot0.paintPathPrefix = "clutter/"
	slot0.paintNamePrefix = slot7_0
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
	slot0_1:initData()
	onButton(slot0_1, slot0_1.skinShopBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SPRING_FESTIVAL_BACKHILL_2023)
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
			slot0_1:emit(ActivityMediator.SELECT_ACTIVITY, ActivityConst.ACTIVITY_TYPE_RETURN_AWARD_ID5)
		end, SFX_PANEL)
	elseif slot2 == 3 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, slot6_0)
		end, SFX_PANEL)
	elseif slot2 == 4 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.GO_MINI_GAME, slot1_0)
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
	if LeanTween.isTweening(go(slot0.paintFrontTF)) then
		LeanTween.cancel(go(slot0.paintFrontTF))
	end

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
