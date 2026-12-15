local slot0_0
slot0_0 = class("NewYearFestival2023Scene", import("..TemplateMV.BackHillTemplate"))
slot0_0.edge2area = {
	default = "map_middle",
	["4_4"] = "map_bottom"
}

slot0_0.getUIName = function(slot0)
	return "NewYearFestival2023UI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1._map = slot0_1._tf:Find("map")

	for slot4 = 0, slot0_1._map.childCount - 1 do
		slot5 = slot0_1._map:GetChild(slot4)
		slot0_1["map_" .. go(slot5).name] = slot5
	end

	slot1 = slot0_1._map
	slot0_1._shipTpl = slot1:Find("ship")
	slot0_1.containers = {
		slot0_1.map_middle
	}
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestival2023Graph"))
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

	pg.ViewUtils.SetSortingOrder(slot0_1._map:GetChild(slot0_1._map.childCount - 1), 1)

	slot0_1.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.top:Find("Back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1.top:Find("Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1.top:Find("Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.resorts_help.tip
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "hotspring", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.HOTSPRING)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "duihuanwu", function ()
		local slot0
		slot0 = Context.New()

		SCENE.SetSceneInfo(slot0, SCENE.HOTSPRING_SHOP)
		slot0_1:emit(BackHillMediatorTemplate.GO_SUBLAYER, slot0)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "firework", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 44)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "shrine", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 45)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "fudai", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.HOTSPRING_REDPACKET)
	end)
	slot0_1:BindItemBuildShip()
	slot0_1:BindItemSkinShop()
	slot0_1:InitStudents(ActivityConst.MINIGAME_FIREWORK_VS_SAIREN, 3, 4)
	slot0_1:UpdateView()
end

slot0_0.UpdateActivity = function(slot0, slot1)
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	_.each(slot0.tipTfs, function (slot0)
		setActive(slot0.trans, tobool(switch(slot0.name, {
			fudai = function ()
				return BeachPacketLayer.isShowRedPoint()
			end,
			hotspring = function ()
				return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING))
			end,
			shrine = function ()
				return Shrine2023View.IsNeedShowTipWithoutActivityFinalReward()
			end,
			duihuanwu = function ()
				return AmusementParkShopPage.GetActivityShopTip()
			end,
			firework = function ()
				return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_FIREWORK_VS_SAIREN)
			end
		}, function ()
			return false
		end)))
	end)
end

slot0_0.IsShowMainTip = function(slot0)
	return _.any(_.values({
		fudai = function ()
			return BeachPacketLayer.isShowRedPoint()
		end,
		hotspring = function ()
			return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING))
		end,
		shrine = function ()
			return Shrine2023View.IsNeedShowTipWithoutActivityFinalReward()
		end,
		duihuanwu = function ()
			return AmusementParkShopPage.GetActivityShopTip()
		end,
		firework = function ()
			return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_FIREWORK_VS_SAIREN)
		end
	}), function (slot0)
		return slot0()
	end)
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
