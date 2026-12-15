local slot0_0
slot0_0 = class("SpringFestival2024Scene", import("view.activity.BackHills.TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT then
		return "SpringFestival2024TWUI"
	else
		return "SpringFestival2024UI"
	end
end

slot0_0.edge2area = {
	default = "_SDPlace"
}
slot0_0.EffectPoolCnt = 3
slot0_0.Id2EffectName = {
	[70177.0] = "yanhua_hongbao",
	[70176.0] = "yanhua_Azurlane",
	[70175.0] = "yanhua_2024",
	[70174.0] = "yanhua_xiaojiajia",
	[70173.0] = "yanhua_xinxin",
	[70172.0] = "yanhua_jiezhi",
	[70171.0] = "yanhua_huangji",
	[70170.0] = "yanhua_chuanmao",
	[70169.0] = "yanhua_long",
	[70168.0] = "yanhua_mofang",
	[70167.0] = "yanhua_maomao",
	[70166.0] = "yanhua_02",
	[70165.0] = "yanhua_01",
	[70178.0] = "yanhua_denglong"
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

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_0.super.init(slot0_1)

	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1._map = slot0_1._tf:Find("map")

	for slot4 = 0, slot0_1._map.childCount - 1 do
		slot5 = slot0_1._map:GetChild(slot4)
		slot0_1["map_" .. go(slot5).name] = slot5
	end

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
			trans = slot1:Find("Tip")
		}
	end)
	slot1 = slot0_1._tf
	slot0_1._SDPlace = slot1:Find("SDPlace")
	slot0_1.containers = {
		slot0_1._SDPlace
	}
	slot0_1._shipTpl = slot0_1._map:Find("ship")
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.SpringFestival2024Graph"))
	slot0_1.fireworksTF = slot0_1._tf:Find("play_fireworks")
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_chunjie2024.tip
		})
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/firework_btn"), function ()
		slot0_1:OpenFireworkLayer()
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_SPRING_FESTIVAL_2024)

	slot0_1:InitStudents(slot1 and slot1.id, 4, 4)

	if PLATFORM_CODE == PLATFORM_CHT then
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "feicaiyingxinchuntw", function ()
			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = ActivityConst.FIREWORK_PT_2024_ID
			})
		end)
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "aomeiyingchun", function ()
			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = ActivityConst.ACTIVITY_COUPLET
			})
		end)
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huazhongshijie", function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_HUAZHONGSHIJIE)

			if not slot0 or slot0:isEnd() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

				return
			end

			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = slot0:getConfig("config_client").linkActID
			})
		end)
	else
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "feicaiyingxinchun", function ()
			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = ActivityConst.FIREWORK_PT_2024_ID
			})
		end)
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "meiyiyannian", function ()
			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = ActivityConst.TAIYUAN_ALERT_TASK
			})
		end)
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xinchunmaoxianwang", function ()
			slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.ACTIVITY, {
				id = ActivityConst.FEIYUEN_LOGIN
			})
		end)
	end

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "fushundamaoxian", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 37)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jiujiudajiulou", function ()
		slot0_1:emit(SpringFestival2024Mediator.GO_SUBLAYER, Context.New({
			mediator = RedPacketMediator,
			viewComponent = RedPacketLayer,
			onRemoved = function ()
				slot0_1:PlayBGM()
			end
		}))
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huituriji", function ()
		slot0_1:emit(SpringFestival2024Mediator.GO_SCENE, SCENE.COLORING)
	end)
	slot0_1:UpdateView()

	slot0_1.firePools = {}

	if slot0_1.contextData.openFireworkLayer then
		slot0_1.contextData.openFireworkLayer = nil

		slot0_1:OpenFireworkLayer()
	else
		slot0_1:PlayFireworks()
	end

	if slot0_1.contextData.isOpenRedPacket then
		slot0_1.contextData.isOpenRedPacket = nil

		slot0_1:emit(SpringFestival2024Mediator.GO_SUBLAYER, Context.New({
			mediator = RedPacketMediator,
			viewComponent = RedPacketLayer,
			onRemoved = function ()
				slot0_1:PlayBGM()
			end
		}))
	end
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	_.each(slot0.tipTfs, function (slot0)
		if slot0.trans then
			setActive(slot0.trans, tobool(slot0_0.CheckTip(slot0.name)))
		end
	end)
end

slot0_0.OpenFireworkLayer = function(slot0_1)
	slot0_1:emit(SpringFestival2024Mediator.GO_SUBLAYER, Context.New({
		mediator = FireworkPanel2024Mediator,
		viewComponent = FireworkPanel2024Layer,
		data = {
			onExit = function ()
				slot0_1:PlayFireworks()
			end
		}
	}))
