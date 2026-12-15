slot0 = class("TowerClimbingMap")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._tf = slot1.gameView
	slot0.view = slot1
	slot0.map = slot2
end

slot0.Init = function(slot0, slot1)
	slot0.blocks = {}
	slot0.groundContainer = slot0._tf:Find("game")
	slot0.blockPlayCon = slot0.groundContainer:Find("block_play_con")

	setAnchoredPosition(slot0.blockPlayCon, {
		x = 0,
		y = 0
	})

	slot2 = slot0.blockPlayCon
	slot0.blockContainer = slot2:Find("blocks")
	slot0.hearts = {
		slot0._tf:Find("prints/score/hearts/1"),
		slot0._tf:Find("prints/score/hearts/2"),
		slot0._tf:Find("prints/score/hearts/3")
	}
	slot0.score = slot0._tf:Find("prints/score/Text"):GetComponent(typeof(Text))
	slot0.heartProgress = slot0._tf:Find("prints/score/progress")
	slot0.heartProgressTxt = slot0._tf:Find("prints/score/progress/Text"):GetComponent(typeof(Text))
	slot0.bg = TowerClimbBgMgr.New(slot0._tf:Find("bgs"))

	slot0.bg:Init(slot0.map.id, slot1)

	slot0.npc = slot0._tf:Find("prints/npc")

	slot0:LoadEffect(slot0.map.id)

	slot0.tip = slot0._tf:Find("prints/tip")

	setActive(slot0.tip, false)

	slot0.timers = {}
end

slot0.LoadEffect = function(slot0, slot1)
	local slot2
	slot2 = TowerClimbingGameSettings.MAPID2EFFECT[slot1]

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot0:LoadSingleEffect(slot7[1], slot7[2])
		end
	end
end

slot0.LoadSingleEffect = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4
	slot4 = PoolMgr.GetInstance()

	slot4:GetUI(slot1_1, true, function (slot0)
		if not slot0_1.groundContainer then
			PoolMgr.GetInstance():ReturnUI(slot1_1, slot0)
		else
			slot0.name = slot1_1

			SetParent(slot0, slot0_1.groundContainer)

			slot0.transform.anchoredPosition3D = Vector3(slot2_1[1], slot2_1[2], -200)

			setActive(slot0, true)

			if slot3_1 then
				slot3_1(slot0)
			end
		end
	end)
end

slot0.ReturnEffect = function(slot0, slot1)
	local slot2, slot8, slot9
	slot2 = TowerClimbingGameSettings.MAPID2EFFECT[slot1]

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot8 = slot7[1]
			slot9 = slot0.groundContainer:Find(slot8)

			if slot9 then
				PoolMgr.GetInstance():ReturnUI(slot8, slot9.gameObject)
			end
		end
	end
end

slot0.OnReachAwardScore = function(slot0_1)
	local slot1_1, slot2_1, slot3_1, slot4_1
	if LOCK_TOWERCLIMBING_AWARD then
		return
	end

	if slot0_1.tipTimer then
		slot0_1.tipTimer:Stop()

		slot0_1.tipTimer = nil
	end

	setActive(slot0_1.tip, true)

	slot0_1.tipTimer = Timer.New(function ()
		setActive(slot0_1.tip, false)
		slot0_1.tipTimer:Stop()

		slot0_1.tipTimer = nil
	end, 3, 1)
	slot1_1 = slot0_1.tipTimer

	slot1_1:Start()

	slot1_1 = slot0_1.groundContainer
	slot1_1 = slot1_1:InverseTransformPoint(slot0_1.npc.position)
	slot2_1 = slot0_1.groundContainer
	slot2_1 = slot2_1:InverseTransformPoint(slot0_1.player._tf.position)

	slot3_1 = function()
		local slot2, slot0_2
		slot0_2 = function()
			setActive(slot0_1.awardEffect1, true)

			slot0_1.awardTimer = Timer.New(function ()
				setActive(slot0_1.awardEffect1, false)
			end, 2, 1)

			slot0_1.awardTimer:Start()
		end

		if not slot0_1.awardEffect1 then
			slot2 = slot0_1

			slot2:LoadSingleEffect(TowerClimbingGameSettings.AWARDEFFECT1, {
				slot1_1.x,
				slot1_1.y
			}, function (slot0)
				slot0_1.awardEffect1 = slot0

				slot0_2()
			end)
		else
			slot0_2()
		end
	end

	slot4_1 = function()
		local slot0, slot1, slot2
		slot0 = Vector3(slot1_1.x, slot2_1.y + 200, -200)
		slot1 = {}

		table.insert(slot1, Vector3(slot2_1.x, slot2_1.y, -200))
		table.insert(slot1, slot0)
		table.insert(slot1, slot0)
		table.insert(slot1, Vector3(slot1_1.x, slot1_1.y, -200))

		slot0_1.awardEffect.transform.localPosition = Vector3(slot2_1.x, slot2_1.y, -200)

		setActive(slot0_1.awardEffect, true)

		slot2 = LeanTween.moveLocal(slot0_1.awardEffect, slot1, 1)

		slot2:setOnComplete(System.Action(function ()
			setActive(slot0_1.awardEffect, false)
			slot3_1()
		end))
	end

	if not slot0_1.awardEffect then
		slot0_1:LoadSingleEffect(TowerClimbingGameSettings.AWARDEFFECT, {
			slot2_1.x,
			slot2_1.y
		}, function (slot0)
			slot0_1.awardEffect = slot0

			slot4_1()
		end)
	else
		slot4_1()
	end
