local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot0_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0
slot0_0 = class("LaunchBallAmulet")
slot1 = 1
slot2 = 2
slot3 = 3
slot4 = 4
slot5 = 5
slot6 = 6
slot7 = 7
slot8_0 = {
	slot1,
	slot3,
	slot4,
	slot7,
	slot2,
	slot5,
	slot6
}
slot9_0 = "amulet s"
slot10_0 = "amulet l"
slot11_0 = "amulet ef"
slot12_0 = 3
slot13_0 = {
	{
		index = 1,
		anim_name = "EF_A",
		offset = Vector2(0, 20)
	},
	{
		index = 2,
		anim_name = "EF_B",
		offset = Vector2(0, 0)
	},
	{
		index = 3,
		anim_name = "EF_C",
		offset = Vector2(0, -20)
	}
}
slot14_0 = 50
slot15_0 = 70
slot16_0 = -80
slot17_0 = 1000
slot18_0 = 90
slot19_0 = -90
slot20_0 = 1000
slot21_0 = 0.05
slot22_0 = 0.5
slot23_0 = {
	[slot1] = {
		animator = "Amulet_Yellow_",
		name = "Yellow"
	},
	[slot3] = {
		animator = "Amulet_White_",
		name = "White"
	},
	[slot4] = {
		animator = "Amulet_Red_",
		name = "Red"
	},
	[slot7] = {
		animator = "Amulet_Purple_",
		name = "Purple"
	},
	[slot2] = {
		animator = "Amulet_Green_",
		name = "Green"
	},
	[slot5] = {
		animator = "Amulet_Blue_",
		name = "Blue"
	},
	[slot6] = {
		animator = "Amulet_Black_",
		name = "Black"
	}
}

slot0_0.Ctor = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot11, slot12, slot13, slot15, slot16
	slot0.amuletLAnimators = {}
	slot0.amuletSAnimators = {}
	slot0.amuletEFAnimators = {}

	for slot9, slot10 in ipairs(slot23_0) do
		slot11 = slot9
		slot12 = slot10.name
		slot13 = slot10.animator
		slot15 = LoadAny(LaunchBallGameVo.ui_atlas, slot13 .. "S", typeof(RuntimeAnimatorController))
		slot16 = LoadAny(LaunchBallGameVo.ui_atlas, slot13 .. "EF", typeof(RuntimeAnimatorController))

		table.insert(slot0.amuletLAnimators, {
			animator = LoadAny(LaunchBallGameVo.ui_atlas, slot13 .. "L", typeof(RuntimeAnimatorController)),
			type = slot11,
			name = slot12
		})
		table.insert(slot0.amuletSAnimators, {
			animator = slot15,
			type = slot11,
			name = slot12
		})
		table.insert(slot0.amuletEFAnimators, {
			animator = slot16,
			type = slot11,
			name = slot12
		})
	end

	slot0._content = slot1
	slot0._sContent = slot2
	slot0._lifeContent = slot3
	slot0._tpl = slot4
	slot0._eventCall = slot5
	slot0._amuletLTpl = findTF(slot0._tpl, "amuletL")
	slot0._amuletSTpl = findTF(slot0._tpl, "amuletS")
	slot0._amuletEfTpl = findTF(slot0._tpl, "amuletEF")
	slot0._butterflyTpl = findTF(slot0._tpl, "Butterfly")

	slot0:setAmuletL(nil)

	slot0.amuletS = nil
	slot0.amuletEFs = {}
	slot0.amuletLPool = {}
	slot0.amuletSPool = {}
	slot0.amuletEFPool = {}
	slot0._amuletFires = {}
	slot0.butterflys = {}
end

