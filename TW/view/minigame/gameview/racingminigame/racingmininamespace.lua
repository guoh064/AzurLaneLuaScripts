local slot7, slot0_0
slot0_0 = {}

for slot5, slot6 in ipairs({
	function ()
		slot0 = class("Object")
		slot0.colliderSize = nil

		slot0.Ctor = function(slot0, slot1, slot2, slot3)
			slot0.rt = slot1
			slot0.pos = slot2

			setAnchoredPosition(slot0.rt, slot0.pos)

			slot0.controller = slot3
			slot0.isTriggered = false

			slot0:Show("base")
		end

		slot0.UpdatePos = function(slot0, slot1)
			slot0.pos = slot0.pos + slot1

			setAnchoredPosition(slot0.rt, slot0.pos)
		end

		slot0.Show = function(slot0, slot1)
			slot0.state = slot1

			setActive(slot0.rt, true)
		end

		slot0.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			slot0:TriggerEffect(slot1)
		end

		slot0.TriggerEffect = function(slot0, slot1)
			slot1:TriggerEffect(slot0)
		end

		slot0.Clear = function(slot0)
			table.removebyvalue(slot0.controller.queue, slot0)
			Destroy(slot0.rt)
		end

		return slot0
	end,
	function ()
		return class("StartMark", slot0_0.Object)
	end,
	function ()
		local slot0
		slot0 = class("Mire", slot0_0.Object)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}

		slot0.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			if not slot1.invincibleTime then
				slot0:TriggerEffect(slot1)
			end
		end

		return slot0
	end,
	function ()
		local slot0
		slot0 = class("SpeedBumps", slot0_0.Object)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}

		slot0.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			if not slot1.invincibleTime then
				slot0:TriggerEffect(slot1)
			end
		end

		return slot0
	end,
	function ()
		local slot0_1
		slot0_1 = class("Obstacle", slot0_0.Object)
		slot0_1.actionDic = {}

		slot0_1.Ctor = function(slot0_2, slot1, slot2, slot3)
			slot0_2.rt = slot1
			slot0_2.pos = slot2

			setAnchoredPosition(slot0_2.rt, slot0_2.pos)

			slot0_2.controller = slot3
			slot0_2.isTriggered = false
			slot0_2.comSpineAnim = slot1:Find("GameObject"):GetComponent("SpineAnimUI")

			slot0_2.comSpineAnim:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_2:ActionCallback()
				end
			end)
			slot0_2:Show("base")
		end

		slot0_1.ActionCallback = function(slot0_2)
			switch(slot0_2.state, {
				base = function ()
				end,
				trigger = function ()
					slot0_2:Clear()
				end,
				broken = function ()
					slot0_2:Clear()
				end
			})
		end

		slot0_1.Show = function(slot0, ...)
			slot0_1.super.Show(slot0, ...)

			slot0.action = slot0.actionDic[slot0.state]

			slot0.comSpineAnim:SetAction(slot0.action, 0)
		end

		slot0_1.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			if slot1.invincibleTime then
				slot0:Show("broken")
				pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-crash")
			else
				slot0:Show("trigger")
				slot0:TriggerEffect(slot1)
			end
		end

		return slot0_1
	end,
	function ()
		local slot0
		slot0 = class("TrafficCone", slot0_0.Obstacle)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}
		slot0.actionDic = {
			broken = "roadblocks_smash1",
			trigger = "roadblocks_vanish1",
			base = "roadblocks_normal1"
		}

		return slot0
	end,
	function ()
		local slot0
		slot0 = class("Roadblock", slot0_0.Obstacle)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}
		slot0.actionDic = {
			broken = "roadblocks_smash2",
			trigger = "roadblocks_vanish2",
			base = "roadblocks_normal2"
		}

		return slot0
	end,
	function ()
		local slot0
		slot0 = class("Bomb", slot0_0.Obstacle)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}
		slot0.actionDic = {
			broken = "bombsmash",
			trigger = "bomb",
			base = "bomb_normal"
		}

		slot0.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			if slot1.invincibleTime then
				slot0:Show("broken")
			else
				slot0:Show("trigger")

				slot0.rt:Find("GameObject"):GetComponent("SkeletonGraphic").color = Color.New(1, 1, 1, 0)

				setActive(slot0.rt:Find("GameObject/saiche_zhadan"), true)
				slot0:TriggerEffect(slot1)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/baozha1")
		end

		return slot0
	end,
	function ()
		local slot0
		slot0 = class("Item", slot0_0.Object)
		slot0.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}

		slot0.Trigger = function(slot0, slot1)
			slot0.isTriggered = true

			slot0:TriggerEffect(slot1)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/mini_perfect")
			slot0:Clear()
		end

		return slot0
	end,
	function ()
		return class("MoreTime", slot0_0.Item)
	end,
	function ()
		return class("Invincibility", slot0_0.Item)
	end,
	function ()
		local slot0_1
		slot0_1 = class("Motorcycle", slot0_0.Object)
		slot0_1.colliderSize = {
			{
				-100,
				100
			},
			{
				-114,
				114
			}
		}

		slot0_1.Ctor = function(slot0_2, slot1, slot2, slot3)
			local slot4, slot7
			slot0_2.rt = slot1
			slot0_2.pos = slot2

			setAnchoredPosition(slot0_2.rt, slot0_2.pos)

			slot0_2.controller = slot3
			slot0_2.isTriggered = false
			slot4 = slot1:Find("GameObject")
			slot7 = SpineAnimUI
			slot0_2.comSpineAnim = slot4:GetComponent(typeof(slot7))
			slot4 = slot0_2.comSpineAnim

			slot4:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					slot0_2:ActionCallback()
				end
			end)

			slot0_2.effectList = {}

			for slot7, slot8 in ipairs({
				"saiche_sudu_01",
				"saiche_sudu_02",
				"saiche_sudu_03",
				"saiche_sudu_04"
			}) do
				table.insert(slot0_2.effectList, slot0_2.rt:Find("GameObject/" .. slot8))
			end

			slot0_2:Show("base")
		end

		slot0_1.UpdatePos = function(slot0, slot1, slot2)
			slot0.pos = slot0.pos + slot1
			slot0.pos.y = math.clamp(slot0.pos.y, -slot2, slot2)

			setAnchoredPosition(slot0.rt, slot0.pos)
		end

		slot0_1.ActionCallback = function(slot0_2)
			switch(slot0_2.action, {
				ride = function ()
				end,
				accel = function ()
					slot0_2.action = "ride"

					slot0_2.comSpineAnim:SetAction(slot0_2.action, 0)
				end,
				fall = function ()
					slot0_2.isBlock = false

					slot0_2:Show("base")
				end,
				yunxuan = function ()
					slot0_2.isVertigo = false

					setActive(slot0_2.rt:Find("GameObject/saiche_xuanyun"), false)
					setActive(slot0_2.rt:Find("GameObject/saiche_jiansu"), false)
					slot0_2:Show("accel")
				end
			})
		end

		slot0_1.Show = function(slot0_2, ...)
			slot0_1.super.Show(slot0_2, ...)
			switch(slot0_2.state, {
				base = function ()
					slot0_2.action = "stop"
				end,
				accel = function ()
					if not slot0_2.afterFirstAccel then
						slot0_2.afterFirstAccel = true
						slot0_2.action = "accel"
					else
						slot0_2.action = "ride"
					end
				end,
				fall = function ()
					slot0_2.action = "fall"
					slot0_2.isBlock = true
				end,
				yunxuan = function ()
					slot0_2.action = "yunxuan"
					slot0_2.isVertigo = true

					setActive(slot0_2.rt:Find("GameObject/saiche_xuanyun"), true)
					setActive(slot0_2.rt:Find("GameObject/saiche_jiansu"), true)
					pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-yunxuan")
				end
			})
			slot0_2.comSpineAnim:SetAction(slot0_2.action, 0)
		end

		slot0_1.TriggerEffect = function(slot0_2, slot1)
			switch(slot1.__cname, {
				MoreTime = function ()
					slot0_2.controller:AddTime(RacingMiniGameConfig.ITEM_ADD_TIME)
				end,
				Invincibility = function ()
					slot0_2.invincibleTime = RacingMiniGameConfig.INVINCIBLE_TIME

					setActive(slot0_2.rt:Find("invincibility"), true)
				end,
				TrafficCone = function ()
					slot0_2.controller:SetEnginePower(0)
					slot0_2:Show("fall")
					pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-fall")
				end,
				Roadblock = function ()
					slot0_2.controller:SetEnginePower(0)
					slot0_2:Show("fall")
					pg.CriMgr.GetInstance():PlaySoundEffect_V3("ui-fall")
				end,
				Bomb = function ()
					slot0_2.controller:SetEnginePower(0)
					slot0_2:Show("fall")
				end,
				Mire = function ()
					slot0_2.controller:SetEnginePower(math.min(slot0_2.controller.enginePower, RacingMiniGameConfig.OBSTACLE_POWER_BLOCK))
					slot0_2:Show("yunxuan")
				end,
				SpeedBumps = function ()
					slot0_2.controller:SetEnginePower(math.min(slot0_2.controller.enginePower, RacingMiniGameConfig.OBSTACLE_POWER_BLOCK))
					slot0_2:Show("yunxuan")
				end
			})
		end

		slot0_1.UpdateInvincibility = function(slot0, slot1)
			assert(slot0.invincibleTime)

			slot0.invincibleTime = slot0.invincibleTime - slot1

			if slot0.invincibleTime <= 0 then
				setActive(slot0.rt:Find("invincibility"), false)

				slot0.invincibleTime = nil
			else
				slot2 = slot0.invincibleTime < 2

				setActive(slot0.rt:Find("invincibility/saiche_wudihudun_xiaoshi"), slot2)
				setActive(slot0.rt:Find("invincibility/saiche_wudihudun"), not slot2)
			end
		end

		return slot0_1
	end
}) do
	slot7 = slot6()
	slot0_0[slot7.__cname] = slot7
end

return slot0_0
