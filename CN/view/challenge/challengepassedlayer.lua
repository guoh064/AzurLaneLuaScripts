local slot0_0
slot0_0 = class("ChallengePassedLayer", import("..base.BaseUI"))
slot0_0.BOSS_NUM = 5
slot0_0.GROW_TIME = 0.55

slot0_0.getUIName = function(slot0)
	return "ChallengePassedUI"
end

slot0_0.init = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1.tweenObjs = {}

	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
	slot0_1:updatePainting(slot0_1.paintingName, slot0_1.paintingTF, slot0_1.paintingShadow1, true)

	if slot0_1.paintingNamemNext then
		slot0_1:updatePainting(slot0_1.paintingNamemNext, slot0_1.paintingNextTF, slot0_1.paintingNextShadow1)
	end

	slot0_1:updateSlider(slot0_1.curIndex)
	slot0_1:moveSlider(slot0_1.curIndex)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)

	slot1 = slot0_1._tf
	slot1 = slot1:GetComponent("DftAniEvent")

	slot1:SetEndEvent(function (slot0)
		slot0_1:emit(slot0_0.ON_CLOSE)
	end)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	LeanTween.cancel(go(slot0.slider))

	for slot4, slot5 in ipairs(slot0.tweenObjs) do
		LeanTween.cancel(slot5)
	end

	slot0.tweenObjs = {}
end

slot0_0.onBackPressed = function(slot0)
	triggerButton(slot0._tf)
end

slot0_0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.paintingTF = slot0._tf:Find("Painting")
	slot0.paintingShadow1 = slot0._tf:Find("Painting/PaintingShadow1")
	slot0.paintingNextTF = slot0._tf:Find("PaintingNext")
	slot0.paintingNextShadow1 = slot0._tf:Find("PaintingNext/PaintingShadow1")
	slot0.material1 = slot0._tf:Find("material1"):GetComponent(typeof(Image)).material
	slot0.slider = slot0._tf:Find("Slider")
	slot0.squareContainer = slot0.slider:Find("SquareList")
	slot0.squareTpl = slot0.slider:Find("Squre")
	slot0.squareList = UIItemList.New(slot0.squareContainer, slot0.squareTpl)
	slot0.sliderSC = GetComponent(slot0.slider, typeof(Slider))
end

slot0_0.initData = function(slot0)
	local slot1, slot2, slot3, slot4, slot6
	slot1 = slot0.contextData.mode
	slot2 = getProxy(ChallengeProxy):getUserChallengeInfo(slot1)
	slot0.curIndex = slot2:getLevel()
	slot3 = slot0.curIndex % ChallengeConst.BOSS_NUM

	if slot3 == 0 then
		slot3 = ChallengeConst.BOSS_NUM
	end

	slot4 = slot2:getDungeonIDList()
	slot5 = slot4[slot3]
	slot6 = 0

	if slot1 == ChallengeProxy.MODE_CASUAL then
		if slot3 ~= ChallengeConst.BOSS_NUM then
			slot6 = slot4[slot3 + 1]
		end
	else
		slot6 = (slot3 ~= ChallengeConst.BOSS_NUM or slot2:getNextInfiniteDungeonIDList()[1]) and slot4[slot3 + 1]
	end

	slot0.paintingName = pg.expedition_challenge_template[slot5].char_icon[1]

	if slot6 ~= 0 then
		slot0.paintingNamemNext = pg.expedition_challenge_template[slot6].char_icon[1]
	end
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		LeanTween.cancel(go(slot0_1.slider))
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
end

