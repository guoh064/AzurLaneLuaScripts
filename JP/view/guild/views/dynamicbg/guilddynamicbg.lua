local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("GuildDynamicBG")
slot1_0 = false
slot2_0 = false
slot3_0 = require("view.guild.views.DynamicBG.GuildDynamicBGConfig")

slot0.Ctor = function(slot0_1, slot1)
	slot0_1.mainScrollrect = slot1:Find("scrollrect")
	slot0_1.assistScrollrect = slot1:Find("scrollrect1")
	slot0_1.pathContainer = slot1:Find("scrollrect/content/path")
	slot0_1.nameTF = slot1:Find("name")
	slot0_1.commanderTag = slot1:Find("commander_tag")
	slot0_1.path = {}
	slot0_1.ships = {}
	slot0_1.furnitures = {}

	onScroll(nil, slot0_1.mainScrollrect, function (slot0)
		scrollTo(slot0_1.assistScrollrect, slot0.x / 2, slot0.y)
	end)
end

slot0.Init = function(slot0_1, slot1)
	slot0_1.shipVOs = slot1 or {}

	seriesAsync({
		function (slot0)
			slot0_1:InitPath()
			slot0()
		end,
		function (slot0)
			slot0_1:InitFurnitures(slot0)
		end,
		function (slot0)
			if slot2_0 then
				slot0_1:AddDebugShip(slot0)
			else
				slot0_1:InitShips(slot0)
			end
		end
	}, function ()
		if slot1_0 then
			slot0_1:AddGridDebugView()
		end

		slot0_1:SortScene()
	end)
end

slot0.InitPath = function(slot0)
	local slot2, slot3, slot4, slot5, slot14
	slot2 = slot3_0.gridCnt[2]
	slot3 = slot3_0.cantWalkPos
	slot4 = Vector2(slot3_0.gridSize[1], slot3_0.gridSize[2])
	slot5 = Vector2(slot3_0.gridStartPos[1], slot3_0.gridStartPos[2])

	for slot9_1 = 0, slot3_0.gridCnt[1] - 1 do
		slot0.path[slot9_1] = {}

		for slot13_1 = 0, slot2 - 1 do
			slot14 = _.any(slot3, function (slot0)
				return slot0[1] == slot9_1 and slot0[2] == slot13_1
			end)
			slot0.path[slot9_1][slot13_1] = GuildDynamicBgPathGrid.New({
				position = Vector2(slot9_1, slot13_1),
				canWalk = not slot14,
				sizeDelta = slot4,
				startPosOffset = slot5
			})
		end
	end
end

slot0.GetRandomGrid = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.path) do
		for slot10, slot11 in pairs(slot6) do
			if slot11:CanWalk() then
				table.insert(slot1, slot11)
			end
		end
	end

	return slot1[math.random(1, #slot1)]
end

slot0.GetGrid = function(slot0, slot1, slot2)
	return slot0.path[slot1][slot2]
end

slot0.InitFurnitures = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = function(slot0, slot1, slot2)
		local slot4
		GetOrAddComponent(slot1, typeof(RectTransform)).pivot = Vector2(0, 0)
		slot4 = slot0_1:GetGrid(slot0.position[1], slot0.position[2])

		assert(slot4)
		table.insert(slot0_1.furnitures, GuildDynamicFurniture.New({
			go = slot1,
			grid = slot4,
			path = slot0_1.path,
			size = Vector2(slot0.size[1], slot0.size[2]),
			offset = Vector2(slot0.offset[1], slot0.offset[2]),
			mode = slot0.mode,
			interactionPosition = Vector2(slot0.interactionPosition[1], slot0.interactionPosition[2]),
			interactionDir = slot0.interactionDir
		}))
		slot2()
	end

	slot3 = {}

	for slot8, slot9_1 in ipairs(slot3_0.furnitures) do
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = ResourceMgr.Inst

			slot1:getAssetAsync("furnitrues/guild/" .. slot9_1.name, "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				slot2_1(slot9_1, Object.Instantiate(slot0, slot0_1.pathContainer), slot0_2)
			end), true, true)
		end)
	end

	seriesAsync(slot3, slot1)
end

