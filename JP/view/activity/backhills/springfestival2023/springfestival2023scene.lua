local slot0_0
slot0_0 = class("SpringFestival2023Scene", import("..TemplateMV.BackHillTemplate"))
slot0_0.Id2EffectName = {
	[70114.0] = "yanhua_xiaojiajia",
	[70113.0] = "yanhua_xinxin",
	[70112.0] = "yanhua_jiezhi",
	[70111.0] = "yanhua_huangji",
	[70110.0] = "yanhua_chuanmao",
	[70109.0] = "yanhua_tutu",
	[70108.0] = "yanhua_mofang",
	[70107.0] = "yanhua_maomao",
	[70106.0] = "yanhua_02",
	[70105.0] = "yanhua_01",
	[70118.0] = "yanhua_denglong",
	[70117.0] = "yanhua_hongbao",
	[70116.0] = "yanhua_Azurlane",
	[70115.0] = "yanhua_2023"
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
slot0_0.EffectInterval = 1
slot0_0.DelayPop = 2.5
slot0_0.SFX_LIST = {
	"event:/ui/firework1",
	"event:/ui/firework2",
	"event:/ui/firework3",
	"event:/ui/firework4"
}

slot0_0.getUIName = function(slot0)
	return "SpringFestival2023UI"
end

slot0_0.edge2area = {
	default = "map_middle"
}

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1._map = slot0_1._tf:Find("map")

	for slot4 = 0, slot0_1._map.childCount - 1 do
		slot5 = slot0_1._map:GetChild(slot4)
		slot0_1["map_" .. go(slot5).name] = slot5
	end

	slot0_1._shipTpl = slot0_1._map:Find("ship")
	slot0_1._upper = slot0_1._tf:Find("upper")

	for slot4 = 0, slot0_1._upper.childCount - 1 do
		slot5 = slot0_1._upper:GetChild(slot4)
		slot0_1["upper_" .. go(slot5).name] = slot5
	end

	slot0_1.tipTfs = _.map(_.range(slot0_1._upper.childCount), function (slot0)
		local slot1
		slot1 = slot0_1._upper:GetChild(slot0 - 1)

		return {
			name = slot1.name,
			trans = slot1:Find("tip")
		}
	end)
	slot1 = slot0_1._tf
	slot0_1.fireworksTF = slot1:Find("play_fireworks")
	slot0_1.containers = {
		slot0_1.map_front,
		slot0_1.map_middle
	}
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.SpringFestival2023Graph"))
	slot0_1.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2_1, slot3_1
	if slot0_1.contextData.openFireworkLayer then
		slot0_1.contextData.openFireworkLayer = nil

		slot0_1:OpenFireworkLayer()
	end

	onButton(slot0_1, slot0_1._tf:Find("top/return_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/return_main_btn"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_chunjie2023.tip
		})
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/firework_btn"), function ()
		slot0_1:OpenFireworkLayer()
	end)
	onButton(slot0_1, slot0_1.fireworksTF, function ()
		slot0_1:StopPlayFireworks()
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_SPRING_FESTIVAL_2023)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xiaoyouxi", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 48)
	end)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.FIREWORK_PT_ID)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "yanhua", function ()
		local slot5
		slot5 = slot2_1

		slot0_1:emit(SpringFestival2023Mediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot5 and slot2_1.id
		})
	end)

	slot3_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_COUPLET)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "duilian", function ()
		local slot5
		slot5 = slot3_1

		slot0_1:emit(SpringFestival2023Mediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot5 and slot3_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jiulou", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SUBLAYER, Context.New({
			mediator = RedPacketMediator,
			viewComponent = RedPacketLayer,
			onRemoved = function ()
				slot0_1:PlayBGM()
			end
		}))
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huituriji", function ()
		slot0_1:emit(SpringFestival2023Mediator.GO_SCENE, SCENE.COLORING)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huazhongshijie", function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE)

		if not slot0 or slot0:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0:getConfig("config_client").linkActID
		})
	end)
	slot0_1:UpdateView()
	slot0_1:AutoFitScreen()
end

