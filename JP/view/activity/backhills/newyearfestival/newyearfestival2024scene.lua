local slot0_0
slot0_0 = class("NewYearFestival2024Scene", import("view.activity.BackHills.TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "NewYearFestival2024UI"
end

slot0_0.edge2area = {
	default = "_SDPlace"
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
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestival2024Graph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.newyear2024_backhill_help.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_COOKGAME2_ID)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "nvpudian", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 60)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huimaqiyuan", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 62)
	end)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_nvpudian:Find("Tip"), slot0_0.MiniGameTip())
	setActive(slot0.upper_huimaqiyuan:Find("Tip"), slot0_0.ShrineTip())
end

slot0_0.ShrineTip = function()
	return Shrine2024View.IsNeedShowTipWithoutActivityFinalReward()
end

slot0_0.MiniGameTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_COOKGAME2_ID))
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.MiniGameTip() or slot0_0.ShrineTip()
	end
end

return slot0_0
