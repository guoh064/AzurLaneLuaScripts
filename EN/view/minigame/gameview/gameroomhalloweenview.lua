local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0
slot0_0 = class("GameRoomHalloweenView", import("..BaseMiniGameView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 1
slot4_0 = 2
slot5_0 = 1
slot6_0 = 2
slot7_0 = 1
slot8_0 = 2
slot9_0 = {
	{
		3,
		5
	},
	{
		2,
		3
	},
	{
		1.5,
		3
	},
	{
		1,
		2.5
	},
	{
		1,
		2
	},
	{
		0.8,
		1.4
	}
}
slot10_0 = {
	30,
	80,
	120,
	160,
	180
}
slot11_0 = {
	4,
	6
}
slot12_0 = {
	0,
	30
}
slot13_0 = 0.5
slot14_0 = {
	{
		10,
		13
	},
	{
		7,
		10
	}
}
slot15_0 = {
	30
}
slot16_0 = {
	0,
	3
}
slot17_0 = {
	1,
	2
}
slot18_0 = {
	100,
	100,
	100,
	100
}
slot19_0 = {
	0,
	0,
	0,
	0,
	0,
	0,
	0
}
slot20_0 = {
	3,
	3.5,
	4,
	4.8,
	5.6,
	6.6,
	8.4
}
slot21_0 = {
	30,
	80,
	120,
	140,
	160,
	180
}
slot22_0 = {
	3,
	3.5,
	4,
	4.5,
	4.7,
	5
}
slot23_0 = {
	30,
	80,
	120,
	160,
	180
}
slot24_0 = 3
slot25_0 = {
	110,
	193,
	1170,
	193
}
slot26_0 = {
	117,
	848,
	1167,
	848
}
slot27_0 = Vector2(90, 244)
slot28_0 = 200
slot29_0 = 5
slot30_0 = 0
slot31_0 = 1000000
slot32_0 = 50000
slot33_0 = "event:/ui/getcandy"
slot34_0 = "event:/ui/jackboom"
slot35_0 = "event:/ui/ddldaoshu2"

slot36_0 = function(slot0)
end

slot0_0.getUIName = function(slot0)
	return "GameRoomHalloweenUI"
end

slot0_0.getBGM = function(slot0)
	return "backyard"
end

slot37_0 = function(slot0, slot1, slot2)
	local slot3, slot4_1, slot5_1, slot6_1
	slot3 = {}
	slot4_1 = {
		{
			0,
			4
		},
		{
			4,
			6
		}
	}
	slot5_1 = 1
	slot6_1 = -1
	slot3.charactorTf = slot0
	slot3.moveRanges = slot1
	slot3.scene = slot2
	slot3.speedX = 0
	slot3.direct = 0
	slot3.moveRightFlag = false
	slot3.moveLeftFlag = false
	slot3.charactorIdleCallback = false

	slot3.ctor = function(slot0_2)
		slot0_2.collider = findTF(slot0_2.charactorTf, "collider")
		slot0_2.follow = findTF(slot0_2.charactorTf, "follow")
		slot0_2.charAnimator = GetComponent(findTF(slot0_2.charactorTf, "char"), typeof(Animator))
		slot0_2.posLight = findTF(slot0_2.charactorTf, "posLight")
		slot0_2.lightCharAnimator = GetComponent(findTF(slot0_2.posLight, "char"), typeof(Animator))
		slot0_2.lightCharDft = GetComponent(findTF(slot0_2.posLight, "char"), typeof(DftAniEvent))
		slot0_2.lightEffectAnimator = GetComponent(findTF(slot0_2.posLight, "light"), typeof(Animator))
		slot0_2.charactorDft = GetComponent(findTF(slot0_2.charactorTf, "char"), typeof(DftAniEvent))

		slot0_2.charactorDft:SetEndEvent(function (slot0)
			slot0_2:onAnimationEnd()
		end)
		slot0_2:clearData()
	end

	slot3.clearData = function(slot0)
		slot0.inAction = false
		slot0.direct = 0
		slot0.directType = slot5_1
		slot0.currentDirectType = nil
		slot0.ghostFlag = false
		slot0.ghostPlayFlag = false
		slot0.speedRangeIndex = 1
		slot0.maxSpeed = slot11_0[slot0.speedRangeIndex]
		slot0.playLightFlag = false
		slot0.moveLeftFlag = false
		slot0.moveRightFlag = false
		slot0.speedX = 0
	end

	slot3.setGhostFlag = function(slot0_2, slot1_2, slot2_2)
		if slot1_2 and (slot0_2.ghostFlag or slot0_2.ghostPlayFlag) then
			return
		end

		slot0_2:ghostAniCallback(true)

		slot0_2.aniCallback = function(slot0)
			if not slot0 then
				slot0_2.ghostFlag = slot1_2
			else
				slot0_2.ghostFlag = false
			end

			if slot2_2 then
				slot2_2()
			end
		end

		if slot1_2 then
			slot0_2:playGhostDrump()
		else
			slot0_2:hideDrumpGhost()

			slot0_2.ghostPlayFlag = false
			slot0_2.ghostFlag = false
		end
	end

	slot3.playLight = function(slot0_2, slot1_2, slot2)
		if slot0_2.playLightFlag or slot0_2.inAction then
			if slot1_2 then
				slot1_2(false)
			end

			return
		end

		slot0_2.playLightFlag = true

		setActive(slot0_2.posLight, true)
		slot0_2.lightCharDft:SetEndEvent(function ()
			slot0_2.playLightFlag = false
		end)
		slot0_2.lightCharDft:SetTriggerEvent(function ()
			if slot1_2 then
				slot1_2(true)
			end
		end)

		if slot2 == slot3_0 then
			slot0_2.lightCharAnimator:Play("charLight", -1, 0)
			slot0_2.lightEffectAnimator:Play("lightOn", -1, 0)
		elseif slot2 == slot4_0 then
			slot0_2.lightCharAnimator:Play("charUnLight", -1, 0)
			slot0_2.lightEffectAnimator:Play("lightOff", -1, 0)
		end
	end

	slot3.ghostAniCallback = function(slot0, slot1)
		if slot0.aniCallback then
			slot0.aniCallback(slot1)

			slot0.aniCallback = nil
		end
	end

	slot3.hideDrumpGhost = function(slot0)
		setActive(findTF(slot0.charactorTf, "ghostContainer/posGhost"), false)
	end

	slot3.getGhostFlag = function(slot0)
		return slot0.ghostFlag or slot0.ghostPlayFlag
	end

	slot3.getActionFlag = function(slot0)
		return slot0.inAction
	end

	slot3.playGhostDrump = function(slot0_2)
		local slot2, slot5, slot1_2
		slot0_2.ghostPlayFlag = true
		slot1_2 = findTF(slot0_2.charactorTf, "ghostContainer/posGhost")

		setActive(slot1_2, true)

		slot2 = GetComponent(slot1_2, typeof(Animator))

		GetComponent(slot1_2, typeof(DftAniEvent)):SetEndEvent(function ()
			slot0_2:ghostAniCallback()
			setActive(slot1_2, false)

			slot0_2.ghostPlayFlag = false

			if slot0_2.inSpecial then
				slot0_2.currentDirectType = nil

				slot0_2:checkPlayerAnimation(true)

				slot0_2.inSpecial = false
			end
		end)
		slot2:Play("drump", -1, 0)

		slot5 = GetComponent(findTF(slot1_2, "drumpGhost/char"), typeof(Animator))

		slot5:SetInteger("state_type", 0)
		slot5:SetInteger("state_type", 3)
	end

	slot3.boom = function(slot0_2)
		local slot1
		if slot0_2.inAction then
			return
		end

		slot1 = "boom"
		slot1 = slot0_2.currentDirectType == slot1_0 and slot1 .. "_left" or slot1 .. "_right"

		if slot0_2.ghostFlag then
			slot1 = slot1 .. "_ghost"
		end

		slot0_2:PlayAniamtion(slot1, function ()
			slot0_2:checkPlayerAnimation(true)

			slot0_2.inAction = false
		end)

		slot0_2.inAction = true
	end

	slot3.fail = function(slot0_2, slot1)
		local slot2
		if slot0_2.inAction then
			return
		end

		slot2 = "fail"
		slot2 = slot0_2.currentDirectType == slot1_0 and slot2 .. "_left" or slot2 .. "_right"

		if slot1 == slot7_0 then
			slot2 = slot2 .. "_miss"
		elseif slot1 == slot8_0 then
			slot2 = slot2 .. "_boom"
		end

		if slot0_2.ghostFlag then
			slot2 = slot2 .. "_ghost"
		end

		slot0_2:PlayAniamtion(slot2, function ()
			slot0_2.inAction = false
		end)

		slot0_2.inAction = true
	end

	slot3.gameOver = function(slot0)
		slot0.moveFlag = false

		if slot0.charactorIdleCallback then
			slot0.charactorIdleCallback(false)
		end
	end

	slot3.start = function(slot0)
		slot0.moveFlag = true
		slot0.startTime = slot30_0

		slot0:clearData()
	end

	slot3.step = function(slot0_2)
		local slot2
		if not slot0_2.moveFlag then
			return
		end

		if not slot0_2.inAction then
			if slot0_2.direct ~= 0 then
				if slot0_2.maxSpeed - math.abs(slot0_2.speedX) < slot13_0 then
					slot0_2.speedX = slot0_2.maxSpeed * slot0_2.direct
				elseif math.abs(slot0_2.speedX) ~= slot0_2.maxSpeed then
					slot0_2.speedX = (math.abs(slot0_2.speedX) + slot13_0) * slot0_2.direct
				end

				slot2 = slot0_2.charactorTf.localPosition.x + slot0_2.speedX * (slot0_2.ghostFlag and 0.5 or 1)

				if slot2 < slot0_2.moveRanges[1] then
					slot2 = slot0_2.moveRanges[1]
				end

				if slot0_2.moveRanges[3] < slot2 then
					slot2 = slot0_2.moveRanges[3]
				end

				slot0_2.charactorTf.localPosition = Vector3(slot2, slot0_2.charactorTf.localPosition.y, slot0_2.charactorTf.localPosition.z)
			end

			slot0_2:checkPlayerAnimation()
		end

		if slot0_2.speedRangeIndex < #slot12_0 then
			for slot4 = #slot12_0, 1, -1 do
				if slot12_0[slot4] < slot30_0 - slot0_2.startTime and slot0_2.speedRangeIndex ~= slot4 then
					slot36_0("角色速度提升")

					slot0_2.speedRangeIndex = slot4
					slot0_2.maxSpeed = slot11_0[slot0_2.speedRangeIndex]

					break
				end
			end
		end

		if slot0_2.speedX == 0 and not slot0_2.ghostFlag and not slot0_2.inAction then
			if slot0_2.specialTime then
				if slot30_0 - slot0_2.specialTime >= 7 then
					slot0_2.specialTime = nil
					slot0_2.inSpecial = true

					slot0_2:PlayAniamtion("special", function ()
						slot0_2.currentDirectType = nil

						slot0_2:checkPlayerAnimation(true)

						slot0_2.inSpecial = false
					end)
				end
			else
				slot0_2.specialTime = slot30_0
			end
		else
			slot0_2.specialTime = nil
		end

		if slot0_2.speedX == 0 and not slot0_2.inAction then
			if slot0_2.idleTime then
				if slot30_0 - slot0_2.idleTime >= 5 then
					slot0_2.idleTime = nil

					if slot0_2.charactorIdleCallback then
						slot0_2.charactorIdleCallback(true)
					end
				end
			else
				slot0_2.idleTime = slot30_0
			end
		else
			slot0_2.idleTime = nil

			if slot0_2.charactorIdleCallback then
				slot0_2.charactorIdleCallback(false)
			end
		end
	end

	slot3.checkPlayerAnimation = function(slot0, slot1)
		local slot2, slot7
		if slot0.currentDirectType ~= slot0.directType or slot1 then
			slot0.currentDirectType = slot0.directType

			if slot0.currentDirectType == slot2_0 then
				slot0:PlayAniamtion("idle_right")
			else
				slot0:PlayAniamtion("idle_left")
			end
		end

		slot2 = nil

		if slot0.speedX == 0 then
			slot2 = 0
		else
			for slot6 = 1, #slot4_1 do
				slot7 = slot4_1[slot6]

				if math.abs(slot0.speedX) ~= 0 and slot7[1] < slot0.maxSpeed and slot0.maxSpeed <= slot7[2] then
					slot2 = slot6
				end
			end
		end

		if slot0.charAnimator:GetInteger("speed_type") ~= slot2 then
			slot0.charAnimator:SetInteger("speed_type", slot2)
		end

		if slot0.charAnimator:GetBool("ghost") ~= slot0.ghostFlag then
			slot0.charAnimator:SetBool("ghost", slot0.ghostFlag)
		end
	end

	slot3.PlayAniamtion = function(slot0, slot1, slot2)
		slot36_0("开始播放动作:" .. slot1)
		slot0.charAnimator:Play(slot1, -1, 0)

		if slot0.onAniCallback then
			slot36_0(slot0.onAniamtionName .. "的animation被" .. slot1 .. "中断")
		end

		slot0.onAniamtionName = slot1
		slot0.onAniCallback = slot2
	end

	slot3.onAnimationEnd = function(slot0)
		local slot1
		slot36_0("动作播放结束:" .. slot0.onAniamtionName)

		if slot0.onAniCallback then
			slot1 = slot0.onAniCallback
			slot0.onAniCallback = nil

			slot1()
		end
	end

	slot3.onDirectChange = function(slot0, slot1, slot2)
		local slot3, slot4
		if not slot0.moveFlag then
			return
		end

		if slot0.inSpecial then
			slot0.currentDirectType = nil

			slot0:checkPlayerAnimation(true)

			slot0.inSpecial = false
		end

		if slot1 == slot1_0 then
			slot0.moveLeftFlag = slot2
		elseif slot1 == slot2_0 then
			slot0.moveRightFlag = slot2
		end

		slot3 = nil
		slot3 = slot2 and (slot1 == slot1_0 and slot6_1 or slot5_1) or slot0.moveRightFlag and 1 or slot0.moveLeftFlag and -1 or 0

		if slot0.direct ~= slot3 or slot3 == 0 then
			slot0.speedX = 0
		end

		slot0.direct = slot3

		if slot0.direct ~= 0 then
			slot4 = slot0.direct == slot6_1 and slot1_0
			slot0.directType = slot4 or slot2_0
		end
	end

	slot3.getCollider = function(slot0)
		if not slot0.collider then
			-- Nothing
		end

		slot1 = slot0.collider.sizeDelta.x
		slot3 = slot0.collider.position
		slot4 = slot0.scene:InverseTransformPoint(slot3.x, slot3.y, 0)
		slot4.x = slot4.x - slot1 / 2

		return {
			pos = slot4,
			width = slot1,
			height = slot0.collider.sizeDelta.y
		}
	end

	slot3.getFollowPos = function(slot0)
		return slot0.follow.position
	end

	slot3.getLeavePos = function(slot0)
		local slot1
		slot1 = nil

		if slot0.ghostPlayFlag then
			slot1 = findTF(slot0.charactorTf, "ghostContainer/posGhost").position

			slot36_0("播放动画中，获取幽灵当前位置")
		else
			if not slot0.leavePos then
				slot0.leavePos = findTF(slot0.charactorTf, "posGhostLeave")
			end

			slot1 = slot0.leavePos.position

			slot36_0("播放动画结束，获取头顶位置")
		end

		return slot1
	end

	slot3.clearDirect = function(slot0)
		slot0.direct = 0
		slot0.speedX = 0
	end

	slot3:ctor()

	return slot3
end

slot38_0 = function(slot0, slot1)
	local slot2
	slot2 = {
		moveTf = slot0,
		useLightTf = slot1,
		initFlag = false,
		direct = 0,
		pointChangeCallback = nil,
		pointUpCallback = nil,
		pointLightCallback = nil,
		lightTime = nil,
		Ctor = function (slot0_2)
			slot0_2.buttonDelegate = GetOrAddComponent(slot0_2.useLightTf, "EventTriggerListener")

			slot0_2.buttonDelegate:AddPointDownFunc(function (slot0, slot1)
				local slot2
				slot2 = nil

				if not slot0_2.lightTime or slot29_0 < slot30_0 - slot0_2.lightTime then
					slot2 = slot3_0
					slot0_2.lightTime = slot30_0
				else
					slot2 = slot4_0
				end

				if slot0_2.pointLightCallback then
					slot0_2.pointLightCallback(slot2)
				end
			end)

			slot0_2.delegateLeft = GetOrAddComponent(findTF(slot0_2.moveTf, "left"), "EventTriggerListener")
			slot0_2.delegateRight = GetOrAddComponent(findTF(slot0_2.moveTf, "right"), "EventTriggerListener")

			slot0_2.delegateLeft:AddPointDownFunc(function (slot0, slot1)
				if slot0_2.pointChangeCallback then
					slot0_2.pointChangeCallback(slot1_0)
				end
			end)
			slot0_2.delegateRight:AddPointDownFunc(function (slot0, slot1)
				if slot0_2.pointChangeCallback then
					slot0_2.pointChangeCallback(slot2_0)
				end
			end)
			slot0_2.delegateLeft:AddPointUpFunc(function (slot0, slot1)
				if slot0_2.pointUpCallback then
					slot0_2.pointUpCallback(slot1_0)
				end
			end)
			slot0_2.delegateRight:AddPointUpFunc(function (slot0, slot1)
				if slot0_2.pointUpCallback then
					slot0_2.pointUpCallback(slot2_0)
				end
			end)

			slot0_2.initFlag = true
		end,
		callbackDirect = function (slot0, slot1, slot2)
			local slot3
			if not slot2 then
				return
			end

			slot3 = slot0:getPointFromEventData(slot1)

			slot36_0(slot3.x .. "  " .. slot3.y)
			slot2(slot0:getDirect(slot3))
		end,
		getPointFromEventData = function (slot0, slot1)
			if not slot0.uiCam then
				slot0.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
			end

			return slot0.moveTf:InverseTransformPoint(slot0.uiCam:ScreenToWorldPoint(slot1.position))
		end,
		getDirect = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot0.moveTf.sizeDelta.x
			slot3 = slot0.moveTf.sizeDelta.y

			if slot1.x >= 0 then
				return slot2_0
			else
				return slot1_0
			end
		end,
		changeRemind = function (slot0, slot1)
			local slot2
			slot0.remindFlag = slot1
			slot2 = GetComponent(slot0.useLightTf, typeof(Animator))

			if slot1 and isActive(findTF(slot0.useLightTf, "light")) then
				slot2:Play("useLightRemind", -1, 0)
			else
				slot2:Play("useLightIdle", -1, 0)
			end
		end,
		start = function (slot0)
			setActive(findTF(slot0.useLightTf, "light"), true)

			slot0.lightTime = nil
		end,
		step = function (slot0)
			if not slot0.lightTime or slot29_0 < slot30_0 - slot0.lightTime then
				if not isActive(findTF(slot0.useLightTf, "light")) then
					setActive(findTF(slot0.useLightTf, "light"), true)
					slot0:changeRemind(slot0.remindFlag)
				end
			elseif isActive(findTF(slot0.useLightTf, "light")) then
				setActive(findTF(slot0.useLightTf, "light"), false)
			end
		end,
		gameOver = function (slot0)
			setActive(findTF(slot0.useLightTf, "light"), false)
		end,
		destroy = function (slot0)
			if slot0.delegateLeft then
				ClearEventTrigger(slot0.delegateLeft)
			end

			if slot0.delegateRight then
				ClearEventTrigger(slot0.delegateRight)
			end
		end
	}

	slot2:Ctor()

	return slot2
end

slot39_0 = function(slot0, slot1)
	local slot2
	slot2 = {
		_tf = slot0,
		moveRange = slot1,
		targetX = nil,
		speedX = 1,
		dropCallback = nil,
		dropNum = 0,
		Ctor = function (slot0_2)
			slot0_2.bodyAnimator = GetComponent(findTF(slot0_2._tf, "char/body"), typeof(Animator))
			slot0_2.bodyDft = GetComponent(findTF(slot0_2._tf, "char/body"), typeof(DftAniEvent))

			slot0_2.bodyDft:SetEndEvent(function ()
				slot0_2:dropEnd()
			end)
			slot0_2.bodyDft:SetTriggerEvent(function ()
				slot0_2:dropItem()
			end)
		end,
		start = function (slot0)
			slot0.moveFlag = true
			slot0.speedLevel = 1
		end,
		gameOver = function (slot0)
			slot0.moveFlag = false
		end,
		step = function (slot0)
			if not slot0.moveFlag then
				return
			end

			if slot0.targetX then
				if slot0.targetX ~= slot0._tf.localPosition.x then
					if slot0._tf.localPosition.x < slot0.targetX then
						slot0._tf.localPosition = Vector3(slot0._tf.localPosition.x + slot0:getSpeed(), slot0._tf.localPosition.y, slot0._tf.localPosition.z)
					else
						slot0._tf.localPosition = Vector3(slot0._tf.localPosition.x - slot0:getSpeed(), slot0._tf.localPosition.y, slot0._tf.localPosition.z)
					end
				end

				if math.abs(slot0.targetX - slot0._tf.localPosition.x) <= slot0:getSpeed() then
					slot0.targetX = nil
				end
			end

			if not slot0.targetX then
				slot0:setNextTarget()
			end

			if slot0.speedLevel < #slot22_0 and slot23_0[slot0.speedLevel] < slot30_0 then
				slot0.speedLevel = slot0.speedLevel + 1
			end
		end,
		getSpeed = function (slot0)
			return slot22_0[slot0.speedLevel]
		end,
		dropItem = function (slot0)
			if slot0.dropCallback then
				slot0.dropCallback()
			end
		end,
		dropEnd = function (slot0)
			if slot0.dropNum > 0 then
				slot0.dropNum = slot0.dropNum - 1
			end

			slot0.bodyAnimator:SetInteger("dropNums", slot0.dropNum)
		end,
		addDropNum = function (slot0)
			slot0.dropNum = slot0.dropNum + 1

			slot0.bodyAnimator:SetInteger("dropNums", slot0.dropNum)
		end,
		setNextTarget = function (slot0)
			if not slot0.targetX then
				if slot0._tf.localPosition.x < slot0.moveRange[3] / 3 then
					slot0.targetX = math.random(slot0.moveRange[3] * 2 / 3, slot0.moveRange[3])
				else
					slot0.targetX = math.random(slot0.moveRange[1], slot0.moveRange[3] / 3)
				end
			end

			if slot0.targetX < slot0._tf.localPosition.x then
				slot0._tf.localScale = Vector3(-1, 1, 1)
			else
				slot0._tf.localScale = Vector3(1, 1, 1)
			end
		end,
		getDropWorldPos = function (slot0)
			if not slot0.posDrop then
				slot0.posDrop = findTF(slot0._tf, "char/posDrop")
			end

			return slot0.posDrop.position
		end,
		clear = function (slot0)
			slot0.dropNum = 0
			slot0.dropCallback = nil
		end
	}

	slot2:Ctor()

	return slot2
end

slot40_0 = function()
	return {
		speedLevel = 1,
		dropRequestCallback = nil,
		start = function (slot0)
			slot0.startFlag = true
			slot0.speedLevel = 1
			slot0.startTime = slot30_0
		end,
		gameOver = function (slot0)
			slot0.startFlag = false
			slot0.stepTime = nil
			slot0.speedLevel = nil
		end,
		step = function (slot0)
			local slot1
			if not slot0.startFlag then
				return
			end

			if not slot0.stepTime then
				slot0.stepTime = slot0.startTime + math.random() * (slot9_0[slot0.speedLevel][1] - slot9_0[slot0.speedLevel][2]) + slot9_0[slot0.speedLevel][1]
			elseif slot0.stepTime <= slot30_0 then
				slot0.stepTime = slot30_0 + math.random(slot9_0[slot0.speedLevel][1], slot9_0[slot0.speedLevel][2])

				if slot0.dropRequestCallback then
					slot0.dropRequestCallback()
				end
			end

			if slot0.speedLevel <= #slot10_0 then
				if not slot0.nextSpeedUpTime then
					slot0.nextSpeedUpTime = slot0.startTime + slot10_0[slot0.speedLevel]
				end

				if slot0.nextSpeedUpTime <= slot30_0 then
					slot0.speedLevel = slot0.speedLevel + 1
					slot1 = slot0.speedLevel <= #slot10_0 and slot30_0 + slot10_0[slot0.speedLevel]
					slot0.nextSpeedUpTime = slot1 or nil
				end
			end
		end
	}
end

slot41_0 = function(slot0, slot1)
	return {
		flyer = slot0,
		scene = slot1,
		dropItems = {},
		lostCallback = nil,
		boomCallback = nil,
		dropSpeedUpCallback = nil,
		start = function (slot0)
			slot0.startFlag = true
			slot0.speedLevel = 1
			slot0.nextSpeedUpTime = nil
			slot0.startTime = slot30_0
		end,
		gameOver = function (slot0)
			slot0.startFlag = false

			for slot4 = #slot0.dropItems, 1, -1 do
				slot5 = slot0.dropItems[slot4].tf

				slot0:returnDropItem(table.remove(slot0.dropItems, slot4))
			end
		end,
		createDropItem = function (slot0)
			local slot1
			slot1 = slot0:getDropItem()
			slot1.tf.localPosition = slot0.scene:InverseTransformPoint(slot0.flyer:getDropWorldPos())

			if not slot0.dropItems then
				slot0.dropItems = {}
			end

			table.insert(slot0.dropItems, slot1)
		end,
		getDropItem = function (slot0)
			local slot1, slot2
			if not slot0.dropItemPool then
				slot0.dropItemPool = {}
			end

			slot1 = nil

			if #slot0.dropItemPool > 0 then
				slot1 = table.remove(slot0.dropItemPool, 1)
			else
				slot2 = tf(instantiate(findTF(slot0.scene, "tplItem")))

				SetParent(slot2, slot0.scene, false)

				slot1 = {
					tf = slot2
				}
			end

			slot2 = math.random(slot17_0[1], slot17_0[2]) <= slot17_0[1] and slot6_0
			slot2 = slot2 or slot5_0
			slot1.type = slot2
			slot1.speed = slot20_0[slot0.speedLevel]

			setActive(slot1.tf, true)
			slot0:setItemData(slot1, slot2)

			return slot1
		end,
		setItemData = function (slot0, slot1, slot2)
			local slot3, slot4, slot5, slot6, slot7
			slot3 = slot1.tf
			slot4 = findTF(slot3, "candy")
			slot5 = findTF(slot3, "boom")
			slot1.score = 0

			if slot2 == slot5_0 then
				setActive(slot4, true)
				setActive(slot5, false)

				slot6 = math.random(slot16_0[1], slot16_0[2])
				slot7 = GetComponent(findTF(slot4, "img"), typeof(Animator))

				slot7:SetInteger("type", slot6)
				slot7:Play("candyIdle", -1, 0)

				slot1.score = slot18_0[slot6 + 1]
			else
				setActive(slot4, false)
				setActive(slot5, true)
			end
		end,
		returnDropItem = function (slot0, slot1)
			setActive(slot1.tf, false)
			table.insert(slot0.dropItemPool, slot1)
		end,
		step = function (slot0)
			local slot1, slot5, slot6, slot7
			if not slot0.startFlag then
				return
			end

			if slot0.speedLevel <= #slot21_0 then
				if not slot0.nextSpeedUpTime then
					slot0.nextSpeedUpTime = slot0.startTime + slot21_0[slot0.speedLevel]
				end

				if slot0.nextSpeedUpTime <= slot30_0 then
					slot0.speedLevel = slot0.speedLevel + 1
					slot1 = slot0.speedLevel <= #slot21_0 and slot0.startTime + slot21_0[slot0.speedLevel]
					slot0.nextSpeedUpTime = slot1 or nil

					if slot0.dropSpeedUpCallback then
						slot0.dropSpeedUpCallback()
					end
				end
			end

			if slot0.dropItems and #slot0.dropItems > 0 then
				for slot4 = #slot0.dropItems, 1, -1 do
					slot5 = slot0.dropItems[slot4].tf
					slot6 = slot0.dropItems[slot4].speed + slot19_0[slot0.speedLevel]
					slot0.dropItems[slot4].speed = slot6

					if slot5.localPosition.y <= slot28_0 then
						slot7 = table.remove(slot0.dropItems, slot4)

						if slot7.type == slot5_0 and slot0.lostCallback then
							slot0:playItemLost(slot7)
							slot0.lostCallback()
						else
							slot0:returnDropItem(slot7)
						end
					else
						slot5.localPosition = Vector3(slot5.localPosition.x, slot5.localPosition.y - slot6, slot5.localPosition.z)
					end
				end
			end
		end,
		dropItemCollider = function (slot0, slot1)
			for slot5 = #slot0.dropItems, 1, -1 do
				if table.contains(slot1, slot5) then
					slot0:playItemEffect(table.remove(slot0.dropItems, slot5))
				end
			end
		end,
		playItemEffect = function (slot0_2, slot1_2)
			local slot2, slot3, slot4
			slot2 = slot1_2.type

			if slot2 == slot5_0 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot33_0)

				slot3 = GetComponent(findTF(slot1_2.tf, "candy/img"), typeof(Animator))

				GetComponent(findTF(slot1_2.tf, "candy/img"), typeof(DftAniEvent)):SetEndEvent(function ()
					slot0_2:returnDropItem(slot1_2)
				end)
				slot3:SetTrigger("effect")
			elseif slot2 == slot6_0 then
				slot3 = GetComponent(findTF(slot1_2.tf, "boom/img"), typeof(Animator))
				slot4 = GetComponent(findTF(slot1_2.tf, "boom/img"), typeof(DftAniEvent))

				slot4:SetEndEvent(function ()
					slot0_2:returnDropItem(slot1_2)
				end)
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot34_0)
				slot4:SetTriggerEvent(function ()
					if slot0_2.boomCallback then
						slot0_2.boomCallback()
					end
				end)
				slot3:SetTrigger("effect")
			end
		end,
		playItemLost = function (slot0_2, slot1_2)
			local slot3, slot5, slot6
			if slot1_2.type == slot5_0 then
				local slot4_2
				slot3 = GetComponent(findTF(slot1_2.tf, "candy/img"), typeof(Animator))
				slot4_2 = findTF(slot1_2.tf, "candy/candy_glow")
				slot5 = GetComponent(findTF(slot1_2.tf, "candy/img"), typeof(DftAniEvent))
				slot6 = slot3:GetLayerIndex("newLayer")

				slot5:SetEndEvent(function ()
					setActive(slot4_2, false)
					slot0_2:returnDropItem(slot1_2)
				end)
				slot5:SetTriggerEvent(function ()
					setActive(slot4_2, true)
				end)
				slot3:Play("candyLost", slot6, 0)
			end
		end,
		getDropItemsCollider = function (slot0)
			local slot1
			if not slot0.dropItems then
				return
			end

			slot1 = {}

			for slot5 = 1, #slot0.dropItems do
				slot6 = findTF(slot0.dropItems[slot5].tf, "collider")
				slot9 = slot6.position

				table.insert(slot1, {
					x = slot9.x,
					y = slot9.y,
					width = slot6.sizeDelta.x,
					height = slot6.sizeDelta.y,
					index = slot5,
					type = slot0.dropItems[slot5].type,
					score = slot0.dropItems[slot5].score
				})
			end

			return slot1
		end
	}
