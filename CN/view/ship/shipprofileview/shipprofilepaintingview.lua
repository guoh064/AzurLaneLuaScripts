slot0 = class("ShipProfilePaintingView")

slot0.Ctor = function(slot0, slot1, slot2, slot3)
	pg.DelegateInfo.New(slot0)

	slot0.prefab = slot1
	slot0.painting = slot2
	slot0.cg = slot0.painting:GetComponent("CanvasGroup")
	slot0.bg = slot0.prefab:Find("bg")
	slot0.bgBtn = slot0.bg:GetComponent("Button")
	slot0.recorder = {}
	slot0.hideObjList = {}
	slot0.isPreview = false
	slot0.zoomDelegate = GetOrAddComponent(slot0.bg, "MultiTouchZoom")
	slot0.zoomDelegate.enabled = false
	slot0.dragTrigger = GetOrAddComponent(slot0.bg, "EventTriggerListener")

	slot0:SetHideObject()

	slot0.isBanRotate = slot3
end

slot0.SetHideObject = function(slot0)
	local slot2, slot3
	slot1 = slot0.prefab.childCount
	slot2 = 0

	while slot1 > slot2 do
		slot3 = slot0.prefab:GetChild(slot2)

		if slot3.gameObject.activeSelf and slot3 ~= slot0.painting and slot3 ~= slot0.bg then
			slot0.hideObjList[#slot0.hideObjList + 1] = slot3
		end

		slot2 = slot2 + 1
	end
end

slot0.setBGCallback = function(slot0, slot1)
	slot0.bgCallback = slot1
end

slot0.Start = function(slot0_1)
	local slot1
	slot0_1.cg.blocksRaycasts = false

	slot0_1:EnableObjects(false)
	slot0_1:RecodObjectInfo()

	slot1 = LeanTween.moveX(slot0_1.painting, 0, 0.3)
	slot1 = slot1:setEase(LeanTweenType.easeInOutSine)

	slot1:setOnComplete(System.Action(function ()
		slot0_1:TweenObjects()
	end))

	slot0_1.isPreview = true
end

slot0.EnableObjects = function(slot0, slot1_1)
	_.each(slot0.hideObjList, function (slot0)
		setActive(slot0, slot1_1)
	end)
end

slot0.TweenObjects = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	if not slot0_1.isBanRotate then
		openPortrait(slot0_1.prefab)
	end

	slot1_1 = true
	slot0_1.exitFlag = false
	slot2_1, slot3_1 = nil
	slot4 = slot0_1.zoomDelegate

	slot4:SetZoomTarget(slot0_1.painting)

	slot0_1.zoomDelegate.enabled = true
	slot4 = slot0_1.dragTrigger
	slot4.enabled = true

	slot4:AddPointDownFunc(function (slot0)
		if Input.touchCount == 1 or IsUnityEditor then
			slot0_1.exitFlag = true
			slot1_1 = true
		elseif Input.touchCount >= 2 then
			slot1_1 = false
			slot0_1.exitFlag = false
		end
	end)
	slot4:AddPointUpFunc(function (slot0)
		if Input.touchCount <= 2 then
			slot1_1 = true
		end
	end)
	slot4:AddBeginDragFunc(function (slot0, slot1)
		slot0_1.exitFlag = false
		slot2_1 = slot1.position.x * slot0_1.recorder.widthRate - slot0_1.recorder.halfWidth - tf(slot0_1.painting).localPosition.x
		slot3_1 = slot1.position.y * slot0_1.recorder.heightRate - slot0_1.recorder.halfHeight - tf(slot0_1.painting).localPosition.y
	end)
	slot4:AddDragFunc(function (slot0, slot1)
		local slot2
		if slot1_1 then
			slot2 = tf(slot0_1.painting).localPosition
			tf(slot0_1.painting).localPosition = Vector3(slot1.position.x * slot0_1.recorder.widthRate - slot0_1.recorder.halfWidth - slot2_1 - 150, slot1.position.y * slot0_1.recorder.heightRate - slot0_1.recorder.halfHeight - slot3_1, -22)
		end
	end)

	slot0_1.bgBtn.enabled = true

	onButton(slot0_1, slot0_1.bg, function ()
		if slot0_1.bgCallback then
			if slot0_1.exitFlag then
				slot0_1.bgCallback()
			end
		else
			slot0_1:Finish()
		end
	end, SFX_CANCEL)
end

slot0.RecodObjectInfo = function(slot0)
	slot0.recorder.srcPosX = slot0.painting.anchoredPosition.x
	slot0.recorder.srcPosY = slot0.painting.anchoredPosition.y
	slot0.recorder.srcWidth = slot0.painting.rect.width
	slot0.recorder.srcHeight = slot0.painting.rect.height
	slot0.recorder.widthRate = slot0.prefab.rect.width / UnityEngine.Screen.width
	slot0.recorder.heightRate = slot0.prefab.rect.height / UnityEngine.Screen.height
	slot0.recorder.halfWidth = slot0.recorder.srcWidth / 2
	slot0.recorder.halfHeight = slot0.recorder.srcHeight / 2
end

slot0.Finish = function(slot0, slot1)
	if not slot1 and not slot0.exitFlag then
		return
	end

	slot0.dragTrigger.enabled = false
	slot0.zoomDelegate.enabled = false

	_.each(slot0.hideObjList, function (slot0)
		setActive(slot0, true)
	end)

	if not slot0.isBanRotate then
		closePortrait(slot0.prefab)
	end

	slot0:EnableObjects(true)

	slot0.painting.localScale = Vector3(1, 1, 1)

	setAnchoredPosition(slot0.painting, {
		x = slot0.recorder.srcPosX,
		y = slot0.recorder.srcPosY
	})

	slot0.bgBtn.enabled = false
	slot0.cg.blocksRaycasts = true
	slot0.isPreview = false
	slot0.exitFlag = false
	slot0.recorder = {}
end

slot0.Dispose = function(slot0)
	if slot0.isPreview then
		slot0:Finish(true)
	end

	if slot0.dragTrigger then
		ClearEventTrigger(slot0.dragTrigger)

		slot0.dragTrigger = nil
	end

	slot0.exitFlag = nil
	slot0.recorder = nil
	slot0.isPreview = nil

	pg.DelegateInfo.Dispose(slot0)
end

return slot0