end

slot0.GetFirstBlock = function(slot0)
	return slot0.blocks[1]
end

slot0.GetHitBlock = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(slot0.blocks, function (slot0)
		return slot0.go == slot1_1
	end)

	if slot2 then
		return slot2
	end
end

slot0.OnCreateGround = function(slot0_1, slot1_1, slot2_1)
	slot0_1.ground = slot1_1

	TowerClimbingResMgr.GetGround(slot1_1.name, function (slot0)
		slot0_1.groundGo = slot0
		slot0.name = "manjuu"

		SetParent(slot0.transform, slot0_1.groundContainer)

		slot0.transform.anchoredPosition = slot1_1.position

		setActive(slot0, true)
		slot0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
		setText(slot0_1.groundGo.transform:Find("Text"), "")
		slot2_1()
	end)
end

slot0.TranslateBlockPosition = function(slot0, slot1)
	return slot0.blockContainer:InverseTransformVector(slot0.groundContainer:TransformVector(slot1))
end

slot0.OnCreateBlock = function(slot0_1, slot1_1, slot2_1)
	TowerClimbingResMgr.GetBlock(slot1_1.type, function (slot0)
		local slot1, slot4, slot5
		SetParent(slot0, slot0_1.blockContainer)

		slot0.transform.anchoredPosition = slot0_1:TranslateBlockPosition(slot1_1.position)
		slot0.name = TowerClimbingGameSettings.BLOCK_NAME

		setActive(slot0, true)

		slot1 = slot0:GetComponentsInChildren(typeof(UnityEngine.Collider2D)):ToTable()

		table.insert(slot0_1.blocks, {
			go = slot0,
			block = slot1_1,
			colliders = slot1
		})
		slot0_1:OnActiveBlock(slot1_1)

		slot4 = math.random(TowerClimbingGameSettings.FIRE_TIME[1], TowerClimbingGameSettings.FIRE_TIME[2])
		slot5 = slot0.transform:Find("firer")

		if slot5 then
			local slot6_2
			slot6_2 = slot5:GetComponent(typeof(Animation))
			slot0_1.timers[slot1_1.level] = Timer.New(function ()
				slot6_2:Play("action")
			end, slot4, -1)

			slot0_1.timers[slot1_1.level]:Start()
		end

		slot2_1()
	end)
end

slot0.OnActiveBlock = function(slot0, slot1_1)
	for slot6, slot7 in ipairs(_.detect(slot0.blocks, function (slot0)
		return slot0.block.level == slot1_1.level
	end).colliders) do
		slot7.enabled = slot1_1.isActive
	end
end

slot0.SinkHandler = function(slot0_1, slot1, slot2)
	LeanTween.value(slot0_1.blockPlayCon.gameObject, slot0_1.blockPlayCon.anchoredPosition.y, slot0_1.blockPlayCon.anchoredPosition.y - slot1, 0.2):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.blockPlayCon, {
			y = slot0
		})
	end)):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(slot2))
