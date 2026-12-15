local slot0_0
slot0_0 = class("MusicFestivalScene3", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "MusicFestivalUI3"
end

slot0_0.edge2area = {
	default = "_SDPlace"
}

slot0_0.init = function(slot0)
	local slot1, slot5
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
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

	slot1 = slot0._upper
	slot0._SDPlace = slot1:Find("SDPlace")
	slot0.containers = {
		slot0._SDPlace
	}
	slot0._shipTpl = slot0._map:Find("ship")
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.MusicFestivalGraph3"))
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2_1
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.idol3rd_houshan.tip
		})
	end, SFX_PANEL)

	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_ID_3)

	slot0_1:InitStudents(slot1 and slot1.id, 3, 4)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xiaoyouxi", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 16)
	end)

	slot2_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_PT_ID_3)

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huodongye", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "dalaozhang", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.IDOL_MEDAL_COLLECTION_SCENE3)
	end)
	slot0_1:BindItemActivityShop()
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:BindItemBattle()
	slot0_1:UpdateView()
end

slot0_0.MiniGameTip = function()
	return BackHillTemplate.IsMiniActNeedTip(ActivityConst.MUSIC_FESTIVAL_ID_3)
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.ActivityTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_PT_ID_3))
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.upper_xiaoyouxi:Find("Tip"), slot0_0.MiniGameTip())
	setActive(slot0.upper_dalaozhang:Find("Tip"), slot0_0.MedalTip())
	setActive(slot0.upper_huodongye:Find("Tip"), slot0_0.ActivityTip())
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.MiniGameTip() or slot0_0.MedalTip() or slot0_0.ActivityTip()
	end
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
