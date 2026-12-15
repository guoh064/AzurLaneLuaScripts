local slot0_0
slot0_0 = class("SSSSLinkAcademyScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "SSSSLinkAcademyUI"
end

slot0_0.edge2area = {
	default = "map_middle",
	["2_3"] = "map_front",
	["4_5"] = "map_front",
	["2_2"] = "map_front",
	["3_4"] = "map_front"
}

slot0_0.init = function(slot0)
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
		slot0.map_front,
		slot0.map_middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.SSSSLinkAcademyGraph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2_1
	onButton(slot0_1, slot0_1._tf:Find("top/return_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/return_main_btn"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.ssss_main_help.tip
		})
	end)
	slot0_1:BindItemActivityShop()
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:BindItemBattle()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xiaoyouxi", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 55)
	end)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.SSSS_PT)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huodongye", function ()
		local slot5
		slot5 = slot2_1

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
			id = slot5 and slot2_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jinianzhang", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.SSSS_MEDAL_COLLECTION)
	end)
	onButton(slot0_1, slot0_1.upper_huoyuehuodong, function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.MONOPOLY_WORLD)
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot5, slot8
	slot1 = getProxy(ActivityProxy)
	slot2 = nil
	slot3 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)
	slot2 = slot0_0.IsMiniActNeedTip(slot3 and slot3.id)

	setActive(slot0.upper_xiaoyouxi:Find("tip"), slot2)

	slot5 = slot1:getActivityById(ActivityConst.SSSS_PT)

	setActive(slot0.upper_huodongye:Find("tip"), slot5 and slot5:readyToAchieve())

	slot2 = slot0_0.MedalTip()

	setActive(slot0.upper_jinianzhang:Find("tip"), slot2)

	slot8 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY)

	setActive(slot0.upper_huoyuehuodong:Find("tip"), slot8 and slot8:readyToAchieve())
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.IsShowMainTip = function(slot0)
	local slot3, slot1_1
	slot1_1 = getProxy(ActivityProxy)
	slot3 = slot0_0.MedalTip()

	return (function ()
		return Activity.IsActivityReady(slot1_1:getActivityById(ActivityConst.SSSS_PT))
	end)() or slot3() or (function ()
		return Activity.IsActivityReady(slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME))
	end)() or (function ()
		return Activity.IsActivityReady(slot1_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MONOPOLY))
	end)()
end

return slot0_0