end

slot42_0 = function(slot0, slot1, slot2)
	return {
		charactor = slot0,
		dropItemController = slot1,
		scene = slot2,
		colliderDropItemCallback = nil,
		start = function (slot0)
			slot0.startFlag = true
		end,
		gameOver = function (slot0)
			slot0.startFlag = false
		end,
		step = function (slot0)
			if not slot0.startFlag then
				return
			end

			slot0:checkCollider()
		end,
		checkCollider = function (slot0)
			local slot1, slot2, slot3, slot9
			slot1 = {}
			slot2 = slot0.dropItemController:getDropItemsCollider()
			slot3 = slot0.charactor:getCollider()
			slot4 = slot3.pos

			if slot2 and #slot2 > 0 then
				for slot8 = 1, #slot2 do
					slot9 = slot2[slot8]

					if slot0:checkRectCollider(slot4, slot0.scene:InverseTransformPoint(slot9.x, slot9.y, 0), slot3, slot9) then
						table.insert(slot1, slot9.index)

						if slot0.colliderDropItemCallback then
							slot0.colliderDropItemCallback(slot9)
						end
					end
				end
			end

			if #slot1 > 0 then
				slot0.dropItemController:dropItemCollider(slot1)
			end
		end,
		checkRectCollider = function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot6, slot9, slot10
			slot5 = slot1.x
			slot6 = slot1.y
			slot7 = slot3.width
			slot8 = slot3.height
			slot9 = slot2.x
			slot10 = slot2.y
			slot11 = slot4.width
			slot12 = slot4.height

			if slot9 <= slot5 and slot5 >= slot9 + slot11 then
				return false
			elseif slot5 <= slot9 and slot9 >= slot5 + slot7 then
				return false
			elseif slot10 <= slot6 and slot6 >= slot10 + slot12 then
				return false
			elseif slot6 <= slot10 and slot10 >= slot6 + slot8 then
				return false
			else
				return true
			end
		end
	}
