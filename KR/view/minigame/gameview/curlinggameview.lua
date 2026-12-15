local slot31, slot32, slot33, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0, slot42_0, slot43_0, slot44_0, slot45_0, slot46_0, slot47_0, slot48_0, slot49_0, slot50_0, slot51_0, slot52_0, slot53_0
slot0_0 = class("CurlingGameView", import("..BaseMiniGameView"))
slot1_0 = "event:/ui/ddldaoshu2"
slot2_0 = "event:/ui/taosheng"
slot3_0 = "event:/ui/minigame_hitcake"
slot4_0 = "event:/ui/zhengque"
slot5_0 = "event:/ui/shibai"
slot6_0 = 1
slot7_0 = 2
slot8_0 = 3
slot9_0 = {
	20,
	40,
	60
}
slot10_0 = 4
slot11_0 = Vector2(-720, 0)
slot12_0 = {
	-250,
	250
}
slot13_0 = Vector2(-250, -42)
slot14_0 = {
	1,
	10,
	30
}
slot15_0 = 0.2
slot16_0 = false
slot17_0 = {
	cube = 0.2,
	miner = 0.2,
	walker = 0.1,
	oil = 0.2,
	wall = 0
}
slot18_0 = {
	cube = 2,
	miner = 2,
	walker = 2,
	oil = 2,
	wall = 0
}
slot19_0 = {
	0.5,
	5,
	10
}
slot20_0 = {
	0.5,
	5,
	10
}
slot21_0 = Vector2(400, -600)
slot22_0 = Vector2(400, 500)
slot23_0 = 1
slot24_0 = 2
slot25_0 = 3
slot26_0 = 4
slot27_0 = Vector2(617, -108)
slot28_0 = 0.7
slot29_0 = {
	111,
	222,
	333
}
slot30_0 = {
	3000,
	2000,
	1000
}
slot31 = 1
slot32 = 2
slot33 = 3
slot34_0 = 4
slot35_0 = {
	cube = 300,
	miner = 300,
	walker = 900,
	oil = 300,
	wall = 100
}
slot36_0 = 1
slot37_0 = {
	oil = {
		{
			appear = 0.8,
			num = 1
		},
		{
			appear = 0.1,
			num = 1
		}
	},
	cube = {
		{
			appear = 0.8,
			num = 1
		},
		{
			appear = 0.1,
			num = 1
		}
	},
	miner = {
		{
			appear = 1,
			num = 1
		},
		{
			appear = 0.1,
			num = 1
		}
	},
	walker = {
		appear = 1,
		path = {
			slot23_0,
			slot24_0,
			slot25_0,
			slot26_0
		}
	}
}
slot38_0 = {
	miner = 3.5,
	cube = 3.5,
	walker = 4.5,
	oil = 3.5
}
slot39_0 = true
slot40_0 = "event_push"
slot41_0 = "event_speed"
slot42_0 = "event_hit"
slot43_0 = "event_result"
slot44_0 = "event_next"
slot45_0 = "event_game_pause"
slot46_0 = "event_game_resume"
slot47_0 = "event_add_score"

slot48_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Ctor = function (slot0_2)
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.powerTF = findTF(slot0_2._tf, "power")
			slot0_2.powerSlider = GetComponent(slot0_2.powerTF, typeof(Slider))

			slot0_2:InitPowerSlider()

			slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))
			slot0_2.aniDft = GetComponent(slot0_2._tf, typeof(DftAniEvent))

			slot0_2.aniDft:SetTriggerEvent(function ()
				slot0_2:Push()
			end)

			slot0_2.dragTrigger = GetOrAddComponent(slot0_2._tf, "EventTriggerListener")

			slot0_2.dragTrigger:AddPointDownFunc(function (slot0, slot1)
				if not slot0_2.canClick then
					return
				end

				slot0_2.canClick = false
				slot0_2.charging = true
				slot0_2.originScreenY = slot1.position.y
				slot0_2.originY = slot0_2._tf.anchoredPosition.y

				slot0_2:Charge()
			end)
			slot0_2.dragTrigger:AddDragFunc(function (slot0, slot1)
				local slot3
				if not slot0_2.charging then
					return
				end

				slot3 = slot1.position.y - slot0_2.originScreenY + slot0_2.originY
				slot3 = slot12_0[1] <= slot3 and slot3 or slot12_0[1]

				setLocalPosition(slot0_2._tf, Vector2(slot0_2._tf.anchoredPosition.x, slot3 <= slot12_0[2] and slot3 or slot12_0[2]))
			end)
			slot0_2.dragTrigger:AddPointUpFunc(function (slot0, slot1)
				if not slot0_2.charging then
					return
				end

				slot0_2.charging = false

				slot0_2.animator:SetInteger("Throw", slot0_2.phase)
				slot0_2.animator:SetInteger("Charge", 0)
			end)
			slot0_2._event:bind(slot43_0, function (slot0, slot1, slot2)
				slot0_2.animator:SetInteger("Result", slot1.result)
			end)
			slot0_2._event:bind(slot44_0, function (slot0, slot1, slot2)
				slot0_2:Reset()
				slot0_2:Start()
			end)
			slot0_2:Reset()
		end,
		Start = function (slot0)
			slot0.canClick = true
		end,
		Reset = function (slot0)
			setActive(slot0.powerTF, false)
			setLocalPosition(slot0._tf, slot11_0)
			slot0.animator:SetInteger("Charge", 0)
			slot0.animator:SetInteger("Throw", 0)
			slot0.animator:SetInteger("Result", 0)
			slot0.animator:Play("WaitA")

			slot0.power = 0
			slot0.phase = 0
			slot0.charging = false
			slot0.canClick = false
			slot0.powerSlider.value = 0
		end,
		InitPowerSlider = function (slot0)
			local slot1, slot2
			slot1 = 24
			slot2 = 162
			findTF(slot0.powerTF, "progress/green").sizeDelta = Vector2(slot9_0[1] / slot9_0[3] * slot2, slot1)
			findTF(slot0.powerTF, "progress/green/yellow").sizeDelta = Vector2((slot9_0[2] - slot9_0[1]) / slot9_0[3] * slot2, slot1)
			findTF(slot0.powerTF, "progress/green/yellow/red").sizeDelta = Vector2((slot9_0[3] - slot9_0[2]) / slot9_0[3] * slot2, slot1)
		end,
		Charge = function (slot0_2)
			setActive(slot0_2.powerTF, true)
			setActive(findTF(slot0_2.powerTF, "binghu_huoyan"), false)

			slot0_2.phase = slot6_0

			slot0_2.animator:SetInteger("Charge", slot0_2.phase)
			LeanTween.value(go(slot0_2._tf), slot0_2.power, slot9_0[3], slot10_0):setOnUpdate(System.Action_float(function (slot0)
				slot0_2.power = slot0
				slot0_2.powerSlider.value = slot0_2.power / slot9_0[3]

				if slot0_2.phase == slot6_0 and slot9_0[1] <= slot0_2.power then
					slot0_2.phase = slot7_0

					slot0_2.animator:SetInteger("Charge", slot0_2.phase)
				elseif slot0_2.phase == slot7_0 and slot9_0[2] <= slot0_2.power then
					slot0_2.phase = slot8_0

					slot0_2.animator:SetInteger("Charge", slot0_2.phase)
					setActive(findTF(slot0_2.powerTF, "binghu_huoyan"), true)
				end

				if not slot0_2.charging then
					LeanTween.cancel(go(slot0_2._tf))
				end
			end))
		end,
		Push = function (slot0)
			slot0._event:emit(slot40_0, {
				power = slot0.power
			})
			setActive(slot0.powerTF, false)
		end
	}

	slot2:Ctor()

	return slot2
