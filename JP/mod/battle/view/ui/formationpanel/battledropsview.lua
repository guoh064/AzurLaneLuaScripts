local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConfig
slot2_0 = class("BattleDropsView")
slot0_0.Battle.BattleDropsView = slot2_0
slot2_0.__name = "BattleDropsView"
slot2_0.FLOAT_DURATION = 0.4

slot2_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._container = slot2
	slot0._containerTF = slot0._container.transform

	slot0:init()
end

slot2_0.SetActive = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

slot2_0.AddCamera = function(slot0, slot1, slot2)
	slot0._camera = slot1
	slot0._uiCamera = slot2
	slot0._cameraTF = slot0._camera.transform
	slot3 = slot0._cameraTF.localPosition
	slot0._cameraSrcX = slot3.x
	slot0._cameraSrcZ = slot3.z
	slot0._cameraXRotate = slot0._cameraTF.localEulerAngles.x
end

slot2_0.RefreshScaleRate = function(slot0)
	slot1 = UnityEngine.Screen.width
	slot2 = UnityEngine.Screen.height
	slot3 = slot0._camera:ScreenToWorldPoint(Vector3(slot1, slot2, 0))
	slot0._xScale = slot1 / slot3.x
	slot0._yScale = slot2 / slot3.y
end

slot2_0.Update = function(slot0)
	if #slot0._resourceList == #slot0._resourcePool then
		return
	end

	slot0:updateContainerPosition()
end

slot2_0.init = function(slot0)
	local slot3
	slot0._resourceIcon = slot0._tf:Find("resourceIcon")
	slot0._resourceText = slot0._tf:Find("resourceText"):GetComponent(typeof(Text))
	slot0._resourceGO = slot0._containerTF:Find("spin_gold")
	slot0._resourceIconX = slot0._resourceIcon.transform.anchoredPosition.x + slot0._tf.rect.width / 2
	slot0._resourceIconY = slot0._resourceIcon.transform.anchoredPosition.y + slot0._tf.rect.height / 2
	slot0._itemPool = {}
	slot0._resourcePool = {}
	slot0._resourceList = {}
	slot0._itemCount = 0
	slot0._resourceCount = 0

	slot0:updateCountText(slot0._resourceText)

	slot0._timerList = {}
	slot3 = {}

	for slot7 = 1, 5 do
		table.insert(slot3, slot0:pop(slot0._resourcePool))
	end

	for slot7 = 1, 5 do
		slot0:push(slot3[slot7], slot0._resourcePool)
	end

	slot3 = nil
end

