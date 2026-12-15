local slot0_0
slot0_0 = class("MusicFestivalScene2", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "MusicFestivalUI2"
end

slot0_0.edge2area = {
	default = "_middle"
}

slot0_0.init = function(slot0)
	local slot1
	slot0.top = slot0._tf:Find("top")
	slot0._map = slot0._tf:Find("map")

	for slot4 = 0, slot0._map.childCount - 1 do
		slot5 = slot0._map:GetChild(slot4)
		slot0["map_" .. go(slot5).name] = slot5
	end

	slot0._stageShip = slot0._map:Find("stageship")
	slot0._shipTpl = slot0._map:Find("ship")
	slot0._upper = slot0._tf:Find("upper")

	for slot4 = 0, slot0._upper.childCount - 1 do
		slot5 = slot0._upper:GetChild(slot4)
		slot0["upper_" .. go(slot5).name] = slot5
	end

	slot0.modelTip = slot0.upper_model:Find("tip")

	setActive(slot0.modelTip, false)

	slot0._middle = slot0._map:Find("middle")
	slot0.containers = {
		slot0._middle
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.MusicFestivalGraph2"))
	slot1 = slot0._tf:GetComponentInParent(typeof(UnityEngine.Canvas))
	slot0._map:GetComponent(typeof(UnityEngine.Canvas)).sortingOrder = (slot1 and slot1.sortingOrder) - 2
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
			helps = pg.gametip.music_main.tip
		})
	end)

	slot1_1 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_ID_2)

	slot0_1:InitStudents(slot1_1 and slot1_1.id, 3, 4)
	onButton(slot0_1, slot0_1.upper_model, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot1_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jichangwutai", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 16)
	end)

	slot2_1 = getProxy(ActivityProxy)
	slot2_1 = slot2_1:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_PT_BUFF,
		ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
	})[1]

	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "leijipt", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot2_1.id
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "bujishangdian", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.SHOP, {
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "huangzhuangshangdian", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "xianshijianzao", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jinianzhang", function ()
		slot0_1:emit(MusicFestivalMediator.GO_SUBLAYER, Context.New({
			mediator = IdolMedalCollectionMediator,
			viewComponent = IdolMedalCollectionView2
		}))
	end)
	slot0_1:BindItemBattle()
	slot0_1:updateStageShip()
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot5
	slot1 = getProxy(ActivityProxy)
	slot2 = nil
	slot5 = getProxy(MiniGameProxy):GetHubByHubId(slot1:getActivityById(ActivityConst.MUSIC_FESTIVAL_ID_2):getConfig("config_id"))

	setActive(slot0.upper_jichangwutai:Find("tip"), slot5.count > 0)
	setActive(slot0.modelTip, slot5:getConfig("reward_need") <= slot5.usedtime and slot5.ultimate == 0)
	setActive(slot0.upper_leijipt:Find("tip"), slot1:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_PT_BUFF,
		ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
	})[1]:readyToAchieve())
	setActive(slot0.upper_jinianzhang:Find("tip"), slot0_0.MedalTip())
end

slot0_0.getStageShip = function(slot0)
	local slot2, slot3, slot4
	slot1 = getProxy(ActivityProxy)
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_ID_2)

	if not slot2 then
		return
	end

	slot3 = slot2:getConfig("config_client")
	slot4 = slot3 and slot3.stage_on_ship

	if slot4 then
		return slot4[math.random(1, #slot4)], slot4.action[1]
	end
end

slot0_0.updateStageShip = function(slot0_1)
	local slot1, slot3, slot6, slot2_1
	slot1, slot2_1 = slot0_1:getStageShip()

	if not slot1 then
		return
	end

	slot3 = slot0_1._loader

	slot3:RemoveInst(slot0_1._stageShip)

	slot3 = slot0_1._loader
	slot6 = slot0_1._loader

	slot3:RegisterInst(slot0_1._stageShip, slot6:GetSpine(slot1, function (slot0)
		slot0:SetLocalScale(Vector3(0.63, 0.63, 1))
		slot0:SetLocalPosition(Vector3.zero)
		slot0:SetParent(slot0_1._stageShip)
		slot0:SetSiblingIndex(1)
		setActive(slot0_1._stageShip, true)
		slot0:SetAction(slot2_1, 0)
	end))
end

slot0_0.getStudents = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8
	slot3 = {}
	slot5 = getProxy(ActivityProxy):getActivityById(slot0)

	if not slot5 then
		return slot3
	end

	slot6 = slot5:getConfig("config_client")
	slot6 = slot6 and slot6.stage_off_ship

	if slot6 then
		slot6 = Clone(slot6)
		slot7 = math.random(slot1, slot2)
		slot8 = #slot6

		while slot7 > 0 and slot8 > 0 do
			slot9 = math.random(1, slot8)

			table.insert(slot3, slot6[slot9])

			slot6[slot9] = slot6[slot8]
			slot8 = slot8 - 1
			slot7 = slot7 - 1
		end
	end

	return slot3
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.IsShowMainTip = function(slot0)
	local slot1_1, slot2_1
	slot1_1 = getProxy(ActivityProxy)
	slot2_1 = slot1_1:getActivityById(ActivityConst.MUSIC_FESTIVAL_ID_2)

	assert(slot2_1)

	return (function ()
		local slot0, slot1
		slot0 = slot1_1
		slot1 = slot0
		slot0 = slot0.getActivitiesByTypes(slot1, {
			ActivityConst.ACTIVITY_TYPE_PT_BUFF,
			ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
		})[1]

		return slot0 and not slot0:isEnd() and slot0:readyToAchieve()
	end)() or slot0_0.MedalTip() or (function ()
		local slot0
		slot0 = getProxy(MiniGameProxy):GetHubByHubId(slot2_1:getConfig("config_id"))

		return slot0:getConfig("reward_need") <= slot0.usedtime and slot0.ultimate == 0
	end)() or (function ()
		return getProxy(MiniGameProxy):GetHubByHubId(slot2_1:getConfig("config_id")).count > 0
	end)()
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

return slot0_0
