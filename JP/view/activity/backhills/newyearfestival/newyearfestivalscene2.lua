local slot0_0
slot0_0 = class("NewYearFestivalScene2", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "NewyearFestivalUI2"
end

slot0_0.edge2area = {
	default = "map_middle",
	["3_4"] = "map_bottom",
	["5_6"] = "map_bottom"
}

slot0_0.init = function(slot0)
	local slot1, slot2, slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._shipTpl = slot0._map:Find("ship")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.containers = {
		slot0.map_middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestivalGraph2"))
	slot1 = slot0._tf:GetComponentInParent(typeof(UnityEngine.Canvas))
	slot2 = slot1 and slot1.sortingOrder
	slot2 = slot2 or 0
	slot0._map:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = slot2 - 2

	pg.ViewUtils.SetSortingOrder(slot0._map:Find("xuehezhan_snow01"), slot2 - 1)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf:Find("top/back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2021_feast.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.NEWYEAR_SNACKSTREET_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "daxuezhang", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 18)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xiaochijie", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 19)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "qiaozhong", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 20)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "fuzhuangdian", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "mofang", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_daxuezhang:Find("Tip"), slot0_0.IsMiniActNeedTip(ActivityConst.NEWYEAR_SNOWBALL_FIGHT))
	setActive(slot0.upper_xiaochijie:Find("Tip"), NewYearSnackPage.IsTip())
	setActive(slot0.upper_qiaozhong:Find("Tip"), NewYearShrineView.IsNeedShowTipWithoutActivityFinalReward())
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