end

slot0.OnBlockDestory = function(slot0, slot1_1)
	local slot2
	if slot0.timers[slot1_1] then
		slot0.timers[slot1_1]:Stop()

		slot0.timers[slot1_1] = nil
	end

	slot2 = _.detect(slot0.blocks, function (slot0)
		return slot0.block.level == slot1_1
	end)

	TowerClimbingResMgr.ReturnBlock(slot2.block.type, slot2.go)
end

slot0.OnSink = function(slot0, slot1, slot2)
	slot0.bg:DoMove(slot1, slot2)
	slot2()
end

slot0.OnPlayerLifeUpdate = function(slot0, slot1)
	triggerToggle(slot0.hearts[3], slot1 >= 3)
	triggerToggle(slot0.hearts[2], slot1 >= 2)
	triggerToggle(slot0.hearts[1], slot1 >= 1)

	slot0.heartProgressTxt.text = slot1 .. "/" .. 3

	setFillAmount(slot0.heartProgress, slot1 / 3)
end

slot0.OnScoreUpdate = function(slot0, slot1)
	slot0.score.text = slot1
end

slot0.OnCreatePlayer = function(slot0, slot1, slot2)
	slot0.player = TowerClimbingPlayer.New(slot0, slot1)

	slot0.player:Init(slot2)
end

slot0.OnEnableStab = function(slot0, slot1_1, slot2)
	local slot3, slot4
	slot3 = _.detect(slot0.blocks, function (slot0)
		return slot0.block.level == slot1_1.level
	end)

	assert(slot3)

	slot4 = slot3.go:GetComponent(typeof(UnityEngine.Collider2D))

	for slot8, slot9 in ipairs(slot3.colliders) do
		if slot9 ~= slot4 then
			slot9.enabled = slot2
		end
	end
end

slot0.OnEnableGround = function(slot0, slot1)
	slot0.groundGo:GetComponent(typeof(UnityEngine.Collider2D)).enabled = slot1
end

slot0.GetPlayer = function(slot0)
	return slot0.player
end

slot0.SendEvent = function(slot0, slot1, ...)
	slot2 = slot0.view.controller

	slot2[slot1](slot2, unpack({
		...
	}))
end

slot0.OnGroundRuning = function(slot0)
	slot0.groundGo:GetComponent("SpineAnimUI"):SetAction("up", 0)
end

slot0.OnGroundPositionChange = function(slot0, slot1)
	setAnchoredPosition(slot0.groundGo.transform, slot1)
end

slot0.OnGroundSleepTimeChange = function(slot0, slot1)
	local slot2
	slot2 = math.ceil(slot1)

	if slot2 > 0 then
		setText(slot0.groundGo.transform:Find("Text"), slot2)
	else
		setText(slot0.groundGo.transform:Find("Text"), "")
	end
end

slot0.Dispose = function(slot0)
	if slot0.awardTimer then
		slot0.awardTimer:Stop()

		slot0.awardTimer = nil
	end

	slot0.bg:Clear()
	slot0:ReturnEffect(slot0.map.id)

	if slot0.awardEffect then
		PoolMgr.GetInstance():ReturnUI(slot0.awardEffect.name, slot0.awardEffect)

		slot0.awardEffect = nil
	end

	if slot0.awardEffect1 then
		PoolMgr.GetInstance():ReturnUI(slot0.awardEffect1.name, slot0.awardEffect1)

		slot0.awardEffect1 = nil
	end

	if slot0.tipTimer then
		slot0.tipTimer:Stop()
	end

	slot0.tipTimer = nil
	slot1 = pairs
	slot2 = slot0.timers or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Stop()
	end

	slot0.timers = nil

	if slot0.player then
		slot0.player:Dispose()

		slot0.player = nil
	end

	if slot0.ground and not IsNil(slot0.groundGo) then
		TowerClimbingResMgr.ReturnGround(slot0.ground.name, slot0.groundGo)
	end

	if slot0.blocks then
		for slot4, slot5 in ipairs(slot0.blocks) do
			if not IsNil(slot5.go) then
				TowerClimbingResMgr.ReturnBlock(slot5.block.type, slot5.go)
			end
		end

		slot0.blocks = nil
	end
end

return slot0
