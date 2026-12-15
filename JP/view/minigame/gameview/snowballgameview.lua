local slot16, slot26, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0
slot0_0 = class("SnowballGameView", import("..BaseMiniGameView"))
slot1_0 = {
	-1920,
	-1080,
	1920,
	1080
}
slot2_0 = "snowball_type_player"
slot3_0 = "snowball_type_enemy"
slot4_0 = "win"
slot5_0 = "fail"
slot6_0 = 3
slot7_0 = 6
slot8_0 = "charactor_type_other"
slot9_0 = "charactor_type_enemy"
slot10_0 = {
	charactor_type_other = {
		type = slot8_0,
		skin_names = {
			"bailu",
			"huangjia",
			"jiujiu"
		},
		score = {
			-50,
			200,
			-50
		}
	},
	charactor_type_enemy = {
		type = slot9_0,
		skin_names = {
			"enemy1",
			"enemy2",
			"enemy3",
			"enemy4",
			"enemy5",
			"enemy6"
		},
		score = {
			100,
			100,
			100,
			100,
			100,
			100
		}
	}
}
slot11_0 = 3
slot12_0 = 1
slot13_0 = 18
slot14_0 = 30
slot15_0 = 3
slot16 = 100
slot17_0 = {
	12,
	14,
	15,
	16,
	17
}
slot18_0 = {
	{
		3,
		5
	},
	{
		3,
		4
	},
	{
		2,
		4
	},
	{
		2,
		3
	},
	{
		2,
		2
	}
}
slot19_0 = {
	{
		90,
		10,
		0
	},
	{
		70,
		20,
		10
	},
	{
		60,
		20,
		20
	},
	{
		50,
		30,
		20
	},
	{
		40,
		40,
		20
	}
}
slot20_0 = {
	0,
	30,
	60,
	90,
	120
}
slot21_0 = 1.5
slot22_0 = {
	{
		weight = 70,
		type = slot9_0,
		indexs = {
			1,
			2,
			3,
			4,
			5,
			6
		},
		time = {
			8,
			10
		},
		attack_time = {
			4,
			6
		}
	},
	{
		weight = 30,
		type = slot8_0,
		indexs = {
			4,
			5,
			6
		},
		time = {
			5,
			7
		}
	}
}
slot23_0 = "event:/ui/ddldaoshu2"
slot24_0 = "event:/ui/sou"
slot25_0 = "event:/ui/xueqiu"

slot26 = function(slot0)
	print(slot0)
end

slot27_0 = function(slot0_1)
	local slot1, slot2
	slot1 = {}
	slot2 = 1

	slot1.Ctor = function(slot0_2)
		slot0_2._tf = slot0_1
		slot0_2.reloadProgress = findTF(slot0_2._tf, "reloadProgress")
		slot0_2.playerAnimator = GetComponent(findTF(slot0_2._tf, "player"), typeof(Animator))
		slot0_2.playerDft = GetComponent(findTF(slot0_2._tf, "player"), typeof(DftAniEvent))

		slot0_2.playerDft:SetStartEvent(function ()
			slot0_2.playerAnimator:ResetTrigger("throw")
			slot0_2.playerAnimator:SetBool("snowball", true)
		end)
		slot0_2.playerDft:SetTriggerEvent(function ()
			slot0_2:throwSnowball()
		end)
		slot0_2.playerDft:SetEndEvent(function ()
		end)

		slot0_2.heartPos = findTF(slot0_2._tf, "heartPos")
		slot0_2.tplHeart = findTF(slot0_2._tf, "heartPos/tplHeart")
		slot0_2.collider = findTF(slot0_2._tf, "collider")
		slot0_2.throwCallback = nil
		slot0_2.damageCallback = nil
		slot0_2.gameOverCallback = nil
	end

	slot1.prepare = function(slot0)
		slot0._life = slot11_0
		slot0._reloadTime = nil
		slot0._skillTime = nil
		slot0.stepTime = 0

		slot0.playerAnimator:ResetTrigger("skill")
		slot0.playerAnimator:ResetTrigger("throw")
		slot0.playerAnimator:ResetTrigger("damage")
		slot0.playerAnimator:ResetTrigger("reload")
		slot0.playerAnimator:ResetTrigger("fail")
		slot0.playerAnimator:ResetTrigger("win")
		slot0.playerAnimator:ResetTrigger("fail")
		slot0.playerAnimator:SetTrigger("restart")
		slot0.playerAnimator:ResetTrigger("restart")
		slot0:Clear()
	end

	slot1.step = function(slot0)
		local slot1
		slot0.stepTime = slot0.stepTime + Time.deltaTime

		if not slot0._reloadTime then
			slot0._reloadTime = slot0.stepTime
		end

		if not slot0.playerAnimator:GetBool("snowball") and slot12_0 < slot0.stepTime - slot0._reloadTime then
			slot0:reload()
		end

		if not slot0.playerAnimator:GetBool("snowball") and not isActive(slot0.reloadProgress) then
			setActive(slot0.reloadProgress, true)
		elseif slot0.playerAnimator:GetBool("snowball") and isActive(slot0.reloadProgress) then
			setActive(slot0.reloadProgress, false)
		end

		slot1 = (slot0.stepTime - slot0._reloadTime) / slot12_0

		if slot1 > 1 then
			slot1 = 1
		end

		setSlider(slot0.reloadProgress, 0, 1, slot1)
	end

	slot1.reload = function(slot0)
		slot0.playerAnimator:SetTrigger("reload")
	end

	slot1.skill = function(slot0)
		if slot0._skillTime and slot0.stepTime - slot0._skillTime < slot14_0 then
			return
		end

		slot0._skillTime = slot0.stepTime
		slot0._reloadTime = slot0.stepTime

		slot0.playerAnimator:SetTrigger("skill")
	end

	slot1.throw = function(slot0)
		if slot0.playerAnimator:GetBool("snowball") then
			slot0.playerAnimator:SetTrigger("throw")

			return true
		end

		return false
	end

	slot1.damage = function(slot0)
		if slot0._life == 0 then
			return
		end

		slot0._life = slot0._life - 1

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot25_0)

		if slot0.damageCallback then
			slot0.damageCallback()
		end

		if slot0._life > 0 then
			slot0.playerAnimator:SetTrigger("damage")
			slot0:createHeart()
		else
			slot0.playerAnimator:SetTrigger("fail")

			if slot0.gameOverCallback then
				slot0.gameOverCallback()
			end
		end
	end

	slot1.createHeart = function(slot0)
		local slot1_2
		slot1_2 = tf(instantiate(slot0.tplHeart))

		GetComponent(slot1_2, typeof(DftAniEvent)):SetEndEvent(function ()
			Destroy(slot1_2)
		end)
		setParent(slot1_2, slot0.heartPos)
		setActive(slot1_2, true)
	end

	slot1.setSpeed = function(slot0, slot1)
		slot0.playerAnimator.speed = slot1
	end

	slot1.throwSnowball = function(slot0)
		if slot0.throwCallback then
			slot0.throwCallback(findTF(slot0._tf, "throwPos").position)
		end

		slot0.playerAnimator:SetBool("snowball", false)

		slot0._reloadTime = slot0.stepTime
	end

	slot1.move = function(slot0, slot1)
		slot0._tf.anchoredPosition = slot1
	end

	slot1.settlement = function(slot0, slot1)
		if slot1 == slot5_0 then
			slot0.playerAnimator:SetTrigger("fail")
		elseif slot1 == slot4_0 then
			slot0.playerAnimator:SetTrigger("win")
		end
	end

	slot1.stop = function(slot0)
		slot0.playerAnimator.speed = 0
	end

	slot1.resume = function(slot0)
		slot0.playerAnimator.speed = 1
	end

	slot1.getTargetPosition = function(slot0)
		return findTF(slot0._tf, "targetPos").position
	end

	slot1.getColliderBound = function(slot0)
		return slot0.collider.position, slot0.collider.sizeDelta
	end

	slot1.getLife = function(slot0)
		return slot0._life
	end

	slot1.Clear = function(slot0)
		slot0._life = slot11_0
	end

	slot1:Ctor()

	return slot1
