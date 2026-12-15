local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("BeatMonsterMeidator")
slot1_0 = 1
slot2_0 = 0.1
slot3_0 = 1

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0.controller = slot1
end

slot0.SetUI = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.monsterNian = slot0._tf:Find("AD/monster")
	slot0.fushun = slot0._tf:Find("AD/fushun")
	slot0.hpTF = slot0._tf:Find("AD/hp"):GetComponent(typeof(Slider))
	slot0.attackCntTF = slot0._tf:Find("AD/attack_count/Text"):GetComponent(typeof(Text))
	slot2 = slot0._tf
	slot0.actions = slot2:Find("AD/actions")
	slot0.actionKeys = {
		slot0.actions:Find("content/1"),
		slot0.actions:Find("content/2"),
		slot0.actions:Find("content/3")
	}
	slot0.curtainTF = slot0._tf:Find("AD/curtain")
	slot0.startLabel = slot0.curtainTF:Find("start_label")
	slot0.ABtn = slot0._tf:Find("AD/A_btn")
	slot0.BBtn = slot0._tf:Find("AD/B_btn")
	slot0.joyStick = slot0._tf:Find("AD/joyStick")
end

slot0.DoCurtainUp = function(slot0, slot1)
	local slot2
	slot2 = getProxy(SettingsProxy)

	if slot2:IsShowBeatMonseterNianCurtain() then
		slot2:SetBeatMonseterNianFlag()
		slot0:StartCurtainUp(slot1)
	else
		slot1()
	end
end

slot0.StartCurtainUp = function(slot0_1, slot1_1)
	local slot2
	setActive(slot0_1.curtainTF, true)

	slot2 = LeanTween.color(slot0_1.curtainTF, Color.white, slot1_0)
	slot2 = slot2:setFromColor(Color.black)

	slot2:setOnComplete(System.Action(function ()
		local slot0
		setActive(slot0_1.startLabel, true)

		slot0 = blinkAni(slot0_1.startLabel, slot2_0, 2)

		slot0:setOnComplete(System.Action(function ()
			LeanTween.alpha(slot0_1.curtainTF, 0, slot3_0):setFrom(1)
			LeanTween.alpha(slot0_1.startLabel, 0, slot3_0):setFrom(1):setOnComplete(System.Action(slot1_1))
		end))
	end))
end

slot0.OnInited = function(slot0_1)
	local slot1
	slot1 = function()
		local slot0
		if slot0_1.attackCnt <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("activity_hit_monster_nocount"))

			return false
		end

		if slot0_1.hp <= 0 then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("activity_hit_monster_reset_tip"),
				onYes = function ()
					slot0_1.controller:ReStartGame()
				end
			})

			return false
		end

		return true
	end

	slot0_1:OnTrigger(slot0_1.ABtn, slot1, function ()
		slot0_1.controller:Input(BeatMonsterNianConst.ACTION_NAME_A)
	end)
	slot0_1:OnTrigger(slot0_1.BBtn, slot1, function ()
		slot0_1.controller:Input(BeatMonsterNianConst.ACTION_NAME_B)
	end)
	slot0_1:OnJoyStickTrigger(slot0_1.joyStick, slot1, function (slot0)
		if slot0 > 0 then
			slot0_1.controller:Input(BeatMonsterNianConst.ACTION_NAME_R)
		elseif slot0 < 0 then
			slot0_1.controller:Input(BeatMonsterNianConst.ACTION_NAME_L)
		end
	end)
end

slot0.OnAttackCntUpdate = function(slot0, slot1, slot2)
	slot0.attackCnt = slot1
	slot0.attackCntTF.text = slot2 and "-" or slot1
end

slot0.OnMonsterHpUpdate = function(slot0, slot1)
	slot0.hp = slot1

	slot0.fuShun:SetInteger("hp", slot1)
	slot0.nian:SetInteger("hp", slot1)
end

slot0.OnUIHpUpdate = function(slot0_1, slot1, slot2, slot3_1)
	local slot6
	slot6 = LeanTween.value(slot0_1.hpTF.gameObject, slot0_1.hpTF.value, slot1 / slot2, 0.3)
	slot6 = slot6:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.hpTF.value = slot0
	end))

	slot6:setOnComplete(System.Action(function ()
		if slot3_1 then
			slot3_1()
		end
	end))
