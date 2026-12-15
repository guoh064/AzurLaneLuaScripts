local slot0_0
slot0_0 = class("AnniversaryIsland2023Scene", import("view.activity.BackHills.TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "AnniversaryIsland2023UI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, "ui/" .. slot0:getUIName() .. "_level" .. slot0:CalculateSceneLevel())

	return slot1
end

slot0_0.edge2area = {
	default = "_SDPlace"
}
slot0_0.Buildings = {
	[24.0] = "craft",
	[25.0] = "adventure",
	[26.0] = "dining",
	[23.0] = "living"
}

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.loader = AutoLoader.New()
end

slot0_0.preload = function(slot0, slot1)
	slot0.loader:LoadBundle("ui/" .. slot0:getUIName() .. "_level" .. slot0:CalculateSceneLevel(), slot1)
end

slot0_0.init = function(slot0)
	slot0.top = slot0._tf:Find("top")
	slot0._bg = slot0._tf:Find("BG")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._upper = slot0._tf:Find("upper")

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
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.AnniversaryIsland2023Graph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot8, slot5_1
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
			helps = pg.gametip.haidaojudian_help.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)
	slot5_1 = 3

	slot0_1:InitStudents(slot1 and slot1.id, slot5_1, 4)

	for slot5_1, slot6 in pairs(slot0_1.Buildings) do
		slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, slot6, function ()
			slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, Context.New({
				mediator = AnniversaryIslandBuildingUpgrade2023WindowMediator,
				viewComponent = AnniversaryIslandBuildingUpgrade2023Window,
				data = {
					buildingID = slot5_1
				}
			}))
		end)

		slot8 = slot0_1._map

		eachChild(slot8:Find(slot6), function (slot0)
			GetComponent(slot0, typeof(Image)).alphaHitTestMinimumThreshold = 0.5

			setActive(slot0, false)
		end)
	end

	eachChild(slot0_1._map:Find("xianshijianzao"), function (slot0)
		GetComponent(slot0, typeof(Image)).alphaHitTestMinimumThreshold = 0.5
	end)
	eachChild(slot0_1._map:Find("huanzhuangshangdian"), function (slot0)
		GetComponent(slot0, typeof(Image)).alphaHitTestMinimumThreshold = 0.5
	end)
	eachChild(slot0_1._map:Find("taskboard"), function (slot0)
		GetComponent(slot0, typeof(Image)).alphaHitTestMinimumThreshold = 0.5
	end)

	GetComponent(slot0_1._map:Find("bigmap"), typeof(Image)).alphaHitTestMinimumThreshold = 0.5

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "craft", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ANNIVERSARY_ISLAND_WORKBENCH)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "taskboard", function ()
		local slot0
		slot0 = Context.New()

		SCENE.SetSceneInfo(slot0, SCENE.ISLAND_TASK)
		slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, slot0)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "bigmap", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ANNIVERSARY_ISLAND_SEA, {
			checkMain = true
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "giftmake", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.SCULPTURE)
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:RegisterDataResponse()
	slot0_1:UpdateView()
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0:UpdateView()
end

