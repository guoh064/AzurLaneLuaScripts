local slot0_0
slot0_0 = class("BackHillFifthAnniversaryScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "BackHillFifthAnniversaryUI"
end

slot0_0.edge2area = {
	default = "_sdPlace",
	["6_7"] = "_sdPlace2"
}

slot0_0.init = function(slot0)
	local slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._bg = slot0._tf:Find("BG")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._shipTpl = slot0._tf:Find("ship")
	slot0._sdPlace = slot0._tf:Find("map/SDPlace")
	slot0._sdPlace2 = slot0._tf:Find("map/SDPlace2")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.containers = {
		slot0._sdPlace,
		slot0._sdPlace2
	}
	slot0.usableTxt = slot0.top:Find("UsableCount/Text"):GetComponent(typeof(Text))
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.BackHillFifthAnniversaryGraph"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Invitation"), function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.FIFTH_ANNIVERSARY_INVITATION
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/UsableCount"), function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 40)
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.JIUJIU_DUOMAOMAO_ID)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "youxidian", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 40)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "kafeiting", function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.ACTIVITY_MAID_DAY
		})
	end)
	setActive(slot0_1.map_longpaifangBanner, PLATFORM_CODE == PLATFORM_CH)

	if PLATFORM_CODE == PLATFORM_CH then
		slot2 = function()
			slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SUMMARY)
		end

		onButton(slot0_1, slot0_1.map_longpaifang, slot2, SFX_PANEL)
		onButton(slot0_1, slot0_1.map_longpaifangBanner, slot2, SFX_PANEL)
	end

	slot0_1:BindItemSkinShop()

	slot2 = function()
		local slot0, slot1, slot2
		slot0 = nil
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1)
		slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILD)

		if slot1 and not slot1:isEnd() then
			slot0 = BuildShipScene.PROJECTS.ACTIVITY
		elseif slot2 and not slot2:isEnd() then
			slot0 = ({
				BuildShipScene.PROJECTS.SPECIAL,
				BuildShipScene.PROJECTS.LIGHT,
				BuildShipScene.PROJECTS.HEAVY
			})[slot2:getConfig("config_client").id]
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = slot0
		})
	end

	onButton(slot0_1, slot0_1.map_xianshijianzao, slot2, SFX_PANEL)
	onButton(slot0_1, slot0_1.map_xianshijianzaoBanner, slot2, SFX_PANEL)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot2, slot3
	setActive(slot0.upper_youxidian:Find("Tip"), (function ()
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.JIUJIU_DUOMAOMAO_ID)
	end)())

	slot2 = getProxy(ActivityProxy)
	slot3 = slot2
	slot2 = slot2.getActivityById(slot3, ActivityConst.JIUJIU_DUOMAOMAO_ID)
	slot3 = slot2 and getProxy(MiniGameProxy):GetHubByHubId(slot2:getConfig("config_id"))
	slot0.usableTxt.text = "X" .. (slot3 and slot3.count or 0)

	setActive(slot0.upper_kafeiting:Find("Tip"), (function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_MAID_DAY))
	end)())
	setActive(slot0.map_longpaifangBanner:Find("Tip"), (function ()
		if PLATFORM_CODE ~= PLATFORM_CH then
			return
		end

		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY))
	end)())
end

slot0_0.IsShowMainTip = function(slot0)
	return (function ()
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.JIUJIU_DUOMAOMAO_ID)
	end)() or (function ()
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ACTIVITY_MAID_DAY))
	end)() or (function ()
		if PLATFORM_CODE ~= PLATFORM_CH then
			return
		end

		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SUMMARY))
	end)()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