end

slot28_0 = function(slot0, slot1_1, slot2, slot3, slot4)
	local slot5
	slot5 = {
		_tf = slot0,
		_moveDirect = slot1_1,
		_targetPosition = slot2,
		_type = slot3,
		_targetIndex = slot4,
		_id = nil,
		Ctor = function (slot0_2)
			slot0_2._animator = GetComponent(findTF(slot0_2._tf, "snowball"), typeof(Animator))
			slot0_2.snowballDft = GetComponent(findTF(slot0_2._tf, "snowball"), typeof(DftAniEvent))

			slot0_2.snowballDft:SetEndEvent(function ()
				slot0_2._removeFlag = true

				slot0_2:dispose()
			end)
		end,
		setId = function (slot0, slot1)
			slot0._id = slot1
		end,
		getId = function (slot0, slot1)
			return slot0._id
		end,
		setPosition = function (slot0, slot1)
			slot0._tf.anchoredPosition = slot1
			slot0._tf.localEulerAngles = Vector3(0, 0, math.atan(slot1_1.y / slot1_1.x) * math.rad2Deg)
		end,
		hit = function (slot0)
			slot0._hitFlag = true

			slot0._animator:SetTrigger("hit")
		end,
		move = function (slot0)
			local slot1
			slot1 = Time.deltaTime / 0.015

			if slot1 > 2 then
				slot1 = 1
			end

			slot2 = slot0._tf.anchoredPosition

			if slot0._hitFlag then
				slot1 = slot1 / 8
			end

			slot2.x = slot2.x + slot0._moveDirect.x * slot1
			slot2.y = slot2.y + slot0._moveDirect.y * slot1
			slot0._tf.anchoredPosition = slot2
		end,
		getRemoveFlag = function (slot0)
			return slot0._removeFlag
		end,
		checkOutScene = function (slot0)
			local slot1
			slot1 = slot0._tf.anchoredPosition

			if slot1.x < slot1_0[1] or slot1_0[3] < slot1.x or slot1.y < slot1_0[2] or slot1_0[4] < slot1.y then
				slot0:dispose()

				return true
			end

			return false
		end,
		getAnchoredPos = function (slot0)
			return slot0._tf.anchoredPosition
		end,
		getTargetPos = function (slot0)
			return slot0.tar
		end,
		getType = function (slot0)
			return slot0._type
		end,
		getIndex = function (slot0)
			return slot0._targetIndex
		end,
		checkArrived = function (slot0, slot1, slot2)
			local slot3
			if slot0._hitFlag then
				return
			end

			slot3 = slot0:getAnchoredPos()

			if slot1.x < slot3.x and slot3.x < slot1.x + slot2.x and slot1.y < slot3.y and slot3.y < slot1.y + slot2.y then
				return true
			end

			return false
		end,
		getArrived = function (slot0)
			local slot1
			if slot0._hitFlag then
				return
			end

			slot1 = slot0:getAnchoredPos()

			if math.abs(slot0._targetPosition.x - slot1.x) <= math.abs(slot0._moveDirect.x * 2) and math.abs(slot0._targetPosition.y - slot1.y) <= math.abs(slot0._moveDirect.y * 2) then
				return true
			end

			return false
		end,
		dispose = function (slot0)
			if slot0._tf then
				Destroy(slot0._tf)

				slot0._tf = nil
			end
		end
	}

	slot5:Ctor()

	return slot5