slot0_0.OpenFireworkLayer = function(slot0)
	slot0:emit(SpringFestival2023Mediator.GO_SUBLAYER, Context.New({
		mediator = FireworkPanelMediator,
		viewComponent = FireworkPanelLayer
	}))
end

slot0_0.PlayFireworks = function(slot0_1, slot1)
	if not slot1 or #slot1 == 0 then
		return
	end

	setActive(slot0_1._upper, false)
	setActive(slot0_1.top, false)
	eachChild(slot0_1.fireworksTF, function (slot0)
		setActive(slot0, false)
	end)
	setActive(slot0_1.fireworksTF, true)
	slot0_1:StopFireworksTimer()

	slot0_1.fireworks = slot1
	slot0_1.index = 1

	slot0_1:PlayerOneFirework()

	if #slot1 > 1 then
		slot0_1.fireworksTimer = Timer.New(function ()
			slot0_1:PlayerOneFirework()
		end, slot0_0.EffectInterval, #slot1 - 1)

		slot0_1.fireworksTimer:Start()
	end
end

slot0_0.PlayerOneFirework = function(slot0_1)
	local slot2, slot4, slot1_1, slot3_1
	if slot0_1.index == #slot0_1.fireworks then
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:StopPlayFireworks()
		end, slot0_0.DelayPop, nil)
	end

	slot1_1 = slot0_1.fireworks[slot0_1.index]
	slot2 = slot0_1.fireworksTF:Find(tostring(slot1_1))
	slot3_1 = math.random(#slot0_0.SFX_LIST)

	if slot2 then
		setLocalPosition(slot2, slot0_1:GetFireworkPos())
		setActive(slot2, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot3_1])
	else
		slot4 = slot0_1.loader

		slot4:GetPrefab("ui/" .. slot0_0.Id2EffectName[slot1_1], "", function (slot0)
			pg.ViewUtils.SetSortingOrder(slot0, 1)

			slot0.name = slot1_1

			setParent(slot0, slot0_1.fireworksTF)
			setLocalPosition(slot0, slot0_1:GetFireworkPos())
			setActive(slot0, true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot3_1])
		end)
	end

	slot0_1.index = slot0_1.index + 1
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

slot0_0.StopFireworksTimer = function(slot0)
	if slot0.fireworksTimer then
		slot0.fireworksTimer:Stop()

		slot0.fireworksTimer = nil
	end
end

slot0_0.StopPlayFireworks = function(slot0)
	slot0:StopFireworksTimer()

	slot0.fireworks = nil
	slot0.index = nil

	setActive(slot0._upper, true)
	setActive(slot0.top, true)
	setActive(slot0.fireworksTF, false)
	slot0:OpenFireworkLayer()
end

slot0_0.UpdateView = function(slot0)
	_.each(slot0.tipTfs, function (slot0)
		if slot0.trans then
			setActive(slot0.trans, tobool(slot0_0.CheckTip(slot0.name)))
		end
	end)
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0:StopFireworksTimer()
	slot0:cleanManagedTween()
	slot0.loader:Clear()
end

slot0_0.CheckTip = function(slot0)
	local slot1_1
	slot1_1 = getProxy(ActivityProxy)

	return switch(slot0, {
		xiaoyouxi = function ()
			return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_SPRING_FESTIVAL_2023)
		end,
		huituriji = function ()
			return getProxy(ColoringProxy):CheckTodayTip()
		end,
		huazhongshijie = function ()
			return Activity.IsActivityReady(slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE))
		end,
		jiulou = function ()
			return RedPacketLayer.isShowRedPoint()
		end,
		yanhua = function ()
			return Activity.IsActivityReady(slot1_1:getActivityById(ActivityConst.FIREWORK_PT_ID))
		end,
		duilian = function ()
			return Activity.IsActivityReady(slot1_1:getActivityById(ActivityConst.ACTIVITY_COUPLET))
		end
	}, function ()
		return false
	end)
end

slot0_0.IsShowMainTip = function(slot0)
	return _.any({
		"xiaoyouxi",
		"huituriji",
		"huazhongshijie",
		"jiulou",
		"yanhua",
		"duilian"
	}, function (slot0)
		return tobool(slot0_0.CheckTip(slot0))
	end)
end

return slot0_0
