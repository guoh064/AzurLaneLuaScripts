local slot0_0, slot1_0
slot0_0 = class("AmusementParkScene2", import("..TemplateMV.BackHillTemplate"))
slot0_0.UIName = "AmusementParkUI2"
slot0_0.edge2area = {
	default = "map_middle"
}
slot0_0.Buildings = {
	[16.0] = "jiujiupubu",
	[15.0] = "huahuashijie",
	[13.0] = "jiujiuchonglang",
	[14.0] = "jiujiutiaoshui"
}
slot1_0 = 23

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
		slot0.map_middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.AmusementParkGraph2"))
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.gameCountTxt = slot0.top:Find("GameCount/text"):GetComponent(typeof(Text))
	slot0.materialTxt = slot0.top:Find("MaterialCount/text"):GetComponent(typeof(Text))

	if PLATFORM_CODE ~= PLATFORM_JP then
		setActive(slot0.upper_jinianchengbao, false)

		GetOrAddComponent(slot0.map_jinianchengbao, typeof(Button)).enabled = false
	end

	slot0:RegisterDataResponse()

	slot0.loader = AutoLoader.New()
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

			slot0.loader:GetSpriteQuiet("ui/AmusementParkUI2_atlas", "entrance_" .. slot6_1 .. slot1, slot0["map_" .. slot6_1])

			slot2 = slot0["upper_" .. slot6_1]

			if not slot2 or IsNil(slot2:Find("Level")) then
				return
			end

			setText(slot2:Find("Level"), "LV." .. slot1)
		end)
	end

	slot2 = {
		"jiujiudalaotuan"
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
			helps = pg.gametip.activity_event_building.tip
		})
	end)

	slot3 = slot0_1.top
	slot5 = "Invitation"

	slot4_1 = function()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.JP_CEREMONY_INVITATION_ID)

		if slot0 and not slot0:isEnd() then
			slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
				id = slot0.id
			})
		end
	end

	onButton(slot0_1, slot3:Find(slot5), slot4_1)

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

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jiujiudalaotuan", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 30)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jinianchengbao", function ()
		slot0_1:emit(AmusementParkMediator.GO_SCENE, SCENE.SUMMARY)
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:UpdateView()
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1

	for slot5, slot6 in pairs(slot0.Buildings) do
		slot0.Respones[slot6] = slot1.data1KeyValueList[2][slot5] or 1
	end

	slot0.Respones.materialCount = slot1.data1KeyValueList[1][next(slot1.data1KeyValueList[1])] or 0

	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot3
	slot1 = nil

	for slot5, slot6 in pairs(slot0.Buildings) do
		slot0.Respones[slot6 .. "Tip"] = slot0:UpdateBuildingTip(slot0.activity, slot5)
	end

	slot3 = getProxy(MiniGameProxy):GetHubByHubId(slot1_0)
	slot0.Respones.jiujiudalaotuanTip = slot3.count > 0

	slot0:UpdateHubData(slot3)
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
