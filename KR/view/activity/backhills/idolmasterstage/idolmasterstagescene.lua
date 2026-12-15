local slot0_0
slot0_0 = class("IdolMasterStageScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "IdolMasterStageUI"
end

slot0_0.edge2area = {
	default = "map_middle"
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
		slot0.map_middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.IdolMasterStageGraph"))
	slot0.loader = AutoLoader.New()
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
			helps = pg.gametip.idolmaster_main.tip
		})
	end)

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jiujiuwoshouhui", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 24)
	end)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.IDOL_MASTER_PT_ID)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "leijijiangli", function ()
		local slot5
		slot5 = slot2_1

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
			id = slot5 and slot2_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jinianzhang", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.IDOLMASTER_MEDAL_COLLECTION_SCENE)
	end)
	slot0_1:BindItemActivityShop()
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:BindItemBattle()
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot7
	slot1 = getProxy(ActivityProxy)
	slot2 = nil
	slot3 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)
	slot5 = MiniGameProxy
	slot4 = getProxy(slot5)
	slot5 = slot3 and slot4:GetHubByHubId(slot3:getConfig("config_id"))
	slot2 = slot5 and slot5.count > 0
	slot2 = slot2 or slot5:getConfig("reward_need") <= slot5.usedtime and slot5.ultimate == 0

	setActive(slot0.upper_jiujiuwoshouhui:Find("tip"), slot2)

	slot7 = slot1:getActivityById(ActivityConst.IDOL_MASTER_PT_ID)

	setActive(slot0.upper_leijijiangli:Find("tip"), slot7 and slot7:readyToAchieve())
	setActive(slot0.upper_jinianzhang:Find("tip"), slot0_0.MedalTip())
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
