local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("NenjuuGameController")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.binder = slot1

	slot0:InitTimer()
	slot0:InitGameUI(slot2)
end

slot1_0 = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0:GetComponentsInChildren(typeof(Animator), true):ToTable()) do
		slot7.speed = slot1
	end
end

slot0.InitTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:OnTimer(NenjuuGameConfig.TIME_INTERVAL)
	end, NenjuuGameConfig.TIME_INTERVAL, -1)

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0.InitGameUI = function(slot0_1, slot1)
	local slot8, slot2_1
	slot0_1.rtViewport = slot1:Find("Viewport")
	slot0_1.rtMainContent = slot0_1.rtViewport:Find("MainContent")
	slot0_1.rtResource = slot1:Find("Resource")
	slot0_1.rtJoyStick = slot1:Find("Controller/bottom/joy_stick")
	slot2_1 = {
		"E",
		"S",
		"W",
		"N"
	}

	for slot6_1, slot7 in ipairs({
		"right",
		"down",
		"left",
		"up"
	}) do
		slot8 = slot0_1.rtJoyStick
		slot8 = slot8:Find(slot7)
		slot8 = slot8:GetComponent(typeof(EventTriggerListener))

		slot8:AddPointDownFunc(function ()
			slot0_1.cacheInput = slot2_1[slot6_1]
		end)
		slot8:AddPointEnterFunc(function ()
			if slot0_1.cacheInput and slot0_1.cacheInput ~= slot2_1[slot6_1] then
				slot0_1.cacheInput = slot2_1[slot6_1]
			end
		end)
		slot8:AddPointUpFunc(function ()
			if slot0_1.cacheInput then
				slot0_1.cacheInput = nil
			end
		end)
	end

	slot0_1.inPress = {}
	slot0_1.rtSkillButton = slot1:Find("Controller/bottom/skill_button")

	for slot6 = 0, 3 do
		local slot7_1
		slot7_1 = "Skill_" .. slot6
		slot8 = slot0_1.rtSkillButton
		slot8 = slot8:Find(slot7_1)
		slot8 = slot8:GetComponent(typeof(EventTriggerListener))

		slot8:AddPointDownFunc(function ()
			slot0_1.inPress[slot7_1] = true
		end)
		slot8:AddPointUpFunc(function ()
			slot0_1.inPress[slot7_1] = false
		end)
	end

	slot0_1.textTime = slot1:Find("Controller/top/panel/time/Text")
	slot0_1.textPoint = slot1:Find("Controller/top/panel/point/Text")
	slot0_1.rtCollection = slot1:Find("Controller/top/target")
end

slot0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0.AddDebugInput = function(slot0)
	local slot1
	if IsUnityEditor then
		slot1 = {
			"E",
			"S",
			"W",
			"N"
		}

		for slot6, slot7 in ipairs({
			"D",
			"S",
			"A",
			"W"
		}) do
			if Input.GetKeyDown(KeyCode[slot7]) then
				slot0.cacheInput = slot1[slot6]
			end

			if Input.GetKeyUp(KeyCode[slot7]) and slot0.cacheInput == slot1[slot6] then
				slot0.cacheInput = nil
			end
		end
	end
end

