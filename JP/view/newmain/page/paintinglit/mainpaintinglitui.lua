slot0 = class("MainPaintingLitUI")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._parent = slot1
	slot0._event = slot2
	slot0._partBtnMaxNum = 3
end

slot0.SetShip = function(slot0, slot1)
	local slot2
	slot0._ship = slot1
	slot0._paintingName = slot1:getPainting()
	slot0._shipId = slot1.id
	slot0._skinId = slot1:getSkinId()
	slot0._uiName = nil
	slot2 = SpinePaintingConst.painting_lit_data[slot0._paintingName]
	slot2 = slot2 and SpinePaintingConst.painting_lit_data[slot0._paintingName].lit_ui

	if slot2 and slot2 ~= "" then
		slot0._uiName = slot2
	else
		slot0._uiName = "mainpaintinglitui"
	end

	slot0._partNum = SpinePaintingConst.painting_lit_data[slot0._paintingName] and SpinePaintingConst.painting_lit_data[slot0._paintingName].part_num

	if not slot0._partNum or slot0._partNum == "" then
		slot0._partNum = {}
	end

	slot0:loadLitUI()
end

slot0.loadLitUI = function(slot0_1)
	local slot1
	if slot0_1._loading then
		return
	end

	if slot0_1._litUI then
		return
	end

	slot0_1._loading = true
	slot1 = PoolMgr.GetInstance()

	slot1:GetUI(slot0_1._uiName, true, function (slot0)
		if slot0_1._isDispose then
			PoolMgr.GetInstance():ReturnUI(slot0_1._uiName, slot0)

			return
		end

		setParent(tf(slot0), slot0_1._parent)
		slot0_1:initLitUI(tf(slot0))

		slot0_1._loading = false

		if slot0_1._flushOnLoaded then
			slot0_1:Flush()
			slot0_1:Update()

			slot0_1._flushOnLoaded = false
		end

		slot0_1:SetVisible(false)
	end)
end

slot0.initLitUI = function(slot0_1, slot1)
	local slot5
	slot0_1._tf = slot1
	slot0_1._litUI = findTF(slot1, "ad")
	slot0_1._partBtnsTf = findTF(slot0_1._litUI, "part_btns")
	slot0_1._btnResetTf = findTF(slot0_1._litUI, "btn_reset")
	slot0_1._btnRemindTf = findTF(slot0_1._litUI, "btn_remind")
	slot0_1._sliderTf = findTF(slot0_1._litUI, "slider")
	slot0_1._sliderShowTf = findTF(slot0_1._litUI, "slider_show")
	slot0_1._fillMask = findTF(slot0_1._litUI, "slider_show/mask")

	if slot0_1._fillMask then
		slot0_1._fillImg = GetComponent(slot0_1._fillMask, typeof(Image))
	end

	slot0_1._fillMaskR = findTF(slot0_1._litUI, "slider_show/mask_r")

	if slot0_1._fillMaskR then
		slot0_1._fillImageR = GetComponent(slot0_1._fillMaskR, typeof(Image))
	end

	slot0_1._fillBarAnimator = GetComponent(findTF(slot0_1._litUI, "slider_show/bar"), typeof(Animator))
	slot0_1._fillBarAnimatorName = slot0_1._fillBarAnimator.runtimeAnimatorController.animationClips[0].name
	slot0_1._slider = findTF(slot0_1._litUI, "slider")

	setSlider(slot0_1._slider, 0, 1, SpinePaintingConst.painting_lit_value)
	onSlider(slot0_1._event, findTF(slot0_1._litUI, "slider"), function (slot0)
		slot0_1:onSliderValueUpdate(slot0)
	end)

	slot5 = function()
		slot0_1:ClickResetBtn()
	end

	onButton(slot0_1._event, findTF(slot0_1._litUI, "btn_reset"), slot5)

	for slot5 = 1, slot0_1._partBtnMaxNum do
		local slot6_1
		slot6_1 = slot5

		if slot6_1 <= #slot0_1._partNum then
			setActive(findTF(slot0_1._litUI, "part_btns/" .. slot6_1), true)
			onButton(slot0_1._event, findTF(slot0_1._litUI, "part_btns/" .. slot6_1), function ()
				if slot6_1 <= #slot0_1._partNum then
					SpinePaintingConst.painting_lit_value = slot0_1._partNum[slot6_1]

					SpinePaintingDrag.SetPaintingLite(slot0_1._paintingName, slot0_1._shipId, SpinePaintingConst.painting_lit_value)

					slot0_1._selectPart = slot6_1

					slot0_1:Update()
				end
			end)
		else
			setActive(findTF(slot0_1._litUI, "part_btns/" .. slot6_1), false)
		end
	end