end

slot43_0 = function(slot0)
	return {
		_tf = slot0,
		speedLevel = 1,
		createGhostCallback = nil,
		ghostSpeedUpCallback = nil,
		start = function (slot0)
			slot0.startFlag = true
			slot0.speedLevel = 1
			slot0.startTime = slot30_0
			slot0.bossAnimator = GetComponent(findTF(slot0._tf, "char"), typeof(Animator))
			slot0.tip = findTF(slot0._tf, "tip")
		end,
		gameOver = function (slot0)
			slot0.startFlag = false
			slot0.stepTime = nil

			setActive(slot0.tip, false)
			slot0.bossAnimator:SetInteger("state_type", 0)
		end,
		step = function (slot0)
			local slot1
			if not slot0.startFlag then
				return
			end

			if not slot0.stepTime then
				slot0.stepTime = slot0.startTime + math.random(slot14_0[slot0.speedLevel][1], slot14_0[slot0.speedLevel][2])
			elseif slot0.stepTime <= slot30_0 then
				slot0.stepTime = slot30_0 + math.random(slot14_0[slot0.speedLevel][1], slot14_0[slot0.speedLevel][2])

				if slot0.createGhostCallback then
					slot0.createGhostCallback()
				end
			end

			if slot0.speedLevel <= #slot15_0 then
				if not slot0.nextSpeedUpTime then
					slot0.nextSpeedUpTime = slot0.startTime + slot15_0[slot0.speedLevel]
				end

				if slot0.nextSpeedUpTime <= slot30_0 then
					slot0.speedLevel = slot0.speedLevel + 1
					slot1 = slot0.speedLevel <= #slot15_0 and slot0.nextSpeedUpTime + slot15_0[slot0.speedLevel]
					slot0.nextSpeedUpTime = slot1 or nil

					if slot0.ghostSpeedUpCallback then
						slot0.ghostSpeedUpCallback()
					end

					slot36_0("幽灵生成速度提升" .. (slot0.nextSpeedUpTime or "(已经达到最高速度)"))
				end
			end
		end,
		showTip = function (slot0_2, slot1)
			if LeanTween.isTweening(go(slot0_2.tip)) then
				LeanTween.cancel(go(slot0_2.tip))
			end

			setActive(findTF(slot0_2.tip, "img1"), false)
			setActive(findTF(slot0_2.tip, "img2"), false)
			setActive(findTF(slot0_2.tip, "img" .. slot1), true)
			setActive(slot0_2.tip, true)
			LeanTween.delayedCall(go(slot0_2.tip), 10, System.Action(function ()
				setActive(slot0_2.tip, false)
			end))
		end,
		onCreate = function (slot0)
			slot0.bossAnimator:SetInteger("state_type", 3)
		end,
		onCatch = function (slot0)
			slot0.bossAnimator:SetInteger("state_type", 2)
		end,
		onGhostDestroy = function (slot0)
			slot0.bossAnimator:SetInteger("state_type", 1)

			slot0.stepTime = slot30_0 + math.random(slot14_0[slot0.speedLevel][1], slot14_0[slot0.speedLevel][2])
		end,
		destory = function (slot0)
			if LeanTween.isTweening(go(slot0.tip)) then
				LeanTween.cancel(go(slot0.tip))
			end
		end
	}