end

slot29_0 = function(slot0, slot1)
	return {
		_snowballContainer = slot0,
		_tplSnowball = slot1,
		snowballs = {},
		_snowBallId = 0,
		createSnowball = function (slot0, slot1, slot2, slot3, slot4, slot5)
			local slot6, slot7, slot8, slot10
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot24_0)

			slot6 = tf(Instantiate(slot0._tplSnowball))

			SetParent(slot6, slot0._snowballContainer)
			setActive(slot6, true)

			slot7 = slot3 * (slot1.x < slot2.x and 1 or -1)
			slot8 = (slot2.y - slot1.y) / (slot2.x - slot1.x) * slot7

			if slot2.x < slot1.x then
				slot6.localScale = Vector3(-1, 1, 1)
			end

			slot10 = slot28_0(slot6, Vector3(slot7, slot8, 0), slot2, slot4, slot5)

			slot10:setId(slot0:getSnowBallId())
			slot10:setPosition(slot1)
			table.insert(slot0.snowballs, slot10)
		end,
		prepare = function (slot0)
			for slot4 = #slot0.snowballs, 1, -1 do
				table.remove(slot0.snowballs, slot4)
				slot0.snowballs[slot4]:dispose()
			end
		end,
		step = function (slot0)
			local slot5
			for slot4 = #slot0.snowballs, 1, -1 do
				slot5 = slot0.snowballs[slot4]

				if slot5:getRemoveFlag() or slot5:checkOutScene() then
					table.remove(slot0.snowballs, slot4)
				else
					slot5:move()
				end
			end
		end,
		clearEnemySnowball = function (slot0)
			for slot4 = #slot0.snowballs, 1, -1 do
				if slot0.snowballs[slot4]:getType() == slot3_0 then
					slot0.snowballs[slot4]:hit()
				end
			end
		end,
		snowballHit = function (slot0, slot1)
			if not slot1 then
				return
			end

			for slot5 = #slot0.snowballs, 1, -1 do
				if slot0.snowballs[slot5]:getId() == slot1 then
					slot0.snowballs[slot5]:hit()
				end
			end
		end,
		getSnowBallId = function (slot0)
			slot0._snowBallId = slot0._snowBallId + 1

			return slot0._snowBallId
		end,
		getSnowballs = function (slot0)
			return Clone(slot0.snowballs)
		end
	}
end

slot30_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = {
		_tf = slot1,
		_index = slot2,
		_data = slot0,
		_name = slot3,
		_score = slot4,
		Ctor = function (slot0_2)
			slot0_2.leaveCallback = nil
			slot0_2.collider = findTF(slot0_2._tf, "collider")
			slot0_2.otherAnimator = GetComponent(findTF(slot0_2._tf, "char"), typeof(Animator))
			slot0_2.otherDft = GetComponent(findTF(slot0_2._tf, "char"), typeof(DftAniEvent))

			slot0_2.otherDft:SetEndEvent(function ()
				if slot0_2.leaveCallback then
					slot0_2.leaveCallback()
				end

				slot0_2:dispose()
			end)

			slot0_2._leaveTime = math.random(slot0_2._data.time[1], slot0_2._data.time[2])
		end,
		step = function (slot0)
			if slot0.removeFlag then
				return
			end

			slot0._leaveTime = slot0._leaveTime - Time.deltaTime
		end,
		getColliderBound = function (slot0)
			return slot0.collider.position, slot0.collider.sizeDelta
		end,
		apear = function (slot0)
			slot0.otherAnimator:SetTrigger("apear")
		end,
		damage = function (slot0)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot25_0)
			slot0.otherAnimator:SetTrigger("damage")
		end,
		leave = function (slot0)
			slot0.otherAnimator:SetTrigger("leave")
		end,
		getLeaveTime = function (slot0)
			return slot0._leaveTime
		end,
		getScore = function (slot0)
			return slot0._score
		end,
		getType = function (slot0)
			return slot0._data.type
		end,
		getName = function (slot0)
			return slot0._name
		end,
		setSpeed = function (slot0, slot1)
			slot0.otherAnimator.speed = slot1
		end,
		getPosition = function (slot0)
			return slot0._tf.position
		end,
		dispose = function (slot0)
			slot0.leaveCallback = nil

			if slot0._tf then
				Destroy(slot0._tf)

				slot0._tf = nil
			end

			slot0.removeFlag = true
		end
	}

	slot5:Ctor()

	return slot5
end