slot0_0.updatePainting = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7
	slot5 = function(slot0_2)
		slot0_2.material:SetFloat("_LineGray", 0.3)
		slot0_2.material:SetFloat("_TearDistance", 0)
		LeanTween.cancel(slot0_2.gameObject)
		table.insert(slot0_1.tweenObjs, slot0_2.gameObject)
		LeanTween.value(slot0_2.gameObject, 0, 2, 2):setLoopClamp():setOnUpdate(System.Action_float(function (slot0)
			if slot0 >= 1.2 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 1.1 then
				slot0_2.material:SetFloat("_LineGray", 0.45)
			elseif slot0 >= 1.03 then
				slot0_2.material:SetFloat("_TearDistance", 0)
			elseif slot0 >= 1 then
				slot0_2.material:SetFloat("_TearDistance", 0.3)
			elseif slot0 >= 0.35 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.3 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			elseif slot0 >= 0.25 then
				slot0_2.material:SetFloat("_LineGray", 0.3)
			elseif slot0 >= 0.2 then
				slot0_2.material:SetFloat("_LineGray", 0.4)
			end
		end))
	end

	slot0_1._loader:GetPaintingPrefab({
		slot2,
		slot1,
		"chuanwu"
	}, false, nil)

	slot6 = slot2:Find("fitter"):GetChild(0)

	if slot6 then
		slot7 = GetComponent(slot6, "MeshImage")

		if slot4 then
			slot7.material = slot0_1.material1

			slot7.material:SetFloat("_LineDensity", 7)
			slot5(slot7)
		end
	end

	slot0_1._loader:GetPaintingPrefab({
		slot3,
		slot1,
		"chuanwu"
	}, true, nil)

	slot7 = slot3:Find("fitter"):GetChild(0)

	if slot7 then
		slot7:GetComponent("Image").color = Color.New(1, 1, 1, 0.15)
	end

	slot3.localScale = Vector3(2.2, 2.2, 1)
end

slot0_0.updateSlider = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1 or slot0.curIndex

	if ChallengeConst.BOSS_NUM < slot2_1 then
		slot2_1 = slot2_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot2_1 % ChallengeConst.BOSS_NUM
	end

	slot0.sliderSC.value = (slot2_1 - 1) * 1 / (ChallengeConst.BOSS_NUM - 1)

	slot0.squareList:make(function (slot0, slot1, slot2)
		local slot6, slot7, slot8, slot9, slot3_2, slot4_2, slot5_2
		slot3_2 = slot2:Find("UnFinished")
		slot4_2 = slot2:Find("Finished")
		slot5_2 = slot2:Find("Challengeing")
		slot6 = slot2:Find("Arrow")

		slot7 = function()
			setActive(slot4_2, true)
			setActive(slot3_2, false)
			setActive(slot5_2, false)
		end

		slot8 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, true)
			setActive(slot5_2, false)
		end

		slot9 = function()
			setActive(slot4_2, false)
			setActive(slot3_2, false)
			setActive(slot5_2, true)
		end

		if slot0 == UIItemList.EventUpdate then
			if slot1 + 1 < slot2_1 then
				setActive(slot6, false)
				slot7()
			elseif slot1 + 1 == slot2_1 then
				setActive(slot6, true)
				slot9()
			elseif slot2_1 < slot1 + 1 then
				setActive(slot6, false)
				slot8()
			end
		end
	end)
	slot0.squareList:align(ChallengeConst.BOSS_NUM)
end

slot0_0.moveSlider = function(slot0_1, slot1)
	local slot3, slot6, slot2_1
	slot2_1 = slot1 or slot0_1.curIndex

	if ChallengeConst.BOSS_NUM < slot2_1 then
		slot2_1 = slot2_1 % ChallengeConst.BOSS_NUM == 0 and ChallengeConst.BOSS_NUM or slot2_1 % ChallengeConst.BOSS_NUM
	end

	slot3 = 1 / (ChallengeConst.BOSS_NUM - 1)
	slot6 = LeanTween.value(go(slot0_1.slider), (slot2_1 - 1) * slot3, slot2_1 * slot3, slot0_0.GROW_TIME)
	slot6 = slot6:setDelay(1.4)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.sliderSC.value = slot0
	end))

	slot6:setOnComplete(System.Action(function ()
		slot0_1:updateSlider(slot2_1 + 1)
	end))
end

return slot0_0
