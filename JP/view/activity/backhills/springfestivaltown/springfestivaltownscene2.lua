local slot0_0
slot0_0 = class("SpringFestivalTownScene2", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "SpringFestivalTownUI2"
end

slot0_0.edge2area = {
	default = "map_middle"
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

	slot0._shipTpl = slot0._map:Find("ship")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.containers = {
		slot0.map_middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.SpringFestivalTownGraph2"))
	slot1 = slot0._tf:GetComponentInParent(typeof(UnityEngine.Canvas))
	slot0._bg:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = (slot1 and slot1.sortingOrder or 0) - 2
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
			helps = pg.gametip.help_chunjie2021_feast.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.SPRING_FES_MINIGAME_SECOND)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "damaoxian", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 21)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "chunyouji", function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0 and slot0.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huituriji", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.COLORING)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "dajiulou", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SUBLAYER, Context.New({
			mediator = RedPacketMediator,
			viewComponent = RedPacketLayer
		}))
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "fuzhuang", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jianzao", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			page = 1,
			projectName = BuildShipScene.PROJECTS.LIGHT
		})
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3
	slot1, slot2 = nil
	slot3 = getProxy(ActivityProxy)
	slot4 = getProxy(MiniGameProxy)

	setActive(slot0.upper_huituriji:Find("Tip"), getProxy(ColoringProxy):CheckTodayTip())

	slot1 = RedPacketLayer.isShowRedPoint()

	setActive(slot0.upper_dajiulou:Find("Tip"), slot1)

	slot2 = slot3:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)
	slot1 = slot2 and not slot2:isEnd() and slot2:readyToAchieve()

	setActive(slot0.upper_chunyouji:Find("Tip"), slot1)

	slot2 = slot3:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	setActive(slot0.upper_damaoxian:Find("Tip"), slot2 and not slot2:isEnd() and slot2:readyToAchieve())
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
