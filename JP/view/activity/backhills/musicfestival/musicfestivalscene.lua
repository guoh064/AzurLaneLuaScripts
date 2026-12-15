local slot0_0
slot0_0 = class("MusicFestivalScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MusicFestivalUI"
end

slot0_0.HUB_ID = 2

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1._closeBtn = slot0_1._tf:Find("top/back")
	slot0_1._helpBtn = slot0_1._tf:Find("top/help")
	slot0_1.btn_actskin = slot0_1.top:Find("idol_jump")
	slot0_1.btn_ins = slot0_1.top:Find("ins_jump")
	slot0_1._map = slot0_1._tf:Find("scrollRect/map")
	slot0_1.stage = slot0_1._map:Find("stage")
	slot0_1.screen = slot0_1._map:Find("screen")
	slot0_1.shop = slot0_1._map:Find("shop")
	slot0_1.painting = slot0_1._map:Find("painting")
	slot0_1.cube = slot0_1._map:Find("cube")
	slot0_1.foutain = slot0_1._map:Find("foutain")
	slot0_1.door = slot0_1._map:Find("door")
	slot0_1.bottom = slot0_1._map:Find("bottom")
	slot0_1.front = slot0_1._map:Find("front")
	slot0_1._shipTpl = slot0_1._map:Find("ship")
	slot0_1._xiefei = slot0_1._map:Find("model/xiefei")
	slot0_1._modeltip = slot0_1._xiefei:Find("tip")
	slot0_1._stageShip = slot0_1._map:Find("stageship")

	setActive(slot0_1._modeltip, false)

	slot0_1.graphPath = GraphPath.New(import("GameCfg/BackHillGraphs/MusicFestivalGraph"))
	slot0_1._loadingRequest = {}
	slot0_1._ReturnRequest = {}
	slot1 = "ouxiangxiaoditu"

	table.insert(slot0_1._loadingRequest, LoadPrefabRequestPackage.New("ui/" .. slot1, slot1, function (slot0)
		local slot2
		setParent(slot0, slot0_1._map)

		slot2 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
			slot8.sortingOrder = slot2 + 1
		end
	end):Start())
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.music_main.tip
		})
	end)
	onButton(slot0_1, slot0_1.btn_actskin, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.MUSIC_CHUIXUE7DAY_ID
		})
	end)
	onButton(slot0_1, slot0_1.btn_ins, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SUBLAYER, Context.New({
			viewComponent = InstagramLayer,
			mediator = InstagramMediator,
			data = {
				id = ActivityConst.IDOL_INS_ID
			}
		}))
	end)
	onButton(slot0_1, slot0_1._xiefei, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.MUSIC_FESTIVAL_ID
		})
	end)
	slot0_1:InitFacility(slot0_1.stage, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 6)
	end)
	slot0_1:InitFacility(slot0_1.screen, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.IDOL_PT_ID
		})
	end)
	slot0_1:InitFacility(slot0_1.shop, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.SHOP, {
			warp = NewShopsScene.TYPE_ACTIVITY
		})
	end)
	slot0_1:InitFacility(slot0_1.painting, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacility(slot0_1.cube, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	slot0_1:InitFacility(slot0_1.foutain, function ()
		slot0_1:emit(MusicFestivalMediator.GO_SUBLAYER, Context.New({
			mediator = IdolMedalCollectionMediator,
			viewComponent = IdolMedalCollectionView,
			data = {},
			onRemoved = function ()
				setActive(slot0_1._tf, true)
			end
		}), function ()
			setActive(slot0_1._tf, false)
		end)
	end)
	slot0_1:InitFacility(slot0_1.door, function ()
		local slot0, slot1, slot2
		slot0 = getProxy(ChapterProxy)
		slot1, slot2 = slot0:getLastMapForActivity()

		if not slot1 or not slot0:getMapById(slot1):isUnlock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			slot0_1:emit(MusicFestivalMediator.GO_SCENE, SCENE.LEVEL, {
				chapterId = slot2,
				mapIdx = slot1
			})
		end
	end)

	slot0_1.academyStudents = {}

	slot0_1:InitAreaTransFunc()
	slot0_1:updateStudents()
	slot0_1:updateStageShip()
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot5
	slot1 = getProxy(ActivityProxy)
	slot2 = slot1:getActivityById(ActivityConst.MUSIC_FESTIVAL_ID)
	slot3 = nil

	if slot2 and not slot2:isEnd() then
		slot3 = slot2:readyToAchieve()
	end

	setActive(slot0._modeltip, slot3)

	slot5 = slot1:getActivityById(ActivityConst.MUSIC_CHUIXUE7DAY_ID)

	setActive(slot0.btn_actskin:Find("tip"), slot5 and not slot5:isEnd() and slot5:readyToAchieve())
	setActive(slot0.btn_ins:Find("tip"), getProxy(InstagramProxy):ShouldShowTip())
	setActive(slot0.screen:Find("tip"), IdolPTPage.NeedTip())
	setActive(slot0.foutain:Find("tip"), slot0_0.MedalTip())
	setActive(slot0.stage:Find("tip"), getProxy(MiniGameProxy):GetHubByHubId(slot0.HUB_ID).count > 0)
end

slot0_0.InitFacility = function(slot0, slot1, slot2)
	onButton(slot0, slot1, slot2)
	onButton(slot0, slot1:Find("button"), slot2)
end

slot0_0.getStudents = function(slot0)
	local slot1, slot3, slot4, slot5, slot6
	slot1 = {}
	slot3 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_ID)

	if not slot3 then
		return slot1
	end

	slot4 = slot3:getConfig("config_client")
	slot4 = slot4 and slot4.stage_off_ship

	if slot4 then
		slot4 = Clone(slot4)
		slot5 = 0
		slot6 = #slot4

		while slot5 < 3 and slot6 > 0 do
			slot7 = math.random(1, slot6)

			table.insert(slot1, slot4[slot7])

			slot4[slot7] = slot4[slot6]
			slot6 = slot6 - 1
			slot5 = slot5 + 1
		end
	end

	return slot1
end

slot0_0.InitAreaTransFunc = function(slot0)
	slot0.edge2area = {
		["1_2"] = slot0.bottom,
		["2_3"] = slot0.bottom,
		["3_4"] = slot0.bottom
	}
end

slot0_0.updateStudents = function(slot0_1)
	local slot1, slot7, slot8
	slot1 = slot0_1:getStudents()

	for slot5, slot6 in pairs(slot1) do
		if not slot0_1.academyStudents[slot5] then
			slot7 = cloneTplTo(slot0_1._shipTpl, slot0_1._map)
			slot7.gameObject.name = slot5
			slot8 = SummerFeastNavigationAgent.New(slot7.gameObject)

			slot8:attach()
			slot8:setPathFinder(slot0_1.graphPath)
			slot8:SetOnTransEdge(function (slot0, slot1, slot2)
				slot0._tf:SetParent(slot0_1.edge2area[math.min(slot1, slot2) .. "_" .. math.max(slot1, slot2)] or slot0_1.front)
			end)
			slot8:updateStudent(slot6)

			slot0_1.academyStudents[slot5] = slot8
		end
	end

	if #slot1 > 0 then
		slot0_1.sortTimer = Timer.New(function ()
			slot0_1:sortStudents()
		end, 0.2, -1)

		slot0_1.sortTimer:Start()
		slot0_1.sortTimer.func()
	end
end

slot0_0.getStageShip = function(slot0)
	local slot2, slot3, slot4
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.MUSIC_FESTIVAL_ID)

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
	local slot1_1, slot2_1
	slot1_1, slot2_1 = slot0_1:getStageShip()

	if slot1_1 then
		slot0_1._loadingRequest[slot1_1] = GetSpineRequestPackage.New(slot1_1, function (slot0)
			slot0:SetLocalScale(Vector3(0.5, 0.5, 1))
			slot0:SetLocalPosition(Vector3.zero)
			slot0:SetParent(slot0_1._stageShip)
			slot0:SetSiblingIndex(1)
			setActive(slot0_1._stageShip, true)
			slot0:SetAction(slot2_1, 0)

			slot0_1._loadingRequest[slot1_1] = nil
			slot0_1._ReturnRequest[slot1_1] = ReturnSpineRequestPackage.New(slot1_1, slot0)
		end):Start()
	end
