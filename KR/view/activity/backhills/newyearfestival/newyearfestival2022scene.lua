local slot0_0
slot0_0 = class("NewYearFestival2022Scene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "NewyearFestival2022UI"
end

slot0_0.edge2area = {
	default = "_middle"
}
slot0_0.Buildings = {
	[18.0] = "ironbloodmaid",
	[17.0] = "royalmaid"
}

slot0_0.init = function(slot0)
	local slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._middle = slot0._tf:Find("middle")
	slot0._shipTpl = slot0._map:Find("ship")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.containers = {
		slot0.map_middle
	}
	slot0.usableTxt = slot0.top:Find("usable_count/text"):GetComponent(typeof(Text))
	slot0.materialTxt = slot0.top:Find("material/text"):GetComponent(typeof(Text))
	slot0.btnPlayFirework = slot0.top:Find("playFirework")
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestival2022Graph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot5, slot4_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2022_feast.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnPlayFirework, function ()
		local slot1
		slot1 = getProxy(MiniGameProxy):GetMiniGameData(36):GetRuntimeData("elements")

		if not slot1 or #slot1 < 4 or slot1[4] ~= SummerFeastScene.GetCurrentDay() then
			return
		end

		slot0_1:PlayFirework(slot1)
		setActive(slot0_1.btnPlayFirework, false)
	end)
	slot0_1:InitStudents(ActivityConst.MINIGAME_CURLING, 3, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "qiyuanwu", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 34)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "bingqiu", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 33)
	end)

	slot4_1 = slot0_1._upper
	slot5 = "yanhua"

	slot0_1:InitFacilityCross(slot0_1._map, slot4_1, slot5, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 36)
	end)

	for slot4_1, slot5 in pairs(slot0_1.Buildings) do
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, slot5, function ()
			slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, Context.New({
				mediator = BuildingUpgradeMediator,
				viewComponent = BuildingCafeUpgradeLayer,
				data = {
					buildingID = slot4_1
				}
			}))
		end)
	end

	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:RegisterDataResponse()
	slot0_1:UpdateView()
end

slot0_0.RegisterDataResponse = function(slot0)
	local slot1, slot2, slot3, slot7, slot8
	slot0.Respones = ResponsableTree.CreateShell({})

	slot0.Respones:SetRawData("view", slot0)

	slot1 = _.values(slot0.Buildings)

	for slot5, slot6_1 in ipairs(slot1) do
		local slot7_1
		slot7 = slot0.Respones
		slot7_1 = slot7.AddRawListener

		slot7_1(slot7, {
			"view",
			slot6_1
		}, function (slot0, slot1)
			local slot2
			if not slot1 then
				return
			end

			slot0._loader:GetImageSprite("ui/NewyearFestival2022UI_atlas", slot6_1 .. slot1, slot0["map_" .. slot6_1], true)

			slot2 = slot0["upper_" .. slot6_1]

			if not slot2 or IsNil(slot2:Find("level")) then
				return
			end

			setText(slot2:Find("level"), slot1)
		end)
	end

	slot2 = {
		"bingqiu",
		"qiyuanwu",
		"yanhua"
	}

	table.insertto(slot2, slot1)

	for slot6, slot7_1 in ipairs(slot2) do
		slot8 = slot0.Respones

		slot8:AddRawListener({
			"view",
			slot7_1 .. "Tip"
		}, function (slot0, slot1)
			local slot2
			slot2 = slot0["upper_" .. slot7_1]

			if not slot2 or IsNil(slot2:Find("tip")) then
				return
			end

			setActive(slot2:Find("tip"), slot1)
		end)
	end

	slot3 = slot0.Respones

	slot3:AddRawListener({
		"view",
		"shrineCount"
	}, function (slot0, slot1)
		slot0.usableTxt.text = slot1
	end)

	slot3 = slot0.Respones

	slot3:AddRawListener({
		"view",
		"materialCount"
	}, function (slot0, slot1)
		slot0.materialTxt.text = slot1
	end)
end

slot0_0.UpdateView = function(slot0_1)
	local slot4, slot7, slot11, slot1_1
	slot1_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)

	for slot5, slot6 in pairs(slot0_1.Buildings) do
		slot0_1.Respones[slot6] = slot1_1.data1KeyValueList[2][slot5] or 1
		slot11 = slot1_1
		slot0_1.Respones[slot6 .. "Tip"] = slot0_1:UpdateBuildingTip(slot11, slot5)
	end

	(function ()
		local slot0, slot1, slot2, slot4, slot5
		slot0 = slot1_1.data1KeyValueList[2][17]
		slot0 = slot0 or 1
		slot1 = slot1_1.data1KeyValueList[2][18]
		slot1 = slot1 or 1
		slot2 = pg.activity_event_building[17]
		slot4 = slot1_1.data1KeyValueList[1][slot2.material[1][1][2]]
		slot4 = slot4 or 0
		slot5 = #slot2.buff
		slot0_1.Respones.royalmaidTip = slot0 < slot5 and slot2.material[slot0][1][3] <= slot4 and slot0 <= slot1
		slot0_1.Respones.ironbloodmaidTip = slot1 < slot5 and slot2.material[slot1][1][3] <= slot4 and slot1 <= slot0
	end)()

	slot0_1.Respones.materialCount = slot1_1.data1KeyValueList[1][next(slot1_1.data1KeyValueList[1])] or 0
	slot4 = getProxy(MiniGameProxy):GetMiniGameDataByType(MiniGameConst.MG_TYPE_5)
	slot0_1.Respones.shrineCount = slot4 and slot4:GetRuntimeData("count") or 0
	slot0_1.Respones.bingqiuTip = slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_CURLING)
	slot0_1.Respones.yanhuaTip = slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_FIREWORK_2022)
	slot0_1.Respones.qiyuanwuTip = Shrine2022View.IsNeedShowTipWithoutActivityFinalReward()
	slot7 = getProxy(MiniGameProxy):GetMiniGameData(36):GetRuntimeData("elements")

	setActive(slot0_1.btnPlayFirework, slot7 and #slot7 >= 4 and slot7[4] == SummerFeastScene.GetCurrentDay() and not tobool(slot0_1.requestFirework))
	slot0_1:TryPlayStory()
end

slot0_0.TryPlayStory = function(slot0)
	local slot1, slot2_1, slot3_1, slot5_1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)
	slot2_1 = slot1.data1KeyValueList[2][17]
	slot2_1 = slot2_1 or 1
	slot3_1 = slot1.data1KeyValueList[2][18]
	slot3_1 = slot3_1 or 1
	slot5_1 = pg.NewStoryMgr.GetInstance()

	table.Foreach(slot1:getConfig("config_client").story, function (slot0, slot1)
		local slot2, slot3
		slot2 = false
		slot3 = math.floor((slot0 - 1) / 3) + 2

		if slot0 % 3 == 1 then
			slot3 = slot3 - 1
			slot2 = slot3 <= slot2_1 and slot3 <= slot3_1
		elseif slot0 % 3 == 2 then
			slot2 = slot3 <= slot3_1
		elseif slot0 % 3 == 0 then
			slot2 = slot3 <= slot2_1
		end

		if slot2 then
			slot5_1:Play(slot1[1])
		end
	end)
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0:ClearEffectFirework()
	slot0_0.super.willExit(slot0)
