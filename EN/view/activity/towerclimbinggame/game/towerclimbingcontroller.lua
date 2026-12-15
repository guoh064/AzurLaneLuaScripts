local slot0, slot1_0
slot0 = class("TowerClimbingController")

slot0.Ctor = function(slot0)
	slot0.view = TowerClimbingView.New(slot0)
end

slot0.SetCallBack = function(slot0, slot1, slot2)
	slot0.OnGameEndCallBack = slot1
	slot0.OnOverMapScore = slot2
end

slot0.setGameStateCallback = function(slot0, slot1, slot2)
	slot0.startGameCalback = slot1
	slot0.endGameCallback = slot2
end

slot0.setRoomTip = function(slot0, slot1)
	slot0.view:setRoomTip(slot1)
end

slot0.SetUp = function(slot0, slot1)
	slot0:NetUpdateData(slot1)
	slot0.view:OnEnter()
end

slot0.NetUpdateData = function(slot0, slot1)
	slot0.data = slot1
end

slot0.StartGame = function(slot0_1, slot1_1)
	if slot0_1.enterGame then
		return
	end

	slot0_1.enterGame = true

	seriesAsync({
		function (slot0)
			slot0_1.map = TowerClimbingMapVO.New(slot1_1, slot0_1.view)

			slot0_1.view:OnCreateMap(slot0_1.map, slot0)
		end,
		function (slot0)
			slot0_1.map:Init(slot0_1.data, slot0)

			if slot0_1.startGameCalback then
				slot0_1.startGameCalback()
			end
		end,
		function (slot0)
			slot0_1.view:DoEnter(slot0)
		end
	}, function ()
		slot0_1.IsStarting = true

		slot0_1:MainLoop()
		slot0_1.view:OnStartGame()
	end)
end

slot0.EnterBlock = function(slot0, slot1, slot2)
	if slot0.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot0.map:GetPlayer():IsDeath() then
		return
	end

	if slot1.normal == Vector2.up then
		slot0.map:GetPlayer():UpdateStand(true)

		slot0.level = slot2

		slot0.map:SetCurrentLevel(slot2)
	end
end

slot0.StayBlock = function(slot0, slot1, slot2)
	if slot0.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot0.map:GetPlayer():IsDeath() then
		return
	end

	if _.any(slot1, function (slot0)
		return slot0.normal == Vector2.up
	end) and not slot0.map:GetPlayer():IsIdle() and slot2 == Vector2(0, 0) then
		slot0.map:GetPlayer():Idle()
	end
end

slot0.ExitBlock = function(slot0, slot1)
	if slot0.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot0.map:GetPlayer():IsDeath() then
		return
	end

	if slot0.level == slot1 then
		slot0.map:GetPlayer():UpdateStand(false)
	end
end

slot0.EnterAttacker = function(slot0)
	if slot0.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot0.map:GetPlayer():IsDeath() then
		return
	end

	slot0.map:GetPlayer():BeInjured()
	slot0.map:GetPlayer():AddInvincibleEffect(TowerClimbingGameSettings.INVINCEIBLE_TIME)
end

slot0.EnterGround = function(slot0_1)
	if slot0_1.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot0_1.map:GetPlayer():IsDeath() then
		return
	end

	slot0_1.map:GetPlayer():BeFatalInjured(function ()
		if not slot0_1.map:GetPlayer():IsDeath() then
			slot0_1.map:GetPlayer():AddInvincibleEffect(TowerClimbingGameSettings.INVINCEIBLE_TIME)
			slot0_1.map:GetPlayer():UpdateStand(true)
			slot0_1.map:ReBornPlayer()
			slot0_1.map:GetPlayer():Idle()
		end
	end)

	if not slot0_1.map:GetPlayer():IsDeath() then
		slot0_1.map:SetGroundSleep(TowerClimbingGameSettings.GROUND_SLEEP_TIME)
	end
end

slot0.OnStickChange = function(slot0, slot1)
	if slot0.map:GetPlayer():IsFatalInjured() then
		return
	end

	if slot1 > 0.05 then
		slot0.map:GetPlayer():MoveRight()
	elseif slot1 < -0.05 then
		slot0.map:GetPlayer():MoveLeft()
	end
end

slot0.MainLoop = function(slot0)
	if not slot0.handle then
		slot0.handle = UpdateBeat:CreateListener(slot0.Update, slot0)
	end

	UpdateBeat:AddListener(slot0.handle)
end

slot0.Update = function(slot0)
	slot0.view:Update()
	slot0.map:Update()
	Physics2D.Simulate(1 / (Application.targetFrameRate or 60))

	if slot0.IsStarting and slot0.map:GetPlayer():IsDeath() then
		slot0:EndGame()
	end
end

slot0.PlayerJump = function(slot0)
	slot0.map:GetPlayer():Jump()
end

slot0.PlayerIdle = function(slot0)
	slot0.map:GetPlayer():Idle()
end

slot1_0 = function(slot0)
	slot0.IsStarting = false

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

slot0.EndGame = function(slot0)
	local slot1
	slot1_0(slot0)

	slot1 = slot0.map:GetPlayer()

	slot0.view:OnEndGame(slot1.score, slot1.mapScore, slot0.map.id)

	if slot0.OnGameEndCallBack then
		slot0.OnGameEndCallBack(slot1.score, slot1.higestscore, slot1.pageIndex, slot0.map.id)
	end

	if slot0.OnOverMapScore and slot1:IsOverMapScore() then
		slot0.OnOverMapScore(slot0.map.id, slot1.score)
	end
end

slot0.updateHighScore = function(slot0, slot1)
	slot0.highScores = slot1

	slot0.view:SetHighScore(slot1)
end

slot0.ExitGame = function(slot0)
	slot1_0(slot0)
	slot0.view:OnExitGame()

	if slot0.map then
		slot0.map:Dispose()

		slot0.map = nil
	end

	slot0.enterGame = nil

	if slot0.endGameCallback then
		slot0.endGameCallback()
	end
end

slot0.onBackPressed = function(slot0)
	return slot0.view:onBackPressed()
end

slot0.Dispose = function(slot0)
	slot0:ExitGame()
	slot0.view:Dispose()
end

return slot0