slot0_0.RegisterDataResponse = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot7, slot8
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
			local slot2, slot3
			if not slot1 then
				return
			end

			setActive(slot0["map_" .. slot6_1]:Find(tostring(slot1)), true)

			if slot1 - 1 > 0 then
				setActive(slot0["map_" .. slot6_1]:Find(tostring(slot1 - 1)), false)
			end

			slot2 = slot0["map_" .. slot6_1]:Find(tostring(slot1))

			slot0.loader:GetSpriteQuiet("ui/" .. slot0_1:getUIName() .. "_atlas", slot6_1 .. "_" .. slot1, slot2, true)

			GetComponent(slot0["map_" .. slot6_1], typeof(Button)).targetGraphic = GetComponent(slot2, typeof(Image))
			slot3 = slot0["upper_" .. slot6_1]

			if not slot3 or IsNil(slot3:Find("Level")) then
				return
			end

			slot0.loader:GetSpriteQuiet("ui/" .. slot0_1:getUIName() .. "_atlas", tostring(slot1), slot3:Find("Level"), true)
		end)
	end

	slot2 = slot0_1.Respones

	slot2:AddRawListener(_.values(slot0_1.Buildings), function (...)
		local slot0, slot1
		slot0 = 0
		slot1 = {
			...
		}

		for slot5 = 1, table.getCount(slot0_1.Buildings) do
			slot0 = slot0 + (slot1[slot5] or 1)
		end

		slot0_1.Respones.sceneLevel = math.floor(slot0 / 4)
	end)

	slot2 = slot0_1.Respones
	slot6 = {
		useOldRef = true
	}

	slot2:AddRawListener({
		"sceneLevel",
		"view"
	}, function (slot0, slot1, slot2_2, slot3)
		local slot6, slot4_2, slot5_2
		slot4_2 = slot1[1]
		slot5_2 = slot1[2]

		slot6 = function(slot0)
			local slot2
			setActive(slot5_2["map_" .. slot0]:Find(tostring(slot4_2)), true)

			if slot2_2[1] then
				setActive(slot5_2["map_" .. slot0]:Find(tostring(slot2_2[1])), false)
			end

			slot2 = slot5_2["map_" .. slot0]:Find(tostring(slot4_2))

			slot5_2.loader:GetSpriteQuiet("ui/" .. slot0_1:getUIName() .. "_level" .. slot4_2, ({
				xianshijianzao = "buildship",
				huanzhuangshangdian = "skinshop",
				taskboard = "taskboard"
			})[slot0], slot2, true)

			GetComponent(slot5_2["map_" .. slot0], typeof(Button)).targetGraphic = GetComponent(slot2, typeof(Image))
		end

		slot6("xianshijianzao")
		slot6("huanzhuangshangdian")
		slot6("taskboard")
		slot5_2.loader:GetSpriteQuiet("ui/" .. slot0_1:getUIName() .. "_atlas", "title_" .. slot4_2, slot5_2._tf:Find("top/Title/Number"), true)
		slot5_2.loader:GetSpriteQuiet("ui/" .. slot0_1:getUIName() .. "_level" .. slot4_2, "bg", slot5_2._tf:Find("map"))
	end, slot6)

	slot2 = {
		"taskboard",
		"bigmap",
		"giftmake"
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

slot0_0.PlayStory = function()
	local slot0, slot1_1
	slot0 = getProxy(ActivityProxy)
	slot0 = slot0:getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)
	slot1_1 = slot0:GetTotalBuildingLevel()

	table.SerialIpairsAsync({
		false,
		slot0:getConfig("config_client").lv2Story,
		slot0:getConfig("config_client").lv3Story,
		slot0:getConfig("config_client").lv4Story
	}, function (slot0, slot1, slot2)
		if slot0 <= slot1_1 and slot1 then
			pg.NewStoryMgr.GetInstance():Play(slot1, slot2)
		else
			slot2()
		end
	end)
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2
	AnniversaryIsland2023Scene.PlayStory()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)

	for slot5, slot6 in pairs(slot0.Buildings) do
		slot0.Respones[slot6] = slot1.data1KeyValueList[2][slot5] or 1
		slot0.Respones[slot6 .. "Tip"] = slot0:UpdateBuildingTip(slot1, slot5)
	end

	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORKBENCH)
	slot0.Respones.craftTip = slot0.Respones.craftTip or slot2:HasAvaliableFormula() and getProxy(SettingsProxy):IsTipWorkbenchDaily()
	slot0.Respones.bigmapTip = tobool((function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND))
	end)())
	slot0.Respones.taskboardTip = tobool((function ()
		return getProxy(ActivityTaskProxy):getActTaskTip(ActivityConst.ISLAND_TASK_ID)
	end)())
	slot0.Respones.giftmakeTip = tobool((function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SCULPTURE))
	end)())
end

slot0_0.CalculateSceneLevel = function(slot0)
	return getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2):GetTotalBuildingLevel()
end

slot0_0.UpdateBuildingTip = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0.super.UpdateBuildingTip(slot0, slot1, slot2)

	if slot3 then
		slot3 = slot3 and (slot1.data1KeyValueList[2][slot2] or 1) <= slot1:GetTotalBuildingLevel()
	end

	return slot3
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return (function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ISLAND))
		end)() or (function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)

			for slot4, slot5 in ipairs(slot0:GetBuildingIds()) do
				if AnniversaryIsland2023Scene.UpdateBuildingTip(nil, slot0, slot5) then
					return true
				end
			end

			if getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORKBENCH):HasAvaliableFormula() and getProxy(SettingsProxy):IsTipWorkbenchDaily() then
				return true
			end
		end)() or (function ()
			return getProxy(ActivityTaskProxy):getActTaskTip(ActivityConst.ISLAND_TASK_ID)
		end)() or (function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SCULPTURE))
		end)()
	end
end

return slot0_0