end

slot0.OnAddFuShun = function(slot0, slot1)
	slot0.fuShun = slot0.fushun:GetComponent(typeof(Animator))

	slot0.fuShun:SetInteger("hp", slot1)
end

slot0.OnAddMonsterNian = function(slot0, slot1, slot2)
	slot0.hp = slot1
	slot0.nian = slot0.monsterNian:GetComponent(typeof(Animator))
	slot0.hpTF.value = slot1 / slot2

	slot0.nian:SetInteger("hp", slot1)
end

slot0.OnChangeFuShunAction = function(slot0, slot1)
	slot0.fuShun:SetTrigger(slot1)
end

slot0.OnChangeNianAction = function(slot0, slot1)
	slot0.nian:SetTrigger(slot1)
end

slot0.BanJoyStick = function(slot0, slot1)
	setActive(slot0.joyStick:Find("ban"), slot1)

	GetOrAddComponent(slot0.joyStick, typeof(EventTriggerListener)).enabled = not slot1
end

slot0.OnInputChange = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot1 and slot1 ~= ""

	if slot2 then
		for slot6, slot7 in ipairs(slot0.actionKeys) do
			slot8 = string.sub(slot1, slot6, slot6)
			slot8 = slot8 or ""

			setActive(slot7:Find("A"), slot8 == BeatMonsterNianConst.ACTION_NAME_A)
			setActive(slot7:Find("L"), slot8 == BeatMonsterNianConst.ACTION_NAME_L)
			setActive(slot7:Find("R"), slot8 == BeatMonsterNianConst.ACTION_NAME_R)
			setActive(slot7:Find("B"), slot8 == BeatMonsterNianConst.ACTION_NAME_B)
		end
	end

	setActive(slot0.actions, slot2)
	slot0:BanJoyStick(#slot1 == 2)
end

slot0.PlayStory = function(slot0, slot1, slot2)
	pg.NewStoryMgr.GetInstance():Play(slot1, slot2)
end

slot0.DisplayAwards = function(slot0, slot1, slot2)
	pg.m02:sendNotification(ActivityProxy.ACTIVITY_SHOW_AWARDS, {
		awards = slot1,
		callback = slot2
	})
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

slot0.OnTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot6, slot4_1, slot5_1
	slot4_1 = slot1:Find("off")
	slot5_1 = true
	slot6 = GetOrAddComponent(slot1, typeof(EventTriggerListener))

	slot6:AddPointDownFunc(function (slot0, slot1)
		slot5_1 = slot2_1()

		if slot5_1 then
			setActive(slot4_1, false)
		end
	end)
	slot6:AddPointUpFunc(function (slot0, slot1)
		if slot5_1 then
			setActive(slot4_1, true)

			if slot3_1 then
				slot3_1()
			end
		end
	end)
end

slot0.OnJoyStickTrigger = function(slot0, slot1, slot2_1, slot3_1)
	local slot7, slot4_1, slot5_1, slot6_1, slot8_1, slot9_1
	slot4_1 = slot1:Find("m")
	slot5_1 = slot1:Find("l")
	slot6_1 = slot1:Find("r")
	slot7 = GetOrAddComponent(slot1, typeof(EventTriggerListener))
	slot8_1 = nil
	slot9_1 = false

	slot7:AddBeginDragFunc(function (slot0, slot1)
		slot9_1 = slot2_1()
		slot8_1 = slot1.position
	end)
	slot7:AddDragFunc(function (slot0, slot1)
		local slot2
		if not slot9_1 then
			return
		end

		slot2 = slot1.position.x - slot8_1.x

		setActive(slot4_1, slot2 == 0)
		setActive(slot5_1, slot2 < 0)
		setActive(slot6_1, slot2 > 0)
	end)
	slot7:AddDragEndFunc(function (slot0, slot1)
		if not slot9_1 then
			return
		end

		slot3_1(slot1.position.x - slot8_1.x)
		setActive(slot4_1, true)
		setActive(slot5_1, false)
		setActive(slot6_1, false)
	end)
end

return slot0