end

slot49_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		Ctor = function (slot0_2)
			slot0_2.tpls = slot0_1
			slot0_2._event = slot2_1
			slot0_2.player = slot1_1
			slot0_2.scene = slot0_2.player.parent

			slot0_2._event:bind(slot40_0, function (slot0, slot1, slot2)
				if slot0_2.isPush then
					return
				end

				slot0_2:Push(slot1.power)
			end)
			slot0_2._event:bind(slot44_0, function (slot0, slot1, slot2)
				slot0_2:Reset()
				slot0_2:Start()
			end)
			slot0_2._event:bind(slot45_0, function (slot0, slot1, slot2)
				slot0_2:Pause()
			end)
			slot0_2._event:bind(slot46_0, function (slot0, slot1, slot2)
				slot0_2:Resume()
			end)
			slot0_2:Reset()
		end,
		Start = function (slot0)
		end,
		RandomRole = function (slot0_2)
			if slot0_2._tf then
				slot0_2._tf:SetParent(slot0_2.tpls, false)
				setActive(slot0_2._tf, false)
			end

			slot0_2._tf = slot0_2.tpls:GetChild(math.random(1, 4) - 1)

			setActive(slot0_2._tf, true)

			slot0_2.speedTF = findTF(slot0_2._tf, "speed")

			setActive(slot0_2.speedTF, slot16_0)

			slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))
			slot0_2.rigbody = GetComponent(slot0_2._tf, "Rigidbody2D")
			slot0_2.rigbody.velocity = Vector2.zero
			slot0_2.phyItem = GetComponent(slot0_2._tf, "Physics2DItem")

			slot0_2.phyItem.CollisionEnter:RemoveAllListeners()
			slot0_2.phyItem.CollisionEnter:AddListener(function (slot0)
				slot0_2:OnCollision(slot0)
			end)
		end,
		Reset = function (slot0)
			slot0:RandomRole()

			slot0.rigbody.velocity = Vector2.zero

			slot0._tf:SetParent(findTF(slot0.player, "chargePos"), false)
			setText(slot0.speedTF, 0)
			setLocalPosition(slot0._tf, Vector2.zero)
			setLocalScale(slot0._tf, Vector2.one)
			slot0.animator:Play("Neutral")
			slot0.animator:SetBool("Stop", false)
			slot0.animator:SetInteger("Result", 0)
			slot0.animator:SetInteger("SpeedPhase", 0)

			slot0.isPush = false
			slot0.isStop = true
			slot0.phase = 0
		end,
		Step = function (slot0)
			local slot1
			if slot16_0 then
				setText(slot0.speedTF, slot0.rigbody.velocity:Magnitude())
			end

			if not slot0.isPush or slot0.isStop then
				return
			end

			slot1 = slot0:GetSpeed()

			slot0._event:emit(slot41_0, {
				speed = slot1
			})

			if slot14_0[1] < slot1 then
				slot0.animator:SetInteger("SpeedPhase", 1)
			elseif slot14_0[2] < slot1 then
				slot0.animator:SetInteger("SpeedPhase", 2)
			elseif slot14_0[3] < slot1 then
				slot0.animator:SetInteger("SpeedPhase", 3)
			end

			if slot1 < slot15_0 then
				slot0.animator:SetBool("Stop", true)

				slot0.isStop = true

				slot0:Result()
			end
		end,
		Push = function (slot0, slot1)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)

			slot0.isPush = true
			slot0.isStop = false

			slot0._tf:SetParent(slot0.scene, true)

			slot0.rigbody.velocity = Vector2(slot13_0.x - slot0._tf.anchoredPosition.x, slot13_0.y - slot0._tf.anchoredPosition.y):Normalize():Mul(slot1)

			slot0:Slip()
		end,
		Slip = function (slot0)
			slot0.animator:SetBool("Stop", false)

			slot0.isStop = false
		end,
		OnCollision = function (slot0, slot1)
			local slot2, slot3, slot4, slot5
			slot0.animator:SetTrigger("Hit")
			slot0._event:emit(slot42_0)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot3_0)

			slot2 = slot1.collider.gameObject.name
			slot3 = 0
			slot4 = Vector2(1, 0)
			slot5 = Vector2(slot0.rigbody.velocity.x, slot0.rigbody.velocity.y)

			if slot2 == "wall" then
				slot5:Mul(slot17_0.wall)

				slot3 = slot35_0.wall

				slot4:Mul(slot18_0.wall)
			elseif slot2 == "oil" then
				slot5:Mul(slot17_0.oil)

				slot3 = slot35_0.oil

				slot4:Mul(slot18_0.oil)
			elseif slot2 == "cube" then
				slot5:Mul(slot17_0.cube)

				slot3 = slot35_0.cube

				slot4:Mul(slot18_0.cube)
			elseif slot2 == "miner" then
				slot5:Mul(slot17_0.miner)

				slot3 = slot35_0.miner

				slot4:Mul(slot18_0.miner)
			elseif slot2 == "walker" then
				slot5:Mul(slot17_0.walker)

				slot3 = slot35_0.walker

				slot4:Mul(slot18_0.walker)
			end

			slot0.rigbody.velocity = slot0.rigbody.velocity:Sub(slot5)
			slot0.rigbody.velocity = slot0.rigbody.velocity:Add(slot4)

			slot0._event:emit(slot47_0, {
				score = slot3,
				pos = slot0._tf.anchoredPosition
			})
		end,
		Result = function (slot0)
			local slot2, slot3
			slot2 = Vector2.Distance(slot27_0, Vector2(slot0._tf.anchoredPosition.x, slot0._tf.anchoredPosition.y / slot28_0))
			slot3 = 0
			slot3 = slot2 <= slot29_0[1] and 1 or slot2 <= slot29_0[2] and 2 or slot2 <= slot29_0[3] and 3 or 4

			slot0.animator:SetInteger("Result", slot3)
			slot0._event:emit(slot43_0, {
				result = slot3
			})

			if slot3 == 0 or slot3 == 4 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot5_0)
			else
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot4_0)
			end
		end,
		Pause = function (slot0)
			slot0.speedRecord = slot0.rigbody.velocity
			slot0.rigbody.velocity = Vector2.zero
			slot0.animator.speed = 0
		end,
		Resume = function (slot0)
			slot0.rigbody.velocity = slot0.speedRecord
			slot0.animator.speed = 1
		end,
		GetSpeed = function (slot0)
			return slot0.rigbody.velocity:Magnitude()
		end
	}

	slot3:Ctor()

	return slot3