slot31_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot5_1
	slot5_1 = {
		_tf = slot1,
		_index = slot2,
		_data = slot0,
		_name = slot3,
		_score = slot4
	}

	slot5_1.Ctor = function(slot0_2)
		slot0_2.leaveCallback = nil
		slot0_2.enemyAnimator = GetComponent(findTF(slot0_2._tf, "char"), typeof(Animator))
		slot0_2.enemyDft = GetComponent(findTF(slot0_2._tf, "char"), typeof(DftAniEvent))
		slot0_2.collider = findTF(slot0_2._tf, "collider")
		slot0_2.throwPos = findTF(slot0_2._tf, "throwPos")

		slot0_2.enemyDft:SetEndEvent(function ()
			if slot0_2.leaveCallback then
				slot0_2.leaveCallback()
			end

			slot0_2:dispose()
		end)
		slot0_2.enemyDft:SetTriggerEvent(function ()
			if slot0_2._throwCallback then
				slot0_2._throwCallback(slot0_2.throwPos.position, slot0_2._index)
			end
		end)

		slot0_2._leaveTime = math.random(slot0_2._data.time[1], slot0_2._data.time[2])
		slot0_2._activeTime = 0
	end

	slot5_1.setThrowCallback = function(slot0, slot1)
		slot5_1._throwCallback = slot1
	end

	slot5_1.getColliderBound = function(slot0)
		return slot0.collider.position, slot0.collider.sizeDelta
	end

	slot5_1.step = function(slot0)
		if slot0.removeFlag then
			return
		end

		slot0._leaveTime = slot0._leaveTime - Time.deltaTime
		slot0._activeTime = slot0._activeTime + Time.deltaTime

		if slot21_0 < slot0._activeTime then
			slot0._activeTime = 0

			if slot0:getSnowball() then
				slot0:throw()
				slot0.enemyAnimator:SetBool("snowball", false)
			else
				slot0.enemyAnimator:SetBool("snowball", true)
				slot0:reload()
			end
		end
	end

	slot5_1.apear = function(slot0)
		slot0.enemyAnimator:SetTrigger("apear")
	end

	slot5_1.damage = function(slot0)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot25_0)
		slot0.enemyAnimator:SetTrigger("damage")
	end

	slot5_1.leave = function(slot0)
		slot0.enemyAnimator:SetTrigger("leave")
	end

	slot5_1.reload = function(slot0)
		slot0.enemyAnimator:SetTrigger("reload")
	end

	slot5_1.throw = function(slot0)
		slot0.enemyAnimator:SetTrigger("throw")
	end

	slot5_1.hit = function(slot0)
		slot0.enemyAnimator:SetTrigger("hit")
	end

	slot5_1.getSnowball = function(slot0)
		return slot0.enemyAnimator:GetBool("snowball")
	end

	slot5_1.getLeaveTime = function(slot0)
		return slot0._leaveTime
	end

	slot5_1.getType = function(slot0)
		return slot0._data.type
	end

	slot5_1.getScore = function(slot0)
		return slot0._score
	end

	slot5_1.setSpeed = function(slot0, slot1)
		slot0.enemyAnimator.speed = slot1
	end

	slot5_1.getName = function(slot0)
		return slot0._name
	end

	slot5_1.getPosition = function(slot0)
		return slot0._tf.position
	end

	slot5_1.dispose = function(slot0)
		slot0.leaveCallback = nil

		if slot0._tf then
			Destroy(slot0._tf)

			slot0._tf = nil
		end

		slot0.removeFlag = true
	end

	slot5_1:Ctor()

	return slot5_1
end