end

slot0_0.sortStudents = function(slot0)
	local slot7
	for slot5, slot6 in pairs({
		slot0.front,
		slot0.middle,
		slot0.bottom
	}) do
		if slot6.childCount > 1 then
			slot7 = {}

			for slot11 = 1, slot6.childCount do
				table.insert(slot7, {
					tf = slot6:GetChild(slot11 - 1),
					index = slot11
				})
			end

			table.sort(slot7, function (slot0, slot1)
				local slot2
				slot2 = slot0.tf.anchoredPosition.y - slot1.tf.anchoredPosition.y

				if math.abs(slot2) < 1 then
					return slot0.index < slot1.index
				else
					return slot2 > 0
				end
			end)

			for slot11, slot12 in ipairs(slot7) do
				slot12.tf:SetSiblingIndex(slot11 - 1)
			end
		end
	end
end

slot0_0.clearStudents = function(slot0)
	if slot0.sortTimer then
		slot0.sortTimer:Stop()

		slot0.sortTimer = nil
	end

	for slot4, slot5 in pairs(slot0.academyStudents) do
		slot5:detach()
		Destroy(slot5._go)
	end

	slot0.academyStudents = {}
end

slot0_0.TryPlayStory = function(slot0)
	local slot1
	slot1 = "TIANHOUYUYI2"

	if slot1 then
		pg.NewStoryMgr.GetInstance():Play(slot1)
	end
end

slot0_0.MedalTip = function()
	return Activity.IsActivityReady(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA))
end

slot0_0.willExit = function(slot0)
	slot0:clearStudents()

	for slot4, slot5 in pairs(slot0._loadingRequest) do
		slot5:Stop()
	end

	table.clear(slot0._loadingRequest)

	for slot4, slot5 in pairs(slot0._ReturnRequest) do
		slot5()
	end

	table.clear(slot0._ReturnRequest)
end

return slot0_0