end

slot0.ClickResetBtn = function(slot0)
	if slot0._partNum and #slot0._partNum > 0 then
		triggerButton(findTF(slot0._litUI, "part_btns/" .. 1))
	else
		SpinePaintingConst.painting_lit_value = 0.5
		slot0._selectPart = 0

		SpinePaintingDrag.SetPaintingLite(slot0._paintingName, slot0._shipId, SpinePaintingConst.painting_lit_value)
		setSlider(slot0._slider, 0, 1, SpinePaintingConst.painting_lit_value)
		slot0:Update()
	end
end

slot0.onSliderValueUpdate = function(slot0_1, slot1)
	local slot3
	LeanTween.cancel(go(slot0_1._slider))

	slot0_1._selectPart = 0
	slot3 = LeanTween.value(go(slot0_1._slider), SpinePaintingConst.painting_lit_value, slot1, 0.3)

	slot3:setOnUpdate(System.Action_float(function (slot0)
		SpinePaintingConst.painting_lit_value = slot0

		SpinePaintingDrag.SetPaintingLite(slot0_1._paintingName, slot0_1._shipId, slot0)
		slot0_1:Update()
	end))
end

slot0.Flush = function(slot0)
	if slot0._litUI then
		slot0._selectPart = 0
	else
		slot0._flushOnLoaded = true
	end
end

slot0.SetVisible = function(slot0, slot1)
	if not slot0._tf then
		return
	end

	setActive(slot0._tf, slot1)
	LeanTween.cancel(go(slot0._slider))

	if slot1 then
		slot0:Update()
	end
end

slot0.Update = function(slot0)
	if slot0._litUI then
		slot0:UpdateLit()
	end
end

slot0.UpdateLit = function(slot0)
	slot0:updateFillAmountBar()
	slot0:updateFillImage()
	slot0:updateFillImageR()
	slot0:updateSelectPartBtn()
	slot0:updateUIPosition()
end

slot0.updateSelectPartBtn = function(slot0)
	for slot4 = 1, #slot0._partNum do
		setActive(findTF(slot0._litUI, "part_btns/" .. slot4 .. "/text_on"), slot0._selectPart == slot4)
		setActive(findTF(slot0._litUI, "part_btns/" .. slot4 .. "/text_off"), slot0._selectPart ~= slot4)
		setActive(findTF(slot0._litUI, "part_btns/" .. slot4 .. "/bg/on"), slot0._selectPart == slot4)
	end
end

slot0.updateUIPosition = function(slot0)
	slot3 = nil
	slot0._litUI.anchoredPosition = slot0._parent:InverseTransformPoint(GameObject.Find("UICamera"):GetComponent(typeof(Camera)):ScreenToWorldPoint((getProxy(SettingsProxy):GetMainSceneThemeStyle() ~= NewMainScene.THEME_MELLOW or Vector2(Screen.width / 2, Screen.height / 2)) and Vector2(Screen.width / 2 - 700, Screen.height / 2)))
end

slot0.updateFillAmountBar = function(slot0)
	slot0._fillBarAnimator:Play(slot0._fillBarAnimatorName, -1, math.clamp(SpinePaintingConst.painting_lit_value, 0, 1))
end

slot0.updateFillImage = function(slot0)
	if slot0._fillImg then
		slot0._fillImg.fillAmount = math.clamp(SpinePaintingConst.painting_lit_value, 0, 1)
	end
end

slot0.updateFillImageR = function(slot0)
	if slot0._fillImageR then
		slot0._fillImageR.fillAmount = math.clamp(1 - SpinePaintingConst.painting_lit_value, 0, 1)
	end
end

slot0.GetSkinId = function(slot0)
	return slot0._skinId
end

slot0.Dispose = function(slot0)
	if slot0._slider and LeanTween.isTweening(slot0._slider) then
		LeanTween.cancel(go(slot0._slider))
	end

	if slot0._litUI then
		PoolMgr.GetInstance():ReturnUI(slot0._uiName, slot0._tf)

		slot0._litUI = nil
		slot0._uiName = nil
	end

	slot0._ship = nil
	slot0._isDispose = true
end

return slot0