slot0_0.start = function(slot0)
	slot0.lifeBound = GetComponent(findTF(slot0._lifeContent, tostring(LaunchBallGameVo.gameRoundData.amulet_life)), typeof(BoxCollider2D))
	slot0.min = slot0._lifeContent:InverseTransformPoint(slot0.lifeBound.bounds.min)
	slot0.max = slot0._lifeContent:InverseTransformPoint(slot0.lifeBound.bounds.max)
	slot0.amuletType = slot0:getRandomAmuletType()
	slot0.amuletNextType = slot0:getRandomAmuletType()

	slot0:setAmuletL(slot0:getAmulete(slot10_0, slot0.amuletType))

	slot0.amuletS = slot0:getAmulete(slot9_0, slot0.amuletNextType)
	slot0.amuletPos = Vector2(0, 0)
	slot0.angle = slot19_0
	slot0.rad = slot19_0 * math.deg2Rad
	slot0.amuletPos.x = math.cos(slot0.rad) * slot15_0
	slot0.amuletPos.y = math.sin(slot0.rad) * slot15_0
	slot0.isPlaying = false
end

slot0_0.step = function(slot0)
	local slot5, slot6
	if not slot0.isPlaying then
		if LaunchBallGameVo.joyStickData and LaunchBallGameVo.joyStickData.angle then
			slot0.rad = LaunchBallGameVo.joyStickData.rad
			slot0.angle = LaunchBallGameVo.joyStickData.angle
			slot0.amuletPos.x = math.cos(slot0.rad) * slot15_0
			slot0.amuletPos.y = math.sin(slot0.rad) * slot15_0
		end

		if slot0.amuletL then
			slot0.amuletL.tf.anchoredPosition = slot0.amuletPos
			slot0.amuletL.rad = slot0.rad
		else
			slot0:setAmuletL(slot0:getAmulete(slot10_0, slot0.amuletNextType))
			slot0:returnAmulete(slot0.amuletS, slot0.amuletSPool)

			slot0.amuletNextType = slot0:getRandomAmuletType()
			slot0.amuletS = nil
			slot0.amuletS = slot0:getAmulete(slot9_0, slot0.amuletNextType)
		end

		if slot0.amuletS then
			slot0.amuletS.tf.anchoredPosition = Vector2(math.cos(slot0.rad) * slot16_0, math.sin(slot0.rad) * slot16_0)
		end
	end

	if slot0._amuletFires and #slot0._amuletFires > 0 then
		for slot4 = #slot0._amuletFires, 1, -1 do
			slot5 = slot0._amuletFires[slot4]
			slot6 = slot5.tf.anchoredPosition
			slot6.x = slot6.x + slot5.speed.x * LaunchBallGameVo.deltaTime
			slot6.y = slot6.y + slot5.speed.y * LaunchBallGameVo.deltaTime
			slot5.tf.anchoredPosition = slot6

			if slot5.effectTime and slot5.effectTime > 0 then
				slot5.effectTime = slot5.effectTime - LaunchBallGameVo.deltaTime

				if slot5.effectTime <= 0 then
					slot5.effectTime = slot21_0

					slot0:createEF(slot5)
				end
			end

			if slot20_0 < math.abs(slot6.x) or slot20_0 < math.abs(slot6.y) then
				table.remove(slot0._amuletFires, slot4)
				slot0:returnAmulete(slot5, slot0.amuletLPool)
			elseif slot5.removeFlag then
				table.remove(slot0._amuletFires, slot4)
				slot0:returnAmulete(slot5, slot0.amuletLPool)
			elseif slot0.lifeBound then
				if slot0.max.x <= slot6.x or slot6.x <= slot0.min.x then
					table.remove(slot0._amuletFires, slot4)
					slot0:returnAmulete(slot5, slot0.amuletLPool)
				elseif slot0.max.y <= slot6.y or slot6.y <= slot0.min.y then
					table.remove(slot0._amuletFires, slot4)
					slot0:returnAmulete(slot5, slot0.amuletLPool)
				end
			end
		end
	end

	if slot0.butterflys and #slot0.butterflys > 0 then
		for slot4 = #slot0.butterflys, 1, -1 do
			slot5 = slot0.butterflys[slot4]
			slot6 = slot5.tf.anchoredPosition
			slot6.x = slot6.x + slot5.speed.x * LaunchBallGameVo.deltaTime
			slot6.y = slot6.y + slot5.speed.y * LaunchBallGameVo.deltaTime
			slot5.tf.anchoredPosition = slot6

			if slot20_0 < math.abs(slot6.x) or slot20_0 < math.abs(slot6.y) then
				slot5.anim = nil

				Destroy(slot5.tf)
				table.remove(slot0.butterflys, slot4)
			elseif slot5.removeFlag then
				slot5.anim = nil

				Destroy(slot5.tf)
				table.remove(slot0.butterflys, slot4)
			elseif slot0.max.x <= slot6.x or slot6.x <= slot0.min.x then
				slot5.anim = nil

				Destroy(slot5.tf)
				table.remove(slot0.butterflys, slot4)
			elseif slot0.max.y <= slot6.y or slot6.y <= slot0.min.y then
				slot5.anim = nil

				Destroy(slot5.tf)
				table.remove(slot0.butterflys, slot4)
			elseif slot5.removeTime and slot5.removeTime > 0 then
				slot5.removeTime = slot5.removeTime - LaunchBallGameVo.deltaTime

				if slot5.removeTime < 0 then
					slot5.removeTime = nil
					slot5.removeFlag = true
				end
			end
		end
	end

	if slot0.amuletEFs and #slot0.amuletEFs > 0 then
		for slot4 = #slot0.amuletEFs, 1, -1 do
			slot5 = slot0.amuletEFs[slot4]

			if slot5.removeTime and slot5.removeTime > 0 then
				slot5.removeTime = slot5.removeTime - LaunchBallGameVo.deltaTime

				if slot5.removeTime <= 0 then
					table.remove(slot0.amuletEFs, slot4)
					slot0:returnAmulete(slot5, slot0.amuletEFPool)
				end
			end
		end
	end