slot32_0 = function(slot0, slot1)
	local slot2
	slot2 = {
		_tplCharactorDic = slot1,
		_charactorContainer = slot0,
		charators = {},
		apearStepTime = nil,
		gameStepTime = 0,
		Ctor = function (slot0)
			for slot4 = 1, slot7_0 do
				slot0.charators[slot4] = 0
			end

			slot0.throwCallback = nil
			slot0.charactorDamageCallback = nil
		end,
		prepare = function (slot0)
			for slot4, slot5 in pairs(slot0.charators) do
				if slot5 ~= 0 then
					slot5:dispose()

					slot0.charators[slot4] = 0
				end
			end

			slot0.gameStepTime = 0
			slot0.apearStepTime = nil
		end,
		step = function (slot0)
			local slot1
			slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

			if slot0:getNextApearTime() < slot0.gameStepTime then
				slot1 = slot0:getApearAmount()

				for slot5 = 1, slot1 do
					slot0:apearCharactor()
				end

				slot0:setNextApearTime()
			end

			for slot4 = 1, #slot0.charators do
				if slot0.charators[slot4] ~= 0 then
					slot5 = slot0.charators[slot4]:getLeaveTime()

					if slot0.charators[slot4]:getLeaveTime() < 0 then
						slot0:leaveCharactor(slot4)
					else
						slot0.charators[slot4]:step()
					end
				end
			end
		end,
		leaveCharactor = function (slot0, slot1)
			if slot0.charators[slot1] ~= 0 then
				slot0.charators[slot1]:leave()

				slot0.charators[slot1] = 0
			end
		end,
		removeCharactor = function (slot0, slot1)
			if slot0.charators[slot1] ~= 0 then
				slot0.charators[slot1] = 0
			end
		end,
		damageEnemy = function (slot0)
			for slot4 = 1, #slot0.charators do
				if slot0.charators[slot4] and slot0.charators[slot4] ~= 0 and slot0.charators[slot4]:getScore() > 0 then
					if slot0.charactorDamageCallback then
						slot0.charactorDamageCallback(slot0.charators[slot4]:getPosition(), slot0.charators[slot4]:getScore())
					end

					slot0.charators[slot4]:damage()
					slot0:removeCharactor(slot4)
				end
			end
		end,
		getCharactorByIndex = function (slot0, slot1)
			return slot0.charators[slot1]
		end,
		apearCharactor = function (slot0)
			local slot1, slot2, slot3, slot4, slot5, slot6
			slot1 = slot0:getAbleRandomDatas()

			if not slot1 then
				return
			end

			slot2 = slot0:getDataByWeight(slot1)

			if not slot2 then
				return
			end

			slot3, slot4 = slot0:getCharactorName(slot10_0[slot2.type])
			slot5 = slot0:getCharactorRandomIndex(slot2)
			slot6 = slot0:createCharactor(slot2, slot5, slot3, slot4)

			if slot6 then
				slot0:addCharactor(slot6, slot5)
			end
		end,
		setSpeed = function (slot0, slot1)
			slot0.speedValue = slot1

			for slot5 = 1, #slot0.charators do
				if slot0.charators[slot5] and slot0.charators[slot5] ~= 0 then
					slot0.charators[slot5]:setSpeed(slot1)
				end
			end
		end,
		createCharactor = function (slot0, slot1, slot2, slot3, slot4)
			local slot5, slot7
			slot5 = tf(Instantiate(slot0._tplCharactorDic[slot3]))

			SetParent(slot5, findTF(slot0._charactorContainer, slot2))
			setActive(slot5, true)

			slot7 = nil

			if slot1.type == slot8_0 then
				slot7 = slot30_0(slot1, slot5, slot2, slot3, slot4)
			elseif slot1.type == slot9_0 then
				slot7 = slot31_0(slot1, slot5, slot2, slot3, slot4)

				slot7:setThrowCallback(slot0.throwCallback)
			end

			return slot7
		end,
		addCharactor = function (slot0, slot1, slot2)
			slot0.charators[slot2] = slot1

			slot1:apear()
		end,
		getCharactorRandomIndex = function (slot0, slot1)
			local slot2, slot3
			slot2 = slot0:getEmptyIndex()
			slot3 = {}

			for slot7 = 1, #slot2 do
				if table.contains(slot1.indexs, slot2[slot7]) then
					table.insert(slot3, slot2[slot7])
				end
			end

			if #slot3 then
				return slot3[math.random(1, #slot3)]
			end

			return nil
		end,
		getCharactorName = function (slot0, slot1)
			slot2 = slot1.skin_names
			slot3 = math.random(1, #slot1.skin_names)

			return slot1.skin_names[slot3], slot1.score[slot3]
		end,
		getDataByWeight = function (slot0, slot1)
			if #slot1 == 1 then
				return slot1[1]
			else
				if not slot0.charactorWeight then
					slot0.charactorWeight = {}
					slot0.charactorSubWeight = 0

					for slot5 = 1, #slot1 do
						slot0.charactorSubWeight = slot0.charactorSubWeight + slot1[slot5].weight

						table.insert(slot0.charactorWeight, slot0.charactorSubWeight)
					end
				end

				slot2 = math.random(0, slot0.charactorSubWeight)

				for slot6 = #slot0.charactorWeight - 1, 1, -1 do
					if slot0.charactorWeight[slot6] < slot2 then
						return slot1[slot6 + 1]
					end
				end

				return slot1[1]
			end

			return nil
		end,
		getAbleRandomDatas = function (slot0)
			local slot1, slot2, slot8
			slot1 = {}
			slot2 = slot0:getEmptyIndex()

			if #slot2 == 0 then
				return slot1
			end

			for slot6 = 1, #slot22_0 do
				slot8 = nil

				for slot12, slot13 in ipairs(slot22_0[slot6].indexs) do
					if table.contains(slot2, slot13) and not slot8 then
						table.insert(slot1, slot22_0[slot6])

						slot8 = true
					end
				end
			end

			return slot1
		end,
		getEmptyIndex = function (slot0)
			local slot1
			slot1 = {}

			for slot5, slot6 in pairs(slot0.charators) do
				if slot6 == 0 then
					table.insert(slot1, slot5)
				end
			end

			return slot1
		end,
		getNextApearTime = function (slot0)
			if not slot0.apearStepTime then
				slot0:setNextApearTime()
			end

			return slot0.apearStepTime
		end,
		setNextApearTime = function (slot0)
			if not slot0.apearStepTime then
				slot0.apearStepTime = 0
			end

			slot0.apearStepTime = slot0.apearStepTime + slot0:getApearTime()
		end,
		getApearTime = function (slot0)
			local slot1
			slot1 = 1

			for slot5 = #slot20_0, 1, -1 do
				if slot20_0[slot5] < slot0.gameStepTime then
					slot1 = slot5

					break
				end
			end

			return math.random() * (slot18_0[slot1][2] - slot18_0[slot1][1]) + slot18_0[slot1][1]
		end,
		getApearAmount = function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1 = 1

			for slot5 = #slot20_0, 1, -1 do
				if slot20_0[slot5] < slot0.gameStepTime then
					slot1 = slot5

					break
				end
			end

			slot2 = slot19_0[slot1]
			slot3 = 0
			slot4 = {}

			for slot8 = 1, #slot2 do
				table.insert(slot4, slot3 + slot2[slot8])
			end

			slot5 = math.random(0, slot3)

			for slot9 = #slot4 - 1, 1, -1 do
				if slot4[slot9] < slot5 then
					return slot9 + 1
				end
			end

			return 1
		end
	}

	slot2:Ctor()

	return slot2
end

slot33_0 = function(slot0, slot1, slot2, slot3_1)
	local slot4
	slot4 = {
		_player = slot1,
		_charactorCtrl = slot3_1,
		_snowballCtrl = slot2,
		_sceneTf = slot0,
		hitEnemyCallback = nil,
		Ctor = function (slot0)
		end,
		prepare = function (slot0)
		end,
		step = function (slot0)
			local slot1, slot6, slot7, slot8, slot9, slot10
			slot1 = slot0._snowballCtrl:getSnowballs()

			for slot5 = 1, #slot1 do
				slot6 = slot1[slot5]:getType()
				slot7 = slot1[slot5]:getIndex()
				slot8 = slot3_1:getCharactorByIndex(slot7)

				if slot6 == slot2_0 then
					if slot8 and slot8 ~= 0 then
						slot9, slot10 = slot8:getColliderBound()

						if slot1[slot5]:checkArrived(slot0._sceneTf:InverseTransformPoint(slot9), slot10) then
							slot8:damage()
							slot0._snowballCtrl:snowballHit(slot1[slot5]:getId())
							slot3_1:removeCharactor(slot7)

							if slot0.hitEnemyCallback then
								slot0.hitEnemyCallback(slot8:getType(), slot8:getName(), slot8:getScore(), slot8:getPosition())
							end
						end
					end
				elseif slot6 == slot3_0 then
					slot9, slot10 = slot0._player:getColliderBound()

					if slot1[slot5]:checkArrived(slot0._sceneTf:InverseTransformPoint(slot9), slot10) then
						if slot8 and slot8 ~= 0 and slot8:getType() == slot9_0 then
							slot8:hit()
						end

						slot0._player:damage()
						slot0._snowballCtrl:snowballHit(slot1[slot5]:getId())
					end
				end
			end
		end
	}

	slot4:Ctor()

	return slot4
end

slot0_0.getUIName = function(slot0)
	return "SnowballGameUI"
end

slot0_0.getBGM = function(slot0)
	return "backyard"
end

slot0_0.didEnter = function(slot0)
	slot0:initData()
	slot0:initUI()
end

slot0_0.initData = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 0.016666666666666666, -1)
end

slot0_0.initUI = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot12
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.player = slot27_0(findTF(slot0_1._tf, "scene/luao"))

	slot0_1.player.throwCallback = function(slot0)
		slot0_1:onPlayerThrowSnowball(slot0)
	end

	slot0_1.player.damageCallback = function()
		slot0_1:onPlayerDamage()
	end

	slot0_1.player.gameOverCallback = function()
		slot0_1:onGameOver()
	end

	slot0_1.snowballContainer = findTF(slot0_1._tf, "scene_front/snowballContainer")
	slot0_1.tplSnowball = findTF(slot0_1._tf, "tplSnowball")
	slot0_1.snowballController = slot29_0(slot0_1.snowballContainer, slot0_1.tplSnowball)
	slot0_1.tplScore = findTF(slot0_1._tf, "tplScore")
	slot0_1.specialTf = findTF(slot0_1._tf, "scene_front/special")
	slot0_1.specialAniamtor = GetComponent(slot0_1.specialTf, typeof(Animator))
	slot1 = GetComponent(slot0_1.specialTf, typeof(DftAniEvent))

	slot1:SetTriggerEvent(function ()
		slot0_1:specialComplete()
	end)

	slot0_1.charactorContainer = findTF(slot0_1._tf, "scene/charactorContainer")
	slot2 = {}

	for slot6, slot7 in pairs(slot10_0) do
		for slot12, slot13 in ipairs(slot7.skin_names) do
			slot2[slot13] = findTF(slot0_1._tf, "charactor/" .. slot13)
		end
	end

	slot0_1.charactorController = slot32_0(slot0_1.charactorContainer, slot2)

	slot0_1.charactorController.throwCallback = function(slot0, slot1)
		slot0_1.charactorController.charactorDamageCallback = function(slot0, slot1)
			slot0_1:onHitEnemy(slot1, slot0)
		end

		slot0_1:onEnemyThrowSnowball(slot0, slot1, slot17_0[slot0_1:getCurrentDiff()])
	end

	slot7 = slot0_1.charactorController
	slot0_1.colliderController = slot33_0(slot0_1.sceneTf, slot0_1.player, slot0_1.snowballController, slot7)

	slot0_1.colliderController.hitEnemyCallback = function(slot0, slot1, slot2, slot3)
		slot0_1:onHitEnemy(slot2, slot3)
	end

	slot3 = findTF(slot0_1._tf, "scene/moveCollider")
	slot0_1.playerMoveVecs = {}

	for slot7 = 1, slot6_0 do
		table.insert(slot0_1.playerMoveVecs, findTF(slot3, slot7).anchoredPosition)
	end

	slot0_1.lockTf = findTF(slot0_1._tf, "scene_front/lock")
	slot4 = findTF(slot0_1._tf, "scene/throwCollider")

	for slot8 = 1, slot7_0 do
		local slot9_1, slot10_1
		slot9_1 = findTF(slot4, slot8)
		slot10_1 = slot8

		onButton(slot0_1, slot9_1, function ()
			local slot0, slot1
			slot0 = slot0_1.charactorController:getCharactorByIndex(slot10_1)

			if slot0 and slot0 ~= 0 then
				slot1 = findTF(slot9_1, "target").position

				slot0_1:throwSnowballTo(slot0_1.sceneTf:InverseTransformPoint(slot1.x, slot1.y, 0), slot10_1, slot0)
			end
		end)
	end

	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1.player:settlement(slot4_0)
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
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.battleScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.snowball_help.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, SFX_CANCEL)

	slot6 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}

	for slot10 = 1, slot0_1.totalTimes do
		local slot11_1
		slot11_1 = tf(instantiate(slot6))
		slot11_1.name = "battleItem_" .. slot10

		setParent(slot11_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))

		slot12 = slot10

		GetSpriteFromAtlasAsync("ui/minigameui/snowballgameui_atlas", "tx_" .. slot12, function (slot0)
			setImageSprite(findTF(slot11_1, "state_open/icon"), slot0, true)
			setImageSprite(findTF(slot11_1, "state_clear/icon"), slot0, true)
			setImageSprite(findTF(slot11_1, "state_current/icon"), slot0, true)
		end)
		GetSpriteFromAtlasAsync("ui/minigameui/snowballgameui_atlas", "battleDesc" .. slot12, function (slot0)
			setImageSprite(findTF(slot11_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot11_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot11_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot11_1, "state_closed/buttomDesc"), slot0, true)
		end)
		setActive(slot11_1, true)
		table.insert(slot0_1.battleItems, slot11_1)
	end

	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.lifeProgress = findTF(slot0_1.gameUI, "lifeProgress")
	slot0_1.textLife = findTF(slot0_1.gameUI, "life")
	slot0_1.textScore = findTF(slot0_1.gameUI, "score")

	onButton(slot0_1, findTF(slot0_1.gameUI, "btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnMoveUp"), function ()
		if slot0_1.playerPosIndex > 1 then
			slot0_1.playerPosIndex = slot0_1.playerPosIndex - 1

			slot0_1:movePlayerTo(slot0_1.playerPosIndex)
		end
	end)
	onButton(slot0_1, findTF(slot0_1.gameUI, "btnMoveDown"), function ()
		if slot0_1.playerPosIndex < #slot0_1.playerMoveVecs then
			slot0_1.playerPosIndex = slot0_1.playerPosIndex + 1

			slot0_1:movePlayerTo(slot0_1.playerPosIndex)
		end
	end)

	slot0_1.btnSkill = findTF(slot0_1.gameUI, "btnSkill")

	onButton(slot0_1, slot0_1.btnSkill, function ()
		if slot0_1.skilTime == slot14_0 then
			slot0_1.skilTime = 0

			slot0_1:usePlayerSkill()
		end
	end)
	slot0_1:updateMenuUI()
	slot0_1:openMenuUI()

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		if Input.GetKeyDown(KeyCode.W) and slot0.playerPosIndex and slot0.playerPosIndex > 1 then
			slot0.playerPosIndex = slot0.playerPosIndex - 1

			slot0:movePlayerTo(slot0.playerPosIndex)
		end

		if Input.GetKeyDown(KeyCode.S) and slot0.playerPosIndex and slot0.playerPosIndex < #slot0.playerMoveVecs then
			slot0.playerPosIndex = slot0.playerPosIndex + 1

			slot0:movePlayerTo(slot0.playerPosIndex)
		end
	end
