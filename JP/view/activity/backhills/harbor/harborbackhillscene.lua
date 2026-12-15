local slot0_0
slot0_0 = class("HarborBackHillScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "HarborBackHillUI"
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
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.HarborBackHillGraph"))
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
			helps = pg.gametip.harbor_backhill_help.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_PIRATE_ID)

	slot0_1:InitStudents(slot1 and slot1.id, 2, 3)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xuanshangban", function ()
		if slot0_0.XuanShangBanFirstTip() then
			PlayerPrefs.SetInt("FIRST_INTO_ACT_" .. ActivityConst.PIRATE_MEDAL_ACT_ID .. "_" .. getProxy(PlayerProxy):getData().id, 1)
		end

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.TEMPESTA_MEDAL_COLLECTION)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "mimichuanchang", function ()
		if slot0_1:IsMiniGameEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.SECRET_SHIPYARD)
	end)
	slot0_1:BindItemActivityShop()
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huanzhuangshangdian", function ()
		if slot0_1:IsMiniGameEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xianshijianzao", function ()
		local slot0, slot1, slot2
		if slot0_1:IsMiniGameEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("challenge_end_tip"))

			return
		end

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

		slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.GETBOAT, ctx or {
			page = BuildShipScene.PAGE_BUILD,
			projectName = slot0
		})
	end)
	slot0_1:UpdateView()
end

slot0_0.XuanShangBanFirstTip = function()
	return PlayerPrefs.GetInt("FIRST_INTO_ACT_" .. ActivityConst.PIRATE_MEDAL_ACT_ID .. "_" .. getProxy(PlayerProxy):getData().id) == 0
end

slot0_0.XuanShangBanTip = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.PIRATE_MEDAL_ACT_ID)

	return slot0_0.XuanShangBanFirstTip() or Activity.IsActivityReady(slot0)
end

slot0_0.IsFinishAllActTask = function()
	local slot1, slot0_1
	slot0_1 = getProxy(TaskProxy)
	slot1 = pg.activity_template[ActivityConst.BOAT_QIAN_SHAO_ZHAN].config_data

	return underscore.all(slot1[#slot1], function (slot0)
		return slot0_1:getFinishTaskById(slot0)
	end)
end

slot0_0.MiMiChuanChangTip = function()
	if not slot0_0.IsFinishAllActTask() then
		return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.BOAT_QIAN_SHAO_ZHAN))
	else
		return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MINIGAME_PIRATE_ID)
	end
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_mimichuanchang:Find("Tip"), slot0_0.MiMiChuanChangTip())
	setActive(slot0.upper_xuanshangban:Find("Tip"), slot0_0.XuanShangBanTip())
end

slot0_0.IsMiniGameEnd = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MINIGAME_PIRATE_ID)

	return not slot1 or slot1:isEnd()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.XuanShangBanTip() or slot0_0.MiMiChuanChangTip()
	else
		return slot0_0.XuanShangBanTip()
	end
end

return slot0_0
