local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("SSSSPtPage", import(".TemplatePage.PtTemplatePage"))
slot1_0 = {
	{
		11,
		1.5
	},
	{
		19,
		2
	},
	{
		25,
		3
	},
	{
		28,
		4
	}
}
slot2_0 = 0.25
slot3_0 = 20
slot4_0 = 20
slot5_0 = 0.75
slot6_0 = 3
slot7_0 = 0.75
slot8_0 = 5
slot9_0 = "he"

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.maskNode = slot0.bg:Find("mask")
	slot0.role = slot0.maskNode:Find("role")
	slot0.food = slot0.maskNode:Find("food")
	slot0.monster = slot0.maskNode:Find("monster")
	slot0.reflectNode = slot0.maskNode:Find("reflection")
	slot0.monsterReflect = slot0.reflectNode:Find("monster_reflection")
	slot0.roleReflect = slot0.reflectNode:Find("role_reflection")
	slot0.feedBtn = slot0.bg:Find("feed_btn")
	slot0.window = slot0._tf:Find("window")
	slot0.monsterAni = GetComponent(slot0.window:Find("panel/monster"), typeof(Animator))
	slot0.spineRole = slot0.window:Find("panel/spinechar")
	slot0.spriteRole = slot0.window:Find("panel/spritechar")
	slot0.isPlaying = false
	slot0.coutinuePlay = {}
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	setActive(slot0_1.window, false)
	onButton(slot0_1, slot0_1.monster, function ()
		if slot0_1.monster.localScale.x == slot1_0[#slot1_0][2] then
			slot0_1:OpenMonsterWin()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.window:Find("close"), function ()
		setActive(slot0_1.window, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.window:Find("close_btn"), function ()
		setActive(slot0_1.window, false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.feedBtn, function ()
		local slot0, slot1, slot3, slot6, slot7_2
		slot0 = {}
		slot1 = slot0_1.ptData:GetAward()
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, {
			{
				slot1.type,
				slot1.id,
				slot1.count
			}
		})

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			local slot1, slot2
			slot1, slot2 = slot0_1.ptData:GetResProgress()

			slot0_1:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = slot0_1.ptData:GetId(),
				arg1 = slot2,
				callback = function ()
					slot0_1:PlayFeedAni()
				end
			})
		end)
	end, SFX_PANEL)
	setActive(slot0_1.bg:Find("blink_effect"), true)
	slot0_1:UpdateMonster()
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot0_0.super.OnUpdateFlush(slot0)

	slot1, slot2, slot3 = slot0.ptData:GetLevelProgress()
	slot4, slot5, slot6 = slot0.ptData:GetResProgress()

	setText(slot0.step, setColorStr(slot1, "#f0dbff") .. "/" .. slot2)
	setText(slot0.progress, (slot6 >= 1 and setColorStr(slot4, "#f0dbff") or slot4) .. "/" .. slot5)

	if isActive(slot0.getBtn) and slot0:IsSpecialPhase() then
		setActive(slot0.getBtn, false)
		setActive(slot0.feedBtn, true)
	else
		setActive(slot0.feedBtn, false)
	end
end

slot0_0.IsSpecialPhase = function(slot0)
	local slot1, slot2
	slot1 = slot0.ptData:GetLevelProgress()
	slot2 = false

	for slot6, slot7 in ipairs(slot1_0) do
		if slot1 == slot7[1] then
			slot2 = true
		end
	end

	return slot2
end

slot0_0.GetMonsterScale = function(slot0, slot1)
	local slot2
	slot2 = 1

	for slot6, slot7 in ipairs(slot1_0) do
		if slot7[1] < slot1 then
			slot2 = slot7[2]
		end
	end

	return slot2
end

slot0_0.UpdateMonster = function(slot0)
	slot2 = slot0:GetMonsterScale(slot0.ptData:GetLevelProgress())

	setLocalScale(slot0.monster, Vector2(slot2, slot2))
	setLocalScale(slot0.monsterReflect, Vector2(slot2, slot2))
end

slot0_0.PlayFeedAni = function(slot0_1)
	if slot0_1.isPlaying then
		table.insert(slot0_1.coutinuePlay, slot0_1.ptData:GetLevelProgress() - 1)

		return
	end

	slot0_1.isPlaying = true

	slot0_1:managedTween(LeanTween.moveX, function ()
		slot0_1:PlayThrowFoodAni(function ()
			slot0_1:PlayMonsterAni()
		end)
	end, slot0_1.role, slot0_1.role.localPosition.x + slot3_0, slot2_0):setLoopPingPong(1)
