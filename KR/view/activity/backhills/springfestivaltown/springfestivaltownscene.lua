local slot0_0
slot0_0 = class("SpringFestivalTownScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "SpringFestivalTownUI"
end

slot0_0.getBGM = function(slot0)
	return "story-china"
end

slot0_0.HUB_ID = 5
slot0_0.edge2area = {
	default = "_middle",
	["9_9"] = "_bottom",
	["4_4"] = "_front"
}

slot0_0.init = function(slot0_1)
	local slot1, slot5
	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1._closeBtn = slot0_1._tf:Find("top/return_btn")
	slot0_1._homeBtn = slot0_1._tf:Find("top/return_main_btn")
	slot0_1._helpBtn = slot0_1._tf:Find("top/help_btn")
	slot0_1._map = slot0_1._tf:Find("map")

	for slot4 = 0, slot0_1._map.childCount - 1 do
		slot5 = slot0_1._map:GetChild(slot4)
		slot0_1["_" .. go(slot5).name] = slot5
	end

	slot0_1._front = slot0_1._map:Find("top")
	slot0_1._middle = slot0_1._map:Find("middle")
	slot1 = slot0_1._map
	slot0_1._bottom = slot1:Find("bottom")
	slot0_1.containers = {
		slot0_1._front,
		slot0_1._middle,
		slot0_1._bottom
	}
	slot0_1._shipTpl = slot0_1._map:Find("ship")
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.SpringFestivalTownGraph"))
	slot0_1._upper = slot0_1._tf:Find("upper")
	slot0_1.usableTxt = slot0_1.top:Find("usable_count/Text"):GetComponent(typeof(Text))
	slot0_1.diedieleTF = slot0_1.top:Find("diediele_count")
	slot0_1.diedieleTxt = slot0_1.diedieleTF:Find("Text"):GetComponent(typeof(Text))
	slot0_1.effectReq = LoadPrefabRequestPackage.New("ui/map_donghuangchunjie", "map_donghuangchunjie", function (slot0)
		local slot2
		setParent(slot0, slot0_1._map, false)

		slot2 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
			slot8.sortingOrder = slot2 + 1
		end

		slot0_1.mapeffect = slot0
	end):Start()

	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1._map), System.Action_UnityEngine_Color(function (slot0)
		go(slot0_1._map):GetComponent(typeof(Image)).material:SetColor("_Color", slot0)
	end), Color(0, 0, 0, 0), Color(1, 1, 0, 0), 1.5):setLoopPingPong(-1)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot1 = getProxy(MiniGameProxy)

	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1.diedieleTF, function ()
		slot0_1:emit(NewYearFestivalMediator.ON_OPEN_PILE_SIGNED)
	end)
	onButton(slot0_1, slot0_1._homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_chunjie_feast.tip
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "kaihongbao", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SUBLAYER, Context.New({
			mediator = RedPacketMediator,
			viewComponent = RedPacketLayer,
			onRemoved = function ()
				if slot0_1.mapeffect then
					setActive(slot0_1.mapeffect, true)
				end
			end
		}), function ()
			if slot0_1.mapeffect then
				setActive(slot0_1.mapeffect, false)
			end
		end)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "danianshou", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.BEAT_MONSTER_NIAN_2020
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "dafuweng", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.MONOPOLY_2020
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "diediele", function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 9)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "jianzao", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "sishu", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.COLORING)
	end)
	slot0_1:InitFacilityCross(slot0_1._map, slot0_1._upper, "pifushangdian", function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.top)
	slot0_1:InitStudents(ActivityConst.ACTIVITY_478, 3, 5)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot2, slot3, slot4, slot5
	slot1, slot2 = nil
	slot3 = getProxy(ActivityProxy)
	slot4 = getProxy(MiniGameProxy)
	slot2 = slot3:getActivityById(ActivityConst.BEAT_MONSTER_NIAN_2020)

	setActive(slot0._upper:Find("danianshou/tip"), slot2 and slot2:readyToAchieve())

	slot2 = slot3:getActivityById(ActivityConst.MONOPOLY_2020)

	setActive(slot0._upper:Find("dafuweng/tip"), slot2 and slot2:readyToAchieve())
	setActive(slot0._upper:Find("sishu/tip"), getProxy(ColoringProxy):CheckTodayTip())
	setActive(slot0._upper:Find("jianzao/tip"), false)
	setActive(slot0._upper:Find("pifushangdian/tip"), false)
	setActive(slot0._upper:Find("kaihongbao/tip"), RedPacketLayer.isShowRedPoint())

	slot5 = slot4:GetHubByHubId(slot0.HUB_ID)

	setActive(slot0._upper:Find("diediele/tip"), slot5.count > 0)
	slot0:UpdateDieDieleCnt(slot5)
end

slot0_0.UpdateDieDieleCnt = function(slot0, slot1)
	slot0.usableTxt.text = "X" .. slot1.count
	slot0.diedieleTxt.text = slot1.usedtime .. "/" .. slot1:getConfig("reward_need")
end

slot0_0.TryPlayStory = function(slot0)
end

slot0_0.willExit = function(slot0)
	slot0.effectReq:Stop()

	slot0.mapeffect = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)
	slot0:clearStudents()
end

return slot0_0