end

slot44_0 = function(slot0, slot1_1, slot2)
	local slot4_1
	slot4_1 = 4

	return {
		tplGhost = slot0,
		charactor = slot1_1,
		scene = slot2,
		catchCharactorCallback = nil,
		start = function (slot0)
			slot0.startFlag = true
		end,
		gameOver = function (slot0)
			slot0.startFlag = false

			if not slot0.ghostChilds then
				return
			end

			for slot4 = #slot0.ghostChilds, 1, -1 do
				slot0:removeChild(slot0.ghostChilds[slot4])
			end
		end,
		step = function (slot0)
			local slot2, slot7, slot8, slot9, slot10, slot11, slot12
			if not slot0.startFlag or not slot0.ghostChilds then
				return
			end

			slot2 = slot0.scene:InverseTransformPoint(slot0.charactor:getFollowPos())

			for slot6 = #slot0.ghostChilds, 1, -1 do
				slot7 = slot0.ghostChilds[slot6]

				if isActive(slot7) then
					slot8 = slot7.anchoredPosition
					slot9 = 0
					slot10 = 0
					slot11 = false
					slot12 = false

					if math.abs(slot2.x - slot8.x) > 10 then
						slot9 = slot4_1 * (slot8.x < slot2.x and 1 or -1)
					else
						slot11 = true
					end

					if math.abs(slot2.y - slot8.y) > 10 then
						slot10 = slot4_1 * (slot8.y < slot2.y and 1 or -1)
					else
						slot12 = true
					end

					if not slot0.charactor:getGhostFlag() and not slot0.charactor:getActionFlag() and slot12 and slot11 then
						setActive(slot7, false)

						if slot0.catchCharactorCallback then
							slot0.catchCharactorCallback(slot7)
						end

						return
					end

					slot8.x = slot8.x + slot9
					slot8.y = slot8.y + slot10
					slot0.ghostChilds[slot6].anchoredPosition = slot8
				end
			end
		end,
		removeChild = function (slot0, slot1)
			for slot5 = 1, #slot0.ghostChilds do
				if slot1 == slot0.ghostChilds[slot5] then
					slot0:returnGhost(table.remove(slot0.ghostChilds, slot5))

					return
				end
			end
		end,
		createGhost = function (slot0)
			local slot1
			if not slot0.ghostChilds then
				slot0.ghostChilds = {}
			end

			if #slot0.ghostChilds > 0 or slot1_1:getGhostFlag() then
				return false
			end

			slot1 = slot0:getGhostChild()
			slot1.anchoredPosition = slot27_0

			GetComponent(findTF(slot1, "char"), typeof(Animator)):SetInteger("state_type", 1)
			table.insert(slot0.ghostChilds, slot1)

			return true
		end,
		getGhostChild = function (slot0)
			local slot1
			if not slot0.ghostPool then
				slot0.ghostPool = {}
			end

			slot1 = nil

			if #slot0.ghostPool > 0 then
				slot1 = table.remove(slot0.ghostPool, #slot0.ghostPool)
			else
				slot1 = tf(instantiate(slot0.tplGhost))

				SetParent(slot1, slot0.scene, false)
			end

			setActive(slot1, true)

			return slot1
		end,
		returnGhost = function (slot0, slot1)
			setActive(slot1, false)
			table.insert(slot0.ghostPool, slot1)
		end,
		createGhostLight = function (slot0_2, slot1)
			local slot2
			if not slot0_2.lightGhost then
				slot0_2.lightGhost = tf(instantiate(slot0_2.tplGhost))
				slot0_2.lightGhost.name = "lightGhost"
				slot0_2.lightAnimator = GetComponent(findTF(slot0_2.lightGhost, "char"), typeof(Animator))
				slot2 = GetComponent(findTF(slot0_2.lightGhost, "char"), typeof(DftAniEvent))

				slot2:SetEndEvent(function ()
					setActive(slot0_2.lightGhost, false)
				end)
				setParent(slot0_2.lightGhost, slot0_2.scene)
			end

			if slot0_2.charactor:getGhostFlag() then
				slot0_2.lightGhost.anchoredPosition = slot0_2.scene:InverseTransformPoint(slot0_2.charactor:getLeavePos())

				setActive(slot0_2.lightGhost, true)
				slot0_2.lightAnimator:SetInteger("state_type", 0)
				slot0_2.lightAnimator:SetInteger("state_type", 2)
				slot1(true)
			else
				slot1(false)
			end
		end
	}
end

slot45_0 = function(slot0, slot1_1)
	local slot3_1
	slot3_1 = 3

	return {
		eyeTf = slot0,
		changeEyeShow = function (slot0, slot1)
		end,
		start = function (slot0)
			if not slot0.eyes then
				slot0.eyes = {}

				for slot4 = 1, 3 do
					table.insert(slot0.eyes, findTF(slot0.eyeTf, "eye" .. slot4))
				end
			end

			slot0.centerX = (slot25_0[3] - slot25_0[1]) / 2
			slot0.halfRnage = (slot25_0[3] - slot25_0[1]) / 2

			slot0:changeEyeShow(true)
		end,
		step = function (slot0)
			local slot2
			slot2 = (slot1_1.anchoredPosition.x - slot25_0[1] - slot0.centerX) / slot0.halfRnage * slot3_1

			for slot6 = 1, #slot0.eyes do
				setAnchoredPosition(findTF(slot0.eyes[slot6], "img"), Vector3(slot2, 0, 0))
			end
		end,
		gameOver = function (slot0)
		end
	}
end

slot0_0.init = function(slot0)
	slot0:initUI()
	slot0:initData()
end

slot0_0.initUI = function(slot0_1)
	local slot4
	slot4 = function()
		if not slot0_1.gameStartFlag then
			slot0_1:closeView()
		else
			setActive(slot0_1.leaveUI, true)
			slot0_1:timerStop()

			slot0_1.gameStartFlag = false
		end
	end

	onButton(slot0_1, findTF(slot0_1._tf, "conLeft/btnClose"), slot4, SFX_CANCEL)

	slot0_1.playerIdleTip = findTF(slot0_1._tf, "idleTip")

	setActive(slot0_1.playerIdleTip, false)

	slot0_1.hearts = {}

	for slot4 = 1, slot24_0 do
		table.insert(slot0_1.hearts, findTF(slot0_1._tf, "conRight/heart/heart" .. slot4))
	end

	slot0_1.wanshengjie = findTF(slot0_1._tf, "wanshengjie")

	setActive(slot0_1.wanshengjie, false)

	slot0_1.scoreText = findTF(slot0_1._tf, "conRight/score/text")
	slot0_1.scene = findTF(slot0_1._tf, "scene")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		slot0_1:clearUI()
	end, SFX_CANCEL)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		setActive(slot0_1.leaveUI, false)
		slot0_1:gameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		setActive(slot0_1.leaveUI, false)
		slot0_1:timerStart()

		slot0_1.gameStartFlag = true
	end, SFX_CANCEL)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/MenuUI")

	setActive(slot0_1.menuUI, true)
	onButton(slot0_1, findTF(slot0_1.menuUI, "ad/btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:openCoinLayer(false)
		slot0_1:gameReadyStart()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "ad/btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "ad/btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1:getGameRoomData().game_help
		})
	end, SFX_CANCEL)
