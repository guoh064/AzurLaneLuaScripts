local slot0, slot4, slot5, slot10, slot11, slot1_0, slot2_0, slot3_0, slot6_0, slot7_0, slot8_0, slot9_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0
slot0 = class("GameRoomPokeView", import("..BaseMiniGameView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4 = {
	1000,
	230
}
slot5 = {
	300,
	100
}
slot6_0 = "backyard"
slot7_0 = "event:/ui/jida"
slot8_0 = "event:/ui/quanji"
slot9_0 = "event:/ui/baozhaxiaoshi"
slot10 = ""
slot11 = ""
slot12_0 = "event:/ui/ddldaoshu2"
slot13_0 = 0.5
slot14_0 = 90
slot15_0 = {
	{
		speed = 60,
		life = 1,
		enable_time = 1,
		type = 1,
		score = 100,
		damage_time = 1
	},
	{
		speed = 65,
		life = 1,
		enable_time = 1,
		type = 2,
		score = 150,
		damage_time = 1
	},
	{
		speed = 50,
		life = 2,
		enable_time = 2,
		type = 3,
		score = 200,
		damage_time = 1
	},
	{
		speed = 55,
		life = 1,
		enable_time = 1,
		type = 4,
		score = 150,
		damage_time = 1
	}
}
slot16_0 = {
	level_up_time = {
		0,
		20,
		40,
		60,
		80
	},
	enemy_apear_time = {
		2.5,
		2,
		1.5,
		1.5,
		1
	},
	enemy_max = {
		5,
		6,
		7,
		8,
		8
	},
	enemy_amounts = {
		{
			70,
			30
		},
		{
			70,
			30
		},
		{
			70,
			40
		},
		{
			70,
			40,
			20
		},
		{
			70,
			50,
			20
		}
	}
}
slot17_0 = 3
slot18_0 = {
	1,
	2,
	3
}
slot19_0 = 10
slot20_0 = 10

slot21_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			local slot1
			slot0_2._tf = slot0_1
			slot0_2._callback = slot1_1
			slot0_2._animator = GetComponent(slot0_2._tf, typeof(Animator))
			slot0_2._attakeCount = 0
			slot0_2._attakeCd = 0
			slot0_2._specialTime = 0
			slot0_2._specialCount = 0
			slot0_2.atkCollider = GetComponent(findTF(slot0_2._tf, "atkCollider"), typeof(BoxCollider2D))
			slot0_2.specialCollider = GetComponent(findTF(slot0_2._tf, "specialCollider"), typeof(BoxCollider2D))
			slot1 = GetComponent(slot0_2._tf, typeof(DftAniEvent))

			slot1:SetStartEvent(function ()
			end)
			slot1:SetTriggerEvent(function ()
				if slot0_2._callback then
					slot0_2._callback(slot0_2:getColliderData())

					if slot0_2:getSpecialState() then
						pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot8_0)
					end
				end
			end)
			slot1:SetEndEvent(function ()
			end)
		end,
		getColliderData = function (slot0)
			local slot1
			slot1 = nil
			slot1 = (not slot0:getSpecialState() or slot0.specialCollider) and slot0.atkCollider

			return {
				pos = slot1.bounds.min,
				boundsLength = {
					width = slot1.bounds.max.x - slot1.bounds.min.x,
					height = slot1.bounds.max.y - slot1.bounds.min.y
				},
				damage = slot0:getDamage()
			}
		end,
		atk = function (slot0)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot7_0)
			slot0._animator:SetTrigger("atk")

			slot0._attakeCd = slot13_0
		end,
		specialAtk = function (slot0)
			slot0._animator:SetTrigger("special")

			slot0._attakeCd = slot13_0
		end,
		getDamage = function (slot0)
			if slot0._specialTime > 0 then
				return 3
			end

			return 1
		end,
		reset = function (slot0)
			slot0._animator:SetTrigger("reset")
		end,
		setActive = function (slot0, slot1)
			SetActive(slot0._tf, slot1)
		end,
		setParent = function (slot0, slot1, slot2)
			SetParent(slot0._tf, slot1)
			slot0:setActive(slot2)
		end,
		attakeAble = function (slot0)
			return slot0._attakeCd == 0
		end,
		moveTo = function (slot0, slot1)
			slot1.y = slot1.y + 100
			slot0._tf.anchoredPosition = slot1
		end,
		attakeCount = function (slot0, slot1)
			slot0._attakeCount = slot0._attakeCount + slot1 * 4

			if slot0._attakeCount > 8 then
				slot0._attakeCount = 8
			end

			if slot0._attakeCount > 0 then
				slot0._animator.speed = 0
			end
		end,
		addSpecialCount = function (slot0, slot1)
			if slot0._specialTime == 0 then
				slot0._specialCount = slot0._specialCount + slot1

				if slot20_0 <= slot0._specialCount then
					slot0._specialCount = slot20_0
				end
			end
		end,
		useSpecial = function (slot0)
			if slot0._specialTime and slot20_0 <= slot0._specialCount then
				slot0._specialCount = 0
				slot0._specialTime = slot19_0

				return true
			end

			return false
		end,
		SetSiblingIndex = function (slot0, slot1)
			slot0._tf:SetSiblingIndex(slot1)
		end,
		getSpecialState = function (slot0)
			return slot0._specialTime > 0
		end,
		step = function (slot0)
			if slot0._attakeCount > 0 then
				slot0._attakeCount = slot0._attakeCount - 1

				if slot0._attakeCount == 0 then
					slot0._animator.speed = 1
				end
			end

			if slot0._attakeCd > 0 then
				slot0._attakeCd = slot0._attakeCd - Time.deltaTime
				slot0._attakeCd = slot0._attakeCd < 0 and 0 or slot0._attakeCd
			end

			if slot0._specialTime > 0 then
				slot0._specialTime = slot0._specialTime - Time.deltaTime
				slot0._specialTime = slot0._specialTime < 0 and 0 or slot0._specialTime
			end
		end,
		inSpecial = function (slot0)
			return slot0._specialTime > 0
		end,
		getSpecialData = function (slot0)
			return slot0._specialTime, slot0._specialCount
		end,
		clear = function (slot0)
			slot0._specialTime = 0
			slot0._specialCount = 0

			slot0:reset()
		end,
		useAtk = function (slot0)
			if slot0:inSpecial() then
				slot0:specialAtk()
			else
				slot0:atk()
			end
		end
	}

	slot2:ctor()

	return slot2
