slot0 = class("BeatMonsterController")

slot0.Ctor = function(slot0)
	slot0.mediator = BeatMonsterMeidator.New(slot0)
	slot0.model = BeatMonsterModel.New(slot0)
end

slot0.SetUp = function(slot0_1, slot1_1, slot2_1)
	seriesAsync({
		function (slot0)
			local slot1
			slot0_1.OnDisenabelUIEvent = slot2_1

			slot0_1:InitStage(slot1_1)

			slot1 = slot0_1.model:GetPlayableStory()

			if not slot1 then
				slot0()

				return
			end

			slot0_1.mediator:PlayStory(slot1, slot0)
		end,
		function (slot0)
			if slot1_1.hp > 0 then
				slot0_1.mediator:DoCurtainUp(slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1.mediator:OnInited()
		end
	})
end

slot0.NetData = function(slot0, slot1)
	slot0.model:UpdateData(slot1)
	slot0.mediator:OnMonsterHpUpdate(slot0.model.mosterNian.hp)
	slot0.mediator:OnAttackCntUpdate(slot0.model.attackCnt, slot0.isFake or slot0.model.mosterNian.hp <= 0)
end

slot0.InitStage = function(slot0, slot1)
	slot0.model:AddMonsterNian(slot1.hp, slot1.maxHp)
	slot0.model:AddFuShun()

	slot2 = slot0.model.mosterNian.hp

	slot0.mediator:OnAddMonsterNian(slot2, slot0.model.mosterNian.maxHp)
	slot0.mediator:OnAddFuShun(slot2)
	slot0.model:SetAttackCnt(slot1.leftCount)
	slot0.mediator:OnAttackCntUpdate(slot0.model.attackCnt, slot0.isFake or slot0.model.mosterNian.hp <= 0)
	slot0.model:SetStorys(slot1.storys)
end

slot0.Input = function(slot0_1, slot1)
	local slot3, slot2_1
	if slot0_1.isOnAction then
		return
	end

	slot0_1:RemoveInputTimer()
	slot0_1:UpdateActionStr(slot1)

	slot2_1 = slot0_1.model:IsMatchAction()
	slot3 = slot2_1 and 0.5 or BeatMonsterNianConst.INPUT_TIME

	if slot2_1 then
		slot0_1.OnDisenabelUIEvent(true)

		slot0_1.isOnAction = true
	end

	slot0_1.inputTimer = Timer.New(function ()
		local slot0, slot1
		slot0 = slot0_1.model:GetMatchAction()
		slot1 = slot0_1.model:GetMonsterAction()

		slot0_1:UpdateActionStr("")

		if slot2_1 then
			slot0_1:StartAction(slot0, slot1)
		end
	end, slot3, 1)

	slot0_1.inputTimer:Start()
end

slot0.StartAction = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot0_1:RemoveAnimationTimer()

	slot3_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:SendRequestToServer(function (slot0)
				slot3_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1.mediator:OnChangeFuShunAction(slot1_1)
			slot0_1.mediator:OnChangeNianAction(slot2_1)

			slot0_1.animationTimer = Timer.New(slot0, 2, 1)

			slot0_1.animationTimer:Start()
		end,
		function (slot0)
			slot0_1.mediator:OnUIHpUpdate(slot0_1.model.mosterNian.hp, slot0_1.model.mosterNian.maxHp, slot0)
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.model:GetPlayableStory()

			if not slot1 then
				slot0()

				return
			end

			slot0_1.mediator:PlayStory(slot1, slot0)
		end,
		function (slot0)
			if not slot3_1 or #slot3_1 == 0 then
				slot0()

				return
			end

			slot0_1.mediator:DisplayAwards(slot3_1, slot0)
		end,
		function (slot0)
			slot0_1.isOnAction = false

			slot0_1.OnDisenabelUIEvent(false)
		end
	})
end

slot0.SendRequestToServer = function(slot0, slot1)
	if slot0.isFake then
		slot0:NetData({
			hp = slot0.model:RandomDamage(),
			maxHp = slot0.model:GetMonsterMaxHp(),
			leftCount = slot0.model:GetAttackCount() - 1,
			storys = {}
		})
		slot1()
	else
		pg.m02:sendNotification(GAME.ACT_BEAT_MONSTER_NIAN, {
			cmd = 1,
			activity_id = ActivityConst.BEAT_MONSTER_NIAN_2020,
			callback = slot1
		})
	end
end

slot0.UpdateActionStr = function(slot0, slot1)
	slot0.model:UpdateActionStr(slot1)
	slot0.mediator:OnInputChange(slot0.model:GetActionStr())
end

slot0.RemoveInputTimer = function(slot0)
	if slot0.inputTimer then
		slot0.inputTimer:Stop()

		slot0.inputTimer = nil
	end
end

slot0.RemoveAnimationTimer = function(slot0)
	if slot0.animationTimer then
		slot0.animationTimer:Stop()

		slot0.animationTimer = nil
	end
end

slot0.ReStartGame = function(slot0)
	slot0.isFake = true

	slot0:NetData({
		leftCount = 10,
		hp = 10,
		maxHp = 10,
		storys = {}
	})
	slot0.mediator:OnUIHpUpdate(10, 10)
end

slot0.Dispose = function(slot0)
	slot0:RemoveAnimationTimer()
	slot0:RemoveInputTimer()
	slot0.mediator:Dispose()
	slot0.model:Dispose()

	slot0.OnDisenabelUIEvent = nil
end

return slot0