end

slot0_0.initData = function(slot0_1)
	local slot1
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 0.016666666666666666, -1)
	slot0_1.charactor = slot37_0(findTF(slot0_1.scene, "charactor"), slot25_0, slot0_1.scene)

	slot0_1.charactor.charactorIdleCallback = function(slot0)
		setActive(slot0_1.playerIdleTip, slot0)
	end

	slot0_1.flyer = slot39_0(findTF(slot0_1.scene, "flyCharactor"), slot26_0)

	slot0_1.flyer.dropCallback = function()
		slot0_1:onCreateDropItem()
	end

	slot0_1.controllerUI = slot38_0(findTF(slot0_1._tf, "controller"), findTF(slot0_1._tf, "conRight/useLight"))

	slot0_1.controllerUI.pointChangeCallback = function(slot0)
		slot0_1:onControllerDirectChange(slot0)
	end

	slot0_1.controllerUI.pointUpCallback = function(slot0)
		slot0_1:onControllerDirectUp(slot0)
	end

	slot0_1.controllerUI.pointLightCallback = function(slot0)
		slot0_1:onUseLight(slot0)
	end

	slot0_1.dropControl = slot40_0()

	slot0_1.dropControl.dropRequestCallback = function()
		slot0_1:onRequestDrop()
	end

	slot0_1.dropItemController = slot41_0(slot0_1.flyer, slot0_1.scene)

	slot0_1.dropItemController.lostCallback = function()
		slot0_1:lostCandy()
	end

	slot0_1.dropItemController.boomCallback = function()
		slot0_1:touchBoom()
	end

	slot0_1.dropItemController.dropSpeedUpCallback = function()
		slot0_1:dropSpeedUp()
	end

	slot0_1.dropColliderControll = slot42_0(slot0_1.charactor, slot0_1.dropItemController, slot0_1.scene)

	slot0_1.dropColliderControll.colliderDropItemCallback = function(slot0)
		slot0_1:addScore(slot0.score)
	end

	slot0_1.ghostBossController = slot43_0(findTF(slot0_1._tf, "ghostBoss"))

	slot0_1.ghostBossController.createGhostCallback = function()
		slot0_1:createGhost()
	end

	slot0_1.ghostBossController.ghostSpeedUpCallback = function()
		if slot0_1.eyesController then
			slot0_1.eyesController:changeEyeShow(false)
		end
	end

	slot0_1.ghostChildController = slot44_0(findTF(slot0_1.scene, "tplGhost"), slot0_1.charactor, slot0_1.scene)

	slot0_1.ghostChildController.catchCharactorCallback = function(slot0)
		slot0_1:onGhostCatch(slot0)
	end

	slot0_1.eyesController = slot45_0(findTF(slot0_1._tf, "bg/eyes"), findTF(slot0_1.scene, "charactor"))

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	slot1 = UpdateBeat

	slot1:AddListener(slot0_1.handle)

	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))
	slot1 = slot0_1.countDft

	slot1:SetTriggerEvent(function ()
	end)

	slot1 = slot0_1.countDft

	slot1:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)