end

slot22_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			slot0_2.playerTpl = slot0_1
			slot0_2.sceneTf = slot1_1
			slot0_2._playerPos = findTF(slot0_2.sceneTf, "playerPos")
			slot0_2.uiCam = GameObject.Find("UICamera"):GetComponent("Camera")
			slot0_2.dragDelegate = GetOrAddComponent(findTF(slot0_2.sceneTf, "clickBounds"), "EventTriggerListener")
			slot0_2.dragDelegate.enabled = true

			slot0_2.dragDelegate:AddPointDownFunc(function (slot0, slot1)
				if slot0_2.player and slot0_2.player:attakeAble() then
					slot0_2.player:moveTo(slot0_2._playerPos:InverseTransformPoint(slot0_2.uiCam:ScreenToWorldPoint(slot1.pressPosition)))
					slot0_2.player:reset()
					slot0_2.player:useAtk()
				end
			end)
		end,
		createPlayer = function (slot0_2)
			if slot0_2.player == nil then
				slot0_2.player = slot21_0(tf(Instantiate(slot0_2.playerTpl)), function (slot0)
					slot0_2:playerActHand(slot0)
				end)

				slot0_2.player:setParent(slot0_2._playerPos, true)
			end
		end,
		playerActHand = function (slot0, slot1)
			if slot0.playerHandle then
				slot0.playerHandle(slot1)
			end
		end,
		setPlayerHandle = function (slot0, slot1)
			slot0.playerHandle = slot1
		end,
		step = function (slot0)
			if slot0.player then
				slot0.player:step()
			end
		end,
		getSpecialData = function (slot0)
			if slot0.player then
				return slot0.player:getSpecialData()
			end

			return nil, nil
		end,
		useSpecial = function (slot0)
			if slot0.player then
				return slot0.player:useSpecial()
			end
		end,
		attakeCount = function (slot0, slot1)
			if slot0.player then
				slot0.player:attakeCount(slot1)
			end
		end,
		addSpecialCount = function (slot0, slot1)
			if slot0.player then
				slot0.player:addSpecialCount(slot1)
			end
		end,
		clear = function (slot0)
			if slot0.player then
				slot0.player:clear()
			end
		end
	}

	slot2:ctor()

	return slot2
