local slot0_0
slot0_0 = class("RyzaUrbanAreaScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "RyzaUrbanAreaUI"
end

slot0_0.edge2area = {
	default = "map_middle",
	["2_3"] = "map_front",
	["1_2"] = "map_front",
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
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.RyzaUrbanAreaGraph"))
	slot0.minigameCount = slot0.top:Find("minigame/count")
	slot0.puniAnim = slot0._map:Find("huodongye/puni"):GetComponent("SpineAnimUI")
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
			helps = pg.gametip.ryza_tip_main.tip
		})
	end)
	slot0_1:BindItemActivityShop()
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:BindItemBattle()

	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xiaoyouxi", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 43)
	end)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.RYZA_PT)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huodongye", function ()
		local slot5
		slot5 = slot2_1

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ACTIVITY, {
			id = slot5 and slot2_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "lianjingongfang", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.ATELIER_COMPOSITE)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "weituoban", function ()
		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.RYZA_TASK)
	end)
	slot0_1:UpdateView()
	slot0_1:AutoFitScreen()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot4, slot6, slot7
	slot1 = getProxy(ActivityProxy)
	slot2 = getProxy(ActivityTaskProxy)
	slot3 = nil
	slot4 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_MINIGAME)
	slot3 = slot0_0.IsMiniActNeedTip(slot4 and slot4.id)
	slot6 = setActive

	slot6(slot0.upper_xiaoyouxi:Find("tip"), slot3)

	slot6 = slot4 and getProxy(MiniGameProxy):GetHubByHubId(slot4:getConfig("config_id"))

	setText(slot0.minigameCount, slot6.usedtime .. "/" .. slot6:getConfig("reward_need"))

	slot7 = slot1:getActivityById(ActivityConst.RYZA_PT)

	setActive(slot0.upper_huodongye:Find("tip"), slot7 and slot7:readyToAchieve())
	slot0:UpdatePuniAnim(slot7)
	setActive(slot0.upper_weituoban:Find("tip"), slot2:getActTaskTip(ActivityConst.RYZA_TASK))
end

slot0_0.UpdatePuniAnim = function(slot0, slot1)
	local slot2, slot5
	if not slot1 then
		slot0.puniAnim:SetAction("normal_" .. math.random(9), 0)
	else
		slot2 = slot1:getConfig("config_client").puni_phase
		slot4 = ActivityPtData.New(slot1):GetLevelProgress()
		slot5 = 1

		for slot9, slot10 in ipairs(slot2) do
			if slot10 < slot4 then
				slot5 = slot5 + 1
			end
		end

		if slot5 == #slot2 then
			slot5 = math.random(#slot2)
		end

		slot0.puniAnim:SetAction("normal_" .. slot5, 0)
	end
end

slot0_0.IsShowMainTip = function(slot0)
	return (function ()
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_RYZA)
	end)() or (function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.RYZA_PT))
	end)() or (function ()
		return getProxy(ActivityTaskProxy):getActTaskTip(ActivityConst.RYZA_TASK)
	end)()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
end

return slot0_0