slot0.InitShips = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7_1 in ipairs(slot0_1.shipVOs) do
		table.insert(slot2, function (slot0)
			slot0_1:AddShip(slot7_1, slot0)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0.AddShip = function(slot0_1, slot1_1, slot2_1)
	local slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5
		slot4 = slot2:GetModel()

		slot2:SetParent(slot0_1.pathContainer)
		slot2:SetLocalScale(Vector3(0.5, 0.5, 1))

		slot5 = GuildDynamicBgShip.New({
			stand = slot0.stand,
			auto = slot0.auto,
			go = slot4,
			grid = slot1,
			path = slot0_1.path,
			furnitures = slot0_1.furnitures,
			name = slot0.name,
			isCommander = slot0.isCommander,
			char = slot2
		})

		slot5:SetOnMoveCallBack(function ()
			slot0_1:SortScene()
		end)
		table.insert(slot0_1.ships, slot5)
		slot3()
	end

	slot4_1 = slot1_1:getPrefab()
	slot5_1 = slot0_1:GetRandomGrid()

	if not slot5_1 then
		slot2_1()
	end

	slot5_1:Lock()

	slot6 = SpineAnimChar.New()

	slot6:SetPaint(slot4_1)
	slot6:Load(true, function (slot0)
		local slot1
		if IsNil(slot0_1.nameTF) then
			slot0:Dispose()

			return
		end

		slot1 = slot0:GetModel()
		slot1.name = slot4_1

		cloneTplTo(slot0_1.nameTF, slot1.transform, "name")

		if slot1_1.isCommander then
			cloneTplTo(slot0_1.commanderTag, slot1.transform, "tag")
		end

		slot3_1(slot1_1, slot5_1, slot0, slot2_1)
	end)
end

slot0.ExitShip = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.ships) do
		if slot6.name == slot1 then
			slot6:Dispose()

			slot0.ships[slot5] = nil

			break
		end
	end
end

slot0.SortScene = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.ships) do
		table.insert(slot1, {
			obj = slot6,
			position = slot6.grid.position
		})
	end

	for slot5, slot6 in pairs(slot0.furnitures) do
		table.insert(slot1, {
			obj = slot6,
			position = slot6.grid.position
		})
	end

	table.sort(slot1, function (slot0, slot1)
		if slot0.position.y == slot1.position.y then
			return slot0.position.x < slot1.position.x
		else
			return slot1.position.y < slot0.position.y
		end
	end)

	for slot5, slot6 in ipairs(slot1) do
		slot6.obj:SetAsLastSibling()
	end
end

slot0.Dispose = function(slot0)
	for slot4, slot5 in pairs(slot0.ships) do
		slot5:Dispose()
	end

	for slot4, slot5 in pairs(slot0.furnitures) do
		slot5:Dispose()
	end

	if slot1_0 then
		if slot0.timer then
			slot0.timer:Stop()

			slot0.timer = nil
		end

		if slot0.timer1 then
			slot0.timer1:Stop()

			slot0.timer1 = nil
		end
	end
end

slot0.AddGridDebugView = function(slot0_1)
	local slot12, slot13, slot14, slot1_1
	slot1_1 = {}

	for slot5, slot6 in pairs(slot0_1.path) do
		slot1_1[slot5] = {}

		for slot10, slot11 in pairs(slot6) do
			slot12 = GameObject.New()

			SetParent(slot12, slot0_1.pathContainer)

			slot13 = GetOrAddComponent(slot12, typeof(RectTransform))
			slot14 = GetOrAddComponent(slot12, typeof(Image))
			slot13.sizeDelta = slot11.sizeDelta
			slot13.pivot = Vector2(0, 0)
			slot13.localPosition = slot11.localPosition
			slot1_1[slot5][slot10] = slot14
			slot12.name = slot11.position.x .. "-" .. slot11.position.y

			setActive(slot12, true)
		end
	end

	slot0_1.timer = Timer.New(function ()
		local slot10
		for slot3, slot4 in pairs(slot0_1.path) do
			for slot8, slot9 in pairs(slot4) do
				slot10 = nil
				slot1_1[slot3][slot8].color = (not slot9:IsLock() or Color.New(1, 0, 0, 0.3)) and (slot9:CanWalk() or Color.New(0.5, 0.5, 0.5, 0.3)) and Color.New(1, 1, 1, 0.3)
			end
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.AddDebugShip = function(slot0_1, slot1_1)
	local slot2
	slot2 = Ship.New({
		id = 0,
		configId = 301284,
		name = "001"
	})
	slot2.stand = true
	slot0_1.shipVOs = {
		slot2
	}

	slot0_1:InitShips(function ()
		slot0_1.timer1 = Timer.New(function ()
			if Input.GetKeyDown(KeyCode.A) then
				slot0_1.ships[1]:MoveLeft()
			end

			if Input.GetKeyDown(KeyCode.S) then
				slot0_1.ships[1]:MoveDown()
			end

			if Input.GetKeyDown(KeyCode.W) then
				slot0_1.ships[1]:MoveUp()
			end

			if Input.GetKeyDown(KeyCode.D) then
				slot0_1.ships[1]:MoveRight()
			end
		end, Time.deltaTime, -1)

		slot0_1.timer1:Start()
		slot0_1.timer1.func()
		slot1_1()
	end)
end

return slot0
