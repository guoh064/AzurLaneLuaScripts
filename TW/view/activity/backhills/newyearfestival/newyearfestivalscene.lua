local slot0_0
slot0_0 = class("NewyearFestivalScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "NewyearFestivalUI"
end

slot0_0.HUB_ID = 4

slot0_0.init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.top = slot1:Find("top")
	slot1 = slot0_1._tf
	slot0_1._closeBtn = slot1:Find("top/back")
	slot1 = slot0_1._tf
	slot0_1._homeBtn = slot1:Find("top/home")
	slot1 = slot0_1._tf
	slot0_1._helpBtn = slot1:Find("top/help")
	slot1 = slot0_1.top
	slot0_1.ticketTimes = slot1:Find("ticket/text")
	slot1 = slot0_1.top
	slot0_1.yinhuace = slot1:Find("sign")
	slot1 = slot0_1.yinhuace
	slot0_1.yinhuaceTimes = slot1:Find("get")
	slot1 = slot0_1.yinhuace
	slot0_1.yinhuaceTips = slot1:Find("tip")
	slot1 = slot0_1._tf
	slot0_1.shouce = slot1:Find("yinhuashouceye")
	slot1 = slot0_1.shouce
	slot0_1.shouce_bg = slot1:Find("bg")
	slot1 = slot0_1.shouce
	slot0_1.layout_shouce = slot1:Find("yinhuace/layout")
	slot0_1.group_get = CustomIndexLayer.Clone2Full(slot0_1.layout_shouce, 7)
	slot1 = slot0_1.shouce
	slot0_1.btn_receive = slot1:Find("yinhuace/receive")
	slot1 = slot0_1.shouce
	slot0_1.btn_shouce_help = slot1:Find("yinhuace/help")
	slot1 = slot0_1.shouce
	slot0_1.img_get = slot1:Find("yinhuace/get")

	setActive(slot0_1.shouce, false)

	slot1 = slot0_1._tf
	slot0_1._map = slot1:Find("map")
	slot1 = slot0_1._map
	slot0_1.shrine = slot1:Find("shrine")
	slot1 = slot0_1._map
	slot0_1.snack_street = slot1:Find("snack")
	slot1 = slot0_1._map
	slot0_1.divination = slot1:Find("divination")
	slot1 = slot0_1._map
	slot0_1.shop = slot1:Find("shop")
	slot1 = slot0_1._map
	slot0_1.cube = slot1:Find("magiccube")
	slot1 = slot0_1._map
	slot0_1.bottom2 = slot1:Find("bottom2")
	slot1 = slot0_1._map
	slot0_1.bottom = slot1:Find("bottom")
	slot1 = slot0_1._map
	slot0_1.middle = slot1:Find("middle")
	slot1 = slot0_1._map
	slot0_1.front = slot1:Find("top")
	slot0_1.containers = {
		slot0_1.front,
		slot0_1.middle,
		slot0_1.bottom,
		slot0_1.bottom2
	}
	slot1 = slot0_1._map
	slot0_1._shipTpl = slot1:Find("ship")
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestivalGraph"))
	slot1 = slot0_1._loader

	slot1:GetPrefab("ui/xuedichangjing", "", true, function (slot0)
		local slot2
		setParent(slot0, slot0_1._map, false)

		slot2 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
			slot8.sortingOrder = slot2 + 1
		end
	end)

	slot1 = slot0_1._loader

	slot1:GetPrefab("ui/xuedichangjing", "xuedichangjing", true, function (slot0)
		local slot2
		setParent(slot0, slot0_1._map, false)

		slot2 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
			slot8.sortingOrder = slot2 + 1
		end
	end)
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(MiniGameProxy)

	onButton(slot0_1, slot0_1._closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_newyear_feast.tip
		})
	end)
	onButton(slot0_1, slot0_1.yinhuace, function ()
		pg.UIMgr.GetInstance():OverlayPanel(slot0_1.shouce)
		setActive(slot0_1.shouce, true)
	end)
	onButton(slot0_1, slot0_1.shouce_bg, function ()
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.shouce, slot0_1._tf)
		setActive(slot0_1.shouce, false)
	end)
	onButton(slot0_1, slot0_1.btn_shouce_help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_newyear_stamp.tip
		})
	end)
	onButton(slot0_1, slot0_1.btn_receive, function ()
		local slot0
		slot0 = slot1_1:GetHubByHubId(slot0_1.HUB_ID)

		if slot0.ultimate ~= 0 or slot0.usedtime < slot0:getConfig("reward_need") then
			return
		end

		slot0_1:emit(NewYearFestivalMediator.MINI_GAME_OPERATOR, {
			hubid = slot0.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end)
	slot0_1:InitFacility(slot0_1.shrine, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 3)
	end)
	slot0_1:InitFacility(slot0_1.snack_street, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 8)
	end)
	slot0_1:InitFacility(slot0_1.divination, function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = ActivityConst.CYGNET_BATHROBE_PAGE_ID
		})
	end)
	slot0_1:InitFacility(slot0_1.shop, function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.SKINSHOP)
	end)
	slot0_1:InitFacility(slot0_1.cube, function ()
		slot0_1:emit(NewYearFestivalMediator.GO_SCENE, SCENE.GETBOAT, {
			projectName = "new",
			page = 1
		})
	end)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.top)

	slot0_1.academyStudents = {}

	slot0_1:InitStudents(ActivityConst.NEWYEAR_ACTIVITY, 3, 5)
	slot0_1:UpdateView()

	if slot0_1.contextData.isOpenShrine then
		slot0_1.contextData.isOpenShrine = nil

		pg.m02:sendNotification(GAME.GO_MINI_GAME, 3)
	end

	slot2 = slot1_1:GetMiniGameData(3)

	if slot2 and not slot2:GetRuntimeData("isInited") then
		slot0_1:emit(NewYearFestivalMediator.MINIGAME_OPERATION, slot0_1.HUB_ID, MiniGameOPCommand.CMD_SPECIAL_GAME, {
			3,
			1
		})
	end