end

slot23_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0_2)
			local slot1
			slot0_2._tf = slot0_1
			slot0_2._data = slot1_1
			slot0_2._life = 0
			slot0_2._enable = false
			slot0_2._attakeAble = false
			slot0_2._animator = GetComponent(slot0_2._tf, typeof(Animator))
			slot0_2._boxCollider = GetComponent(slot0_2._tf, "BoxCollider2D")
			slot1 = GetComponent(slot0_2._tf, typeof(DftAniEvent))

			slot1:SetStartEvent(function ()
				if slot0_2._callback then
					slot0_2._callback(slot3_0)
				end
			end)
			slot1:SetTriggerEvent(function ()
				if slot0_2._callback then
					slot0_2._callback(slot2_0)
				end
			end)
			slot1:SetEndEvent(function ()
				slot0_2._enable = false

				if slot0_2._callback then
					slot0_2._callback(slot1_0)
				end
			end)
		end,
		setHandle = function (slot0, slot1)
			slot0._callback = slot1
		end,
		getSpeed = function (slot0)
			return slot0._data.speed
		end,
		step = function (slot0)
			if slot0._enableTime > 0 then
				slot0._enableTime = slot0._enableTime - Time.deltaTime

				if slot0._enableTime < 0 then
					slot0._enable = true
					slot0._enableTime = 0
				end
			end
		end,
		apear = function (slot0)
			slot0._animator:SetTrigger("pop")

			slot0._enableTime = math.random() * slot0._data.enable_time + 0.5
			slot0._life = slot0._data.life
			slot0._attakeAble = true
		end,
		stop = function (slot0)
			slot0._animator:SetBool("stop", true)
		end,
		damage = function (slot0, slot1)
			slot0._life = slot0._life - slot1

			if slot0._life <= 0 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot9_0)
				slot0:dead()
			else
				slot0._animator:SetTrigger("damage")

				slot0._enable = false
				slot0._enableTime = slot0._data.damage_time
			end
		end,
		dead = function (slot0)
			slot0._animator:SetTrigger("dead")

			slot0._enable = false
			slot0._enableTime = 0
			slot0._attakeAble = false
		end,
		steal = function (slot0)
			slot0._animator:SetTrigger("steal")

			slot0._enable = false
			slot0._attakeAble = false
		end,
		move = function (slot0, slot1, slot2)
			slot3 = slot0._tf.anchoredPosition
			slot3.x = slot3.x + slot1
			slot3.y = slot3.y + slot2
			slot0._tf.anchoredPosition = slot3
			slot4 = slot0._tf.localScale
			slot4.x = Mathf.Abs(slot0._tf.localScale.x) * -1 * Mathf.Sign(slot1)
			slot0._tf.localScale = slot4
		end,
		moveTo = function (slot0, slot1)
			slot0._tf.anchoredPosition = slot1
			slot2 = slot0._tf.localScale
			slot2.x = Mathf.Abs(slot0._tf.localScale.x) * Mathf.Sign(slot0._tf.localPosition.x)
			slot0._tf.localScale = slot2
		end,
		setParent = function (slot0, slot1, slot2)
			SetParent(slot0._tf, slot1)
			slot0:setActive(slot2)
		end,
		setActive = function (slot0, slot1)
			SetActive(slot0._tf, slot1)
		end,
		SetSiblingIndex = function (slot0, slot1)
			slot0._tf:SetSiblingIndex(slot1)
		end,
		getPosition = function (slot0)
			return slot0._tf.anchoredPosition
		end,
		getType = function (slot0)
			return slot0._data.type
		end,
		getMoveAble = function (slot0)
			return isActive(slot0._tf) and slot0._enable
		end,
		getAttakeAble = function (slot0)
			return isActive(slot0._tf) and slot0._attakeAble
		end,
		getBounds = function (slot0)
			return slot0._boxCollider.bounds
		end,
		getLife = function (slot0)
			return slot0._life
		end,
		getScore = function (slot0)
			return slot0._data.score
		end,
		getBoundLength = function (slot0)
			if slot0.boundsData == nil then
				slot0.boundsData = {
					width = slot0._boxCollider.bounds.max.x - slot0._boxCollider.bounds.min.x,
					height = slot0._boxCollider.bounds.max.y - slot0._boxCollider.bounds.min.y
				}
			end

			return slot0.boundsData
		end
	}

	slot2:ctor()

	return slot2