end

slot0_0.getFireAmulet = function(slot0)
	return slot0._amuletFires
end

slot0_0.removeFireAmulet = function(slot0, slot1)
	local slot6
	if slot0._amuletFires and #slot0._amuletFires > 0 then
		for slot5 = #slot0._amuletFires, 1, -1 do
			slot6 = slot0._amuletFires[slot5]

			if slot6 then
				table.remove(slot0._amuletFires, slot5)
				slot0:returnAmulete(slot6, slot0.amuletLPool)
			end
		end
	end
end

slot0_0.fireIndex = 0

slot0_0.getAmulete = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10
	slot3, slot4, slot5, slot6 = nil
	slot7 = slot0._content

	if slot1 == slot10_0 then
		slot4 = slot0.amuletLPool
		slot5 = slot0._amuletLTpl
		slot6 = Vector2(0, slot15_0)
	elseif slot1 == slot9_0 then
		slot4 = slot0.amuletSPool
		slot5 = slot0._amuletSTpl
		slot6 = Vector2(0, slot16_0)
		slot7 = slot0._sContent
	elseif slot1 == slot11_0 then
		slot4 = slot0.amuletEFPool
		slot5 = slot0._amuletEfTpl
		slot6 = Vector2(0, 0)
	end

	if not slot4 then
		return
	end

	for slot11 = 1, #slot4 do
		slot3 = slot3 or table.remove(slot4, slot11)
	end

	if not slot3 then
		slot8 = tf(instantiate(slot5))
		slot9 = findTF(slot8, "ad/anim")
		slot10 = GetComponent(findTF(slot8, "ad/anim"), typeof(Animator))

		setParent(slot8, slot7)

		slot3 = {
			tf = slot8,
			type = slot1,
			anim = slot10,
			animTf = slot9
		}
	end

	slot3.angle = nil
	slot3.fire = nil

	setActive(slot3.tf, true)

	slot3.tf.anchoredPosition = slot6
	slot3.anim.runtimeAnimatorController = slot0:getAnimator(slot1, slot2)
	slot3.tf.name = slot1 .. "_" .. slot23_0[slot2].name
	slot3.color = slot2
	findTF(slot3.tf, "ad").localRotation = Quaternion.Euler(0, 0, 0)
	slot3.removeFlag = false

	if slot1 == slot10_0 then
		slot3.effectTime = slot21_0
		slot3.effectIndex = 1
		slot3[LaunchBallGameConst.amulet_buff_back] = false
		slot3.concentrate = false
		slot3.fireIndex = slot0_0.fireIndex
		slot3.overFlag = false
		slot3.overCount = 0
		slot0_0.fireIndex = slot0_0.fireIndex + 1
	elseif slot1 == slot9_0 then
		-- Nothing
	elseif slot1 == slot11_0 then
		slot3.removeTime = slot22_0
	end

	return slot3