end

slot0_0.gameReadyStart = function(slot0)
	setActive(slot0.menuUI, false)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot35_0)
end

slot0_0.gameStart = function(slot0)
	slot0.heartNum = slot24_0
	slot0.scoreNum = 0
	slot0.gameStartFlag = true
	slot30_0 = 0

	setActive(slot0.scene, true)
	slot0:updateUI()
	slot0.charactor:start()
	slot0.flyer:start()
	slot0.dropControl:start()
	slot0.dropItemController:start()
	slot0.dropColliderControll:start()
	slot0.ghostBossController:start()
	slot0.ghostChildController:start()
	slot0.controllerUI:start()
	slot0.eyesController:start()
	slot0:timerStart()
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end

	setActive(slot0.wanshengjie, true)
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end

	setActive(slot0.wanshengjie, false)
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getSoundData = function(slot0, slot1)
	CueData.GetCueData().channelName = pg.CriMgr.C_GALLERY_MUSIC
	slot0.cueData.cueSheetName = slot1
	slot0.cueData.cueName = ""
end

slot0_0.onTimer = function(slot0)
	slot30_0 = slot30_0 + slot0.timer.duration

	slot0.charactor:step()
	slot0.flyer:step()
	slot0.dropControl:step()
	slot0.dropItemController:step()
	slot0.dropColliderControll:step()
	slot0.ghostBossController:step()
	slot0.ghostChildController:step()
	slot0.controllerUI:step()
	slot0.eyesController:step()
