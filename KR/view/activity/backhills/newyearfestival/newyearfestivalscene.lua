local slot0_0
slot0_0 = class("NewyearFestivalScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "NewyearFestivalUI"
end

slot0_0.HUB_ID = 4

slot0_0.init = function(slot0_1)
	local slot1
	slot0_1.top = slot0_1._tf:Find("top")
	slot0_1._closeBtn = slot0_1._tf:Find("top/back")
	slot0_1._homeBtn = slot0_1._tf:Find("top/home")
	slot0_1._helpBtn = slot0_1._tf:Find("top/help")
	slot0_1.ticketTimes = slot0_1.top:Find("ticket/text")
	slot0_1.yinhuace = slot0_1.top:Find("sign")
	slot0_1.yinhuaceTimes = slot0_1.yinhuace:Find("get")
	slot0_1.yinhuaceTips = slot0_1.yinhuace:Find("tip")
	slot0_1.shouce = slot0_1._tf:Find("yinhuashouceye")
	slot0_1.shouce_bg = slot0_1.shouce:Find("bg")
	slot0_1.layout_shouce = slot0_1.shouce:Find("yinhuace/layout")
	slot0_1.group_get = CustomIndexLayer.Clone2Full(slot0_1.layout_shouce, 7)
	slot0_1.btn_receive = slot0_1.shouce:Find("yinhuace/receive")
	slot0_1.btn_shouce_help = slot0_1.shouce:Find("yinhuace/help")
	slot0_1.img_get = slot0_1.shouce:Find("yinhuace/get")

	setActive(slot0_1.shouce, false)

	slot0_1._map = slot0_1._tf:Find("map")
	slot0_1.shrine = slot0_1._map:Find("shrine")
	slot0_1.snack_street = slot0_1._map:Find("snack")
	slot0_1.divination = slot0_1._map:Find("divination")
	slot0_1.shop = slot0_1._map:Find("shop")
	slot0_1.cube = slot0_1._map:Find("magiccube")
	slot0_1.bottom2 = slot0_1._map:Find("bottom2")
	slot0_1.bottom = slot0_1._map:Find("bottom")
	slot0_1.middle = slot0_1._map:Find("middle")
	slot1 = slot0_1._map
	slot0_1.front = slot1:Find("top")
	slot0_1.containers = {
		slot0_1.front,
		slot0_1.middle,
		slot0_1.bottom,
		slot0_1.bottom2
	}
	slot0_1._shipTpl = slot0_1._map:Find("ship")
	slot0_1.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.NewyearFestivalGraph"))
	slot0_1.effectReq = LoadPrefabRequestPackage.New("ui/xuedichangjing", "xuedichangjing", function (slot0)
		local slot2
		setParent(slot0, slot0_1._map, false)

		slot2 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(Canvas)).sortingOrder

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Renderer)):ToTable()) do
			slot8.sortingOrder = slot2 + 1
		end
	end):Start()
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
	slot0.effectReq:Stop()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)

	if isActive(slot0.shouce) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.shouce, slot0._tf)
		setActive(slot0.shouce, false)
	end

	slot0:clearStudents()
end

return slot0_0