end

slot0_0.getCurrentDiff = function(slot0)
	for slot4 = #slot20_0, 1, -1 do
		if slot20_0[slot4] < slot0.gameStepTime then
			return slot4
		end
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot4)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot2 > 0)
	slot0:CheckGet()
end

slot0_0.CheckGet = function(slot0)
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

slot0_0.openMenuUI = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), false)
	setActive(findTF(slot0._tf, "scene_background"), false)
	setActive(findTF(slot0._tf, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)
	slot0:updateMenuUI()
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	if slot0.sendSuccessFlag then
		pg.m02:sendNotification(GAME.MODIFY_MINI_GAME_DATA, {
			id = MiniGameDataCreator.NewYearShrineGameID,
			map = {
				count = (getProxy(MiniGameProxy):GetMiniGameData(MiniGameDataCreator.NewYearShrineGameID):GetRuntimeData("count") or 0) + 2
			}
		})

		slot0.sendSuccessFlag = false
	end
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot23_0)
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), true)
	setActive(findTF(slot0._tf, "scene_background"), true)
	setActive(findTF(slot0._tf, "scene"), true)
	setActive(slot0.gameUI, true)
	setActive(slot0.lockTf, false)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.skilTime = 0
	slot0.playerPosIndex = 2

	slot0:movePlayerTo(slot0.playerPosIndex)

	slot0.specialTime = 0
	slot0.gameStepTime = 0

	slot0.player:prepare()
	slot0.snowballController:prepare()
	slot0.charactorController:prepare()
	slot0.colliderController:prepare()
	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.onPlayerDamage = function(slot0)
	slot0:updateGameUI()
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