end

slot24_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = {
		ctor = function (slot0)
			local slot1, slot4, slot5, slot6, slot7
			slot0.enemysTpl = slot0_1
			slot0.sceneTf = slot1_1
			slot0.enemyPos = findTF(slot0.sceneTf, "enemyPos")
			slot0.createPos = findTF(slot0.sceneTf, "createPos")
			slot0.countsWeight = {}

			for slot4 = 1, #slot16_0.enemy_amounts do
				slot5 = {}
				slot6 = 0
				slot7 = slot16_0.enemy_amounts[slot4]

				for slot11 = 1, #slot7 do
					table.insert(slot5, slot6 + slot7[slot11])
				end

				table.insert(slot0.countsWeight, slot5)
			end

			slot0.callback = slot2_1
			slot0.callback2 = slot3_1
			slot0.enemys = {}
			slot0.enemysPool = {}
			slot0.apearTime = 0
			slot0.stepTime = 0
			slot0.level = 1
			slot0.cakeLife = slot17_0
			slot0.cakeTf = findTF(slot0.sceneTf, "enemyPos/cake")
			slot0.cakeAniamtor = GetComponent(findTF(slot0.cakeTf, "image"), typeof(Animator))
			slot1 = slot0.cakeAniamtor
			slot4 = slot0.getCakeLifeIndex

			slot1:SetInteger("life", slot4(slot0))

			slot0.cakeBox = GetComponent(slot0.cakeTf, "BoxCollider2D")
			slot0.cakeBoundsLength = {
				width = slot0.cakeBox.bounds.max.x - slot0.cakeBox.bounds.min.x,
				height = slot0.cakeBox.bounds.max.y - slot0.cakeBox.bounds.min.y
			}
			slot0.gameScore = 0
			slot0.createBounds = {}

			for slot4 = 0, slot0.createPos.childCount - 1 do
				table.insert(slot0.createBounds, slot0.createPos:GetChild(slot4))
			end
		end,
		step = function (slot0)
			local slot1, slot6, slot7, slot8
			for slot4 = #slot16_0.level_up_time, 1, -1 do
				if slot0.level < slot4 and slot16_0.level_up_time[slot4] < slot0.stepTime and slot0.level ~= slot4 then
					slot0.level = slot4

					print("level up :" .. slot0.level)

					break
				end
			end

			if slot0.apearTime == 0 then
				slot1 = slot0:getCreateCounts()

				for slot5 = 1, slot1 do
					if #slot0.enemys < slot16_0.enemy_max[slot0.level] then
						slot6 = slot15_0[math.random(1, #slot15_0)]
						slot7 = slot0:getEnemyFromPool(slot6.type)
						slot7 = slot7 or slot0:createEnemy(slot6)

						table.insert(slot0.enemys, slot7)
						slot7:setActive(true)
						slot7:moveTo(slot0:getRandApearPosition())
						slot7:apear()
					end
				end

				slot0.apearTime = slot16_0.enemy_apear_time[slot0.level]
			end

			table.sort(slot0.enemys, function (slot0, slot1)
				return slot1:getPosition().y < slot0:getPosition().y
			end)

			slot1 = 0

			for slot5 = #slot0.enemys, 1, -1 do
				slot6 = slot0.enemys[slot5]

				if slot0.cakeTf.localPosition.y <= slot6:getPosition().y then
					slot1 = slot1 + 1
				end

				slot6:SetSiblingIndex(slot5)
				slot6:step()

				if slot6:getMoveAble() then
					slot7 = slot6:getPosition()

					if slot0:checkEnemySteal(slot6) then
						slot6:steal()
					else
						slot8 = Mathf.Atan2(Mathf.Abs(slot7.y), Mathf.Abs(slot7.x))

						slot6:move(slot6:getSpeed() * Mathf.Cos(slot8) * -Mathf.Sign(slot7.x) * Time.deltaTime, slot6:getSpeed() * Mathf.Sin(slot8) * -Mathf.Sign(slot7.y) * Time.deltaTime)
					end
				end
			end

			slot0.cakeTf:SetSiblingIndex(slot1)

			slot0.apearTime = slot0.apearTime - Time.deltaTime

			if slot0.apearTime < 0 then
				slot0.apearTime = 0
			end

			slot0.stepTime = slot0.stepTime + Time.deltaTime

			slot0.cakeAniamtor:SetInteger("life", slot0:getCakeLifeIndex())
		end,
		getCreateCounts = function (slot0)
			local slot1
			slot1 = slot0.countsWeight[slot0.level]
			slot2 = math.random(1, slot1[#slot1])

			for slot6 = 1, #slot1 do
				if slot2 <= slot1[slot6] then
					return slot6
				end
			end

			return 1
		end,
		checkEnemySteal = function (slot0, slot1)
			return slot0:checkRectCollider(slot1:getBounds().min, slot0.cakeBox.bounds.min, slot1:getBoundLength(), slot0.cakeBoundsLength)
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
		end,
		createEnemy = function (slot0_2, slot1)
			local slot3_2
			slot3_2 = slot23_0(tf(Instantiate(slot0_2.enemysTpl[slot1.type])), slot1)

			slot3_2:setHandle(function (slot0)
				slot0_2:enemyEventHandle(slot0, slot3_2)
			end)
			slot3_2:setParent(slot0_2.enemyPos, true)

			return slot3_2
		end,
		getEnemyFromPool = function (slot0, slot1)
			local slot6
			for slot5 = 1, #slot0.enemysPool do
				slot6 = slot0.enemysPool[slot5]

				if slot6:getType() == slot1 then
					table.remove(slot0.enemysPool, slot5)

					return slot6
				end
			end

			return nil
		end,
		removeEnemy = function (slot0, slot1)
			for slot5 = #slot0.enemys, 1, -1 do
				if slot0.enemys[slot5] == slot1 then
					table.remove(slot0.enemys, slot5)
				end
			end

			slot1:setActive(false)
			table.insert(slot0.enemysPool, slot1)
		end,
		getRandApearPosition = function (slot0)
			local slot2
			slot2 = slot0.createBounds[math.random(1, #slot0.createBounds)]
			slot5 = slot2:TransformPoint(math.random() * slot2.sizeDelta.x / 2 * (math.random() < 0.5 and 1 or -1), math.random() * slot2.sizeDelta.y / 2 * (math.random() < 0.5 and 1 or -1), 0)

			return slot0.enemyPos:InverseTransformPoint(slot5.x, slot5.y, slot5.z)
		end,
		enemyEventHandle = function (slot0, slot1, slot2)
			if slot1 == slot2_0 then
				slot0.cakeLife = slot0.cakeLife - 1

				if slot0.callback2 then
					slot0.callback2()
				end

				if slot0.cakeLife <= 0 and slot0.callback then
					slot0.callback()
				end

				slot0.cakeAniamtor:SetInteger("life", slot0:getCakeLifeIndex())
			elseif slot1 == slot1_0 then
				slot0.gameScore = slot0.gameScore + slot2:getScore()

				slot0:removeEnemy(slot2)
			else
				slot0:removeEnemy(slot2)
			end
		end,
		playerActAttake = function (slot0, slot1)
			local slot5, slot6, slot11
			slot2 = slot1.pos
			slot3 = slot1.boundsLength
			slot4 = slot1.damage
			slot5 = 0
			slot6 = 0

			for slot10 = 1, #slot0.enemys do
				slot11 = slot0.enemys[slot10]

				if slot11:getAttakeAble() and slot0:checkRectCollider(slot11:getBounds().min, slot2, slot11:getBoundLength(), slot3) then
					slot11:damage(slot4)

					slot5 = slot5 + 1

					if slot11:getLife() == 0 then
						slot6 = slot6 + 1
					end
				end
			end

			return slot5, slot6
		end,
		clear = function (slot0)
			local slot5
			slot0.stepTime = 0

			for slot4 = #slot0.enemys, 1, -1 do
				slot5 = table.remove(slot0.enemys, slot4)

				slot5:setActive(false)
				table.insert(slot0.enemysPool, slot5)
			end

			slot0.cakeLife = slot17_0
			slot0.gameScore = 0
			slot0.level = 1
		end,
		getCakeLife = function (slot0)
			return slot0.cakeLife
		end,
		getCakeLifeIndex = function (slot0)
			for slot4 = #slot18_0, 1, -1 do
				if slot18_0[slot4] <= slot0.cakeLife then
					return slot4
				end
			end

			return 0
		end,
		getScore = function (slot0)
			return slot0.gameScore
		end
	}

	slot4:ctor()

	return slot4
end

slot25_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		ctor = function (slot0_2)
			slot0_2.playerController = slot0_1
			slot0_2.enemyController = slot1_1
			slot0_2.callback = slot2_1

			slot0_2.playerController:setPlayerHandle(function (slot0)
				local slot1, slot2
				slot1, slot2 = slot0_2.enemyController:playerActAttake(slot0)

				if slot1 > 0 then
					slot0_2.playerController:attakeCount(slot1)
				end

				if slot2 > 0 then
					slot0_2.playerController:addSpecialCount(slot2)

					if slot0_2.callback then
						slot0_2.callback()
					end
				end
			end)
		end
	}

	slot3:ctor()

	return slot3
end

slot26_0 = "role type loop"
slot27_0 = "role type normal"

slot28_0 = function(slot0_1, slot1_1)
	local slot2
	slot2 = {
		ctor = function (slot0)
			local slot5
			slot0.playerController = slot1_1
			slot0.roleTfs = slot0_1
			slot0.roleDatas = {}

			for slot4 = 1, #slot0.roleTfs do
				slot5 = {
					animator = GetComponent(slot0.roleTfs[slot4], typeof(Animator))
				}

				if slot4 == 2 or slot4 == 3 then
					slot5.type = slot26_0
					slot5.loop_time = {
						3,
						3
					}
					slot5.time = 0
				else
					slot5.type = slot27_0
				end

				table.insert(slot0.roleDatas, slot5)
			end
		end,
		step = function (slot0)
			local slot1, slot6
			slot1 = slot0.playerController:getSpecialData()

			for slot5 = 1, #slot0.roleDatas do
				slot6 = slot0.roleDatas[slot5]

				if slot6.type == slot26_0 then
					if slot6.time == 0 then
						slot6.animator:SetTrigger("loop")

						slot6.time = math.random() * slot6.loop_time[1] + slot6.loop_time[2]
					else
						slot6.time = slot6.time - Time.deltaTime

						if slot6.time < 0 then
							slot6.time = 0
						end
					end
				end

				if slot6.special and slot1 == 0 then
					slot6.animator:SetTrigger("reset")

					slot6.special = false
				end
			end
		end,
		special = function (slot0)
			for slot4 = 1, #slot0.roleDatas do
				slot5 = slot0.roleDatas[slot4]

				slot5.animator:SetTrigger("special")

				slot5.special = true
			end
		end,
		fail = function (slot0)
			for slot4 = 1, #slot0.roleDatas do
				slot0.roleDatas[slot4].animator:SetTrigger("fail")
			end
		end,
		reset = function (slot0)
			for slot4 = 1, #slot0.roleDatas do
				slot0.roleDatas[slot4].animator:SetTrigger("reset")
			end
		end
	}

	slot2:ctor()

	return slot2
end

slot0.getUIName = function(slot0)
	return "GameRoomPokeUI"
end

slot0.getBGM = function(slot0)
	return slot6_0
end

slot0.didEnter = function(slot0)
	slot0:initData()
	slot0:initUI()
end

slot0.initData = function(slot0_1)
	slot0_1.settlementFlag = false
	slot0_1.gameStartFlag = false
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / (Application.targetFrameRate or 60), -1, true)
end

slot0.initUI = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")

	setActive(slot0_1.countUI, false)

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

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")

	onButton(slot0_1, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = slot0_1:getGameRoomData().game_help
		})
	end, SFX_CANCEL)

	slot5 = SFX_CANCEL

	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, slot5)

	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.textTime = findTF(slot0_1.gameUI, "time")
	slot0_1.textScore = findTF(slot0_1.gameUI, "score")
	slot0_1.hearts = {}
	slot1 = 3

	for slot5 = 1, slot1 do
		table.insert(slot0_1.hearts, findTF(slot0_1.gameUI, "heart" .. slot5 .. "/img"))
	end

	onButton(slot0_1, findTF(slot0_1.gameUI, "btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end)

	slot0_1.specialSlider = GetComponent(findTF(slot0_1.gameUI, "btnSpecial/Slider"), typeof(Slider))
	slot0_1.touchSlider = findTF(slot0_1.specialSlider, "touch")
	slot0_1.specialEffect = findTF(slot0_1.gameUI, "btnSpecial/baoweidangao_extiao")
	slot0_1.arrowTf = findTF(slot0_1.gameUI, "btnSpecial/arrow")

	slot5 = function()
		if slot0_1.playerController and slot0_1.playerController:useSpecial() then
			slot0_1.bgRoleController:special()
		end
	end

	onButton(slot0_1, findTF(slot0_1.gameUI, "btnSpecial"), slot5)

	slot0_1.sceneTf = findTF(slot0_1._tf, "scene")
	slot0_1.playerTpl = findTF(slot0_1._tf, "playerTpl")
	slot0_1.playerController = slot22_0(slot0_1.playerTpl, slot0_1.sceneTf)
	slot0_1.enemyTpls = {}

	for slot5 = 1, 4 do
		table.insert(slot0_1.enemyTpls, findTF(slot0_1._tf, "enemy" .. slot5 .. "Tpl"))
	end

	slot0_1.enemyController = slot24_0(slot0_1.enemyTpls, slot0_1.sceneTf, function ()
		slot0_1.bgRoleController:fail()
		slot0_1:onGameOver()
	end, function ()
		slot0_1:gameUIUpdate()
	end)
	slot0_1.attakeController = slot25_0(slot0_1.playerController, slot0_1.enemyController, function ()
		slot0_1:gameUIUpdate()
	end)
	slot2 = {}
	slot3 = 4

	for slot7 = 1, slot3 do
		table.insert(slot2, findTF(slot0_1._tf, "bg_background/role/role" .. slot7))
	end

	slot0_1.bgRoleController = slot28_0(slot2, slot0_1.playerController)

	slot0_1:updateMenuUI()
	slot0_1:openMenuUI()

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0.updateMenuUI = function(slot0)
	slot1 = slot0:getGameUsedTimes()

	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot0:getGameTimes() > 0)
	slot0:CheckGet()
end

slot0.openMenuUI = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), false)
	setActive(findTF(slot0._tf, "scene_background"), false)
	setActive(findTF(slot0._tf, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	slot0:openCoinLayer(true)
	slot0:updateMenuUI()
end

slot0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot3 = slot0.enemyController:getScore()
	slot4 = slot2 and #slot2 > 0 and slot2[1] or 0

	if slot3 >= slot4 then
		slot4 = slot3

		slot0:StoreDataToServer({
			slot4
		})
	end

	slot6 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot4)
	setText(slot6, slot3)
	slot0:SendSuccess(slot3)
end

slot0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	slot1 = IsUnityEditor and Input.GetKeyDown(KeyCode.Space) and slot0.playerController and slot0.playerController:useSpecial()
end

slot0.CheckGet = function(slot0)
	setActive(findTF(slot0.menuUI, "got"), false)

	if slot0:getUltimate() and slot0:getUltimate() ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0.clearUI = function(slot0)
end

slot0.readyStart = function(slot0)
	slot0:openCoinLayer(false)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot12_0)
	slot0.bgRoleController:reset()