end

slot50_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Ctor = function (slot0_2)
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))

			slot0_2._event:bind(slot40_0, function (slot0, slot1, slot2)
				slot0_2:TurnLeft()
			end)
			slot0_2._event:bind(slot42_0, function (slot0, slot1, slot2)
				slot0_2:Hit()
			end)
			slot0_2._event:bind(slot43_0, function (slot0, slot1, slot2)
				slot0_2:Result(slot1.result)
			end)
			slot0_2._event:bind(slot44_0, function (slot0, slot1, slot2)
				slot0_2:Reset()
				slot0_2:Start()
			end)
		end,
		Start = function (slot0)
		end,
		Reset = function (slot0)
			slot0.animator:SetInteger("Result", 0)
			slot0.animator:Play("WaitA")
		end,
		TurnLeft = function (slot0)
			slot0.animator:SetTrigger("TurnLeft")
		end,
		Result = function (slot0, slot1)
			slot0.animator:SetInteger("Result", slot1)
		end,
		Hit = function (slot0)
			slot0.animator:SetTrigger("Hit")
		end
	}

	slot2:Ctor()

	return slot2
end

slot51_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Ctor = function (slot0_2)
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))

			slot0_2._event:bind(slot44_0, function (slot0, slot1, slot2)
				slot0_2:NextRound()
			end)
			slot0_2:Reset()
		end,
		Start = function (slot0)
			slot0:NextRound()
		end,
		Reset = function (slot0)
			slot0.animator:SetInteger("Round", 0)
			slot0.animator:Play("IdleA")

			slot0.roundNum = 1
		end,
		NextRound = function (slot0)
			slot0.animator:SetInteger("Round", slot0.roundNum)

			if slot0.roundNum == 3 then
				slot0.roundNum = 1
			else
				slot0.roundNum = slot0.roundNum + 1
			end
		end
	}

	slot2:Ctor()

	return slot2
end

