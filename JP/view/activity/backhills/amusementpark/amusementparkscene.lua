local slot0_0
slot0_0 = class("AmusementParkScene", import("..TemplateMV.BackHillTemplate"))
slot0_0.UIName = "AmusementParkUI"
slot0_0.edge2area = {
	default = "map_middle",
	["1_1"] = "map_top"
}
slot0_0.Buildings = {
	[9.0] = "xuanzhuanmuma",
	[10.0] = "guoshanche",
	[12.0] = "haidaochuan",
	[11.0] = "tiaolouji"
}

slot0_0.init = function(slot0)
	slot0.top = slot0._tf:Find("Top")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot1 = slot0._map
	slot0._shipTpl = slot1:Find("ship")
	slot0.containers = {
		slot0.map_middle,
		slot0.map_top
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.AmusementParkGraph"))
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.gameCountTxt = slot0.top:Find("GameCount/text"):GetComponent(typeof(Text))
	slot0.materialTxt = slot0.top:Find("MaterialCount/text"):GetComponent(typeof(Text))

	setActive(slot0.map_huiyichengbao, PLATFORM_CODE == PLATFORM_CH)
	setActive(slot0.upper_huiyichengbao, PLATFORM_CODE == PLATFORM_CH)
	slot0:RegisterDataResponse()

	slot0.loader = AutoLoader.New()
end

slot0_0.RegisterDataResponse = function(slot0)
	local slot3, slot7, slot8
	slot0.Respones = ResponsableTree.CreateShell({})

	slot0.Respones:SetRawData("view", slot0)

	for slot5, slot6_1 in ipairs({
		"guoshanche",
		"haidaochuan",
		"xuanzhuanmuma",
		"tiaolouji"
	}) do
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

			slot0.loader:GetSpriteQuiet("ui/AmusementParkUI_atlas", "entrance_" .. slot6_1 .. slot1, slot0["map_" .. slot6_1])

			slot2 = slot0["upper_" .. slot6_1]

			if not slot2 or IsNil(slot2:Find("Level")) then
				return
			end

			setText(slot2:Find("Level"), "LV." .. slot1)
		end)
	end

	for slot6, slot7_1 in ipairs({
		"guoshanche",
		"haidaochuan",
		"xuanzhuanmuma",
		"tiaolouji",
		"dangaobaoweizhan",
		"jiujiuduihuanwu"
	}) do
		slot8 = slot0.Respones

		slot8:AddRawListener({
			"view",
			slot7_1 .. "Tip"
		}, function (slot0, slot1)
			local slot2
			slot2 = slot0["upper_" .. slot7_1]

			if not slot2 or IsNil(slot2:Find("Tip")) then
				return
			end

			setActive(slot2:Find("Tip"), slot1)
		end)
	end

	slot0.Respones.hubData = {}
	slot3 = slot0.Respones

	slot3:AddRawListener({
		"view",
		"hubData"
	}, function (slot0, slot1)
		slot0.gameCountTxt.text = "X" .. slot1.count
	end, {
		strict = true
	})

	slot3 = slot0.Respones

	slot3:AddRawListener({
		"view",
		"materialCount"
	}, function (slot0, slot1)
		slot0.materialTxt.text = slot1
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("Back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.amusementpark_help.tip
		})
	end)

	slot3 = slot0_1.top

	onButton(slot0_1, slot3:Find("Invitation"), function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_CLIENT_DISPLAY)

		if slot0 and not slot0:isEnd() then
			slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
				id = slot0.id
			})
		end
	end)

	slot4_1 = slot0_1._upper
	slot5 = "jiujiuduihuanwu"

	slot0_1:InitFacilityCross(slot0_1._map, slot4_1, slot5, function ()
		slot0_1:emit(AmusementParkMediator.GO_SUBLAYER, Context.New({
			mediator = AmusementParkShopMediator,
			viewComponent = AmusementParkShopPage
		}))
	end)

	for slot4_1, slot5 in pairs(slot0_1.Buildings) do
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, slot5, function ()
			slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, Context.New({
				mediator = BuildingUpgradeMediator,
				viewComponent = BuildingUpgradeLayer,
				data = {
					buildingID = slot4_1
				}
			}))
		end)
	end

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "dangaobaoweizhan", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 23)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huiyichengbao", function ()
		slot0_1:emit(AmusementParkMediator.GO_SCENE, SCENE.SUMMARY)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xianshijianzao", function ()
		slot0_1:emit(AmusementParkMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huanzhuangshandian", function ()
		slot0_1:emit(AmusementParkMediator.GO_SCENE, SCENE.SKINSHOP)
	end)

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:UpdateView()
	slot0_1.loader:LoadPrefab("ui/houshan_caidai", "", function (slot0)
		setParent(slot0, slot0_1._map)
	end)
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.Respones.xuanzhuanmuma = slot1.data1KeyValueList[2][9] or 1
	slot0.Respones.guoshanche = slot1.data1KeyValueList[2][10] or 1
	slot0.Respones.tiaolouji = slot1.data1KeyValueList[2][11] or 1
	slot0.Respones.haidaochuan = slot1.data1KeyValueList[2][12] or 1
	slot0.Respones.materialCount = slot1.data1KeyValueList[1][next(slot1.data1KeyValueList[1])] or 0

	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot2, slot5
	slot1 = nil
	slot2 = getProxy(ActivityProxy)
	slot0.Respones.xuanzhuanmumaTip = slot0:UpdateBuildingTip(slot0.activity, 9)
	slot0.Respones.guoshancheTip = slot0:UpdateBuildingTip(slot0.activity, 10)
	slot0.Respones.tiaoloujiTip = slot0:UpdateBuildingTip(slot0.activity, 11)
	slot0.Respones.haidaochuanTip = slot0:UpdateBuildingTip(slot0.activity, 12)
	slot5 = getProxy(MiniGameProxy):GetHubByHubId(slot2:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME):getConfig("config_id"))
	slot0.Respones.dangaobaoweizhanTip = slot5.count > 0

	slot0:UpdateHubData(slot5)

	slot0.Respones.jiujiuduihuanwuTip = AmusementParkShopPage.GetActivityShopTip()
end

slot0_0.UpdateHubData = function(slot0, slot1)
	slot0.Respones.hubData.count = slot1.count
	slot0.Respones.hubData.usedtime = slot1.usedtime
	slot0.Respones.hubData.id = slot1.id

	slot0.Respones:PropertyChange("hubData")
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
