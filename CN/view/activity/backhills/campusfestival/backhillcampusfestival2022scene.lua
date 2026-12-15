local slot0_0, slot1_0
slot0_0 = class("BackHillCampusFestival2022Scene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "BackHillCampusFestivalUI"
end

slot0_0.edge2area = {
	default = "_SDPlace"
}
slot0_0.Buildings = {
	[19.0] = "teachingbuilding",
	[20.0] = "astrologerstent",
	[21.0] = "stage",
	[22.0] = "shoppingstreet"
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

	slot0._shipTpl = slot0._tf:Find("ship")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	setActive(slot0.map_Decoration, false)

	slot1 = slot0._map
	slot0._SDPlace = slot1:Find("SDPlace")
	slot0.containers = {
		slot0._SDPlace
	}
	slot0.gameCountTxt = slot0.top:Find("GameCount/Text"):GetComponent(typeof(Text))
	slot0.materialTxt = slot0.top:Find("Material/Text"):GetComponent(typeof(Text))
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.BackHillCampusFestiva2022Graph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot5_1
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.backhill_campusfestival_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Invitation"), function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.INVITATION_JP_FIFTH)

		if slot0 and not slot0:isEnd() then
			slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
				id = slot0.id
			})
		end
	end)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_CAKEMAKING)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)

	slot5_1 = slot0_1._upper

	slot0_1:InitFacilityCross(slot0_1._map, slot5_1, "cakeshop", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 42)
	end)

	for slot5_1, slot6 in pairs(slot0_1.Buildings) do
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, slot6, function ()
			slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, Context.New({
				mediator = BuildingUpgradeMediator,
				viewComponent = BuildingUpgradeLayer,
				data = {
					buildingID = slot5_1
				}
			}))
		end)
	end

	setActive(slot0_1.upper_shujvhuigu, PLATFORM_CODE == PLATFORM_JP)

	if PLATFORM_CODE == PLATFORM_JP then
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "shujvhuigu", function ()
			slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SUMMARY)
		end)
	end

	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:RegisterDataResponse()
	slot0_1:UpdateView()
end

slot0_0.UpdateActivity = function(slot0, slot1)
	if slot1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF then
		slot0:UpdateView()
	end
end

slot1_0 = {
	Vector2(-744, -187.3),
	Vector2(-744, -187.3),
	Vector2(-801.7, -149)
}

slot0_0.RegisterDataResponse = function(slot0_1)
	local slot1, slot2, slot3, slot7, slot8
	slot0_1.Respones = ResponsableTree.CreateShell({})

	slot0_1.Respones:SetRawData("view", slot0_1)

	slot1 = _.values(slot0_1.Buildings)

	for slot5, slot6_1 in ipairs(slot1) do
		local slot7_1
		slot7 = slot0_1.Respones
		slot7_1 = slot7.AddRawListener

		slot7_1(slot7, {
			"view",
			slot6_1
		}, function (slot0, slot1)
			local slot2
			if not slot1 then
				return
			end

			slot0._loader:GetImageSprite("ui/" .. slot0_1:getUIName() .. "_atlas", "entrance_" .. slot6_1 .. slot1, slot0["map_" .. slot6_1], true)

			slot2 = slot0["upper_" .. slot6_1]

			if not slot2 or IsNil(slot2:Find("Lv")) then
				return
			end

			setText(slot2:Find("Lv"), slot1)
		end)
	end

	slot2 = slot0_1.Respones

	slot2:AddRawListener({
		"view",
		"stage"
	}, function (slot0, slot1)
		setAnchoredPosition(slot0.map_stage, slot1_0[slot1])
	end)

	slot2 = {
		"cakeshop",
		"shujvhuigu"
	}

	table.insertto(slot2, slot1)

	for slot6, slot7_1 in ipairs(slot2) do
		slot8 = slot0_1.Respones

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

	slot0_1.Respones.hubData = {}
	slot3 = slot0_1.Respones

	slot3:AddRawListener({
		"view",
		"hubData"
	}, function (slot0, slot1)
		slot0.gameCountTxt.text = "X " .. slot1.count
	end, {
		strict = true
	})

	slot3 = slot0_1.Respones

	slot3:AddRawListener({
		"view",
		"materialCount"
	}, function (slot0, slot1)
		slot0.materialTxt.text = slot1
	end)
end

slot0_0.UpdateView = function(slot0)
	local slot1_1
	slot1_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF)

	for slot5, slot6 in pairs(slot0.Buildings) do
		slot0.Respones[slot6] = slot1_1.data1KeyValueList[2][slot5] or 1
		slot0.Respones[slot6 .. "Tip"] = slot0:UpdateBuildingTip(slot1_1, slot5)
	end

	setActive(slot0.map_Decoration, _.all(_.keys(slot0.Buildings), function (slot0)
		local slot2
		slot2 = pg.activity_event_building[slot0]

		return slot2 and (slot1_1.data1KeyValueList[2][slot0] or 1) >= #slot2.buff
	end))

	slot0.Respones.materialCount = slot1_1.data1KeyValueList[1][next(slot1_1.data1KeyValueList[1])] or 0
	slot0.Respones.cakeshopTip = tobool((function ()
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_CAKEMAKING)
	end)())

	slot0:UpdateHubData(getProxy(MiniGameProxy):GetHubByHubId(getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_CAKEMAKING):getConfig("config_id")))

	slot0.Respones.shujvhuiguTip = tobool((function ()
		if PLATFORM_CODE ~= PLATFORM_JP then
			return
		end

		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY))
	end)())
end

slot0_0.UpdateHubData = function(slot0, slot1)
	slot0.Respones.hubData.count = slot1.count
	slot0.Respones.hubData.usedtime = slot1.usedtime
	slot0.Respones.hubData.id = slot1.id

	slot0.Respones:PropertyChange("hubData")
end

slot0_0.IsShowMainTip = function(slot0)
	return (function ()
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_CAKEMAKING)
	end)() or (function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF))
	end)() or (function ()
		if PLATFORM_CODE ~= PLATFORM_JP then
			return
		end

		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY))
	end)()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
