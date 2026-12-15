local slot0_0
slot0_0 = class("CommissionMetaBossBtn")
slot0_0.STATE_LOCK = 1
slot0_0.STATE_NORMAL = 2
slot0_0.STATE_AUTO_BATTLE = 3
slot0_0.STATE_FINSH_BATTLE = 4
slot0_0.STATE_GET_AWARDS = 5

slot0_0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0.event = slot2
	slot0.tr = slot1
	slot0.text = slot0.tr:Find("Text"):GetComponent(typeof(Text))
	slot0.tip = slot0.tr:Find("tip")
	slot0.timerIcon = slot0.tr:Find("timer")
	slot0.finishIcon = slot0.tr:Find("finish")

	slot0:Init()
end

slot0_0.Init = function(slot0)
end

slot0_0.Flush = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1:GetBossState()

	slot0_1:RemoveTimer()

	slot0_1.text.text = ""

	if slot0_0.STATE_AUTO_BATTLE == slot1_1 then
		slot0_1:SetLeftTime()
	end

	setActive(slot0_1.timerIcon, slot0_0.STATE_AUTO_BATTLE == slot1_1)
	setActive(slot0_1.tip, slot0_0.STATE_GET_AWARDS == slot1_1 or slot0_0.STATE_FINSH_BATTLE == slot1_1)
	setActive(slot0_1.finishIcon, slot0_0.STATE_FINSH_BATTLE == slot1_1)
	setActive(slot0_1.tr, slot0_0.STATE_LOCK ~= slot1_1)
	onButton(slot0_1, slot0_1.tr, function ()
		if slot1_1 ~= slot0_0.STATE_LOCK then
			slot0_1.event:emit(CommissionInfoMediator.GO_META_BOSS)
		end
	end, SFX_PANEL)
end

slot0_0.SetLeftTime = function(slot0_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = WorldBossConst.GetAutoBattleLeftTime()

		if slot0 <= 0 then
			slot0_1:Flush()
		end

		slot0_1.text.text = pg.TimeMgr.GetInstance():DescCDTimeForMinute(slot0)
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.GetBossState = function(slot0)
	return WorldBossConst.GetCommissionSceneMetaBossBtnState()
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:RemoveTimer()
end

return slot0_0