end

slot0_0.UpdateView = function(slot0)
	local slot1, slot2, slot3, slot4, slot7
	slot1 = getProxy(MiniGameProxy)
	slot2 = slot1:GetHubByHubId(slot0.HUB_ID)
	slot3 = slot2.usedtime

	setText(slot0.ticketTimes, "X " .. slot2.count)

	slot7 = "%02d"
	slot8 = slot3

	setText(slot0.yinhuaceTimes, string.format(slot7, slot8))

	for slot7, slot8 in ipairs(slot0.group_get) do
		setActive(slot8, slot7 <= slot3)
	end

	slot4 = slot3 >= #slot0.group_get and slot2.ultimate == 0

	setActive(slot0.btn_receive, slot4)
	setActive(slot0.yinhuaceTips, slot4)
	setActive(slot0.img_get, slot2.ultimate ~= 0)

	if slot2.ultimate == 1 then
		slot0:TryPlayStory()
	end

	setActive(slot0.snack_street:Find("tip"), slot2.count > 0)

	slot6 = slot0.shrine:Find("tip")
	slot7 = slot1:GetMiniGameData(3)
	slot8 = false

	if slot7 then
		slot8 = (slot7:GetRuntimeData("count") or 0) > 0 and NewYearShrinePage.IsTip()
	end

	setActive(slot6, slot8)
	setActive(slot0.divination:Find("tip"), CygnetBathrobePage.IsTip())
end

slot0_0.edge2area = {
	["3_8"] = "bottom",
	["7_8"] = "bottom2",
	["5_6"] = "front"
}

slot0_0.TryPlayStory = function(slot0)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)

	if isActive(slot0.shouce) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.shouce, slot0._tf)
		setActive(slot0.shouce, false)
	end

	slot0:clearStudents()
end

return slot0_0
