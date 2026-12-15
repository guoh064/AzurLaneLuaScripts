local slot0, slot1_0
slot0 = class("TianHouSkinPage", import("...base.BaseActivityPage"))
slot1_0 = {
	[0] = {
		color = "ffffff",
		name = "none"
	},
	{
		color = "ffed95",
		name = "na"
	},
	{
		color = "feb8ff",
		name = "k"
	},
	{
		color = "ad92ff",
		name = "rb"
	},
	{
		color = "affff4",
		name = "zn"
	},
	{
		color = "ffa685",
		name = "ca"
	},
	{
		color = "c1ffa7",
		name = "cu"
	}
}

slot0.GetCurrentDay = function()
	return pg.TimeMgr.GetInstance():STimeDescS(pg.TimeMgr.GetInstance():GetServerTime(), "*t").yday
end

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.helpBtn = slot0.bg:Find("help")
	slot0.gotTag = slot0.bg:Find("got")
	slot0.medalText = slot0.bg:Find("medal")
	slot0.ticketText = slot0.bg:Find("ticket")
	slot0.fireworkBtn = slot0.bg:Find("game_list/firework")
	slot0.shootBtn = slot0.bg:Find("game_list/shoot")
	slot0.foodBtn = slot0.bg:Find("game_list/food")
	slot0.effectNode = slot0.bg:Find("effectNode")
	slot0.playEffectBtn = slot0.bg:Find("fire")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1, slot3, slot2_1
	slot0_1.hubID = slot0_1.activity:getConfig("config_id")

	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_summer_feast")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.fireworkBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 26)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shootBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 27)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.foodBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 25)
	end, SFX_PANEL)

	slot1 = getProxy(MiniGameProxy):GetMiniGameData(26)
	slot3 = slot1
	slot2_1 = slot1.GetRuntimeData(slot3, "elements")
	slot0_1.ishow = slot2_1 and #slot2_1 >= 4 and slot2_1[4] == slot0_1.GetCurrentDay()

	onButton(slot0_1, slot0_1.playEffectBtn, function ()
		if not slot0_1.ishow then
			return
		end

		slot0_1:PlayFirework(slot2_1)
		setActive(slot0_1.playEffectBtn, false)
	end, SFX_PANEL)
	blinkAni(slot0_1.playEffectBtn:Find("light"), 0.5)
end

slot0.OnUpdateFlush = function(slot0)
	local slot2, slot3
	slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot0.hubID)
	slot3 = slot2:getConfig("reward_need")

	setText(slot0.ticketText, slot2.count)
	setText(slot0.medalText, slot2.usedtime .. "/" .. slot3)
	setActive(slot0.gotTag, slot2.ultimate ~= 0)

	if slot2.ultimate == 0 and slot3 <= slot2.usedtime then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0.hubID,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end

	setActive(slot0.playEffectBtn, slot0.ishow)
	pg.NewStoryMgr.GetInstance():Play("TIANHOUYUYI1")
end

slot0.TransformColor = function(slot0)
	return Color.New(tonumber(string.sub(slot0, 1, 2), 16) / 255, tonumber(string.sub(slot0, 3, 4), 16) / 255, tonumber(string.sub(slot0, 5, 6), 16) / 255)
end

slot0.PlayFirework = function(slot0_1, slot1_1)
	local slot2_1
	slot1_1 = slot1_1 or {
		0,
		0,
		0
	}
	slot2_1 = UnityEngine.ParticleSystem.MinMaxGradient.New
	slot0_1.fireRequest = slot0_1._loader:GetPrefab("ui/firework", "", false, function (slot0)
		local slot2
		slot2 = tf(slot0):Find("Fire"):GetComponent("ParticleSystem").main.startColor
		tf(slot0):Find("Fire"):GetComponent("ParticleSystem").main.startColor = slot2_1(slot0_1.TransformColor(slot1_0[slot1_1[1]].color))
		tf(slot0):Find("Fire/par_small"):GetComponent("ParticleSystem").main.startColor = slot2_1(slot0_1.TransformColor(slot1_0[slot1_1[2]].color))
		tf(slot0):Find("Fire/par_small/par_big"):GetComponent("ParticleSystem").main.startColor = slot2_1(slot0_1.TransformColor(slot1_0[slot1_1[3]].color))

		setParent(slot0, slot0_1.effectNode)

		slot0.transform.localPosition = Vector2(0, 0)
		slot0_1.fireEffect = slot0
	end)

	slot0_1:PlaySE()
end

slot0.ClearEffectFirework = function(slot0)
	slot0:StopSE()

	if slot0.fireRequest then
		slot0._loader:CancelRequest(slot0.fireRequest)

		slot0.fireRequest = nil
	end
end

slot0.PlaySE = function(slot0_1)
	if slot0_1.SETimer then
		return
	end

	slot0_1.SECount = 10
	slot0_1.SETimer = Timer.New(function ()
		slot0_1.SECount = slot0_1.SECount - 1

		if slot0_1.SECount <= 0 then
			slot0_1.SECount = math.random(5, 20)

			pg.CriMgr.GetInstance():PlaySE_V3("battle-firework")
		end
	end, 0.1, -1)

	slot0_1.SETimer:Start()
end

slot0.StopSE = function(slot0)
	if slot0.SETimer then
		pg.CriMgr.GetInstance():StopSEBattle_V3()
		slot0.SETimer:Stop()

		slot0.SETimer = nil
	end
end

slot0.OnHideFlush = function(slot0)
	slot0:ClearEffectFirework()
end

slot0.OnDestroy = function(slot0)
	slot0:ClearEffectFirework()
end

return slot0
