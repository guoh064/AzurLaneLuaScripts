local slot0_0
slot0_0 = class("DOALinkIslandReScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "DOALinkIslandReUI"
end

slot0_0.edge2area = {
	default = "map_middle",
	["2_2"] = "map_bridge"
}

slot0_0.init = function(slot0)
	local slot1, slot2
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
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.DOAIslandGraph"))
	slot1 = slot0._tf
	slot2 = slot1
	slot1 = slot1.GetComponentInParent(slot2, typeof(UnityEngine.Canvas))
	slot2 = slot1 and slot1.sortingOrder
	slot0._map:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = slot2 - 3
	slot0.map_tebiezuozhan:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = slot2 - 1
	slot0.map_bridge:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = slot2 - 1

	pg.ViewUtils.SetSortingOrder(slot0._map:Find("DOAhoushan_hailang"), slot2 - 2)

	slot0.mgProxy = getProxy(MiniGameProxy)
	slot0.loader = AutoLoader.New()
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1, slot2_1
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
			helps = pg.gametip.doa_main.tip
		})
	end)
	slot0_1:InitStudents(ActivityConst.MINIGAME_VOLLEYBALL, 2, 3)

	slot1_1 = slot0_1:GetDOA2MiniGameId(ActivityConst.MINIGAME_VOLLEYBALL)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "shatanpaiqiu", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot1_1)
	end)

	slot2_1 = slot0_1:GetDOA2MiniGameId(ActivityConst.MINIGAME_PENGPENGDONG)

	onButton(slot0_1, slot0_1._upper:Find("pengpengdong"), function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot2_1)
	end, SFX_PANEL)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "daoyvjianshe", function ()
		slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.DOA_PT_ID
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "bujishangdian", function ()
		slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.SHOP, {
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huanzhuangshangdian", function ()
		slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xianshijianzao", function ()
		slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jinianzhang", function ()
		slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.DOA2_MEDAL_COLLECTION_SCENE)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "tebiezuozhan", function ()
		local slot1, slot2, slot3
		slot1 = getProxy(ChapterProxy)
		slot2, slot3 = slot1:getLastMapForActivity(pg.activity_template[ActivityConst.DOA_PT_ID].config_client.fightLinkActID)

		if not slot2 or not slot1:getMapById(slot2):isUnlock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			slot0_1:emit(DOALinkIslandReMediator.GO_SCENE, SCENE.LEVEL, {
				chapterId = slot3,
				mapIdx = slot2
			})
		end
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = getProxy(ActivityProxy)
	slot2 = nil

	setActive(slot0.upper_shatanpaiqiu:Find("tip"), slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_VOLLEYBALL))
	setActive(slot0.upper_pengpengdong:Find("tip"), slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_PENGPENGDONG))

	slot3 = slot1:getActivityById(ActivityConst.MINIGAME_VOLLEYBALL)

	assert(slot3)

	slot4 = getProxy(MiniGameProxy):GetHubByHubId(slot3:getConfig("config_id"))

	assert(slot4)
	slot0.loader:GetSpriteQuiet("ui/DOALinkIslandUI_atlas", tostring(slot4.usedtime or 0), slot0.map_shatanpaiqiu:Find("Digit"), true)

	slot5 = slot1:getActivityById(ActivityConst.DOA_PT_ID)

	assert(slot5)
	setActive(slot0.upper_daoyvjianshe:Find("tip"), slot5 and slot5:readyToAchieve())
	setActive(slot0.upper_jinianzhang:Find("tip"), slot0_0.MedalTip())
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		local slot2_1
		slot2_1 = getProxy(ActivityProxy)

		return (function ()
			local slot0, slot1
			slot0 = slot2_1
			slot1 = slot0
			slot0 = slot0.getActivityById(slot1, ActivityConst.DOA_PT_ID)

			return slot0 and not slot0:isEnd() and slot0:readyToAchieve()
		end)() or slot0_0.MedalTip() or (function ()
			return slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_VOLLEYBALL)
		end)() or (function ()
			return slot0_0.IsMiniActNeedTip(ActivityConst.MINIGAME_PENGPENGDONG)
		end)()
	end
end

slot0_0.GetDOA2MiniGameId = function(slot0, slot1)
	local slot2, slot8, slot9
	slot2 = pg.activity_template[slot1]

	if not slot2 then
		error("未找到对应DOA活动ID")

		return nil
	end

	slot3 = slot2.config_id

	for slot7 = #pg.mini_game.all, 1, -1 do
		slot8 = pg.mini_game.all[slot7]
		slot9 = pg.mini_game[slot8]

		if slot9 and slot9.hub_id == slot3 then
			return slot8
		end
	end

	error("未找到对应DOA活动的miniGameID")

	return nil
end

return slot0_0