end

slot0_0.returnAmulete = function(slot0, slot1, slot2)
	setActive(slot1.tf, false)
	table.insert(slot2, slot1)
end

slot0_0.getColor = function(slot0)
	return slot0.amuletL.color
end

slot0_0.fireAmulet = function(slot0)
	if slot0.amuletL then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(LaunchBallGameVo.SFX_FIRE)

		slot0.amuletPos.x = math.cos(slot0.rad) * slot15_0
		slot0.amuletPos.y = math.sin(slot0.rad) * slot15_0
		slot0.amuletL.tf.anchoredPosition = slot0.amuletPos
		slot0.amuletL.angle = slot0.angle
		slot0.amuletL.rad = slot0.rad
		slot0.amuletL.speed = Vector2(math.cos(slot0.amuletL.rad) * slot17_0, math.sin(slot0.amuletL.rad) * slot17_0)

		slot0.amuletL.anim:Play("L_Fire")

		findTF(slot0.amuletL.tf, "ad").localEulerAngles = Vector3(0, 0, slot0.angle + slot18_0)

		if slot0.concentrateTime then
			slot0.amuletL.concentrate = true
			slot0.concentrateTime = slot0.concentrateTime - 1

			if slot0.concentrateTime <= 0 then
				slot0.concentrateTime = nil
			end
		end

		table.insert(slot0._amuletFires, slot0.amuletL)
		slot0:setAmuletL(nil)
	end
end

slot0_0.randomFireAmulet = function(slot0, slot1)
	local slot2, slot3, slot4, slot6
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(LaunchBallGameVo.SFX_FIRE)

	slot6 = slot0
	slot2 = slot0:getAmulete(slot10_0, slot0.getRandomAmuletType(slot6))

	for slot6, slot7 in pairs(slot1) do
		slot2[slot6] = slot7
	end

	slot3 = math.random(1, 360)
	slot4 = math.deg2Rad * slot3
	slot2.tf.anchoredPosition = Vector2(0, 0)
	slot2.rad = slot0.rad
	slot2.speed = Vector2(math.cos(slot4) * slot17_0, math.sin(slot4) * slot17_0)

	slot2.anim:Play("L_Fire")

	findTF(slot2.tf, "ad").localEulerAngles = Vector3(0, 0, slot3 + slot18_0)

	table.insert(slot0._amuletFires, slot2)
end

slot0_0.setAmuletL = function(slot0, slot1)
	slot0.amuletL = slot1
	LaunchBallGameVo.amulet = slot0.amuletL
end

slot0_0.createEF = function(slot0, slot1)
	local slot2, slot3, slot6, slot7, slot8, slot9
	slot2 = slot0:getAmulete(slot11_0, slot1.color)
	slot1.effectIndex = slot1.effectIndex + 1
	slot3 = slot1.effectIndex % slot12_0 + 1
	slot2.tf.anchoredPosition = slot1.tf.anchoredPosition
	slot6 = math.cos(slot1.rad)
	slot7 = math.sin(slot1.rad)
	slot8 = slot13_0[slot3].offset.x
	slot9 = slot13_0[slot3].offset.y
	findTF(slot2.tf, "ad").anchoredPosition = Vector2(slot6 * slot8 - slot7 * slot9, slot6 * slot9 + slot7 * slot8)

	slot2.anim:Play(slot13_0[slot3].anim_name)
	table.insert(slot0.amuletEFs, slot2)
end