slot2_0.pop = function(slot0, slot1)
	local slot2
	slot2 = nil

	if #slot1 == 0 then
		if slot1 == slot0._resourcePool then
			slot2 = Object.Instantiate(slot0._resourceGO, Vector3.zero, Quaternion.identity)
			slot0._resourceList[#slot0._resourceList + 1] = slot2
		end

		slot2.transform:SetParent(slot0._go, false)
	else
		slot2 = slot1[#slot1]
		slot1[#slot1] = nil
	end

	return slot2
end

slot2_0.push = function(slot0, slot1, slot2)
	slot1.transform.localScale = Vector3(0.35, 0.35, 0.35)
	slot1:GetComponent(typeof(Animator)).enabled = false

	SetActive(slot1, false)

	slot2[#slot2 + 1] = slot1
end

slot2_0.updateCountText = function(slot0, slot1)
	local slot2
	slot2 = nil

	if slot1 == slot0._resourceText then
		slot2 = slot0._resourceCount
	end

	if slot2 > 999 then
		slot1.text = string.format("%s%.1f%s", "x", slot2 / 1000, "k")
	else
		slot1.text = string.format("%s%d", "x", slot2)
	end
end

slot2_0.ShowDrop = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	if #slot0._resourceList == #slot0._resourcePool then
		slot0:updateContainerPosition()
	end

	slot2 = slot0_0.Battle.BattleVariable.CameraPosToUICamera(slot1.scenePos:Clone())
	slot3 = Vector3(slot2.x, slot2.y, 2)
	slot5, slot6 = math.modf(slot1.drops.resourceCount / slot1_0.RESOURCE_STEP)

	if slot6 > 0 then
		slot0:makeFloatAnima(slot3, slot0._resourcePool, slot0._resourceIconX, slot0._resourceIconY, slot0._resourceIcon, "_resourceCount", slot6 * slot1_0.RESOURCE_STEP, slot0._resourceText, 0)
	end

	while slot5 > 0 do
		slot0:makeFloatAnima(slot3, slot0._resourcePool, slot0._resourceIconX, slot0._resourceIconY, slot0._resourceIcon, "_resourceCount", slot1_0.RESOURCE_STEP, slot0._resourceText, slot5)

		slot5 = slot5 - 1
	end
end

slot2_0.updateContainerPosition = function(slot0)
	slot1 = slot0._cameraTF.localPosition
	slot0._containerTF.localPosition = Vector3(slot0._xScale * (slot0._cameraSrcX - slot1.x), slot0._yScale * (slot0._cameraSrcZ - slot1.z), 0)
end

slot2_0.makeFloatAnima = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9)
	local slot10_1, slot11_1, slot13_1, slot14_1
	slot10_1 = slot0_1:pop(slot2_1)
	slot11_1 = slot10_1.transform

	SetActive(slot10_1, true)

	slot11_1.position = slot1
	slot11_1.localPosition = slot11_1.localPosition - slot0_1._containerTF.localPosition

	slot0_1:Update()
	slot11_1:SetParent(slot0_1._container, false)

	slot13_1 = math.random() * 200

	LeanTween.moveX(rtf(slot10_1), slot11_1.anchoredPosition.x + math.random() * 200 - 100, slot1_0.RESOURCE_STAY_DURATION + slot9 * 0.05):setOnComplete(System.Action(function ()
		local slot0
		LeanTween.scale(go(slot10_1), Vector3(0.2, 0.2, 1), slot2_0.FLOAT_DURATION)

		slot0 = Vector3(slot3_1 - slot11_1.position.x, slot4_1 - slot11_1.position.y, 0)
		slot11_1.localPosition = slot11_1.localPosition + slot0_1._containerTF.localPosition

		slot11_1:SetParent(slot0_1._go, false)
		LeanTween.move(rtf(slot10_1), slot0, slot2_0.FLOAT_DURATION):setOnComplete(System.Action(function ()
			slot0_1:push(slot10_1, slot2_1)

			slot5_1.transform.localScale = Vector3(0.35, 0.35, 0.35)
			slot0_1[slot6_1] = slot0_1[slot6_1] + slot7_1

			slot0_1:updateCountText(slot8_1)
			LeanTween.scale(go(slot5_1), Vector3(0.5, 0.5, 0.5), 0.12):setEase(LeanTweenType.easeOutExpo):setOnComplete(System.Action(function ()
				LeanTween.scale(go(slot5_1), Vector3(0.35, 0.35, 0.35), 0.3)
			end))
		end))
	end))

	slot14_1 = slot13_1 / 200

	LeanTween.moveY(rtf(slot10_1), slot11_1.anchoredPosition.y + slot13_1, 0.5 * slot14_1):setOnComplete(System.Action(function ()
		slot10_1:GetComponent("Animator").enabled = true

		LeanTween.moveY(rtf(slot10_1), slot11_1.anchoredPosition.y - slot13_1, 1.5 * slot14_1):setEase(LeanTweenType.easeOutBounce)
	end))
end

slot2_0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0._timerList) do
		if slot5 then
			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot4)
		end
	end

	for slot4, slot5 in ipairs(slot0._resourceList) do
		LeanTween.cancel(go(slot5))
	end

	slot0._timerList = nil
	slot0._go = nil
	slot0._resourceIcon = nil
	slot0._resourceText = nil
	slot0._itemIcon = nil
	slot0._itemText = nil
	slot0._camera = nil
	slot0._uiCamera = nil
end