end

slot0_0.updateUI = function(slot0)
	for slot4 = 1, #slot0.hearts do
		if slot4 <= slot0.heartNum then
			setActive(findTF(slot0.hearts[slot4], "img"), true)
		else
			setActive(findTF(slot0.hearts[slot4], "img"), false)
		end
	end

	if not slot0.showOverTip and (slot31_0 <= slot0.scoreNum or slot32_0 <= slot30_0 * 1000) and slot0.ghostBossController then
		slot0.showOverTip = true

		slot0.ghostBossController:showTip(2)
	end

	setText(slot0.scoreText, slot0.scoreNum)
end

slot0_0.dropSpeedUp = function(slot0)
	if slot0.ghostBossController then
		slot0.ghostBossController:showTip(1)
	end
end

slot0_0.loseHeart = function(slot0_1, slot1)
	local slot2
	if slot0_1.heartNum and slot0_1.heartNum > 0 then
		slot0_1.heartNum = slot0_1.heartNum - 1

		slot0_1:updateUI()

		if slot0_1.heartNum == 0 then
			slot2 = slot1 == slot5_0 and slot7_0
			slot2 = slot2 or slot8_0

			slot0_1.charactor:fail(slot2)

			if slot2 == slot8_0 then
				slot0_1.ghostChildController:createGhostLight(function (slot0)
					if slot0 then
						slot0_1.ghostBossController:onGhostDestroy()
					end
				end)
				slot0_1.charactor:setGhostFlag(false)
			end

			slot0_1.gameStartFlag = false

			slot0_1:timerStop()
			LeanTween.delayedCall(go(slot0_1._tf), 3, System.Action(function ()
				slot0_1:gameOver()
			end))
		elseif slot1 == slot6_0 then
			slot0_1.charactor:boom()
		end
	end