slot0.InitMapConfig = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot11, slot14, slot15, slot16, slot12_1
	slot0_1.pointRate = slot1_1.rate
	slot0_1.config = NenjuuGameConfig.GetStageConfig("Spring23Level_" .. slot1_1.index)
	slot2 = {}
	slot6 = "Spring23Game"
	slot7 = "Spring23Level_" .. slot1_1.index

	for slot6, slot7 in ipairs(pg.MiniGameTileMgr.GetInstance():getDataLayers(slot6, slot7)) do
		slot2[slot7.name] = slot7
	end

	slot0_1.timeCount = slot0_1.config.extra_time[1]
	slot0_1.point = 0

	setText(slot0_1.textTime, string.format("%02d:%02ds", math.floor(slot0_1.timeCount / 60), math.floor(slot0_1.timeCount % 60)))
	setText(slot0_1.textPoint, slot0_1.point)
	eachChild(slot0_1.rtCollection, function (slot0)
		setActive(slot0, false)
	end)

	slot0_1.mapSize = NewPos(slot2.floor.width, slot2.floor.height)

	setSizeDelta(slot0_1.rtMainContent, slot0_1.mapSize * 32)

	slot3 = slot0_1.rtViewport.rect
	slot4 = slot0_1.rtMainContent.rect
	slot8 = slot4.height + 160 - slot3.height
	slot9 = 0
	slot0_1.buffer = NewPos(math.max(slot4.width + 192 - slot3.width, 0), math.max(slot8, slot9)) * 0.5

	for slot8, slot9 in ipairs(slot2.floor.layer) do
		slot0_1.plane[tostring(NewPos((slot9.index - 1) % slot0_1.mapSize.x, math.floor((slot9.index - 1) / slot0_1.mapSize.x)))] = slot9.item
	end

	slot5 = {
		["0_-1"] = 3,
		["1_1"] = 5,
		["-1_0"] = 2,
		["1_0"] = 0,
		["0_1"] = 1,
		["1_-1"] = 4,
		["-1_-1"] = 7,
		["-1_1"] = 6
	}

	for slot9 = 0, slot0_1.mapSize.y - 1 do
		for slot13 = 0, slot0_1.mapSize.x - 1 do
			slot14 = slot0_1.plane[slot13 .. "_" .. slot9]
			slot14 = slot14 or "Snow"
			slot15 = slot0_1.rtResource:Find("plane/" .. slot14)

			if not slot15 then
				slot15 = cloneTplTo(slot0_1.rtResource:Find("plane/Road"), slot0_1.rtMainContent:Find("plane"))

				setImageSprite(slot15:Find("scale/Image"), getImageSprite(slot0_1.rtResource:Find("plane_sprite/" .. slot14)))
			else
				slot15 = cloneTplTo(slot15, slot0_1.rtMainContent:Find("plane"))
			end

			if slot15:Find("scale/Snow") then
				slot16 = function(slot0, slot1)
					return not slot0_1:InRange(NewPos(slot0, slot1)) or not slot0_1.plane[slot0 .. "_" .. slot1] or slot0_1.plane[slot0 .. "_" .. slot1] == "Snow"
				end

				for slot20 = -1, 1 do
					for slot24 = -1, 1 do
						if slot16(slot13 + slot20, slot9 + slot24) and (slot20 == 0 or slot24 == 0 or not slot16(slot13, slot9 + slot24) and not slot16(slot13 + slot20, slot9)) then
							setActive(slot15:Find("scale/Snow/" .. slot5[slot20 .. "_" .. slot24]), true)
						end
					end
				end
			end
		end
	end

	for slot9, slot10 in ipairs(slot2.item.layer) do
		slot11 = NewPos((slot10.index - 1) % slot0_1.mapSize.x, math.floor((slot10.index - 1) / slot0_1.mapSize.x))
		slot12_1 = slot0_1:CreateTarget({
			name = slot10.item,
			pos = slot11
		})
	end

	for slot9, slot10 in ipairs(slot2.character.layer) do
		slot11 = NewPos((slot10.index - 1) % slot0_1.mapSize.x, math.floor((slot10.index - 1) / slot0_1.mapSize.x))
		slot12_1 = {
			name = slot10.item,
			pos = slot11
		}

		switch(slot12_1.name, {
			FuShun = function ()
				slot12_1.level = slot1_1.FuShun.level
				slot12_1.itemType = slot1_1.FuShun.item
				slot0_1.moveFuShun = slot0_1:CreateTarget(slot12_1)
			end,
			Nenjuu = function ()
				slot12_1.abilitys = slot1_1.Nenjuu
				slot0_1.moveNenjuu = slot0_1:CreateTarget(slot12_1)
			end
		})
	end

	slot0_1.wave = 0
	slot0_1.itemCount = 0
end

