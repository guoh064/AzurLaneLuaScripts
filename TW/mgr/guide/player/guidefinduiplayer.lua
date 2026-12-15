local slot0_0
slot0_0 = class("GuideFindUIPlayer", import(".GuidePlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.topContainer = slot1:Find("top")
	slot0.fingerTF = slot1:Find("top/finger")
	slot0.fingerXyz = slot0.fingerTF:Find("Xyz")
	slot0.fingerAnim = slot0.fingerXyz:GetComponent(typeof(Animator))
end

slot0_0.OnExecution = function(slot0_1, slot1_1, slot2)
	seriesAsync({
		function (slot0)
			slot0_1:DuplicateNode(slot1_1, slot0)
		end
	}, slot2)
end

slot0_0.DuplicateNode = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetEventUI()

	slot0_1:ClearFingerTimer()
	slot0_1:SearchUI(slot3_1, function (slot0)
		local slot2, slot4, slot3_2
		if not slot0 and slot3_1.notfoundSkip then
			slot2_1()

			return
		end

		if not slot0 then
			pg.NewGuideMgr.GetInstance():Stop()

			return
		end

		slot2 = slot0
		slot3_2 = slot0_1.uiDuplicator:Duplicate(slot0, slot3_1.settings)

		if slot3_1.childIndex then
			slot2 = slot2:GetChild(slot3_1.childIndex)
			slot3_2 = slot3_2:GetChild(slot3_1.childIndex)
		elseif slot3_1.eventPath then
			slot2 = GameObject.Find(slot3_1.eventPath) or slot0
		end

		slot0_1.fingerTimer = Timer.New(function ()
			slot0_1:UpdateFinger(slot3_2, slot3_1)
		end, 0.05, -1)

		slot0_1.fingerTimer:Start()
		slot0_1.fingerTimer:func()

		slot4 = slot3_1.triggerData
		slot0_1.eventTrigger = GuideEventTrigger.New(slot4.type, slot3_2, slot2, slot4.arg, slot2_1)
	end)
end

slot0_0.NextOne = function(slot0)
	if slot0.eventTrigger then
		slot0.eventTrigger:Trigger()
	end
end

slot0_0.UpdateFinger = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3 = slot1.pivot - Vector2(0.5, 0.5)
	slot4 = Vector2(slot1.sizeDelta.x * slot3.x, slot1.sizeDelta.y * slot3.y)

	SetActive(slot0_1.fingerTF, not slot2.fingerPos or not slot2.fingerPos.hideFinger)

	slot5 = Vector2(slot1.sizeDelta.x / 2, -slot1.sizeDelta.y / 2) - slot4
	slot6 = slot2.scale and 1 / slot2.scale
	slot6 = slot6 or 1
	slot0_1.fingerTF.localScale = Vector3(slot6, slot6, 1)
	slot7 = slot2.fingerPos and Vector3(slot2.fingerPos.posX, slot2.fingerPos.posY, 0) or Vector3(slot5.x, slot5.y, 0)
	slot8 = Vector3(0, 0, 0)

	if slot2.fingerPos then
		slot8 = Vector3(slot2.fingerPos.rotateX or 0, slot2.fingerPos.rotateY or 0, slot2.fingerPos.rotateZ or 0)
	end

	slot0_1.fingerTF.localPosition = slot0_1.topContainer:InverseTransformPoint(slot1.parent:TransformPoint(slot1.localPosition + slot7))
	slot0_1.fingerTF.localEulerAngles = slot8

	if slot2.slipAnim and not LeanTween.isTweening(slot0_1.fingerXyz.gameObject) then
		slot0_1.fingerAnim.enabled = false

		LeanTween.value(slot0_1.fingerXyz.gameObject, 0, -200, 1):setOnUpdate(System.Action_float(function (slot0)
			slot0_1.fingerXyz.localPosition = Vector3(slot0, 0, 0)
		end)):setRepeat(-1)
	elseif not slot2.slipAnim and LeanTween.isTweening(slot0_1.fingerXyz.gameObject) then
		LeanTween.cancel(slot0_1.fingerXyz.gameObject)
	else
		slot0_1.fingerXyz.localPosition = Vector3.zero
	end
end

slot0_0.ClearFingerTimer = function(slot0)
	if slot0.fingerTimer then
		slot0.fingerTimer:Stop()

		slot0.fingerTimer = nil
	end
end

slot0_0.OnClear = function(slot0)
	if slot0.eventTrigger then
		slot0.eventTrigger:Clear()

		slot0.eventTrigger = nil
	end

	setActive(slot0.fingerTF, false)

	slot0.fingerTF.localScale = Vector3(1, 1, 1)

	slot0:ClearFingerTimer()
	LeanTween.cancel(slot0.fingerXyz.gameObject)

	slot0.fingerXyz.localPosition = Vector3.zero
	slot0.fingerAnim.enabled = true
end

return slot0_0