slot0_0.changeSpeed = function(slot0, slot1)
	slot0.player:setSpeed(slot1)

	slot0.specialAniamtor.speed = slot1

	slot0.charactorController:setSpeed(slot1)
end

slot0_0.onTimer = function(slot0)
	slot0.player:step()
	slot0.snowballController:step()
	slot0.charactorController:step()
	slot0.colliderController:step()
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime
	slot0.skilTime = slot0.skilTime + Time.deltaTime

	if slot14_0 < slot0.skilTime then
		slot0.skilTime = slot14_0
	end

	if not slot0.skillProgress then
		slot0.skillProgress = GetComponent(findTF(slot0.btnSkill, "progress"), typeof(Image))
	end

	slot0.skillProgress.fillAmount = slot0.skilTime / slot14_0

	if slot0.skilTime == slot14_0 then
		if not isActive(findTF(slot0.gameUI, "xuehezhan_zhiyuantiao")) then
			setActive(findTF(slot0.gameUI, "xuehezhan_zhiyuantiao"), true)
		end
	elseif isActive(findTF(slot0.gameUI, "xuehezhan_zhiyuantiao")) then
		setActive(findTF(slot0.gameUI, "xuehezhan_zhiyuantiao"), false)
	end

	if slot0.gameStepTime < slot0.specialTime then
		if not slot0.specialIndex then
			slot0.specialIndex = 0
		end

		if slot0.specialIndex > 20 then
			slot0.specialIndex = 0

			slot0.charactorController:damageEnemy()
		end

		slot0.specialIndex = slot0.specialIndex + 1
	end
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