end

slot0.gameStart = function(slot0)
	slot0.gameStartFlag = true
	slot0.gameStepTime = 0
	slot0.gameLastTime = slot14_0

	setActive(findTF(slot0._tf, "scene_front"), true)
	setActive(findTF(slot0._tf, "scene_background"), true)
	setActive(findTF(slot0._tf, "scene"), true)
	setActive(slot0.gameUI, true)
	slot0.playerController:createPlayer()
	slot0:timerStart()
	slot0:gameUIUpdate()
end

slot0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0.gameStep = function(slot0)
	local slot1, slot2
	slot0.playerController:step()
	slot0.enemyController:step()
	slot0.bgRoleController:step()

	slot0.gameLastTime = slot0.gameLastTime - Time.deltaTime

	setText(slot0.textScore, slot0.enemyController:getScore())

	if slot0.gameLastTime <= 0 then
		slot0.gameLastTime = 0

		slot0:onGameOver()
	end

	setText(slot0.textTime, math.ceil(slot0.gameLastTime) .. "")

	slot1, slot2 = slot0.playerController:getSpecialData()
	slot2 = slot2 or 0

	if slot1 > 0 then
		setSlider(slot0.specialSlider, 0, 1, slot1 / slot19_0)
	else
		setSlider(slot0.specialSlider, 0, 1, slot2 / slot20_0)
	end

	if slot2 == slot20_0 or slot1 > 0 then
		SetActive(slot0.touchSlider, false)
		SetActive(slot0.specialEffect, true)
	else
		SetActive(slot0.touchSlider, true)
		SetActive(slot0.specialEffect, false)
	end

	if slot0.settlementFlag then
		SetActive(slot0.specialEffect, false)
	end

	SetActive(slot0.arrowTf, slot2 == slot20_0 and slot1 == 0)
end

slot0.gameUIUpdate = function(slot0)
	for slot4 = 1, #slot0.hearts do
		if slot4 <= slot0.enemyController:getCakeLifeIndex() then
			SetActive(slot0.hearts[slot4], true)
		else
			SetActive(slot0.hearts[slot4], false)
		end
	end

	setText(slot0.textScore, slot0.enemyController:getScore())
end

slot0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:timerStart()
end

slot0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
end

slot0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	SetActive(slot0_1.specialEffect, false)
	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 1, System.Action(function ()
		slot0_1:showSettlement()
		slot0_1.enemyController:clear()
		slot0_1.playerController:clear()
		slot0_1.bgRoleController:reset()

		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
	end))
end

slot0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0.onBackPressed = function(slot0)
end

slot0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	slot0.timer = nil
end

return slot0