end

slot0_0.addScore = function(slot0, slot1)
	slot0.scoreNum = slot0.scoreNum + slot1

	slot0:updateUI()
end

slot0_0.gameOver = function(slot0)
	slot0.charactor:gameOver()
	slot0.flyer:gameOver()
	slot0.dropControl:gameOver()
	slot0.dropItemController:gameOver()
	slot0.dropColliderControll:gameOver()
	slot0.ghostBossController:gameOver()
	slot0.ghostChildController:gameOver()
	slot0.controllerUI:gameOver()
	slot0.eyesController:gameOver()
	slot0:SendSuccess(slot0.scoreNum)
	slot0:showSettlement()
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot5
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0.scoreNum

	if getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id) <= slot2 then
		slot3 = slot2

		slot0:StoreDataToServer({
			slot3
		})
	end

	slot5 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot3)
	setText(slot5, slot2)
end

slot0_0.lostCandy = function(slot0)
	slot0:loseHeart(slot5_0)
end

slot0_0.touchBoom = function(slot0)
	slot0:loseHeart(slot6_0)
end

slot0_0.createGhost = function(slot0)
	if slot0.ghostChildController and slot0.ghostChildController:createGhost() then
		slot0.ghostBossController:onCreate()
	end
end

slot0_0.onCreateDropItem = function(slot0)
	if slot0.dropItemController then
		slot0.dropItemController:createDropItem()
	end
end

slot0_0.onRequestDrop = function(slot0)
	if slot0.flyer then
		slot0.flyer:addDropNum()
	end
end

slot0_0.onGhostCatch = function(slot0_1, slot1_1)
	if not slot0_1.charactor:getGhostFlag() then
		slot0_1.charactor:setGhostFlag(true, function ()
			slot0_1.ghostChildController:removeChild(slot1_1)
		end)
		slot0_1.controllerUI:changeRemind(true)
		slot0_1.ghostBossController:onCatch()
	end
end

slot0_0.onUseLight = function(slot0_1, slot1_1)
	local slot2
	if not slot0_1.gameStartFlag then
		return
	end

	slot2 = slot0_1.charactor

	slot2:playLight(function (slot0)
		if slot0 and slot1_1 == slot3_0 then
			slot0_1.ghostChildController:createGhostLight(function (slot0)
				if slot0 then
					slot0_1.ghostBossController:onGhostDestroy()
					slot0_1.controllerUI:changeRemind(false)
				end
			end)
			slot0_1.charactor:setGhostFlag(false)
		end
	end, slot1_1)
end

slot0_0.onColliderItem = function(slot0, slot1)
	slot36_0("碰撞到了物品，数量:" .. #slot1)
end

slot0_0.onControllerDirectChange = function(slot0, slot1)
	slot0:changeDirect(slot1, true)
end

slot0_0.onControllerDirectUp = function(slot0, slot1)
	slot0:changeDirect(slot1, false)
end

slot0_0.changeDirect = function(slot0, slot1, slot2)
	if slot0.gameStartFlag then
		slot0.charactor:onDirectChange(slot1, slot2)
	end
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.A) then
			slot0:changeDirect(slot1_0, true)
		end

		if Input.GetKeyUp(KeyCode.A) then
			slot0:changeDirect(slot1_0, false)
		end

		if Input.GetKeyDown(KeyCode.D) then
			slot0:changeDirect(slot2_0, true)
		end

		if Input.GetKeyUp(KeyCode.D) then
			slot0:changeDirect(slot2_0, false)
		end
	end
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.scene, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, true)
	slot0:openCoinLayer(true)
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		setActive(slot0.leaveUI, true)
		slot0:timerStop()

		slot0.gameStartFlag = false
	end
end

slot0_0.willExit = function(slot0)
	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	if LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end
end

return slot0_0