slot52_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		Ctor = function (slot0_2)
			slot0_2._tf = slot0_1
			slot0_2._event = slot1_1
			slot0_2.config = slot37_0.miner
			slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))
			slot0_2.phyItem = GetComponent(slot0_2._tf, "Physics2DItem")

			slot0_2.phyItem.CollisionEnter:AddListener(function (slot0)
				slot0_2:OnCollision()
			end)

			slot0_2.phyGrazeItem = GetComponent(findTF(slot0_2._tf, "GrazeCollider"), "Physics2DItem")

			slot0_2.phyGrazeItem.TriggerEnter:AddListener(function (slot0)
				slot0_2:OnGrazeTrigger(slot0)
			end)
			slot0_2._event:bind(slot41_0, function (slot0, slot1, slot2)
				slot0_2.hitSpeed = slot1.speed
			end)
			slot0_2:Reset()
		end,
		Start = function (slot0)
		end,
		Reset = function (slot0)
			slot0.isClash = false
			slot0.hitSpeed = 0
		end,
		OnCollision = function (slot0)
			local slot1
			slot0.isClash = true
			slot1 = 0

			if slot19_0[3] < slot0.hitSpeed then
				slot1 = 3
			elseif slot19_0[2] < slot0.hitSpeed then
				slot1 = 2
			elseif slot19_0[1] < slot0.hitSpeed then
				slot1 = 1
			end

			slot0.animator:SetInteger("Speed", slot1)
			slot0.animator:SetTrigger("Clash")
		end,
		OnGrazeTrigger = function (slot0_2, slot1)
			if slot1.gameObject.name ~= "Ayanami" then
				return
			end

			onDelayTick(function ()
				if slot0_2.isClash then
					return
				end

				slot0_2.animator:SetTrigger("Graze")
			end, 0.3)
		end
	}

	slot2:Ctor()

	return slot2
end

slot53_0 = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = 1000

	slot2.Ctor = function(slot0_2)
		slot0_2._tf = slot0_1
		slot0_2._event = slot1_1
		slot0_2.config = slot37_0.walker
		slot0_2.obstacleTF = slot0_2._tf.parent
		slot0_2.bgFrontTF = findTF(slot0_2.obstacleTF.parent.parent, "bg_front")
		slot0_2.animator = GetComponent(slot0_2._tf, typeof(Animator))
		slot0_2.rigbody = GetComponent(slot0_2._tf, "Rigidbody2D")
		slot0_2.phyItem = GetComponent(slot0_2._tf, "Physics2DItem")

		slot0_2.phyItem.CollisionEnter:AddListener(function (slot0)
			slot0_2:OnCollision(slot0)
		end)
		slot0_2._event:bind(slot41_0, function (slot0, slot1, slot2)
			slot0_2.hitSpeed = slot1.speed
		end)
		slot0_2._event:bind(slot45_0, function (slot0, slot1, slot2)
			slot0_2:Pause()
		end)
		slot0_2._event:bind(slot46_0, function (slot0, slot1, slot2)
			slot0_2:Resume()
		end)
	end

	slot2.SetPath = function(slot0, slot1)
		slot0.pathType = slot1
	end

	slot2.Start = function(slot0)
		slot0:WalkPath()
	end

	slot2.Reset = function(slot0)
		setActive(slot0._tf, false)
		setLocalPosition(slot0._tf, Vector2(-1400, 0))

		slot0.rigbody.velocity = Vector2.zero
		slot0.isJumpDown = false
		slot0.isJumpUp = false
		slot0.isForwardNorth = false
		slot0.isForwardSouth = false
		slot0.hitSpeed = 0
		slot0.pathType = 0
	end

	slot2.OnCollision = function(slot0, slot1)
		local slot2
		slot0.animator:SetTrigger("Clash")

		slot2 = 0

		if slot20_0[3] < slot0.hitSpeed then
			slot2 = 3
		elseif slot20_0[2] < slot0.hitSpeed then
			slot2 = 2
		elseif slot20_0[1] < slot0.hitSpeed then
			slot2 = 1
		end

		slot0.animator:SetInteger("Speed", slot2)

		slot0.rigbody.velocity = Vector2.zero
	end

	slot2.WalkPath = function(slot0)
		if slot0.pathType == slot25_0 or slot0.pathType == slot26_0 then
			setLocalPosition(slot0._tf, slot21_0)
			slot0._tf:SetParent(slot0.bgFrontTF, false)

			slot0.isForwardNorth = true

			slot0.animator:SetBool("IsNorth", true)
			slot0:WalkNorth()
		elseif slot0.pathType == slot23_0 or slot0.pathType == slot24_0 then
			setLocalPosition(slot0._tf, slot22_0)
			slot0._tf:SetParent(slot0.obstacleTF, false)

			slot0.isForwardSouth = true

			slot0.animator:SetBool("IsSouth", true)
			slot0:WalkSouth()
		end
	end

	slot2.WalkNorth = function(slot0)
		slot0.animator:SetTrigger("WalkN")

		slot0.rigbody.velocity = Vector2(0, 1.5)
	end

	slot2.JumpNorth = function(slot0)
		slot0.animator:SetTrigger("JumpN")

		if slot0.isJumpUp then
			slot0:WalkNorth()
		elseif slot0.pathType == slot26_0 then
			slot0:WalkNorthwest()
		else
			slot0:WalkNorth()
		end
	end

	slot2.WalkNorthwest = function(slot0)
		slot0.animator:SetTrigger("WalkNW")

		slot0.rigbody.velocity = Vector2(-1.5, 1.5)
	end

	slot2.WalkSouth = function(slot0)
		slot0.animator:SetTrigger("WalkS")

		slot0.rigbody.velocity = Vector2(0, -1.5)
	end

	slot2.JumpSouth = function(slot0)
		slot0.animator:SetTrigger("JumpS")

		if slot0.isJumpDown then
			slot0:WalkSouth()
		elseif slot0.pathType == slot24_0 then
			slot0:WalkSouthwest()
		else
			slot0:WalkSouth()
		end
	end

	slot2.WalkSouthwest = function(slot0)
		slot0.animator:SetTrigger("WalkSW")

		slot0.rigbody.velocity = Vector2(-1.5, -1.5)
	end

	slot2.Step = function(slot0_2)
		local slot1
		slot1 = slot0_2._tf.anchoredPosition.y

		if slot3_1 < slot1 or slot1 < -slot3_1 then
			slot0_2.rigbody.velocity = Vector2.zero

			return
		end

		if slot0_2.isForwardNorth then
			if not slot0_2.isJumpDown and slot1 >= -470 then
				slot0_2.isJumpDown = true

				slot0_2:JumpNorth()
				onDelayTick(function ()
					slot0_2._tf:SetParent(slot0_2.obstacleTF, false)
				end, 0.3)
			end

			if not slot0_2.isJumpUp and slot1 >= 310 then
				slot0_2.isJumpUp = true

				slot0_2:JumpNorth()
			end
		end

		if slot0_2.isForwardSouth then
			if not slot0_2.isJumpUp and slot1 <= 370 then
				slot0_2.isJumpUp = true

				slot0_2:JumpSouth()
			end

			if not slot0_2.isJumpDown and slot1 <= -420 then
				slot0_2.isJumpDown = true

				slot0_2:JumpSouth()
				onDelayTick(function ()
					slot0_2._tf:SetParent(slot0_2.bgFrontTF, false)
				end, 0.3)
			end
		end
	end

	slot2.Pause = function(slot0)
		slot0.speedRecord = slot0.rigbody.velocity
		slot0.rigbody.velocity = Vector2.zero
		slot0.animator.speed = 0
	end

	slot2.Resume = function(slot0)
		slot0.rigbody.velocity = slot0.speedRecord
		slot0.animator.speed = 1
	end

	slot2:Ctor()

	return slot2
