local slot0_0
slot0_0 = class("USCastle2023Scene", import("..TemplateMV.BackHillTemplate"))
slot0_0.EffectName = {
	"yanhua_01",
	"yanhua_02",
	"yanhua_maomao",
	"yanhua_mofang",
	"yanhua_chuanmao",
	"yanhua_huangji",
	"yanhua_xinxin",
	"yanhua_Azurlane"
}
slot0_0.FireworkRange = Vector2(300, 300)
slot0_0.EffectPosLimit = {
	limitX = {
		-700,
		700
	},
	limitY = {
		250,
		500
	}
}
slot0_0.EffectInterval = 1.5
slot0_0.EffectRecycleTime = 3
slot0_0.SFX_LIST = {
	"event:/ui/firework1",
	"event:/ui/firework2",
	"event:/ui/firework3",
	"event:/ui/firework4"
}

slot0_0.getUIName = function(slot0)
	return "USCastle2023UI"
end

slot0_0.edge2area = {
	default = "_SDPlace"
}

slot0_0.init = function(slot0)
	local slot1, slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._bg = slot0._tf:Find("BG")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._upper = slot0._tf:Find("upper")
	slot0.upper_yanhuiyaoyue = nil
	slot0.upper_xintiaochengbao = nil

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot1 = slot0._tf
	slot0._SDPlace = slot1:Find("SDPlace")
	slot0.containers = {
		slot0._SDPlace
	}
	slot0._shipTpl = slot0._map:Find("ship")
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.USCastle2023Graph"))
	slot0.fireworksTF = slot0._tf:Find("play_fireworks")
	slot0.fireworksList = {
		1,
		2,
		3,
		4,
		5,
		6,
		7,
		8
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.uscastle2023_help.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_XINTIAOCHENGBAO)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "yanhuiyaoyue", function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FEAST)

		if slot0 and not slot0:isEnd() then
			slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.FEAST)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_notStartOrEnd"))
		end
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xintiaochengbao", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 56)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "shujvhuigu", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.SUMMARY)
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:UpdateView()
	slot0_1:PlayFireworks()
end

slot0_0.FeastTip = function()
	return getProxy(FeastProxy):ShouldTip()
end

slot0_0.XinTiaoChengBaoTip = function()
	return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_XINTIAOCHENGBAO)
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_yanhuiyaoyue:Find("Tip"), slot0_0.FeastTip())
	setActive(slot0.upper_xintiaochengbao:Find("Tip"), slot0_0.XinTiaoChengBaoTip())
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0:StopPlayFireworks()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.XinTiaoChengBaoTip() or slot0_0.FeastTip()
	end
end

slot0_0.PlayFireworks = function(slot0_1)
	slot0_1:StopPlayFireworks()
	slot0_1:PlayerOneFirework()

	slot0_1.fireworksTimer = Timer.New(function ()
		slot0_1:PlayerOneFirework()
	end, slot0_0.EffectInterval, -1)

	slot0_1.fireworksTimer:Start()
end

slot0_0.PlayerOneFirework = function(slot0_1)
	local slot5, slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = slot0_1.fireworksList[math.random(#slot0_1.fireworksList)]

	table.removebyvalue(slot0_1.fireworksList, slot1_1)

	slot2_1 = slot0_0.EffectName[slot1_1]
	slot3_1 = slot0_1.fireworksTF:Find(slot2_1)
	slot4_1 = math.random(#slot0_0.SFX_LIST)

	if slot3_1 then
		setLocalPosition(slot3_1, slot0_1:GetFireworkPos())
		setActive(slot3_1, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot4_1])
		Timer.New(function ()
			if slot0_1.fireworksList then
				setActive(slot3_1, false)
				table.insert(slot0_1.fireworksList, slot1_1)
			end
		end, slot0_0.EffectRecycleTime, 1):Start()
	else
		slot5 = slot0_1._loader

		slot5:GetPrefab("ui/" .. slot2_1, "", true, function (slot0_2)
			pg.ViewUtils.SetSortingOrder(slot0_2, 1)

			slot0_2.name = slot2_1

			setParent(slot0_2, slot0_1.fireworksTF)
			setLocalPosition(slot0_2, slot0_1:GetFireworkPos())
			setActive(slot0_2, true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot4_1])
			Timer.New(function ()
				if slot0_1.fireworksList then
					setActive(slot0_2, false)
					table.insert(slot0_1.fireworksList, slot1_1)
				end
			end, slot0_0.EffectRecycleTime, 1):Start()
		end)
	end
end

slot0_0.GetFireworkPos = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = Vector2(0, 0)

	if slot0.lastPos then
		slot2 = Vector2(slot0.lastPos.x, slot0.lastPos.y)
		slot3 = math.abs(slot2.x - slot0.lastPos.x)
		slot4 = math.abs(slot2.y - slot0.lastPos.y)

		while slot3 < slot0_0.FireworkRange.x / 2 and slot4 < slot0_0.FireworkRange.y or slot4 < slot0_0.FireworkRange.y / 2 and slot3 < slot0_0.FireworkRange.x do
			slot2.x = math.random(slot0_0.EffectPosLimit.limitX[1], slot0_0.EffectPosLimit.limitX[2])
			slot2.y = math.random(slot0_0.EffectPosLimit.limitY[1], slot0_0.EffectPosLimit.limitY[2])
			slot3 = math.abs(slot2.x - slot0.lastPos.x)
			slot4 = math.abs(slot2.y - slot0.lastPos.y)
		end

		slot1 = slot2
	else
		slot1.x = math.random(slot0_0.EffectPosLimit.limitX[1], slot0_0.EffectPosLimit.limitX[2])
		slot1.y = math.random(slot0_0.EffectPosLimit.limitY[1], slot0_0.EffectPosLimit.limitY[2])
	end

	slot0.lastPos = slot1

	return slot1
end

slot0_0.StopPlayFireworks = function(slot0)
	if slot0.fireworksTimer then
		slot0.fireworksTimer:Stop()

		slot0.fireworksTimer = nil
	end
end

return slot0_0
