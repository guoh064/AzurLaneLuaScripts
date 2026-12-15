local slot0, slot10, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0 = class("CastleGameChar")
slot1_0 = Vector3(0, 0)
slot2_0 = "qiye_6_SkeletonData"
slot3_0 = 3
slot4_0 = "activity_run"
slot5_0 = "walk"
slot6_0 = "activity_wait"
slot7_0 = "tuozhuai2"
slot8_0 = "tuozhuai2"
slot9_0 = "dead"
slot10 = Vector3(0, 0, -1)

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._charTpl = slot1
	slot0._event = slot2

	slot0:initChar()
end

slot0.initChar = function(slot0_1)
	local slot4
	if slot0_1.char then
		return
	end

	slot0_1.charTf = tf(instantiate(slot0_1._charTpl))
	slot0_1.speed = Vector3(0, 0, 0)
	slot0_1.colliderTf = findTF(slot0_1.charTf, "zPos/collider")
	slot4 = BoxCollider2D
	slot0_1.collider = GetComponent(slot0_1.colliderTf, typeof(slot4))
	slot0_1.zPos = findTF(slot0_1.charTf, "zPos")
	slot0_1.raycastPoints = {}

	for slot4 = 1, slot3_0 do
		table.insert(slot0_1.raycastPoints, Vector3(0, 0, 0))
	end

	CastleGameVo.LoadSkeletonData(slot2_0, function (slot0)
		slot0.transform.localScale = Vector3(1, 1, 1)
		slot0.transform.localPosition = Vector3(0, 0, 0)

		slot0:SetActive(true)
		SetParent(tf(slot0), findTF(slot0_1.charTf, "zPos/char"))

		slot0_1.graphic = slot0:GetComponent("SkeletonGraphic")
		slot0_1.anim = slot0:GetComponent(typeof(SpineAnimUI))
		slot0_1.charTf.anchoredPosition = slot1_0
		slot0_1.zPos.anchoredPosition = Vector2(0, slot1_0.z)
	end)

	slot0_1.char = {
		tf = slot0_1.charTf,
		bound = {}
	}
end

slot0.setInGround = function(slot0, slot1)
	slot0.inGround = slot1

	if not slot0.inGround then
		slot0.speed = Vector3(0, 0, 0)
	end

	if slot0.char.floor then
		slot0:setContent(findTF(slot0.char.floor.tf, "zPos/top"))
	end
end

slot0.setOutLandPoint = function(slot0, slot1)
	local slot8, slot9, slot10
	slot0.outlandPoint = slot1
	slot2 = slot0.outlandPoint.lb
	slot3 = slot0.outlandPoint.lt
	slot4 = slot0.outlandPoint.rt
	slot5 = slot0.outlandPoint.rb
	slot6 = 2
	slot8 = Vector2(slot3.x, slot3.y - slot6)
	slot9 = Vector2(slot4.x - slot6, slot4.y)
	slot10 = Vector2(slot5.x, slot5.y + slot6)
	slot0.outlandPoint.exlb = Vector2(slot2.x + slot6, slot2.y)
	slot0.outlandPoint.exlt = slot8
	slot0.outlandPoint.exrt = slot9
	slot0.outlandPoint.exrb = slot10
end

slot0.step = function(slot0)
	if slot0.timeToOver and slot0.timeToOver > 0 then
		slot0.timeToOver = slot0.timeToOver - CastleGameVo.deltaTime

		if slot0.timeToOver <= 0 then
			slot0.timeToOver = nil

			slot0._event:emit(CastleGameView.GAME_OVER)
		end
	end

	slot0:updateSpeed()
	slot0:updatePosition()
	slot0:updateAnim()
	slot0:checkPlayerOutScreen()
end

slot0.getPoint = function(slot0)
	if slot0.charTf then
		return nil
	end

	return slot0.charTf.anchoredPosition
end