end

slot0_0.getUIName = function(slot0)
	return "CurlingGameUI"
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:initController()
	slot0:updateMainUI()
	slot0:openMainUI()
	slot0:AutoFitScreen()
end

slot0_0.AutoFitScreen = function(slot0)
	local slot1, slot6
	slot1 = Screen.width / Screen.height
	slot6 = nil
	slot6 = (1.7777777777777777 > slot1 or math.clamp(1080 * slot1 / 2331, 1, 2)) and math.clamp(1920 / slot1 / slot0._tf:Find("bg_back").rect.height, 1, 2)

	setLocalScale(slot0._tf, {
		x = slot6,
		y = slot6,
		z = slot6
	})
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot43_0, function (slot0, slot1, slot2)
		local slot3
		if slot1.result ~= slot34_0 then
			slot0_1:addScore(slot30_0[slot1.result])
		end

		slot3 = slot0_1

		slot3:obsFadeOut()
		onDelayTick(function ()
			slot0_1:nextRoundGame()
		end, slot36_0)
	end)
	slot0_1:bind(slot47_0, function (slot0, slot1, slot2)
		if slot1.score and slot1.score ~= 0 then
			slot0_1:addScore(slot1.score, slot1.pos)
		end
	end)
end

slot0_0.initData = function(slot0_1)
	local slot1_1
	slot1_1 = Application.targetFrameRate
	slot1_1 = slot1_1 or 60

	if slot1_1 > 60 then
		slot1_1 = 60
	end

	slot0_1.needManualSimulate = true
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()

		if slot0_1.needManualSimulate then
			Physics2D.Simulate(1 / slot1_1)
		end
	end, 1 / slot1_1, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot2, slot3, slot4, slot5, slot6, slot10
	slot0_1.clickMask = slot0_1._tf:Find("ui/click_mask")
	slot0_1.mainUI = slot0_1._tf:Find("ui/main_ui")
	slot0_1.listScrollRect = GetComponent(findTF(slot0_1.mainUI, "item_list"), typeof(ScrollRect))

	onButton(slot0_1, slot0_1.mainUI:Find("skin_btn"), function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SKINSHOP, {
			skinId = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.skin_shop_id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("return_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK_PRESSED)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("main_btn"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.CurlingGame_tips1.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("start_btn"), function ()
		slot0_1:readyStart()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("rank_btn"), function ()
	end, SFX_PANEL)

	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.listScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, slot0_1.mainUI:Find("right_panel/arrows_up"), function ()
		local slot0
		slot0 = slot0_1.listScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.listScrollRect, 0, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mainUI:Find("right_panel/arrows_down"), function ()
		local slot0
		slot0 = slot0_1.listScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.listScrollRect, 0, slot0)
	end, SFX_PANEL)

	slot2 = slot0_1.mainUI:Find("item_tpl")
	slot0_1.itemList = {}
	slot3 = pg.mini_game[slot0_1:GetMGData().id].simple_config_data.drop

	for slot7 = 1, #slot3 do
		local slot8_1, slot11_1
		slot8_1 = tf(instantiate(slot2))
		slot8_1.name = "item_" .. slot7
		slot11_1 = slot0_1.mainUI

		setParent(slot8_1, slot11_1:Find("item_list/Viewport/Content"))
		GetSpriteFromAtlasAsync("ui/minigameui/curlinggameui_atlas", "text_" .. slot7, function (slot0)
			setImageSprite(slot8_1:Find("bg/text"), slot0, true)
		end)
		setActive(slot8_1, true)
		table.insert(slot0_1.itemList, slot8_1)

		slot10 = slot8_1:Find("award")
		slot11_1 = {
			type = slot3[slot7][1],
			id = slot3[slot7][2],
			count = slot3[slot7][3]
		}

		updateDrop(slot10, slot11_1)
		onButton(slot0_1, slot10, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)
	end

	slot0_1.rankUI = findTF(slot0_1._tf, "ui/rank_ui")

	slot0_1:openRankUI(false)

	slot4 = GetComponent(findTF(slot0_1.rankUI, "ad/img/score"), typeof(Image))

	slot4:SetNativeSize()

	slot0_1._rankImg = findTF(slot0_1.rankUI, "ad/img")
	slot0_1._rankBtnClose = findTF(slot0_1.rankUI, "ad/btnClose")
	slot0_1._rankContent = findTF(slot0_1.rankUI, "ad/list/content")
	slot0_1._rankItemTpl = findTF(slot0_1.rankUI, "ad/list/content/itemTpl")
	slot0_1._rankEmpty = findTF(slot0_1.rankUI, "ad/empty")
	slot0_1._rankDesc = findTF(slot0_1.rankUI, "ad/desc")
	slot0_1._rankItems = {}

	setActive(slot0_1._rankItemTpl, false)
	onButton(slot0_1._event, findTF(slot0_1.rankUI, "ad/close"), function ()
		slot0_1:openRankUI(false)
	end, SFX_CANCEL)
	onButton(slot0_1._event, slot0_1._rankBtnClose, function ()
		slot0_1:openRankUI(false)
	end, SFX_CANCEL)
	setText(slot0_1._rankDesc, i18n("pipe_minigame_rank"))

	slot4 = slot0_1._tf
	slot0_1.countUI = slot4:Find("ui/count_ui")
	slot5 = slot0_1.countUI
	slot0_1.countAnimator = GetComponent(slot5:Find("count"), typeof(Animator))
	slot5 = slot0_1.countUI
	slot0_1.countDft = GetOrAddComponent(slot5:Find("count"), typeof(DftAniEvent))
	slot4 = slot0_1.countDft

	slot4:SetTriggerEvent(function ()
	end)

	slot4 = slot0_1.countDft

	slot4:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:startGame()
	end)

	slot4 = slot0_1._tf
	slot0_1.pauseUI = slot4:Find("ui/pause_ui")
	slot6 = slot0_1.pauseUI

	onButton(slot0_1, slot6:Find("ad/panel/sure_btn"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)

	slot4 = slot0_1._tf
	slot0_1.returnUI = slot4:Find("ui/return_ui")
	slot6 = slot0_1.returnUI

	onButton(slot0_1, slot6:Find("ad/panel/sure_btn"), function ()
		setActive(slot0_1.returnUI, false)
		slot0_1:resumeGame()
		slot0_1:endGame()
	end, SFX_PANEL)

	slot6 = slot0_1.returnUI

	onButton(slot0_1, slot6:Find("ad/panel/cancel_btn"), function ()
		setActive(slot0_1.returnUI, false)
		slot0_1:resumeGame()
	end, SFX_PANEL)

	slot4 = slot0_1._tf
	slot0_1.endUI = slot4:Find("ui/end_ui")
	slot6 = slot0_1.endUI

	onButton(slot0_1, slot6:Find("ad/panel/end_btn"), function ()
		setActive(slot0_1.endUI, false)
		slot0_1:openMainUI()
	end, SFX_PANEL)

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.initGameUI = function(slot0_1)
	slot0_1.gameUI = slot0_1._tf:Find("ui/game_ui")
	slot0_1.roundTF = slot0_1.gameUI:Find("score_panel/round_text")
	slot0_1.scoreTF = slot0_1.gameUI:Find("score_panel/score_text")

	onButton(slot0_1, slot0_1.gameUI:Find("pause_btn"), function ()
		slot0_1:pauseGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, slot0_1.gameUI:Find("return_btn"), function ()
		slot0_1:pauseGame()
		setActive(slot0_1.returnUI, true)
	end)

	slot0_1.scoreGroup = slot0_1.gameUI:Find("score_group")

	setActive(slot0_1._tf:Find("bg_front/wall"), slot39_0)
end

slot0_0.initController = function(slot0)
	slot0.scene = slot0._tf:Find("scene")
	slot0.gridTF = slot0._tf:Find("ui/grid")
	slot0.player = slot48_0(slot0.scene:Find("player"), slot0)
	slot0.phy = slot0.scene:Find("Ayanami_phy")
	slot0.drawDot = slot0.scene:Find("draw_dot")
	slot0.curlingTpls = slot0.scene:Find("curling_Tpl")
	slot0.curling = slot49_0(slot0.curlingTpls, slot0.player._tf, slot0)
	slot0.ofunya = slot50_0(slot0._tf:Find("bg_back/07_Ofunya"), slot0)
	slot0.manjuu = slot51_0(slot0._tf:Find("bg_back/08_Manjuu"), slot0)
	slot0.walker = slot53_0(slot0.scene:Find("obstacle/walker"), slot0)
	slot0.obsTF = slot0._tf:Find("scene/obstacle")
	slot0.obsCanvas = GetComponent(slot0.obsTF, typeof(CanvasGroup))
	slot0.obsTpl = slot0._tf:Find("scene/obstacle_Tpl")
	slot0.minerGroups = slot0.obsTF:Find("miner_groups")
	slot0.oilGroups = slot0.obsTF:Find("oil_groups")
	slot0.cubeGroups = slot0.obsTF:Find("cube_groups")
end

slot0_0.updateMainUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.itemList do
		setActive(slot0.itemList[slot6]:Find("lock"), false)
		setActive(slot0.itemList[slot6]:Find("finish"), false)

		if slot6 <= slot1 then
			setActive(slot0.itemList[slot6]:Find("finish"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			-- Nothing
		elseif slot1 >= slot6 or slot6 > slot1 + slot2 then
			setActive(slot0.itemList[slot6]:Find("lock"), true)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.listScrollRect, 0, slot4)
	slot0:checkGet()
end

slot0_0.updateRankUI = function(slot0, slot1)
	for slot5 = 1, #slot1 do
		slot6 = nil

		if slot5 > #slot0._rankItems then
			slot7 = tf(instantiate(slot0._rankItemTpl))

			setActive(slot7, false)
			setParent(slot7, slot0._rankContent)
			table.insert(slot0._rankItems, slot7)
		end

		slot6 = slot0._rankItems[slot5]

		slot0:setRankItemData(slot6, slot1[slot5], slot5)
		setActive(slot6, true)
	end

	for slot5 = #slot1 + 1, #slot0._rankItems do
		setActive(slot0._rankItems, false)
	end

	setActive(slot0._rankEmpty, #slot1 == 0)
	setActive(slot0._rankImg, #slot1 > 0)
end

slot0_0.checkGet = function(slot0)
	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

slot0_0.openMainUI = function(slot0)
	setActive(slot0.gameUI, false)
	setActive(slot0.mainUI, true)
	slot0:updateMainUI()
end

slot0_0.openRankUI = function(slot0_1, slot1)
	setActive(slot0_1.rankUI, slot1)

	if slot1 then
		pg.m02:sendNotification(GAME.MINI_GAME_FRIEND_RANK, {
			id = slot0_1:GetMGData().id,
			callback = function (slot0)
				local slot1, slot6
				slot1 = {}

				for slot5 = 1, #slot0 do
					slot6 = {}

					for slot10, slot11 in pairs(slot0[slot5]) do
						slot6[slot10] = slot11
					end

					table.insert(slot1, slot6)
				end

				table.sort(slot1, function (slot0, slot1)
					if slot0.score ~= slot1.score then
						return slot1.score < slot0.score
					elseif slot0.time_data ~= slot1.time_data then
						return slot1.time_data < slot0.time_data
					else
						return slot0.player_id < slot1.player_id
					end
				end)
				slot0_1:updateRankUI(slot1)
			end
		})
	end
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.mainUI, false)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0)
	slot0:resetGame()
end

slot0_0.resetGame = function(slot0)
	slot0.gameStartFlag = false
	slot0.gamePause = false
	slot0.gameEndFlag = false
	slot0.scoreNum = 0
	slot0.roundNum = 1

	slot0.player:Reset()
	slot0.curling:Reset()
	slot0.ofunya:Reset()
	slot0.manjuu:Reset()
	slot0.walker:Reset()
end

slot0_0.startGame = function(slot0)
	setActive(slot0.gameUI, true)
	slot0:CoordinateGrid(slot0.gridTF)

	slot0.gameStartFlag = true

	slot0.player:Start()
	slot0.curling:Start()
	slot0.ofunya:Start()
	slot0.manjuu:Start()
	slot0:staticObsStart()
	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.staticObsStart = function(slot0)
	local slot2, slot3, slot5, slot6, slot13, slot14, slot15
	setActive(slot0.obsTF, true)

	slot0.obsCanvas.alpha = 1

	slot0.walker:Reset()

	slot2 = slot37_0.walker

	if math.random() <= slot2.appear then
		local slot4_1
		setActive(slot0.walker._tf, true)
		setLocalScale(slot0.walker._tf, Vector2(slot38_0.walker, slot38_0.walker))

		slot3 = slot2.path[math.random(1, #slot2.path)]

		slot0.walker:SetPath(slot3)

		slot4_1 = {}

		if slot3 == slot26_0 then
			slot4_1 = {
				8,
				11,
				12,
				14,
				15,
				18,
				17,
				21
			}
		elseif slot3 == slot24_0 then
			slot4_1 = {
				5,
				9,
				10,
				14,
				15,
				19,
				20,
				24
			}
		end

		slot5 = function(slot0)
			for slot4, slot5 in ipairs(slot4_1) do
				if slot0 == slot5 then
					return true
				end
			end

			return false
		end

		slot6 = {}

		for slot10, slot11 in ipairs(slot0.grids) do
			if not slot5(slot10) then
				table.insert(slot6, slot11)
			end
		end

		slot0.grids = slot6

		slot0.walker:Start()
	end

	removeAllChildren(slot0.oilGroups)

	for slot6, slot7 in ipairs(slot37_0.oil) do
		if math.random() <= slot7.appear then
			for slot12 = 1, slot7.num do
				slot13 = cloneTplTo(slot0.obsTpl:Find("oil_Tpl"), slot0.oilGroups, "oil")

				setActive(slot13, true)

				slot14 = math.random(1, #slot0.grids)

				setLocalPosition(slot13, Vector2(slot0.grids[slot14].x, slot0.grids[slot14].y))
				setLocalScale(slot13, Vector2(slot38_0.oil, slot38_0.oil))
				table.remove(slot0.grids, slot14)
			end
		end
	end

	removeAllChildren(slot0.cubeGroups)

	for slot6, slot7 in ipairs(slot37_0.cube) do
		if math.random() <= slot7.appear then
			for slot12 = 1, slot7.num do
				slot13 = cloneTplTo(slot0.obsTpl:Find("cube_Tpl"), slot0.cubeGroups, "cube")

				setActive(slot13, true)

				slot14 = math.random(1, #slot0.grids)

				setLocalPosition(slot13, Vector2(slot0.grids[slot14].x, slot0.grids[slot14].y))
				setLocalScale(slot13, Vector2(slot38_0.cube, slot38_0.cube))
				table.remove(slot0.grids, slot14)
			end
		end
	end

	removeAllChildren(slot0.minerGroups)

	slot0.minerControls = {}

	for slot6, slot7 in ipairs(slot37_0.miner) do
		if math.random() <= slot7.appear then
			for slot12 = 1, slot7.num do
				slot13 = cloneTplTo(slot0.obsTpl:Find("miner_Tpl"), slot0.minerGroups, "miner")

				setActive(slot13, true)
				table.insert(slot0.minerControls, slot52_0(slot13, slot0))

				slot15 = math.random(1, #slot0.grids)

				setLocalPosition(slot13, Vector2(slot0.grids[slot15].x, slot0.grids[slot15].y))
				setLocalScale(slot13, Vector2(slot38_0.miner, slot38_0.miner))
				table.remove(slot0.grids, slot15)
			end
		end
	end
end

slot0_0.obsFadeOut = function(slot0_1)
	local slot1
	slot1 = slot0_1:managedTween(LeanTween.value, function ()
		setActive(slot0_1.obsTF, false)
	end, go(slot0_1.obsTF), 1, 0, 0.5)

	slot1:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.obsCanvas.alpha = slot0
	end))
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gamePause or slot0.gameEndFlag then
		return
	end

	if IsUnityEditor then
		-- Nothing
	end
end

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0.curling:Step()
	slot0.walker:Step()
	slot0:updateGameUI()
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.updateGameUI = function(slot0)
	setText(slot0.scoreTF, slot0.scoreNum)
	setText(slot0.roundTF, "Round " .. slot0.roundNum)
end

slot0_0.addScore = function(slot0, slot1, slot2)
	local slot3
	slot3 = cloneTplTo(slot0.gameUI:Find("score_tf"), slot0.scoreGroup)

	if slot2 then
		setLocalPosition(slot3, slot2)
	else
		setLocalPosition(slot3, Vector2(432, 144))
	end

	setActive(slot3, false)
	setActive(slot3, true)
	setText(slot3, "+" .. slot1)

	slot0.scoreNum = slot0.scoreNum + slot1
end

slot0_0.pauseGame = function(slot0)
	slot0.gamePause = true

	slot0:timerStop()
	slot0:changeSpeed(0)
	slot0:pauseManagedTween()
	slot0:emit(slot45_0)
end

slot0_0.resumeGame = function(slot0)
	slot0.gamePause = false

	slot0:changeSpeed(1)
	slot0:timerStart()
	slot0:resumeManagedTween()
	slot0:emit(slot46_0)
end

slot0_0.nextRoundGame = function(slot0)
	removeAllChildren(slot0.scoreGroup)

	if slot0.roundNum == 3 then
		slot0:endGame()
	else
		slot0.roundNum = slot0.roundNum + 1

		slot0:CoordinateGrid(slot0.gridTF)
		slot0:staticObsStart()
		slot0:emit(slot44_0)
	end
end

slot0_0.endGame = function(slot0_1)
	if slot0_1.gameEndFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.gameEndFlag = true

	setActive(slot0_1.clickMask, true)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		slot0_1.gameEndFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showEndUI()
	end, 0.1, nil)
end

slot0_0.showEndUI = function(slot0)
	local slot1, slot2, slot3, slot5, slot6
	setActive(slot0.endUI, true)

	slot1 = slot0.scoreNum
	slot2 = getProxy(MiniGameProxy):GetHighScore(slot0:GetMGData().id)

	if slot2 and true then
		slot3 = #slot2 > 0 and slot2[1]

		if not slot3 then
			slot3 = 0
		end
	end

	slot4 = slot2 and #slot2 > 1 and slot2[2] or 0

	setActive(slot0.endUI:Find("ad/panel/cur_score/new"), slot3 < slot1)

	if slot3 <= slot1 then
		slot3 = slot1
		slot5 = getProxy(MiniGameProxy)

		slot5:UpdataHighScore(slot0:GetMGData().id, {
			slot3,
			slot4
		})
	end

	slot6 = slot0.endUI:Find("ad/panel/cur_score")

	setText(slot0.endUI:Find("ad/panel/highest_score"), slot3)
	setText(slot6, slot1)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0:SendSuccess(0)
	end
end

slot0_0.CoordinateGrid = function(slot0, slot1)
	local slot2, slot6, slot8
	slot2 = Vector2(150, 150)
	slot3 = slot1.rect.width
	slot4 = slot1.rect.height
	slot5 = Vector2(slot1.anchoredPosition.x - slot3 / 2, slot1.anchoredPosition.y - slot4 / 2)
	slot6 = math.modf(slot4 / slot2.y)
	slot7 = slot4 % slot2.y / (slot6 + 1)
	slot8 = math.modf(slot3 / slot2.x)
	slot9 = slot3 % slot2.x / (slot8 + 1)
	slot0.grids = {}

	for slot13 = 1, slot8 do
		for slot17 = 1, slot6 do
			table.insert(slot0.grids, Vector2(slot5.x + slot13 * (slot9 + slot2.x) - slot2.x / 2, slot5.y + slot17 * (slot7 + slot2.y) - slot2.y / 2))
		end
	end
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0_0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0_0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.gameEndFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:pauseGame()
		setActive(slot0.returnUI, true)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	slot0:cleanManagedTween()

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
