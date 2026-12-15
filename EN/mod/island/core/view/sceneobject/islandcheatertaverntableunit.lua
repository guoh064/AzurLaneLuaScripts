local slot1, slot0_0
slot0_0 = class("IslandCheaterTavernTableUnit", import(".IslandSceneUnit"))
slot1 = 180

slot0_0.OnAttach = function(slot0, slot1)
	slot0_0.super.OnAttach(slot0, slot1)

	slot0.tf = tf(slot1)
	slot0.animator = slot0.tf:GetComponent(typeof(UnityEngine.Animator))

	bindComponent(slot0, slot1)

	slot0.decorationAnimator = slot0.decorationtf:GetComponent(typeof(UnityEngine.Animator))

	setActive(slot0.trunTalbeTip, false)
	setActive(slot0.boomShoot, false)
end

slot0_0.OnDetach = function(slot0)
	bindComponent(slot0, slot0.tf, true)
	slot0_0.super.OnDetach(slot0)
end

slot0_0.OnFirstTakeShootTip = function(slot0, slot1)
	setActive(slot0.trunTalbeTip, true)
	slot0.animator:SetTrigger("open")
	slot0.decorationAnimator:SetTrigger("open")
	slot0:InitRotationBySeat(slot1)
	slot0:InitBombId({})
end

slot0_0.InitBombId = function(slot0, slot1_1)
	local slot2
	slot2 = function(slot0)
		for slot4, slot5 in ipairs(slot1_1) do
			if slot5 == slot0 then
				return true
			end
		end

		return false
	end

	for slot6 = 1, 6 do
		setActive(slot0["bombId" .. tostring(slot6)], slot2(slot6))
	end
end

slot0_0.GetPrevIds = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = {}

	for slot8 = 1, slot3 do
		slot4[#slot4 + 1] = (slot2 - slot8 - 1) % slot1 + 1
	end

	return slot4
end

slot0_0.InitRotationBySeat = function(slot0, slot1)
	slot0.tableRoot.transform.localEulerAngles = Vector3(0, IslandCheaterTavernConst.seatRotatonY[slot1] - 90, 0)
	slot0.centerRoot.localEulerAngles = Vector3(0, IslandCheaterTavernConst.seatRotatonY[slot1], 0)
end

slot0_0.OnShoot = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	if slot1 and slot4 == 1 then
		setActive(slot0.trunTalbeTip, false)

		slot0.firstTakeShoot = true
	else
		slot0.animator:SetTrigger("open")
		slot0.decorationAnimator:SetTrigger("open")

		slot0.shootOpenTime = 0

		slot0:InitRotationBySeat(slot2)
		slot0:InitBombId(slot0:GetPrevIds(6, slot3, slot4 - 1))
	end

	slot0.curBombId = slot3
	slot0.hasBombCount = slot4
	slot0.gotShoot = slot5

	if slot0.hasBombCount == 1 then
		slot0.rotateDuration = IslandCheaterTavernConst.firstTurnTime
		slot0.turntabletf.localEulerAngles = Vector3(0, 0, 0)
		slot0.endRotationY = -60 * (slot0.curBombId - 1)
		slot0.rotateTotalAngle = IslandCheaterTavernConst.turnCircleCount * 360 + slot0.endRotationY
		slot0.rotateStartEuler = slot0.turntabletf.localEulerAngles
	else
		slot6 = slot0.curBombId - 1

		if slot6 == 0 then
			slot6 = 6
		end

		slot0.turntabletf.localEulerAngles = Vector3(0, -60 * (slot6 - 1), 0)
		slot0.rotateDuration = IslandCheaterTavernConst.afterTurnTime
		slot0.stepStartY = slot0.turntabletf.localEulerAngles.y
		slot0.stepTargetY = slot0.stepStartY - 60
	end
end

slot0_0.OnUpdate = function(slot0_1)
	local slot1, slot2
	slot1 = false

	if slot0_1.shootOpenTime ~= nil then
		slot0_1.shootOpenTime = slot0_1.shootOpenTime + Time.deltaTime

		if slot0_1.shootOpenTime >= 0.2 then
			slot1 = true
			slot0_1.shootOpenTime = nil
		end
	end

	if slot0_1.firstTakeShoot then
		slot1 = true
		slot0_1.firstTakeShoot = false
	end

	if slot1 then
		slot0_1.rotateTime = 0

		if slot0_1.hasBombCount == 1 then
			slot0_1.isRotating = true
		else
			slot0_1.trunToNextBomb = true
		end
	end

	if slot0_1.isRotating then
		slot0_1.rotateTime = slot0_1.rotateTime + Time.deltaTime
		slot2 = Mathf.Clamp01(slot0_1.rotateTime / slot0_1.rotateDuration)
		slot0_1.turntabletf.localEulerAngles = Vector3(slot0_1.rotateStartEuler.x, slot0_1.rotateStartEuler.y + slot0_1.rotateTotalAngle * Mathf.SmoothStep(0, 1, slot2), slot0_1.rotateStartEuler.z)

		if slot2 >= 1 then
			slot0_1.isRotating = false
			slot0_1.turntabletf.localEulerAngles = Vector3(slot0_1.rotateStartEuler.x, slot0_1.rotateStartEuler.y + slot0_1.endRotationY, slot0_1.rotateStartEuler.z)

			if slot0_1.gotShoot then
				setActive(slot0_1.boomShoot, true)
				onDelayTick(function ()
					if IsNil(slot0_1.boomShoot) then
						return
					end

					setActive(slot0_1.boomShoot, false)
					slot0_1.animator:SetTrigger("close")
					slot0_1.decorationAnimator:SetTrigger("close")
				end, 1)
			else
				setActive(slot0_1.noGotShoot, true)
				setActive(slot0_1["bombId" .. tostring(slot0_1.curBombId)], true)
				onDelayTick(function ()
					if IsNil(slot0_1.noGotShoot) then
						return
					end

					setActive(slot0_1.noGotShoot, false)
					slot0_1.animator:SetTrigger("close")
					slot0_1.decorationAnimator:SetTrigger("close")
				end, 1)
			end
		end
	end

	if slot0_1.trunToNextBomb then
		slot0_1.rotateTime = slot0_1.rotateTime + Time.deltaTime
		slot2 = Mathf.Clamp01(slot0_1.rotateTime / slot0_1.rotateDuration)
		slot0_1.turntabletf.localEulerAngles = Vector3(0, Mathf.LerpAngle(slot0_1.stepStartY, slot0_1.stepTargetY, Mathf.SmoothStep(0, 1, slot2)), 0)

		if slot2 >= 1 then
			slot0_1.turntabletf.localEulerAngles = Vector3(0, slot0_1.stepTargetY, 0)

			if slot0_1.gotShoot then
				setActive(slot0_1.boomShoot, true)
				onDelayTick(function ()
					if IsNil(slot0_1.boomShoot) then
						return
					end

					setActive(slot0_1.boomShoot, false)
					slot0_1.animator:SetTrigger("close")
					slot0_1.decorationAnimator:SetTrigger("close")
				end, 1)
			else
				setActive(slot0_1.noGotShoot, true)
				setActive(slot0_1["bombId" .. tostring(slot0_1.curBombId)], true)
				onDelayTick(function ()
					if IsNil(slot0_1.noGotShoot) then
						return
					end

					setActive(slot0_1.noGotShoot, false)
					slot0_1.animator:SetTrigger("close")
					slot0_1.decorationAnimator:SetTrigger("close")
				end, 1)
			end

			slot0_1.trunToNextBomb = false
		end
	end
end

return slot0_0
