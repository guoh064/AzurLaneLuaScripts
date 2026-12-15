local slot0_0, slot1_0, slot2_0
slot0_0 = class("MoveEnemy", import("view.miniGame.gameView.RyzaMiniGame.character.TargetMove"))

slot0_0.InitUI = function(slot0_1, slot1)
	local slot2
	slot0_1.hp = slot1.hp or 3
	slot0_1.bomb = slot1.bomb or 4
	slot0_1.bombCount = slot0_1.bomb
	slot0_1.power = slot1.power or 4
	slot0_1.speed = slot1.speed or 4

	slot0_1:UpdateSpirit(defaultValue(slot1.spirit, true))

	slot0_1.neglectTime = 0
	slot0_1.invincibilityTime = 0

	slot0_1:PlayIdle()
	slot0_1.rtScale:Find("main/spirit"):GetComponent(typeof(Image)).material:SetInt("_Overwrite", 0)

	slot2 = slot0_1.rtScale:Find("main/character"):GetComponent(typeof(DftAniEvent))

	slot2:SetTriggerEvent(function ()
		switch(slot0_1.status, {
			Burn_S = function ()
				if slot0_1.spriteVanish then
					slot0_1.spriteVanish = false

					setActive(slot0_1.rtScale:Find("front/EF_Vanish"), true)
				end
			end
		})
	end)
	slot2:SetEndEvent(function ()
		slot0_1.lock = false

		if slot0_1.hp <= 0 then
			slot0_1.responder:GameFinish(false)
		end
	end)
	eachChild(slot0_1.rtScale:Find("front"), function (slot0_2)
		slot0_2:GetComponent(typeof(DftAniEvent)):SetEndEvent(function ()
			setActive(slot0_2, false)
		end)
	end)
	slot0_1.rtScale:Find("front/EF_Summon"):GetComponent(typeof(DftAniEvent)):SetTriggerEvent(function ()
		local slot0_2
		slot0_1.summonCount = defaultValue(slot0_1.summonCount, 0) + 1
		slot0_2 = slot0_1.rtScale:Find("main/spirit")

		switch(slot0_1.summonCount, {
			function ()
				GetOrAddComponent(slot0_2, typeof(CanvasGroup)).alpha = 0
			end,
			function ()
				GetOrAddComponent(slot0_2, typeof(CanvasGroup)).alpha = 1

				slot0_2:GetComponent(typeof(Image)).material:SetInt("_Overwrite", 1)
			end,
			function ()
				slot0_2:GetComponent(typeof(Image)).material:SetInt("_Overwrite", 0)
			end
		})

		slot0_1.summonCount = slot0_1.summonCount % 3
	end)
end

slot0_0.InitRegister = function(slot0_1, slot1)
	slot0_1:Register("feedback", function ()
		slot0_1.bombCount = math.min(slot0_1.bombCount + 1, slot0_1.bomb)
	end, {})
	slot0_1:Register("burn", function ()
		if slot0_1.invincibilityTime > 0 then
			return
		end

		slot0_1:Hurt(1)

		if slot0_1.hp > 0 then
			slot0_1:PlayAnim("Burn_S")
		else
			slot0_1:DeregisterAll()
			slot0_1:PlayAnim("Gameover_B")
		end
	end, {
		{
			0,
			0
		}
	})
	slot0_1:Register("hit", function (slot0, slot1)
		local slot2, slot3
		if slot0_1.invincibilityTime > 0 then
			return
		end

		slot0_1:Hurt(slot0)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-ryza-minigame-damage")

		slot2 = slot1 - slot0_1.realPos
		slot2 = slot2 * 1 / math.sqrt(slot2:SqrMagnitude())

		setAnchoredPosition(slot0_1.rtScale:Find("front/EF_Hit"), NewPos(slot2.x, -slot2.y) * 16)
		setActive(slot0_1.rtScale:Find("front/EF_Hit"), true)

		if slot0_1.hp > 0 then
			slot3 = RyzaMiniGameConfig.GetFourDirMark(slot2)

			slot0_1:PlayAnim("Damage_" .. (slot3 == "" and "S" or slot3))
			slot0_1:PlayDamage()
		else
			slot0_1:DeregisterAll()
			slot0_1:PlayAnim("Gameover_A")
		end
	end, {})
end

slot0_0.Hurt = function(slot0, slot1)
	if slot0.spirit then
		slot0.spriteVanish = true

		slot0:UpdateSpirit(false)
	else
		slot0.hp = slot0.hp - slot1

		slot0.responder:SyncStatus(slot0, "hp", {
			num = slot0.hp,
			delta = -slot1
		})
	end

	slot0.invincibilityTime = 3
end

slot0_0.AddItem = function(slot0_1, slot1)
	local slot2
	slot2 = pg.CriMgr.GetInstance()

	slot2:PlaySoundEffect_V3("ui-ryza-minigame-powerup")
	switch(slot1, {
		bomb = function ()
			slot0_1.bomb = math.min(slot0_1.bomb + 1, 7)
			slot0_1.bombCount = slot0_1.bombCount + 1

			slot0_1.responder:SyncStatus(slot0_1, "bomb", {
				num = slot0_1.bomb
			})
		end,
		power = function ()
			slot0_1.power = math.min(slot0_1.power + 1, 7)

			slot0_1.responder:SyncStatus(slot0_1, "power", {
				num = slot0_1.power
			})
		end,
		speed = function ()
			slot0_1.speed = math.min(slot0_1.speed + 1, 7)

			slot0_1.responder:SyncStatus(slot0_1, "speed", {
				num = slot0_1.speed
			})
		end,
		hp1 = function ()
			slot0_1.hp = math.min(slot0_1.hp + 1, 3)

			slot0_1.responder:SyncStatus(slot0_1, "hp", {
				delta = 1,
				num = slot0_1.hp
			})
		end,
		hp2 = function ()
			slot0_1.hp = math.min(slot0_1.hp + 2, 3)

			slot0_1.responder:SyncStatus(slot0_1, "hp", {
				delta = 2,
				num = slot0_1.hp
			})
		end,
		spirit = function ()
			if not slot0_1.spirit then
				slot0_1:UpdateSpirit(true)
				setActive(slot0_1.rtScale:Find("front/EF_Summon"), true)
			end
		end
	})