slot0.CheckWave = function(slot0_1)
	local slot1, slot3, slot4, slot9, slot10, slot13, slot19
	if slot0_1.itemCount > 0 then
		return
	end

	if slot0_1.wave < #slot0_1.config.wave then
		slot0_1.wave = slot0_1.wave + 1
		slot1, slot0_1.itemCount, slot3 = unpack(slot0_1.config.wave[slot0_1.wave])
		slot0_1.itemType = slot1
		slot4 = {}

		for slot8 = 0, slot0_1.mapSize.x - 1 do
			for slot12 = 0, slot0_1.mapSize.y - 1 do
				slot13 = NewPos(slot8, slot12)

				if slot0_1:Moveable(slot13, true) and not slot0_1.hideMap[tostring(slot13)] then
					table.insert(slot4, slot13)
				end
			end
		end

		for slot8 = 1, slot0_1.itemCount do
			slot9 = nil

			repeat
				slot9 = math.random(#slot4)
				slot10 = 0

				for slot14 = -1, 1 do
					for slot18 = -1, 1 do
						slot19 = slot4[slot9] + NewPos(slot14, slot18)

						if slot0_1:InRange(slot19) and underscore.any(slot0_1.map[tostring(slot19)], function (slot0)
							return slot0.class == NenjuuGameNameSpace.TargetItem
						end) then
							slot10 = slot10 + 1
						end
					end
				end
			until slot10 < 7

			slot10 = table.remove(slot4, slot9)

			slot0_1:CreateTarget({
				name = slot1,
				pos = slot10,
				point = slot3
			})
		end

		eachChild(slot0_1.rtCollection, function (slot0)
			setActive(slot0, slot0.name == slot0_1.itemType)
		end)
	else
		slot0_1.point = slot0_1.point + slot0_1.config.extra_time[2] * slot0_1.pointRate

		setText(slot0_1.textPoint, slot0_1.point)
		slot0_1:EndGame(true)
	end
end

slot0.InRange = function(slot0, slot1)
	return slot1.x >= 0 and slot1.x < slot0.mapSize.x and slot1.y >= 0 and slot1.y < slot0.mapSize.y
end

slot0.Moveable = function(slot0, slot1, slot2_1, slot3_1)
	if not slot0:InRange(slot1) then
		return false
	else
		return underscore.all(slot0.map[tostring(slot1)], function (slot0)
			return slot0:Moveable() or slot2_1 and slot0:BreakMoveable() or slot3_1 and isa(slot0, NenjuuGameNameSpace.TargetMove)
		end)
	end
end

slot0.CreateTarget = function(slot0, slot1)
	local slot6
	slot2, slot3, slot4 = NenjuuGameConfig.GetCreateConfig(slot1)

	if not slot2 then
		return
	end

	slot5 = nil
	slot6 = slot2.New(slot0, (not slot1.parent or cloneTplTo(slot0.rtResource:Find(slot3), slot1.parent)) and cloneTplTo(slot0.rtResource:Find(slot3), slot0.rtMainContent:Find(slot4)), slot1)

	if slot6:InTimeLine() then
		table.insert(slot0.timeFlow, slot6)
	end

	return slot6
end

slot0.DestoryTarget = function(slot0, slot1)
	slot0.dirtyMap = true

	table.removebyvalue(slot0.map[tostring(slot1.pos)], slot1)

	if slot1:InTimeLine() then
		table.removebyvalue(slot0.timeFlow, slot1)
	end

	Destroy(slot1._tf)

	slot1 = nil
end

slot0.ResetGame = function(slot0)
	for slot4, slot5 in ipairs({
		"plane",
		"object",
		"effect",
		"character"
	}) do
		slot7 = slot0.rtMainContent

		eachChild(slot7:Find(slot5), function (slot0)
			Destroy(slot0)
		end)
	end

	slot0.map = setmetatable({}, {
		__index = function (slot0, slot1)
			slot0[slot1] = {}

			return slot0[slot1]
		end
	})
	slot0.hideMap = {}
	slot0.plane = {}
	slot0.cacheInput = nil
	slot0.timeQueue = {}
	slot0.timeFlow = {}
	slot0.moveFuShun = nil
	slot0.moveNenjuu = nil
	slot0.moveDoppel = nil
	slot0.wayfindCache = {}
end

slot0.ReadyGame = function(slot0, slot1)
	slot0:InitMapConfig(slot1)
	slot0:UpdateSkillButtons()
	slot0:PauseGame()
end

slot0.StartGame = function(slot0)
	slot0.isStart = true

	slot0:CheckWave()
	slot0:ResumeGame()
end

slot0.EndGame = function(slot0, slot1)
	slot0.isStart = false

	slot0:PauseGame()
	slot0.binder:openUI("result")
end

slot0.ResumeGame = function(slot0)
	slot0.isPause = false

	slot0.timer:Start()
	slot1_0(slot0.rtMainContent, 1)
end

slot0.PauseGame = function(slot0)
	slot0.isPause = true

	slot0.timer:Stop()
	slot1_0(slot0.rtMainContent, 0)
end

slot0.OnTimer = function(slot0, slot1)
	slot0.timeCount = slot0.timeCount - slot1

	setText(slot0.textTime, string.format("%02d:%02ds", math.floor(slot0.timeCount / 60), math.floor(slot0.timeCount % 60)))

	if slot0.timeCount <= 0 then
		slot0:EndGame()

		return
	end

	for slot5, slot6 in ipairs(slot0.timeFlow) do
		slot6:OnTimerUpdate(slot1)
	end

	for slot5, slot6 in ipairs(slot0.timeQueue) do
		slot6.time = slot6.time - slot1
	end

	table.sort(slot0.timeQueue, CompareFuncs({
		function (slot0)
			return -slot0.time
		end
	}))

	while #slot0.timeQueue > 0 and slot0.timeQueue[#slot0.timeQueue].time <= 0 do
		table.remove(slot0.timeQueue).func()
	end

	slot0:UpdateSkillButtons()
end

slot0.UpdateSkillButtons = function(slot0)
	local slot6
	for slot4, slot5_1 in ipairs(slot0.moveFuShun:CalcSkillCDs()) do
		slot6 = slot0.rtSkillButton
		slot6 = slot6:Find("Skill_" .. slot4 - 1)

		eachChild(slot6:Find("icon"), function (slot0)
			setActive(slot0, slot0.name == slot5_1.icon)
		end)

		if not slot5_1.cd then
			setActive(slot6:Find("cd"), false)
			setActive(slot6:Find("lock"), true)
		elseif slot5_1.cd == true then
			setActive(slot6:Find("cd"), true)
			setFillAmount(slot6:Find("cd"), 1)
			setText(slot6:Find("cd/Text"), "")
			setActive(slot6:Find("lock"), false)
		elseif slot5_1.cd > 0 then
			setActive(slot6:Find("cd"), true)
			setFillAmount(slot6:Find("cd"), slot5_1.rate)
			setText(slot6:Find("cd/Text"), math.ceil(slot5_1.cd) .. "s")
			setActive(slot6:Find("lock"), false)
		else
			setActive(slot6:Find("cd"), false)
			setActive(slot6:Find("lock"), false)
		end
	end
end

slot0.GetCacheInput = function(slot0, slot1)
	local slot2
	if slot1 then
		slot2 = slot0.cacheInput
		slot0.cacheInput = nil

		return slot2
	else
		return slot0.cacheInput
	end
end

slot0.GetPressInput = function(slot0, slot1)
	return slot0.inPress[slot1]
end

slot0.UpdateTargetPos = function(slot0, slot1, slot2, slot3)
	local slot4, slot9, slot13
	slot0.dirtyMap = true
	slot4 = slot1:GetSize()

	for slot8 = 0, slot4.x - 1 do
		for slot12 = 0, slot4.y - 1 do
			slot13 = NewPos(slot8, slot12)

			if slot2 then
				table.removebyvalue(slot0.map[tostring(slot2 + slot13)], slot1)
			end

			table.insert(slot0.map[tostring(slot3 + slot13)], slot1)
		end
	end

	if slot1.canHide then
		for slot8 = 0, slot4.x - 1 do
			slot9 = slot3 + NewPos(slot8, -1)

			if slot0:InRange(slot9) then
				slot0.hideMap[tostring(slot9)] = true
			end
		end
	end
end

slot0.WindowFocrus = function(slot0, slot1)
	setAnchoredPosition(slot0.rtMainContent, {
		x = math.clamp(-slot1.x, -slot0.buffer.x, slot0.buffer.x),
		y = math.clamp(-slot1.y, -slot0.buffer.y - 16, slot0.buffer.y - 16)
	})
end

slot0.CheckIce = function(slot0, slot1)
	if not slot0:InRange(slot1) then
		return false
	else
		return underscore.detect(slot0.map[tostring(slot1)], function (slot0)
			return slot0.class == NenjuuGameNameSpace.TargetIce
		end)
	end
end

slot0.BuildIce = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = nil

	slot2_1 = function()
		slot1_1.pos = slot1_1.pos + slot1_1.dirPos

		if slot0_1:Moveable(slot1_1.pos) then
			slot0_1:CreateTarget({
				create = true,
				name = "Ice",
				pos = slot1_1.pos
			})

			slot1_1.power = slot1_1.power - 1

			if slot1_1.power > 0 then
				table.insert(slot0_1.timeQueue, {
					time = 0.035,
					func = slot2_1
				})
			end
		end
	end

	table.insert(slot0_1.timeQueue, {
		time = 0,
		func = slot2_1
	})
end

slot0.BreakIce = function(slot0_1, slot1_1)
	local slot2_1
	slot1_1.power = slot1_1.power or math.max(slot0_1.mapSize.x, slot0_1.mapSize.y)
	slot2_1 = nil

	slot2_1 = function()
		slot1_1.pos = slot1_1.pos + slot1_1.dirPos

		if slot0_1:OnlyBreakIce(slot1_1.pos) then
			slot0_1:CreateTarget({
				name = "EF_Break_" .. slot1_1.dir,
				pos = slot1_1.pos
			})

			slot1_1.power = slot1_1.power - 1

			if slot1_1.power > 0 then
				table.insert(slot0_1.timeQueue, {
					time = 0.035,
					func = slot2_1
				})
			end
		end
	end

	table.insert(slot0_1.timeQueue, {
		time = 0,
		func = slot2_1
	})
end

slot0.OnlyBreakIce = function(slot0, slot1)
	local slot2
	slot2 = slot0:CheckIce(slot1)

	if slot2 and not slot2.isLost then
		slot2:Break()

		return true
	else
		return false
	end
end

slot2_0 = {
	{
		1,
		-1
	},
	{
		1,
		1
	},
	{
		-1,
		1
	},
	{
		-1,
		-1
	}
}
slot3_0 = {
	E = 2,
	S = 3,
	N = 1,
	W = 4
}

slot0.BuildBomb = function(slot0_1, slot1)
	local slot2, slot11, slot16
	slot2 = 0

	for slot6 = 1, 2 do
		for slot10 = 1, 4 do
			slot11 = slot2_0[(slot3_0[slot1.dir] + slot10 + 2) % 4 + 1]

			for slot15 = -slot6, slot6 - 1 do
				local slot17_1
				slot2 = slot2 + 1
				slot16 = {
					slot6,
					slot15
				}
				slot17_1 = slot1.pos + NewPos(slot11[1] * slot16[slot10 % 2 + 1], slot11[2] * slot16[(slot10 + 1) % 2 + 1])

				if slot0_1:Moveable(slot17_1, false, true) then
					table.insert(slot0_1.timeQueue, {
						time = (slot2 - 1) * 0.015,
						func = function ()
							slot0_1:CreateTarget({
								name = "Bomb",
								pos = slot17_1
							})
						end
					})
				end
			end
		end
	end
end

slot0.CheckMelt = function(slot0, slot1)
	return string.split(slot0.plane[tostring(slot1)], "_")[2] == "warm"
end

slot0.ScareEnemy = function(slot0, slot1)
	for slot5, slot6 in ipairs({
		slot0.moveNenjuu,
		slot0.moveDoppel
	}) do
		slot7 = slot1.pos - slot6.realPos

		if math.abs(slot7.x) + math.abs(slot7.y) <= slot1.range then
			slot6:BeScare()
		end
	end
end

slot0.AttackCheck = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = NewPos(-0.5, -0.5)
	slot3 = NewPos(0.5, 0.5)
	slot4 = slot1.dirPos.x + slot1.dirPos.y

	if slot1.dirPos.x == 0 then
		slot2.y = slot2.y + slot4 * 0.5 + (slot4 - 1) * 0
		slot3.y = slot3.y + slot4 * 0.5 + (slot4 + 1) * 0
	elseif slot1.dirPos.y == 0 then
		slot2.x = slot2.x + slot4 * 0.5 + (slot4 - 1) * 0
		slot3.x = slot3.x + slot4 * 0.5 + (slot4 + 1) * 0
	else
		assert(false)
	end

	slot5 = slot0.moveFuShun.realPos - slot1.pos

	return math.clamp(slot5.x, slot2.x, slot3.x) == slot5.x and math.clamp(slot5.y, slot2.y, slot3.y) == slot5.y
end

slot0.EnemyAttack = function(slot0, slot1)
	if slot0:AttackCheck(slot1) then
		slot0.moveFuShun:EnemyHit(slot1.pos)
	end
end

slot0.GetDecoyPos = function(slot0, slot1, slot2)
	local slot3, slot4, slot13
	slot3 = {}
	slot4 = NenjuuGameConfig.DECOY_RANGE

	for slot8 = -slot4, slot4 do
		for slot12 = -slot4, slot4 do
			slot13 = slot1 + NewPos(slot8, slot12)

			if slot0:Moveable(slot13) then
				table.insert(slot3, slot13)
			end
		end
	end

	return slot3[math.random(#slot3)]
end

slot0.BuildDecoy = function(slot0, slot1)
	slot0:CreateTarget({
		name = "Decoy",
		pos = slot1
	})
end

slot4_0 = {
	{
		1,
		0
	},
	{
		0,
		1
	},
	{
		-1,
		0
	},
	{
		0,
		-1
	}
}

slot0.GetWayfindingMap = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot14, slot15, slot16
	if not slot0.dirtyMap and slot0.wayfindCache[slot2] and (slot0.wayfindCache[slot2].inLantern and slot0.wayfindCache[slot2].inLantern > 0 or false) == (slot0.moveFuShun.inLantern and slot0.moveFuShun.inLantern > 0 or false) and slot0.wayfindCache[slot2].pos == slot0.moveFuShun.pos and slot0.wayfindCache[slot2].basePos == slot1 then
		return slot0.wayfindCache[slot2].map
	end

	slot0.dirtyMap = false
	slot3 = {}
	slot4 = slot0.moveFuShun.pos + slot0.moveFuShun:GetDirPos()

	if slot2 and slot0:InRange(slot4) then
		table.insert(slot3, slot4)
	else
		table.insert(slot3, slot0.moveFuShun.pos)
	end

	slot5 = {}
	slot6 = tostring(slot3[1])
	slot5[slot6] = {
		value = 0,
		pos = slot3[1]
	}
	slot6 = 0

	while slot6 < #slot3 do
		slot7 = slot3[slot6 + 1]
		slot8 = slot5[tostring(slot7)].value + 1

		for slot12, slot13 in ipairs(slot4_0) do
			slot14 = slot7 + NewPos(unpack(slot13))

			if slot14 == slot1 or slot0:Moveable(slot14, not slot2) then
				slot15 = tostring(slot14)

				if not slot5[slot15] then
					slot5[slot15] = {
						pos = slot14,
						value = slot8,
						last = slot7
					}

					table.insert(slot3, slot14)
				elseif slot8 < slot5[slot15].value then
					slot5[slot15].value = slot8
					slot5[slot15].last = slot7
				end
			end
		end
	end

	if slot0.moveFuShun.inLantern then
		slot7 = NenjuuGameConfig.LANTERN_RANGE

		for slot11 = -slot7, slot7 do
			for slot15 = -slot7, slot7 do
				slot16 = slot5[tostring(slot0.moveFuShun.pos + NewPos(slot11, slot15))]

				if slot16 then
					slot16.lightValue = 1000 - slot16.value
				end
			end
		end
	end

	slot0.wayfindCache[slot2] = {
		pos = slot0.moveFuShun.pos,
		inLantern = slot0.moveFuShun.inLantern,
		basePos = slot1,
		map = slot5
	}

	return slot5
end

slot0.GetTeleportTargetPos = function(slot0, slot1, slot2)
	local slot3, slot5, slot11, slot4_1
	slot3 = slot0.moveFuShun.pos - slot2
	slot4_1 = math.random(4)
	slot5 = {}

	for slot9, slot10 in pairs(slot1) do
		slot11 = slot10.pos - slot2

		table.insert(slot5, {
			pos = slot10.pos,
			value = slot10.value,
			mDis = math.abs(slot11.x) + math.abs(slot11.y)
		})
	end

	table.sort(slot5, CompareFuncs({
		function (slot0)
			return math.abs(slot0.value - slot4_1)
		end,
		function (slot0)
			return slot0.mDis
		end
	}))

	return slot5[1].pos
end

slot0.StealthCheck = function(slot0, slot1)
	slot2 = slot0.moveFuShun.pos - slot1

	return math.abs(slot2.x) + math.abs(slot2.y) < 10
end

slot0.BuildTeleportSign = function(slot0, slot1)
	slot0:CreateTarget({
		name = "SignWarp",
		pos = slot1.pos,
		time = slot1.time
	})
end

slot0.GetEnemyEffect = function(slot0, slot1)
	return slot0.moveNenjuu:CheckAbility(slot1)
end

slot0.BuildBlackHole = function(slot0)
	local slot1, slot10
	slot1 = {}

	for slot5 = 1, slot0.mapSize.x do
		for slot9 = 1, slot0.mapSize.y do
			slot10 = NewPos(slot5 - 1, slot9 - 1)

			if slot0:Moveable(slot10, true) then
				table.insert(slot1, slot10)
			end
		end
	end

	slot0:CreateTarget({
		time = 20,
		name = "BlackHole",
		pos = slot1[math.random(#slot1)]
	})
end

slot0.InBlackHoleRange = function(slot0, slot1, slot2)
	local slot3, slot12
	if slot2 then
		slot3 = slot0:InRange(slot1)
		slot3 = slot3 and underscore.detect(slot0.map[tostring(slot1)], function (slot0)
			return slot0.class == NenjuuGameNameSpace.TargetBlackHole
		end)

		if slot3 and not slot3.isLost then
			slot3:BeTrigger()

			return true
		else
			return false
		end
	else
		slot3 = NenjuuGameConfig.BLACK_HOLE_RANGE

		for slot7 = -slot3, slot3 do
			for slot11 = -slot3, slot3 do
				slot12 = slot1 + NewPos(slot7, slot11)

				if slot0:InRange(slot12) and underscore.any(slot0.map[tostring(slot12)], function (slot0)
					return slot0.class == NenjuuGameNameSpace.TargetBlackHole
				end) then
					return true
				end
			end
		end
	end
end

slot0.BuildDoppelgangers = function(slot0, slot1)
	local slot10
	for slot5 = -2, 2 do
		for slot9 = -2, 2 do
			slot10 = slot1 + NewPos(slot5, slot9)

			if slot0:Moveable(slot10) then
				slot0.moveDoppel = slot0:CreateTarget({
					name = "Nenjuu_Doppelgangers",
					isDoppel = true,
					pos = slot10,
					abilitys = {}
				})

				return
			end
		end
	end
end

slot0.EatItem = function(slot0, slot1)
	slot5 = slot1

	for slot5, slot6 in ipairs(slot0.map[tostring(slot5)]) do
		if slot6.class == NenjuuGameNameSpace.TargetItem then
			slot0:DestoryTarget(slot6)

			slot0.itemCount = slot0.itemCount - 1
			slot0.point = slot0.point + slot6.point * slot0.pointRate

			setText(slot0.textPoint, slot0.point)
			slot0.moveFuShun:PopPoint(slot6.point * slot0.pointRate)

			if slot0.itemCount == 0 then
				slot0:CheckWave()
			end
		end
	end
end

return slot0