slot0.updatePosition = function(slot0)
	slot1 = slot0.charTf.anchoredPosition
	slot2 = slot0.zPos.anchoredPosition
	slot1.x = slot1.x + slot0.speed.x * CastleGameVo.deltaTime
	slot1.y = slot1.y + slot0.speed.y * CastleGameVo.deltaTime
	slot3, slot4 = slot0:checkOutland(slot1)

	if slot3 and slot4 then
		slot0.charTf.anchoredPosition = slot4

		slot0:updateDirect(slot4)
	end

	slot2.y = slot2.y + slot0.speed.z * CastleGameVo.deltaTime
	slot0.zPos.anchoredPosition = slot2
end

slot0.updateDirect = function(slot0, slot1)
	local slot2
	if slot1.x ~= 0 then
		slot2 = slot0.speed.x > 0 and 1 or -1

		if slot0.charTf.localScale.x ~= slot2 then
			slot0.charTf.localScale = Vector3(slot2, 1, 1)
			slot0.charDirect = slot2
		end
	end
end

slot0.checkOutland = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	if slot0.outlandPoint then
		slot3 = slot0.outlandPoint.lb
		slot4 = slot0.outlandPoint.lt
		slot5 = slot0.outlandPoint.rt
		slot6 = slot0.outlandPoint.rb
		slot7 = slot0.outlandPoint.exlb
		slot8 = slot0.outlandPoint.exlt
		slot9 = slot0.outlandPoint.exrt
		slot10 = slot0.outlandPoint.exrb

		if CastleGameVo.PointLeftLine(slot1, slot3, slot4) then
			slot11, slot12 = CastleGameVo.PointFootLine(slot1, slot7, slot8)

			if slot12 then
				return slot0:checkOutland(slot11, slot12)
			else
				return false
			end
		end

		if CastleGameVo.PointLeftLine(slot1, slot6, slot3) then
			slot11, slot12 = CastleGameVo.PointFootLine(slot1, slot10, slot7)

			if slot12 then
				return slot0:checkOutland(slot11)
			else
				return false
			end
		end

		if CastleGameVo.PointLeftLine(slot1, slot4, slot5) then
			slot11, slot12 = CastleGameVo.PointFootLine(slot1, slot8, slot9)

			if slot12 then
				return slot0:checkOutland(slot11)
			else
				return false
			end
		end

		if CastleGameVo.PointLeftLine(slot1, slot5, slot6) then
			slot11, slot12 = CastleGameVo.PointFootLine(slot1, slot9, slot10)

			if slot12 then
				return slot0:checkOutland(slot11)
			else
				return false
			end
		end
	end

	return true, slot1
end

slot0.updateSpeed = function(slot0)
	local slot2
	if slot0.addSpeedTime and slot0.addSpeedTime > 0 then
		slot0.addSpeedTime = slot0.addSpeedTime - CastleGameVo.deltaTime

		if slot0.addSpeedTime <= 0 then
			slot0.addSpeedTime = nil
			slot0.addSpeed = 0
		end
	end

	if not slot0.inGround then
		slot1 = slot0.speed
		slot2 = slot0.speed.z > -1500 and slot0.speed.z - 20
		slot1.z = slot2 or -1500
	elseif slot0.inBubble then
		slot0.speed.x = 0
		slot0.speed.y = 0
		slot0.speed.z = 0

		print("角色在气泡中，无法移动")
	elseif slot0.fail then
		slot0.speed.x = 0
		slot0.speed.y = 0
		slot0.speed.z = 0

		print("被车撞了，无法移动")
	elseif CastleGameVo.joyStickData then
		slot1 = CastleGameVo.joyStickData
		slot2 = slot1.x
		slot3 = slot1.y
		slot0.speed.x = slot1.x * (CastleGameVo.char_speed + slot0.addSpeed)
		slot0.speed.y = slot1.y * (CastleGameVo.char_speed + slot0.addSpeed)
		slot0.speed.x = math.abs(slot0.speed.x) < CastleGameVo.char_speed_min and 0 or slot0.speed.x
		slot0.speed.y = math.abs(slot0.speed.y) < CastleGameVo.char_speed_min and 0 or slot0.speed.y

		slot0:updateDirect(slot0.speed)
	else
		slot0.speed.x = 0
		slot0.speed.y = 0
	end