slot0_0.movePlayerTo = function(slot0, slot1)
	slot0.player:move(slot0.playerMoveVecs[slot1])
end

slot0_0.updateGameUI = function(slot0)
	setSlider(slot0.lifeProgress, 0, 1, slot0.player:getLife() / slot11_0)
	setText(slot0.textLife, slot0.player:getLife() .. "/" .. slot11_0)
	setText(slot0.textScore, slot0.scoreNum)
end

slot0_0.throwSnowballTo = function(slot0, slot1, slot2, slot3)
	slot0.throwTarget = slot1
	slot0.targetIndex = slot2

	if slot0.player:throw() and slot0.targetCharactor ~= slot3 then
		setActive(slot0.lockTf, false)

		slot0.lockTf.anchoredPosition = slot1

		setActive(slot0.lockTf, true)

		slot0.targetCharactor = slot3
	end
end

slot0_0.onPlayerThrowSnowball = function(slot0, slot1)
	if slot0.throwTarget then
		slot0.snowballController:createSnowball(slot0.sceneTf:InverseTransformPoint(slot1.x, slot1.y, 0), slot0.throwTarget, slot13_0, slot2_0, slot0.targetIndex)

		slot0.throwTarget = nil
		slot0.targetIndex = nil
	end
end

slot0_0.onEnemyThrowSnowball = function(slot0, slot1, slot2, slot3)
	local slot5
	slot5 = slot0.player:getTargetPosition()

	slot0.snowballController:createSnowball(slot0.sceneTf:InverseTransformPoint(slot1.x, slot1.y, 0), slot0.sceneTf:InverseTransformPoint(slot5.x, slot5.y, 0), slot3, slot3_0, slot2)
end

slot0_0.usePlayerSkill = function(slot0)
	Time.timeScale = 0.05

	LeanTween.delayedCall(go(slot0.specialTf), 3, System.Action(function ()
		if Time.timeScale ~= 1 then
			Time.timeScale = 1
		end
	end))
	slot0.player:skill()
	slot0.snowballController:clearEnemySnowball()
	setActive(slot0.specialTf, true)

	if not slot0.specialEffect then
		slot0.specialEffect = findTF(slot0._tf, "xuehezhan_xueqiuhongzha")
	end

	setActive(slot0.specialEffect, false)
	setActive(slot0.specialEffect, true)
end

slot0_0.specialComplete = function(slot0)
	Time.timeScale = 1

	setActive(slot0.specialTf, false)

	slot0.specialTime = slot0.gameStepTime + slot15_0
	slot0.specialIndex = 0
end

slot0_0.dropSpeedUp = function(slot0)
end

slot0_0.onHitEnemy = function(slot0, slot1, slot2)
	slot0:addScore(slot1, slot2)
	slot0:updateGameUI()
end

slot0_0.addScore = function(slot0, slot1, slot2)
	local slot4, slot5, slot3_1
	slot0.scoreNum = slot0.scoreNum + slot1

	if slot0.scoreNum < 0 then
		slot0.scoreNum = 0
	end

	slot3_1 = tf(instantiate(slot0.tplScore))
	slot4 = findTF(slot3_1, "ad")
	slot5 = GetComponent(slot4, typeof(DftAniEvent))
	slot3_1.anchoredPosition = slot0.snowballContainer:InverseTransformPoint(slot2)

	if slot1 > 0 then
		setActive(findTF(slot4, "add"), true)
		setText(findTF(slot4, "add"), "+" .. slot1)
	else
		setActive(findTF(slot4, "sub"), true)
		setText(findTF(slot4, "sub"), slot1)
	end

	setParent(slot3_1, slot0.snowballContainer)
	slot5:SetEndEvent(function ()
		setActive(slot3_1, false)
		Destroy(slot3_1)
	end)
	setActive(slot3_1, true)
end

slot0_0.onGameOver = function(slot0_1)
	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 2, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		setActive(findTF(slot0_1.gameUI, "xuehezhan_zhiyuantiao"), false)
		setActive(slot0_1.specialTf, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot3 = slot0.scoreNum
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

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0.sendSuccessFlag = true

		slot0:SendSuccess(0)
	end
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
	slot0:changeSpeed(0)
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:stopGame()
		setActive(slot0.leaveUI, true)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if not slot0._tf then
		print()
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	if slot0.specialTf and LeanTween.isTweening(go(slot0.specialTf)) then
		LeanTween.cancel(go(slot0.specialTf))
	end

	if slot0.specialEffect and LeanTween.isTweening(go(slot0.specialEffect)) then
		LeanTween.cancel(go(slot0.specialEffect))
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