end

slot0_0.PlayFireworks = function(slot0_1)
	local slot1, slot2, slot8
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_FIREWORK)

	assert(slot1 and not slot1:isEnd(), "烟花活动(type92)已结束")

	slot2 = getProxy(PlayerProxy):getData().id
	slot0_1.fireworks = {}

	for slot7 = 1, #pg.activity_template[slot1.id].config_data[3] do
		slot8 = PlayerPrefs.GetInt("fireworks_" .. slot1.id .. "_" .. slot2 .. "_pos_" .. slot7)

		if slot8 ~= 0 then
			table.insert(slot0_1.fireworks, slot8)
		end
	end

	if #slot0_1.fireworks == 0 then
		return
	end

	eachChild(slot0_1.fireworksTF, function (slot0)
		setActive(slot0, false)
	end)
	setActive(slot0_1.fireworksTF, true)
	slot0_1:StopFireworksTimer()

	slot0_1.index = 1
	slot0_1.fireworksTimer = Timer.New(function ()
		slot0_1:PlayerOneFirework()
	end, slot0_0.EffectInterval, #slot0_1.fireworks)

	slot0_1.fireworksTimer:Start()
end

slot0_0.PlayerOneFirework = function(slot0_1)
	local slot3, slot1_1, slot2_1
	if slot0_1.index == #slot0_1.fireworks then
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			slot0_1:StopPlayFireworks()
			slot0_1:PlayFireworks()
		end, slot0_0.DelayPop, nil)
	end

	slot1_1 = slot0_1.fireworks[slot0_1.index]
	slot2_1 = math.random(#slot0_0.SFX_LIST)

	if slot0_1.firePools[slot1_1] and slot0_0.EffectPoolCnt <= #slot0_1.firePools[slot1_1] then
		slot3 = slot0_1.firePools[slot1_1][slot0_0.EffectPoolCnt]

		setLocalPosition(slot3, slot0_1:GetFireworkPos())
		setActive(slot3, false)
		setActive(slot3, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot2_1])
		table.removebyvalue(slot0_1.firePools[slot1_1], slot3)
		table.insert(slot0_1.firePools[slot1_1], slot3)
	else
		slot3 = slot0_1._loader

		slot3:GetPrefab("ui/" .. slot0_0.Id2EffectName[slot1_1], "", true, function (slot0)
			pg.ViewUtils.SetSortingOrder(slot0, 1)
			setParent(slot0, slot0_1.fireworksTF)
			setLocalPosition(slot0, slot0_1:GetFireworkPos())
			setActive(slot0, true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot2_1])

			if not slot0_1.firePools[slot1_1] then
				slot0_1.firePools[slot1_1] = {}
			end

			table.insert(slot0_1.firePools[slot1_1], slot0)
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

	setActive(slot0.fireworksTF, false)
end

slot0_0.willExit = function(slot0)
	slot0:StopPlayFireworks()
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.CheckTip = function(slot0)
	return switch(slot0, {
		fushundamaoxian = function ()
			return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_SPRING_FESTIVAL_2024)
		end,
		huituriji = function ()
			return getProxy(ColoringProxy):CheckTodayTip()
		end,
		jiujiudajiulou = function ()
			return RedPacketLayer.isShowRedPoint()
		end,
		xinchunmaoxianwang = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.FEIYUEN_LOGIN))
		end,
		meiyiyannian = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.TAIYUAN_ALERT_TASK))
		end,
		feicaiyingxinchun = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.FIREWORK_PT_2024_ID))
		end,
		feicaiyingxinchuntw = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.FIREWORK_PT_2024_ID))
		end,
		aomeiyingchun = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_COUPLET))
		end,
		huazhongshijie = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_HUAZHONGSHIJIE))
		end
	}, function ()
		return false
	end)
end

slot0_0.IsShowMainTip = function(slot0)
	local slot1
	slot1 = {
		"fushundamaoxian",
		"huituriji",
		"jiujiudajiulou",
		"xinchunmaoxianwang",
		"meiyiyannian",
		"feicaiyingxinchun"
	}

	if PLATFORM_CODE == PLATFORM_CHT then
		slot1 = {
			"fushundamaoxian",
			"huituriji",
			"jiujiudajiulou",
			"aomeiyingchun",
			"huazhongshijie",
			"feicaiyingxinchuntw"
		}
	end

	return _.any(slot1, function (slot0)
		return tobool(slot0_0.CheckTip(slot0))
	end)
end

return slot0_0