slot0_0.getRandomAmuletType = function(slot0)
	if not LaunchBallGameVo.enemyColors or #LaunchBallGameVo.enemyColors == 0 then
		return slot8_0[math.random(1, #slot8_0)]
	else
		return LaunchBallGameVo.enemyColors[math.random(1, #LaunchBallGameVo.enemyColors)]
	end
end

slot0_0.getAnimator = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil

	if slot1 == slot10_0 then
		slot3 = slot0.amuletLAnimators
	elseif slot1 == slot9_0 then
		slot3 = slot0.amuletSAnimators
	elseif slot1 == slot11_0 then
		slot3 = slot0.amuletEFAnimators
	end

	for slot7 = 1, #slot3 do
		if slot3[slot7].type == slot2 then
			return slot3[slot7].animator
		end
	end
end

slot0_0.getAmuletPos = function(slot0, slot1, slot2)
	return Vector2(math.cos(slot2) * slot1, math.sin(slot2) * slot1)
end

slot0_0.getAngle = function(slot0)
	return slot0.angle
end

slot0_0.eventCall = function(slot0, slot1, slot2)
	local slot3
	if slot1 == LaunchBallGameScene.PLAYING_CHANGE then
		slot0.isPlaying = slot2
	elseif slot1 == LaunchBallGameScene.FIRE_AMULET then
		slot0:fireAmulet()
	elseif slot1 == LaunchBallGameScene.RANDOM_FIRE then
		slot3 = slot2.num
		slot4 = slot2.data

		for slot8 = 1, slot3 do
			slot0:randomFireAmulet(slot4)
		end
	elseif slot1 == LaunchBallGameScene.CHANGE_AMULET then
		if slot0.changeTime and LaunchBallGameVo.gameStepTime - slot0.changeTime < 1 then
			return
		end

		if slot0.amuletL then
			slot0.changeTime = LaunchBallGameVo.gameStepTime

			slot0:returnAmulete(slot0.amuletL, slot0.amuletLPool)
			slot0:setAmuletL(nil)
		end
	elseif slot1 == LaunchBallGameScene.CONCENTRATE_TRIGGER then
		slot0.concentrateTime = slot2.time
	elseif slot1 == LaunchBallGameScene.SLEEP_TIME_TRIGGER then
		print("创建一个小蝴蝶")

		slot3 = slot0:createButterfly()
	end
end

slot0_0.getButterfly = function(slot0)
	return slot0.butterflys
end

slot0_0.createButterfly = function(slot0)
	local slot1, slot2, slot4, slot5, slot6
	slot1 = tf(instantiate(slot0._butterflyTpl))
	slot2 = GetComponent(findTF(slot1, "ad/anim"), typeof(Animator))
	slot1.anchoredPosition = Vector2(math.random(1, 20), math.random(1, 20))
	slot4 = math.deg2Rad * math.random(1, 360)
	slot5 = Vector2(math.cos(slot4) * slot14_0, math.sin(slot4) * slot14_0)
	slot6 = 3
	findTF(slot1, "ad/anim").localScale = Vector3(slot5.x > 0 and -1 * slot6 or 1 * slot6, slot6, slot6)

	table.insert(slot0.butterflys, {
		tf = slot1,
		anim = slot2,
		speed = slot5
	})
	setParent(slot1, slot0._content)
	setActive(slot1, true)
end

slot0_0.clear = function(slot0)
	slot0:clearAmulet()
end

slot0_0.clearAmulet = function(slot0)
	if slot0.amuletL then
		slot0:returnAmulete(slot0.amuletL, slot0.amuletLPool)
		slot0:setAmuletL(nil)
	end

	if slot0.amuletS then
		slot0:returnAmulete(slot0.amuletS, slot0.amuletSPool)

		slot0.amuletS = nil
	end

	if #slot0.amuletEFs > 0 then
		for slot4 = #slot0.amuletEFs, 1, -1 do
			slot0:returnAmulete(table.remove(slot0.amuletEFs, slot4), slot0.amuletEFPool)
		end
	end

	if slot0.butterflys and #slot0.butterflys > 0 then
		for slot4 = #slot0.butterflys, 1, -1 do
			slot5 = slot0.butterflys[slot4].tf

			Destroy(slot0.butterflys[slot4].tf)
		end

		slot0.butterflys = {}
	end
end

return slot0_0