end

slot0_0.PlayFirework = function(slot0_1, slot1_1)
	local slot2_1
	slot1_1 = slot1_1 or {
		0,
		0,
		0
	}
	slot2_1 = UnityEngine.ParticleSystem.MinMaxGradient.New

	if slot0_1.requestFirework then
		slot0_1._loader:CancelRequest(slot0_1.requestFirework)

		slot0_1.requestFirework = nil
	end

	slot0_1.requestFirework = slot0_1._loader:GetPrefab("ui/firework", "", true, function (slot0)
		local slot1
		slot1 = SummerFeastScene.Elements
		tf(slot0):Find("Fire"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[1]].color))
		tf(slot0):Find("Fire/par_small"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[2]].color))
		tf(slot0):Find("Fire/par_small/par_big"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[3]].color))

		setParent(slot0, slot0_1._map)

		slot0.transform.localPosition = Vector2(663, 50)
		slot0.transform.localScale = Vector3(0.7, 0.7, 0.7)

		pg.ViewUtils.SetSortingOrder(slot0, -1)
		slot0_1:PlaySE()
	end)
	slot0_1.fireworkTimer = Timer.New(function ()
		if slot0_1.requestFirework2 then
			slot0_1._loader:CancelRequest(slot0_1.requestFirework2)

			slot0_1.requestFirework2 = nil
		end

		slot0_1.requestFirework2 = slot0_1._loader:GetPrefab("ui/firework", "", true, function (slot0)
			local slot1
			slot1 = SummerFeastScene.Elements
			tf(slot0):Find("Fire"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[1]].color))
			tf(slot0):Find("Fire/par_small"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[2]].color))
			tf(slot0):Find("Fire/par_small/par_big"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[3]].color))

			setParent(slot0, slot0_1._map)

			slot0.transform.localPosition = Vector2(123, 110)
			slot0.transform.localScale = Vector3(1.2, 1.2, 1.2)
		end)
	end, 2)

	slot0_1.fireworkTimer:Start()

	slot0_1.fireworkTimer2 = Timer.New(function ()
		if slot0_1.requestFirework3 then
			slot0_1._loader:CancelRequest(slot0_1.requestFirework3)

			slot0_1.requestFirework3 = nil
		end

		slot0_1.requestFirework3 = slot0_1._loader:GetPrefab("ui/firework", "", true, function (slot0)
			local slot1
			slot1 = SummerFeastScene.Elements
			tf(slot0):Find("Fire"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[1]].color))
			tf(slot0):Find("Fire/par_small"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[2]].color))
			tf(slot0):Find("Fire/par_small/par_big"):GetComponent("ParticleSystem").main.startColor = slot2_1(SummerFeastScene.TransformColor(slot1[slot1_1[3]].color))

			setParent(slot0, slot0_1._map)

			slot0.transform.localPosition = Vector2(-465, -90)
		end)
	end, 3)

	slot0_1.fireworkTimer2:Start()
end

slot0_0.ClearEffectFirework = function(slot0)
	slot0:StopSE()

	if slot0.requestFirework then
		slot0._loader:CancelRequest(slot0.requestFirework)

		slot0.requestFirework = nil
	end

	if slot0.requestFirework2 then
		slot0._loader:CancelRequest(slot0.requestFirework2)

		slot0.requestFirework2 = nil
	end

	if slot0.requestFirework3 then
		slot0._loader:CancelRequest(slot0.requestFirework3)

		slot0.requestFirework3 = nil
	end

	if slot0.fireworkTimer then
		slot0.fireworkTimer:Stop()

		slot0.fireworkTimer = nil
	end

	if slot0.fireworkTimer2 then
		slot0.fireworkTimer2:Stop()

		slot0.fireworkTimer2 = nil
	end
end

slot0_0.PlaySE = function(slot0_1)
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

slot0_0.StopSE = function(slot0)
	if slot0.SETimer then
		pg.CriMgr.GetInstance():StopSEBattle_V3()
		slot0.SETimer:Stop()

		slot0.SETimer = nil
	end
end

return slot0_0
