local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("GuideUIDuplicator")

slot0.Ctor = function(slot0, slot1)
	slot0.caches = {}
	slot0.root = slot1
end

slot0.Duplicate = function(slot0, slot1, slot2)
	local slot3
	slot3 = Object.Instantiate(slot1, slot0.root).transform

	setActive(slot3, true)
	slot0:InitDuplication(slot3, slot1, slot2)

	if slot2 then
		slot0:UpdateSettings(slot3, slot1, slot2)
	end

	table.insert(slot0.caches, slot3)

	return slot3
end

slot1_0 = function(slot0)
	return slot0:GetComponent(typeof(Button)) ~= nil or slot0:GetComponent(typeof(Toggle)) ~= nil or slot0:GetComponent(typeof(EventTriggerListener)) ~= nil
end

slot2_0 = function(slot0)
	local slot3
	slot1 = slot0:GetComponent(typeof(Button))

	for slot6, slot7 in ipairs(slot0:GetComponentsInChildren(typeof(Button)):ToTable()) do
		if slot1 ~= slot7 then
			slot7.enabled = false
		end
	end

	slot3 = slot0:GetComponent(typeof(Toggle))

	for slot8, slot9 in ipairs(slot0:GetComponentsInChildren(typeof(Toggle)):ToTable()) do
		if slot3 ~= slot9 then
			slot9.enabled = false
		end
	end

	if slot3 then
		setToggleEnabled(slot0, true)
	end
end

slot3_0 = function(slot0)
	if LeanTween.isTweening(slot0.gameObject) then
		LeanTween.cancel(slot0.gameObject)
	end

	eachChild(slot0, function (slot0)
		if LeanTween.isTweening(slot0.gameObject) then
			LeanTween.cancel(slot0.gameObject)
		end
	end)
end

slot4_0 = function(slot0)
	for slot4, slot5 in ipairs({
		Animator,
		Animation
	}) do
		for slot10, slot11 in ipairs(slot0:GetComponentsInChildren(typeof(slot5)):ToTable()) do
			slot11.enabled = false
		end
	end
end

slot0.InitDuplication = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot1:GetComponent(typeof(CanvasGroup))

	if slot4 then
		slot4.alpha = 1
	end

	slot5 = slot1:GetComponentInChildren(typeof(UnityEngine.UI.Graphic))

	if slot1:GetComponentInChildren(typeof(Canvas)) or slot5 == nil then
		GetOrAddComponent(slot1, typeof(Image)).color = Color.New(1, 1, 1, 0)
	end

	if slot5 and slot5.raycastTarget == false then
		slot5.raycastTarget = true
	end

	slot4_0(slot1)

	if slot1_0(slot1) or slot3.clearChildEvent then
		slot2_0(slot1)
	end

	slot3_0(slot1)

	if not slot3.keepScrollTxt then
		for slot11, slot12 in ipairs(slot1:GetComponentsInChildren(typeof(ScrollText)):ToTable()) do
			setActive(slot12.gameObject, false)
		end
	end

	if slot1:GetComponent(typeof(Canvas)) and slot1:GetComponent(typeof(GraphicRaycaster)) == nil then
		GetOrAddComponent(slot1, typeof(GraphicRaycaster))
	end

	slot1.anchorMax = slot1.pivot
	slot1.anchorMin = slot1.pivot
	slot1.sizeDelta = slot2.rect.size
end

slot0.UpdateSettings = function(slot0, slot1, slot2, slot3)
	if slot3.customPosition then
		slot0:SetCustomPosition(slot1, slot2, slot3)
	else
		slot0:Syn(slot1, slot2, slot3)
	end

	if slot3.clearAllEvent then
		GetOrAddComponent(slot1, typeof(CanvasGroup)).blocksRaycasts = false
	end
end

slot0.SetCustomPosition = function(slot0, slot1, slot2, slot3)
	local slot4
	if slot3.pos then
		slot1.localPosition = Vector3(slot3.pos.x, slot3.pos.y, slot3.pos.z or 0)
	elseif slot3.isLevelPoint then
		slot1.localPosition = LuaHelper.ScreenToLocal(slot0.root, pg.UIMgr.GetInstance().levelCameraComp:WorldToScreenPoint(slot2.transform.parent:TransformPoint(slot2.transform.localPosition)), pg.UIMgr.GetInstance().overlayCameraComp)
	else
		slot1.position = slot2.transform.position
		slot1.localPosition = Vector3(slot1.localPosition.x, slot1.localPosition.y, 0)
	end

	slot4 = slot3.scale
	slot4 = slot4 or 1
	slot1.localScale = Vector3(slot4, slot4, slot4)
	slot1.eulerAngles = slot3.eulerAngles and Vector3(slot3.eulerAngles[1], slot3.eulerAngles[2], slot3.eulerAngles[3]) or Vector3(0, 0, 0)
end

slot5_0 = function(slot0, slot1, slot2, slot3)
	slot4 = slot0.root:InverseTransformPoint(slot2.transform.position)
	slot1.localPosition = Vector3(slot4.x, slot4.y, 0)
	slot5 = slot2.transform.localScale
	slot1.localScale = Vector3(slot5.x, slot5.y, slot5.z)
end

slot6_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3, slot4 = nil
	slot3 = slot2.image.isChild and slot1:Find(slot2.image.source) or GameObject.Find(slot2.image.source)
	slot4 = slot2.image.isRelative and (slot2.image.target == "" and slot0 or slot0:Find(slot2.image.target)) or GameObject.Find(slot2.image.target)

	if IsNil(slot3) or IsNil(slot4) then
		return
	end

	slot5 = slot3:GetComponent(typeof(Image))
	slot6 = slot4:GetComponent(typeof(Image))

	if not slot5 or not slot6 then
		return
	end

	slot7 = slot5.sprite
	slot8 = slot6.sprite

	if slot7 and slot8 and slot7 ~= slot8 then
		slot6.enabled = slot5.enabled

		setImageSprite(slot4, slot7)
	end
end

slot0.Syn = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot5_0(slot0_1, slot1_1, slot2_1, slot3_1)

		if slot3_1.image then
			slot6_0(slot1_1, slot2_1, slot3_1)
		end
	end, 0.01, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Clear = function(slot0)
	if slot0.caches and #slot0.caches > 0 then
		for slot4, slot5 in ipairs(slot0.caches) do
			Object.Destroy(slot5.gameObject)
		end

		slot0.caches = {}
	end

	slot0:RemoveTimer()
end

return slot0