end

slot0_0.PlayThrowFoodAni = function(slot0_1, slot1_1)
	local slot3, slot2_1, slot4_1, slot5_1, slot6_1
	slot2_1 = Vector2(280, -70)
	slot3 = Vector2(500, -70)
	slot4_1 = 1
	slot5_1 = (slot3.x - slot2_1.x) / slot6_0
	slot6_1 = (slot3.y - slot2_1.y) / slot6_0

	setLocalPosition(slot0_1.food, slot2_1)
	setActive(slot0_1.food, true)

	slot0_1.foodTimer = Timer.New(function ()
		setLocalPosition(slot0_1.food, Vector2(slot2_1.x + slot5_1 * slot4_1, slot2_1.y + slot6_1 * slot4_1))

		if slot4_1 == slot6_0 then
			slot0_1.foodTimer:Stop()
			setActive(slot0_1.food, false)

			if slot1_1 then
				slot1_1()
			end
		else
			slot4_1 = slot4_1 + 1
		end
	end, slot5_0 / slot6_0, slot6_0)

	slot0_1.foodTimer:Start()
end

slot0_0.PlayMonsterAni = function(slot0_1)
	local slot1_1, slot4_1, slot5_1
	slot1_1 = slot0_1.monster.localScale.x
	slot4_1 = 1
	slot5_1 = (slot0_1:GetMonsterScale(slot0_1.coutinuePlay[1] and slot0_1.coutinuePlay[1] or slot0_1.ptData:GetLevelProgress()) - slot1_1) / slot8_0

	setLocalScale(slot0_1.monster, Vector2(slot1_1, slot1_1))
	setLocalScale(slot0_1.monsterReflect, Vector2(slot1_1, slot1_1))

	slot0_1.monsterTimer = Timer.New(function ()
		local slot0
		slot0 = Vector2(slot1_1 + slot5_1 * slot4_1, slot1_1 + slot5_1 * slot4_1)

		setLocalScale(slot0_1.monster, slot0)
		setLocalScale(slot0_1.monsterReflect, slot0)

		if slot4_1 == slot8_0 then
			slot0_1.monsterTimer:Stop()

			slot0_1.monsterTimer = nil
			slot0_1.isPlaying = false

			if #slot0_1.coutinuePlay > 0 then
				table.remove(slot0_1.coutinuePlay, 1)
				slot0_1:PlayFeedAni()
			end
		else
			slot4_1 = slot4_1 + 1
		end
	end, slot7_0 / slot8_0, slot8_0)

	slot0_1:managedTween(LeanTween.moveX, function ()
		slot0_1:managedTween(LeanTween.moveY, function ()
			slot0_1.monsterTimer:Start()
		end, slot0_1.monster, slot0_1.monster.localPosition.y + slot4_0, slot2_0):setLoopPingPong(2)
	end, slot0_1.monster, slot0_1.monster.localPosition.x + slot3_0, slot2_0):setLoopPingPong(2)
end

slot0_0.OpenMonsterWin = function(slot0)
	setActive(slot0.window, true)
	slot0.monsterAni:Play("ATK")
	setLocalPosition(slot0.spriteRole, Vector2(-180, -115))

	if LeanTween.isTweening(go(slot0.spriteRole)) then
		LeanTween.cancel(go(slot0.spriteRole))
	end

	slot0:managedTween(LeanTween.moveX, nil, slot0.spriteRole, slot0.spriteRole.localPosition.x + 20, 0.8):setLoopPingPong()
end

slot0_0.OnHideFlush = function(slot0)
	setActive(slot0.window, false)
end

slot0_0.OnDestroy = function(slot0)
	slot0:cleanManagedTween()

	if slot0.foodTimer then
		slot0.foodTimer:Stop()

		slot0.foodTimer = nil
	end

	if slot0.monsterTimer then
		slot0.monsterTimer:Stop()

		slot0.monsterTimer = nil
	end

	if slot0.model then
		PoolMgr.GetInstance():ReturnSpineChar(slot9_0, slot0.model)

		slot0.model = nil
	end
end

return slot0_0