end

slot0_0.UpdateSpirit = function(slot0, slot1)
	local slot2_1
	slot0.spirit = slot1
	slot2_1 = slot0.spirit and "spirit" or "character"

	eachChild(slot0.rtScale:Find("main"), function (slot0)
		setActive(slot0, slot0.name == slot2_1)
		slot0:GetComponent(typeof(Image)).material:SetInt("_Overwrite", 0)
	end)

	slot0.mainTarget = slot0.rtScale:Find("main/" .. slot2_1)
end

slot0_0.SetBomb = function(slot0)
	if not slot0.lock and slot0.bombCount > 0 and slot0.responder:GetCellCanBomb(slot0.pos) then
		slot0.bombCount = slot0.bombCount - 1

		slot0.responder:Create({
			name = "Bomb",
			pos = {
				slot0.pos.x,
				slot0.pos.y
			},
			power = slot0.power
		})
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-ryza-minigame-boom set")
	end
end

slot0_0.GetSpeed = function(slot0)
	return slot0.spirit and 7 or slot0.speed
end

slot1_0 = {
	S = {
		0,
		1
	},
	E = {
		1,
		0
	},
	N = {
		0,
		-1
	},
	W = {
		-1,
		0
	}
}
slot2_0 = 0.15

slot0_0.TimeUpdate = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot0.invincibilityTime = slot0.invincibilityTime - slot1

	if not slot0.lock then
		if slot0.invincibilityTime > 0 then
			slot0.rtScale:Find("main/character"):GetComponent(typeof(Image)).material:SetInt("_Overwrite", math.floor(slot0.invincibilityTime / slot2_0) % 2)
		end

		slot2, slot3 = slot0:GetMoveInfo()
		slot3 = RyzaMiniGameConfig.ReSetDir(slot3)
		slot4 = RyzaMiniGameConfig.GetEightDirMark(slot3)

		if slot4 == "" then
			if slot0.spirit then
				slot0.neglectTime = 0

				slot0:PlayIdle()
			elseif slot0.neglectTime < 5 then
				slot0.neglectTime = slot0.neglectTime + slot1

				slot0:PlayIdle()
			else
				slot0:PlayNeglect(slot1)
			end
		else
			slot0.neglectTime = 0

			if slot0:GetSpeed() < 7 then
				slot0:PlayAnim("Trot_" .. slot4)
			else
				slot0:PlayAnim("Run_" .. slot4)
			end
		end

		slot5 = slot0:MoveDelta(slot3, slot0:GetSpeedDis() * slot1)

		slot0:MoveUpdate(slot5)

		if #slot4 == 1 and slot1_0[slot4][1] * slot5.x + slot1_0[slot4][2] * slot5.y == 0 then
			slot0:Calling("touch", {
				slot0
			}, {
				slot1_0[slot4]
			})
		end
	end
end

slot0_0.GetMoveInfo = function(slot0)
	return nil, slot0.responder:GetJoyStick()
end

slot0_0.PlayNeglect = function(slot0_1, slot1)
	slot0_1.flowCount = defaultValue(slot0_1.flowCount, 0) + slot1

	if slot0_1.flowCount < 0.2 then
		return
	else
		slot0_1.flowCount = 0
	end

	switch(slot0_1.status, {
		Idle_N = function ()
			slot0_1:PlayAnim("Idle_NE")
		end,
		Idle_NE = function ()
			slot0_1:PlayAnim("Idle_E")
		end,
		Idle_E = function ()
			slot0_1:PlayAnim("Idle_SE")
		end,
		Idle_SE = function ()
			slot0_1:PlayAnim("Idle_S")
		end,
		Idle_NW = function ()
			slot0_1:PlayAnim("Idle_W")
		end,
		Idle_W = function ()
			slot0_1:PlayAnim("Idle_SW")
		end,
		Idle_SW = function ()
			slot0_1:PlayAnim("Idle_S")
		end,
		Idle_S = function ()
			slot0_1:PlayAnim("Neglect")
		end,
		Neglect = function ()
		end
	})
end

slot0_0.PlayIdle = function(slot0)
	slot0:PlayAnim("Idle_" .. (string.split(slot0.status, "_")[2] or "S"))
end

slot0_0.PlayDamage = function(slot0)
	slot0:PlayAnim("Damage_" .. (string.split(slot0.status, "_")[2] or "S"))
end

slot0_0.loopDic = {
	Neglect = true,
	Trot = true,
	Idle = true,
	Run = true
}

slot0_0.UpdatePosition = function(slot0)
	slot0_0.super.UpdatePosition(slot0)
	slot0.responder:WindowFocrus(slot0._tf.localPosition)
end

slot0_0.SetHide = function(slot0, slot1)
	slot0_0.super.SetHide(slot0, slot1)

	GetOrAddComponent(slot0._tf, typeof(CanvasGroup)).alpha = slot1 and 0.7 or 1
end

return slot0_0