end

slot0.updateAnim = function(slot0)
	local slot1, slot2
	slot1 = nil

	if not slot0.inGround then
		slot1 = slot7_0
	elseif slot0.inBubble then
		slot1 = slot8_0
	elseif slot0.fail then
		slot1 = slot9_0
	else
		slot2 = math.max(math.abs(slot0.speed.x), math.abs(slot0.speed.y))
		slot1 = slot2 > 120 and slot4_0 or slot2 > 0 and slot5_0 or slot6_0
	end

	if slot0.action ~= slot1 then
		slot0:changeAnimAction(slot0.anim, slot1, 0)
	end
end

slot0.setScore = function(slot0, slot1)
	local slot2
	slot2 = slot1.data.speed
	slot3 = slot1.data.time

	if slot0.addSpeed <= slot2 then
		slot0.addSpeed = slot2
	end

	slot0.addSpeedTime = slot3
end

slot0.setPlayerFail = function(slot0)
	slot0.fail = true
	slot0.timeToOver = 1

	slot0:playerDead()
end

slot0.setContent = function(slot0, slot1, slot2)
	slot0._content = slot1

	setParent(slot0.charTf, slot0._content, true)

	slot0.charTf.localScale = Vector3(1, 1, 1)

	if slot2 then
		slot0.charTf.anchoredPosition = slot2
	end
end

slot0.getPoint = function(slot0)
	return slot0.charTf.anchoredPosition
end

slot0.start = function(slot0)
	slot0.charTf.anchoredPosition = slot1_0
	slot0.zPos.anchoredPosition = Vector2(0, slot1_0.y)

	setActive(slot0.charTf, true)

	slot0.inGround = true
	slot0.inBubble = false
	slot0.fail = false
	slot0.timeToOver = nil
	slot0.speed = Vector3(0, 0, 0)
	slot0.addSpeed = 0
	slot0.addSpeedTime = 0

	slot0:changeAnimAction(slot0.anim, slot6_0, 0)
end

slot0.clear = function(slot0)
end

slot0.checkPlayerOutScreen = function(slot0)
	if math.abs(slot0.zPos.anchoredPosition.y) > 2000 then
		slot0._event:emit(CastleGameView.GAME_OVER)
	end
end

slot0.setInBubble = function(slot0, slot1)
	slot0.inBubble = slot1

	if slot1 then
		slot0.lastBubblePos = slot0.char.tf.anchoredPosition
	else
		slot0.char.tf.anchoredPosition = slot0.lastBubblePos
	end
end

slot0.getActionAble = function(slot0)
	if not slot0.inGround then
		return false
	end

	if slot0.inBubble then
		return false
	end

	if slot0.fail then
		return false
	end

	return true
end

slot0.press = function(slot0, slot1)
end

slot0.playerDead = function(slot0)
	slot0.action = slot9_0

	slot0.anim:GetAnimationState():SetAnimation(0, slot9_0, false)
end

slot0.changeAnimAction = function(slot0, slot1_1, slot2, slot3_1, slot4, slot5_1)
	slot0.action = slot2

	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			if slot3_1 == 1 then
				slot1_1:SetActionCallBack(nil)
			end

			if slot5_1 then
				slot5_1()
			end
		end
	end)

	if slot3_1 ~= 1 and slot5_1 then
		slot5_1()
	end
end

slot0.getChar = function(slot0)
	return slot0.char
end

slot0.getTfs = function(slot0)
	return {
		slot0.charTf
	}
end

return slot0
