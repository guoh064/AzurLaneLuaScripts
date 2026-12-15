local slot0_0
slot0_0 = class("WorldScene", import("..base.BaseUI"))
slot0_0.SceneOp = "WorldScene.SceneOp"
slot0_0.Listeners = {
	onAchievementAchieved = "OnAchievementAchieved",
	onUpdateSubmarineSupport = "OnUpdateSubmarineSupport",
	onSelectFleet = "OnSelectFleet",
	onUpdateEventTips = "OnUpdateEventTips",
	onFleetSelected = "OnFleetSelected",
	onModelSelectMap = "OnModelSelectMap",
	onClearMoveQueue = "ClearMoveQueue",
	onUpdateProgress = "OnUpdateProgress",
	onUpdateScale = "OnUpdateScale",
	onUpdateDaily = "OnUpdateDaily",
	onDisposeMap = "OnDisposeMap",
	onUpdateRound = "OnUpdateRound"
}
slot0_0.optionsPath = {
	"top/adapt/top_chapter/option",
	"top/adapt/top_stage/option"
}

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.getUIName = function(slot0)
	return "WorldUI"
end

slot0_0.loaderInfo = function(slot0)
	return "world", AutoLoader
end

slot0_0.getBGM = function(slot0)
	local slot1
	slot1 = {}

	if slot0:GetInMap() ~= false then
		table.insert(slot1, nowWorld():GetActiveMap():GetBGM() or "")
	end

	for slot5, slot6 in ipairs(slot1) do
		if slot6 ~= "" then
			return slot6
		end
	end

	return slot0_0.super.getBGM(slot0)
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"scenes/worldmap3d",
		"model/worldmapmodel",
		"world/object/world_plane",
		"ui/darkfog",
		"ui/sairenfog",
		"world/cell/base",
		"world/object/yangliu_shang",
		"world/object/yangliu_you",
		"world/object/yangliu_xia",
		"world/object/yangliu_zuo",
		"world/object/longjuanfeng_shang",
		"world/object/longjuanfeng_you",
		"world/object/longjuanfeng_xia",
		"world/object/longjuanfeng_zuo",
		"world/object/ice",
		"world/object/poison01",
		"world/object/poison02",
		"world/object/longjuanfeng",
		"ui/san_low",
		"weaponframes",
		"shiptype"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.insertResToList = function(slot0, slot1, slot2)
	if noEmptyStr(slot2) and not table.contains(slot1, slot2) then
		table.insert(slot1, slot2)
	end
end

slot0_0.insertResListToList = function(slot0, slot1, slot2)
	slot3 = ipairs
	slot4 = slot2 or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:insertResToList(slot1, slot7)
	end
end

slot0_0.insertPrefixResToList = function(slot0, slot1, slot2, slot3)
	if noEmptyStr(slot3) then
		slot0:insertResToList(slot1, slot2 .. slot3)
	end
end

slot0_0.insertWorldBuffIconRes = function(slot0, slot1, slot2, slot3)
	if slot2 and slot2.config and noEmptyStr(slot2.config.icon) then
		slot0:insertPrefixResToList(slot1, slot3, slot2.config.icon)
	end
end

slot0_0.downloadWorldResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot1, function ()
		if slot0_1.exited then
			return
		end

		return existCall(slot2_1)
	end)
end

slot0_0.getAtlasResList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(WSEntranceTpl.prefabName) do
		slot0:insertPrefixResToList(slot1, "world/mark/", slot6)
	end

	slot0:insertResToList(slot1, "world/mark/dsj_srgr")

	return slot1
end

slot0_0.getMapCellResList = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = {}

	if not slot1 then
		return slot2
	end

	slot3 = slot1:GetTerrain()

	if slot3 == WorldMapCell.TerrainStream or slot3 == WorldMapCell.TerrainWind or slot3 == WorldMapCell.TerrainIce or slot3 == WorldMapCell.TerrainPoison then
		slot0:insertResToList(slot2, WorldConst.GetTerrainEffectRes(slot3, slot1.terrainDir, slot1.terrainStrong))
	end

	slot4 = slot1:GetEmotion()

	if noEmptyStr(slot4) then
		slot0:insertResToList(slot2, "ui/" .. slot4)
	end

	return slot2
end

slot0_0.getMapAttachmentResList = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot9
	slot3 = {}

	if not slot2 then
		return slot3
	end

	if slot2.type == WorldMapAttachment.TypeArtifact then
		slot4 = slot2:GetArtifaceInfo()

		if slot4 and noEmptyStr(slot4[3]) then
			slot0:insertPrefixResToList(slot3, WorldConst.ResChapterPrefab, slot4[3])
		end

		return slot3
	end

	slot4 = slot2.config

	if not slot4 then
		return slot3
	end

	if slot2.type == WorldMapAttachment.TypeEvent then
		slot5 = slot2:GetReplaceDisplayEnemyConfig()

		if slot5 then
			if slot2:IsAvatar() then
				slot0:insertPrefixResToList(slot3, "char/", slot5.icon)
			else
				slot0:insertPrefixResToList(slot3, "enemies/", slot5.icon)

				if noEmptyStr(slot5.icon) then
					slot0:insertResToList(slot3, "enemies/" .. slot5.icon .. "_d_blue")
				end
			end
		elseif slot2:IsAvatar() then
			slot0:insertPrefixResToList(slot3, "char/", slot4.icon)
		elseif math.floor(slot4.enemyicon / 2) == 2 then
			slot0:insertPrefixResToList(slot3, WorldConst.ResChapterPrefab, slot4.icon)
		elseif math.floor(slot4.enemyicon / 2) == 0 then
			slot0:insertPrefixResToList(slot3, WorldConst.ResBoxPrefab, slot4.icon)
		end
	elseif slot2.type == WorldMapAttachment.TypeBox then
		if slot2:IsAvatar() then
			slot0:insertPrefixResToList(slot3, "char/", slot4.icon)
		else
			slot0:insertPrefixResToList(slot3, WorldConst.ResBoxPrefab, slot4.icon)
		end
	elseif WorldMapAttachment.IsEnemyType(slot2.type) then
		if slot2:IsAvatar() then
			slot0:insertPrefixResToList(slot3, "char/", slot4.icon)
		else
			slot0:insertPrefixResToList(slot3, "enemies/", slot4.icon)

			if noEmptyStr(slot4.icon) then
				slot0:insertResToList(slot3, "enemies/" .. slot4.icon .. "_d_blue")
			end
		end
	elseif slot2.type == WorldMapAttachment.TypeTransportFleet then
		slot0:insertPrefixResToList(slot3, "enemies/", slot4.icon)
	elseif slot2.type == WorldMapAttachment.TypeTrap then
		if slot2:IsAvatar() then
			slot0:insertPrefixResToList(slot3, "char/", slot4.trap_fx)
		else
			slot0:insertPrefixResToList(slot3, WorldConst.ResBoxPrefab, slot4.trap_fx)
		end
	end

	for slot8, slot9 in ipairs(slot2:GetBuffList()) do
		slot0:insertWorldBuffIconRes(slot3, slot9, "world/buff/")
	end

	if slot1 then
		slot5 = slot2:GetRadiationBuffs()

		if #slot5 > 0 then
			slot6, slot7, slot8 = unpack(slot5[1])
			slot9 = pg.world_SLGbuff_data[slot7]

			if slot9 then
				slot0:insertPrefixResToList(slot3, "world/mapbuff/", slot9.icon)
			end
		else
			slot9 = WorldMap.FactionEnemy
			slot10 = slot2

			for slot9, slot10 in ipairs(slot1:GetBuffList(slot9, slot10)) do
				slot0:insertWorldBuffIconRes(slot3, slot10, "world/mapbuff/")
			end
		end
	end

	return slot3
end

slot0_0.getCarryItemResList = function(slot0, slot1)
	local slot2
	slot2 = {}

	if slot1 and slot1.config then
		if slot1:IsAvatar() then
			slot0:insertPrefixResToList(slot2, "char/", slot1.config.icon)
		else
			slot0:insertPrefixResToList(slot2, WorldConst.ResBoxPrefab, slot1.config.icon)
		end
	end

	return slot2
end

slot0_0.getWorldFleetResList = function(slot0, slot1)
	local slot2, slot3, slot8, slot13
	slot2 = {}

	if not slot1 then
		return slot2
	end

	slot6 = "char/"
	slot7 = slot1.GetPrefab

	slot0:insertPrefixResToList(slot2, slot6, slot7(slot1))

	for slot6, slot7 in ipairs(slot1:GetBuffFxList()) do
		if type(slot7) == "table" then
			for slot11, slot12 in ipairs(slot7) do
				slot0:insertPrefixResToList(slot2, "ui/", slot12)
			end
		else
			slot0:insertPrefixResToList(slot2, "ui/", slot7)
		end
	end

	for slot6, slot7 in ipairs(slot1:GetCarries()) do
		slot0:insertResListToList(slot2, slot0:getCarryItemResList(slot7))
	end

	for slot6, slot7 in ipairs(slot1:GetBuffList()) do
		slot0:insertWorldBuffIconRes(slot2, slot7, "world/buff/")
	end

	slot0:insertWorldBuffIconRes(slot2, slot1:GetDamageBuff(), "world/buff/")
	slot0:insertWorldBuffIconRes(slot2, slot1:GetWatchingBuff(), "world/watchingbuff/")

	if slot1:IsCatSalvage() then
		slot3 = slot1:GetDisplayCommander()

		if slot3 then
			slot0:insertPrefixResToList(slot2, "commandericon/", slot3:getPainting())
		end
	end

	for slot6, slot7 in pairs(slot1:getCommanders()) do
		if slot7 then
			slot8 = slot7:getSkills()[1]

			if slot8 then
				slot0:insertPrefixResToList(slot2, "commanderskillicon/", slot8:getConfig("icon"))
			end
		end
	end

	for slot6, slot7 in ipairs({
		TeamType.Main,
		TeamType.Vanguard
	}) do
		slot11 = slot7
		slot12 = true

		for slot11, slot12 in ipairs(slot1:GetTeamShips(slot11, slot12)) do
			slot13 = WorldConst.FetchShipVO(slot12.id)

			if slot13 then
				slot0:insertPrefixResToList(slot2, "SquareIcon/", slot13:getPainting())
			end
		end
	end

	return slot2
end

slot0_0.getMapResList = function(slot0, slot1)
	local slot2
	slot2 = {
		"world/object/world_plane",
		"ui/darkfog",
		"ui/sairenfog",
		"world/cell/base",
		"world/object/yangliu_shang",
		"world/object/yangliu_you",
		"world/object/yangliu_xia",
		"world/object/yangliu_zuo",
		"world/object/longjuanfeng_shang",
		"world/object/longjuanfeng_you",
		"world/object/longjuanfeng_xia",
		"world/object/longjuanfeng_zuo",
		"world/object/ice",
		"world/object/poison01",
		"world/object/poison02",
		"world/object/longjuanfeng",
		"ui/san_low",
		"weaponframes",
		"shiptype"
	}

	if not slot1 then
		return slot2
	end

	if slot1.theme and noEmptyStr(slot1.theme.assetSea) then
		slot0:insertPrefixResToList(slot2, "chapter/pic/", slot1.theme.assetSea)
	end

	slot3 = ipairs
	slot4 = checkExist(slot1, {
		"config"
	}, {
		"float_items"
	}) or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:insertPrefixResToList(slot2, WorldConst.ResChapterPrefab, slot7[3])
	end

	slot3 = pairs
	slot4 = slot1.cells or {}

	for slot6, slot7 in slot3(slot4) do
		slot0:insertResListToList(slot2, slot0:getMapCellResList(slot7))

		slot8 = ipairs
		slot9 = slot7.attachments or {}

		for slot11, slot12 in slot8(slot9) do
			slot0:insertResListToList(slot2, slot0:getMapAttachmentResList(slot1, slot12))
		end
	end

	for slot6, slot7 in ipairs(slot1:GetNormalFleets()) do
		slot0:insertResListToList(slot2, slot0:getWorldFleetResList(slot7))
	end

	for slot6, slot7 in ipairs(nowWorld():GetWorldMapBuffs()) do
		slot0:insertWorldBuffIconRes(slot2, slot7, "world/buff/")
	end

	slot3 = WorldBuff.New()

	slot3:Setup({
		floor = 0,
		id = WorldConst.MoveLimitBuffId
	})
	slot0:insertWorldBuffIconRes(slot2, slot3, "world/buff/")

	return slot2
end

slot0_0.getUIAnimResList = function(slot0, slot1)
	slot2 = {}

	slot0:insertPrefixResToList(slot2, "ui/", slot1)

	return slot2
end

slot0_0.getStrikeAnimResList = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getUIAnimResList(slot1)

	if slot2 then
		slot0:insertPrefixResToList(slot3, "painting/", slot2:getPainting())
		slot0:insertPrefixResToList(slot3, "char/", slot2:getPrefab())
	end

	return slot3
end

slot0_0.init = function(slot0_1)
	local slot3
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot0_1:bind(slot0_0.SceneOp, function (slot0, ...)
		slot0_1:Op(...)
	end)

	slot0_1.camera = pg.UIMgr.GetInstance().levelCamera:GetComponent(typeof(Camera))
	slot0_1.rtUIMain = pg.UIMgr.GetInstance().LevelMain

	setActive(slot0_1.rtUIMain, false)

	slot0_1.rtGrid = slot0_1.rtUIMain:Find("LevelGrid")

	setActive(slot0_1.rtGrid, true)

	slot0_1.rtDragLayer = slot0_1.rtGrid:Find("DragLayer")
	slot0_1.rtEnvBG = slot0_1._tf:Find("main/bg")
	slot0_1.rtTop = slot0_1._tf:Find("top")
	slot0_1.rtTopAtlas = slot0_1.rtTop:Find("adapt/top_chapter")

	setActive(slot0_1.rtTopAtlas, false)

	slot0_1.rtRightAtlas = slot0_1.rtTop:Find("adapt/right_chapter")

	setActive(slot0_1.rtRightAtlas, false)

	slot0_1.rtBottomAtlas = slot0_1.rtTop:Find("adapt/bottom_chapter")

	setActive(slot0_1.rtBottomAtlas, false)

	slot0_1.rtTransportAtlas = slot0_1.rtTop:Find("transport_chapter")

	setActive(slot0_1.rtTransportAtlas, false)

	slot0_1.rtTopMap = slot0_1.rtTop:Find("adapt/top_stage")

	setActive(slot0_1.rtTopMap, false)

	slot0_1.rtLeftMap = slot0_1.rtTop:Find("adapt/left_stage")

	setActive(slot0_1.rtLeftMap, false)

	slot0_1.rtRightMap = slot0_1.rtTop:Find("adapt/right_stage")

	setActive(slot0_1.rtRightMap, false)

	slot0_1.rtOutMap = slot0_1.rtTop:Find("effect_stage")

	setActive(slot0_1.rtOutMap, false)

	slot0_1.rtClickStop = slot0_1.rtTop:Find("stop_click")

	onButton(slot0_1, slot0_1.rtClickStop:Find("long_move"), function ()
		if #slot0_1.moveQueue > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_fleet_stop"))
			slot0_1:ClearMoveQueue()
		end
	end)
	onButton(slot0_1, slot0_1.rtClickStop:Find("auto_fight"), function ()
		local slot0
		slot0 = nowWorld()

		if slot0.isAutoFight then
			pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_tip_bigworld_stop"))
			slot0:TriggerAutoFight(false)
		else
			assert(false, "stop clicker shouldn't active")
		end
	end)
	setActive(slot0_1.rtClickStop, false)

	slot0_1.wsPool = WSPool.New()
	slot3 = slot0_1._tf

	slot0_1.wsPool:Setup(slot3:Find("resources"))

	slot0_1.wsAnim = WSAnim.New()

	slot0_1.wsAnim:Setup()

	slot0_1.wsTimer = WSTimer.New()

	slot0_1.wsTimer:Setup()

	slot0_1.wsDragProxy = WSDragProxy.New()
	slot0_1.wsDragProxy.transform = slot0_1.rtDragLayer
	slot0_1.wsDragProxy.wsTimer = slot0_1.wsTimer

	slot0_1.wsDragProxy:Setup({
		clickCall = function (slot0, slot1)
			local slot2, slot3
			if slot0_1.svScannerPanel:isShowing() then
				slot2, slot3 = slot0_1:CheckScannerEnable(slot0_1:ScreenPos2MapPos(slot1.position))

				if slot2 then
					slot0_1.svScannerPanel:ActionInvoke("DisplayWindow", slot2, slot3)
				else
					slot0_1.svScannerPanel:ActionInvoke("HideWindow")
				end
			else
				slot0_1:OnClickMap(slot0_1:ScreenPos2MapPos(slot1.position))
			end
		end,
		longPressCall = function ()
			slot0_1:OnLongPressMap(slot0_1:ScreenPos2MapPos(Vector3(Input.mousePosition.x, Input.mousePosition.y)))
		end
	})

	slot0_1.wsMapCamera = WSMapCamera.New()
	slot0_1.wsMapCamera.camera = slot0_1.camera

	slot0_1.wsMapCamera:Setup()
	slot0_1:InitSubView()
	slot0_1:AddWorldListener()

	slot0_1.moveQueue = {}
	slot0_1.achievedList = {}
	slot0_1.mapOps = {}
	slot0_1.wsCommands = {}

	WSCommand.Bind(slot0_1)
	slot0_1:OpOpen()
end

slot0_0.InitSubView = function(slot0_1)
	slot0_1.resAtlas = WorldResource.New(slot0_1.rtTopAtlas:Find("resources"), slot0_1.event)

	slot0_1.resAtlas:ExecuteAction("Show")

	slot0_1.resMap = WorldResource.New(slot0_1.rtTopMap:Find("resources"), slot0_1.event)

	slot0_1.resMap:ExecuteAction("Show")

	slot0_1.rtPanelList = slot0_1._tf:Find("panel_list")
	slot0_1.svOrderPanel = SVOrderPanel.New(slot0_1.rtPanelList, slot0_1.event, {
		wsPool = slot0_1.wsPool
	})
	slot0_1.svScannerPanel = SVScannerPanel.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1:bind(SVScannerPanel.ShowView, function (slot0)
		slot0_1.wsMap:ShowScannerMap(true)
		setActive(slot0_1.wsMap.rtTop, false)
		slot0_1:HideMapUI()
	end)
	slot0_1:bind(SVScannerPanel.HideView, function (slot0)
		slot0_1.wsMap:ShowScannerMap(false)
		setActive(slot0_1.wsMap.rtTop, true)
		slot0_1:DisplayMapUI()
	end)
	slot0_1:bind(SVScannerPanel.HideGoing, function (slot0, slot1, slot2)
		slot0_1.wsMap:ShowScannerMap(false)
		setActive(slot0_1.wsMap.rtTop, true)
		slot0_1:DisplayMapUI()
		slot0_1:OnClickCell(slot1, slot2)
	end)

	slot0_1.svRealmPanel = SVRealmPanel.New(slot0_1.rtPanelList, slot0_1.event)
	slot0_1.svAchievement = SVAchievement.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1:bind(SVAchievement.HideView, function (slot0)
		table.remove(slot0_1.achievedList, 1)

		return (#slot0_1.achievedList > 0 and function ()
			slot0_1:ShowSubView("Achievement", slot0_1.achievedList[1])
		end or function ()
			slot0_1:Op("OpInteractive")
		end)()
	end)

	slot0_1.svDebugPanel = SVDebugPanel.New(slot0_1.rtPanelList, slot0_1.event)
	slot0_1.svFloatPanel = SVFloatPanel.New(slot0_1.rtTop, slot0_1.event)

	slot0_1:bind(SVFloatPanel.ReturnCall, function (slot0, slot1_2)
		slot0_1:Op("OpCall", function (slot0)
			local slot1
			slot0()

			slot1 = nowWorld():GetActiveEntrance()

			if slot1_2.id == slot1.id then
				slot0_1.wsAtlas:UpdateSelect()
				slot0_1.wsAtlas:UpdateSelect(slot1_2)
			else
				slot0_1:ClickAtlas(slot1)
			end
		end)
	end)
	slot0_1:bind(SVFloatPanel.DelegateCall, function (slot0, slot1)
		local slot2, slot3
		slot2, slot3 = nowWorld():CanDelegate()

		if not slot2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n(slot3))

			return
		end

		slot0_1.svSingleDelegatePanel:ExecuteAction("Show", slot1)
	end)

	slot0_1.svPoisonPanel = SVPoisonPanel.New(slot0_1.rtPanelList, slot0_1.event)
	slot0_1.svGlobalBuff = SVGlobalBuff.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1:bind(SVGlobalBuff.HideView, function (slot0, slot1)
		return existCall(slot1)
	end)

	slot0_1.svBossProgress = SVBossProgress.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1:bind(SVBossProgress.HideView, function (slot0, slot1)
		return existCall(slot1)
	end)

	slot0_1.svSalvageResult = SVSalvageResult.New(slot0_1.rtPanelList, slot0_1.event)
	slot0_1.svDelegatePanel = ChapterAutoPanelTypeWorld.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1.svDelegatePanel:RegisterView(slot0_1)

	slot0_1.svSingleDelegatePanel = ChapterAutoPanelTypeWorldSingle.New(slot0_1.rtPanelList, slot0_1.event)

	slot0_1.svSingleDelegatePanel:RegisterView(slot0_1)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1.rtTop)

	slot0_1.warningSairen = not slot0_1.contextData.inSave

	if getProxy(ChapterAutoProxy):HasTypeCommission(ChapterAutoProxy.TYPE.WORLD) or slot0_1.contextData.inWorld then
		slot0_1:Op("OpSetInMap", false, function ()
			slot0_1.wsAtlas:UpdateSelect(nowWorld():GetActiveEntrance())
		end)
	else
		slot0_1:Op("OpSetInMap", true)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.inCutIn then
		return
	elseif slot0.svDebugPanel:isShowing() then
		slot0:HideSubView("DebugPanel")
	elseif slot0.svAchievement:isShowing() then
		slot0:HideSubView("Achievement")
	elseif slot0.svGlobalBuff:isShowing() then
		slot0:HideSubView("GlobalBuff")
	elseif slot0.svBossProgress:isShowing() then
		slot0:HideSubView("BossProgress")
	elseif slot0.svOrderPanel:isShowing() then
		slot0:HideSubView("OrderPanel")
	elseif slot0.svScannerPanel:isShowing() then
		slot0:HideSubView("ScannerPanel")
	elseif slot0.svPoisonPanel:isShowing() then
		slot0:HideSubView("PoisonPanel")
	elseif slot0.svSalvageResult:isShowing() then
		slot0:HideSubView("SalvageResult")
	elseif slot0.svDelegatePanel:isShowing() then
		slot0:HideSubView("DelegatePanel")
	elseif slot0.svSingleDelegatePanel:isShowing() then
		slot0:HideSubView("SingleDelegatePanel")
	elseif slot0.wsMapLeft and isActive(slot0.wsMapLeft.toggleMask) then
		slot0.wsMapLeft:HideToggleMask()
	elseif not slot0:GetInMap() then
		triggerButton(slot0.rtTopAtlas:Find("back_button"))
	else
		triggerButton(slot0.wsMapTop.btnBack)
	end
end

slot0_0.quickExitFunc = function(slot0_1)
	slot0_1:Op("OpCall", function (slot0)
		local slot1
		slot0()

		slot1 = {}

		if nowWorld():CheckReset() then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("world_recycle_notice"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot1, function ()
			slot0_0.super.quickExitFunc(slot0_1)
		end)
	end)
end

slot0_0.ExitWorld = function(slot0_1, slot1_1, slot2)
	local slot3
	slot3 = {}

	if not slot2 then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("world_exit_tip"),
				onYes = slot0,
				onNo = function ()
					return existCall(slot1_1)
				end
			})
		end)
	end

	if not slot2 and nowWorld():CheckReset() then
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("world_recycle_notice"),
				onYes = slot0,
				onNo = function ()
					return existCall(slot1_1)
				end
			})
		end)
	end

	table.insert(slot3, function (slot0)
		if slot0_1:GetInMap() then
			slot0_1:EaseOutMapUI(slot0)
		else
			slot0_1:EaseOutAtlasUI(slot0)
		end
	end)
	seriesAsync(slot3, function ()
		existCall(slot1_1)
		slot0_1:closeView()
	end)
end

slot0_0.SaveState = function(slot0)
	slot0.contextData.inSave = true
	slot0.contextData.inWorld = slot0:GetInMap() == false
	slot0.contextData.inShop = false
	slot0.contextData.inPort = false
end

slot0_0.willExit = function(slot0)
	slot0:SaveState()
	slot0:RemoveWorldListener()
	slot0:UnOverlayPanel(slot0.rtTop, slot0._tf)
	slot0.svOrderPanel:Destroy()
	slot0.svScannerPanel:Destroy()
	slot0.svAchievement:Destroy()
	slot0.svRealmPanel:Destroy()
	slot0.svDebugPanel:Destroy()
	slot0.svFloatPanel:Destroy()
	slot0.svPoisonPanel:Destroy()
	slot0.svGlobalBuff:Destroy()
	slot0.svBossProgress:Destroy()
	slot0.svDelegatePanel:Destroy()
	slot0.svSingleDelegatePanel:Destroy()
	slot0.resAtlas:Destroy()

	slot0.resAtlas = nil

	slot0.resMap:Destroy()

	slot0.resMap = nil

	slot0:DisposeAtlas()
	slot0:DisposeAtlasUI()
	slot0:DisposeMap()
	slot0:DisposeMapUI()
	slot0.wsPool:Dispose()

	slot0.wsPool = nil

	slot0.wsAnim:Dispose()

	slot0.wsAnim = nil

	slot0.wsTimer:Dispose()

	slot0.wsTimer = nil

	slot0.wsDragProxy:Dispose()

	slot0.wsDragProxy = nil

	slot0.wsMapCamera:Dispose()

	slot0.wsMapCamera = nil

	slot0:VerifyMapOp()
	slot0:OpDispose()
	WSCommand.Unbind(slot0)
	WBank:Recycle(WorldMapOp)
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0.resAtlas:ActionInvoke("setPlayer", slot0.player)
	slot0.resMap:ActionInvoke("setPlayer", slot0.player)
end

slot0_0.AddWorldListener = function(slot0)
	slot1 = nowWorld()

	slot1:AddListener(World.EventUpdateProgress, slot0.onUpdateProgress)
	slot1:GetTaskProxy():AddListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateDaily)
end

slot0_0.RemoveWorldListener = function(slot0)
	slot1 = nowWorld()

	slot1:RemoveListener(World.EventUpdateProgress, slot0.onUpdateProgress)
	slot1:GetTaskProxy():RemoveListener(WorldTaskProxy.EventUpdateDailyTaskIds, slot0.onUpdateDaily)
end

slot0_0.SetInMap = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	if slot1 then
		slot2 = defaultValue(slot2, function ()
			slot0_1:Op("OpInteractive")
		end)
	end

	if slot0_1.inMap == slot1 then
		return existCall(slot2)
	end

	slot3 = {}
	slot4_1 = {}

	slot0_1:StopAnim()

	if slot0_1.inMap then
		table.insert(slot3, function (slot0)
			slot0_1:Op("OpSwitchOutMap", slot0)
		end)
	elseif slot0_1.inMap ~= nil then
		table.insert(slot3, function (slot0)
			slot0_1:Op("OpSwitchOutWorld", slot0)
		end)
	end

	table.insert(slot3, function (slot0_2)
		local slot1
		slot1 = slot0_1

		slot1:Op("OpCall", function (slot0_3)
			parallelAsync(slot4_1, function ()
				slot0_3()

				return slot0_2()
			end)
		end)
	end)
	table.insert(slot4_1, function (slot0)
		slot0_1:DisplayEnv(slot0)
	end)
	table.insert(slot4_1, function (slot0)
		slot0_1:LoadMap(nowWorld():GetActiveMap(), slot0)
	end)

	if slot1 then
		table.insert(slot3, function (slot0)
			slot0_1:Op("OpSwitchInMap", slot0)
		end)
	else
		table.insert(slot4_1, function (slot0)
			slot0_1:LoadAtlas(slot0)
		end)
		table.insert(slot3, function (slot0)
			slot0_1:Op("OpSwitchInWorld", slot0)
		end)
		table.insert(slot3, function (slot0)
			slot0_1:CheckGuideWorld(slot0)
		end)
	end

	table.insert(slot3, function (slot0)
		slot0_1:PlayBGM()
		slot0()
	end)

	slot0_1.inMap = slot1

	seriesAsync(slot3, slot2)
end

slot0_0.CheckGuideWorld = function(slot0, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = nowWorld()
	slot3 = {}

	table.insert(slot3, {
		"CHAPTER_AUTO_WORLD_GUIDE",
		function ()
			return slot2_1:CanDelegate()
		end
	})

	slot4 = pg.NewStoryMgr.GetInstance()

	for slot8, slot9 in ipairs(slot3) do
		if not slot4:IsPlayed(slot9[1]) and slot9[2]() then
			return WorldGuider.GetInstance():PlayGuide(slot9[1], nil, slot1)
		end
	end

	existCall(slot1)
end

slot0_0.GetInMap = function(slot0)
	return slot0.inMap
end

slot0_0.ShowSubView = function(slot0, slot1, slot2, slot3)
	local slot4, slot9
	slot4 = slot0["sv" .. slot1]

	slot4:Load()

	slot9 = slot2 or {}

	slot4:ActionInvoke("Setup", unpack(slot9))
	slot4:ActionInvoke("Show", unpack(slot3 or {}))
end

slot0_0.HideSubView = function(slot0, slot1, ...)
	slot0["sv" .. slot1]:ActionInvoke("Hide", ...)
end

slot0_0.DisplayAtlasUI = function(slot0)
	slot0:DisplayAtlasTop()
	slot0:DisplayAtlasRight()
	slot0:DisplayAtlasBottom()
	slot0:UpdateSystemOpen()
end

slot0_0.HideAtlasUI = function(slot0)
	slot0:HideAtlasTop()
	slot0:HideAtlasRight()
	slot0:HideAtlasBottom()
end

slot0_0.EaseInAtlasUI = function(slot0_1, slot1_1)
	slot0_1:CancelAtlasUITween()
	parallelAsync({
		function (slot0)
			setAnchoredPosition(slot0_1.rtTopAtlas, {
				y = slot0_1.rtTopAtlas.rect.height
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtTopAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtBottomAtlas, {
				y = -slot0_1.rtBottomAtlas.rect.height
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtBottomAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtRightAtlas, {
				x = slot0_1.rtRightAtlas.rect.width
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtRightAtlas, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end
	}, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.EaseOutAtlasUI = function(slot0_1, slot1_1)
	slot0_1:CancelAtlasUITween()
	parallelAsync({
		function (slot0)
			setAnchoredPosition(slot0_1.rtTopAtlas, {
				y = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtTopAtlas, slot0_1.rtTopAtlas.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtBottomAtlas, {
				y = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtBottomAtlas, -slot0_1.rtBottomAtlas.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtRightAtlas, {
				x = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtRightAtlas, slot0_1.rtRightAtlas.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end
	}, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.CancelAtlasUITween = function(slot0)
	LeanTween.cancel(go(slot0.rtTransportAtlas))
	LeanTween.cancel(go(slot0.rtTopAtlas))
	LeanTween.cancel(go(slot0.rtBottomAtlas))
	LeanTween.cancel(go(slot0.rtRightAtlas))
end

slot0_0.DisposeAtlasUI = function(slot0)
	slot0:HideAtlasUI()
	slot0:DisposeAtlasTransport()
	slot0:DisposeAtlasTop()
	slot0:DisposeAtlasRight()
	slot0:DisposeAtlasBottom()
end

slot0_0.DisplayAtlas = function(slot0)
	slot0.wsAtlas:SwitchArea(nowWorld():GetActiveEntrance():GetAreaId())
	slot0.wsAtlas:UpdateActiveMark()
	slot0.wsAtlas:ShowOrHide(true)
end

slot0_0.HideAtlas = function(slot0)
	slot0.wsAtlas:UpdateSelect()
	slot0.wsAtlas:ShowOrHide(false)
end

slot0_0.ClickAtlas = function(slot0, slot1)
	local slot2
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

	slot2 = slot1:GetAreaId()

	if not nowWorld():CheckAreaUnlock(slot2) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("area_lock"))

		return
	end

	if slot0.wsAtlas.nowArea then
		slot0.wsAtlas:UpdateSelect()

		if slot0.wsAtlas.selectEntrance ~= slot1 then
			slot0.wsAtlas:UpdateSelect(slot1)
		end
	else
		slot0:EnterToModelMap(slot2)
	end
end

slot0_0.LoadAtlas = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	if not slot0_1.wsAtlas then
		table.insert(slot2, function (slot0)
			slot0_1:downloadWorldResList(slot0_1:getAtlasResList(), slot0)
		end)
		table.insert(slot2, function (slot0_2)
			local slot1, slot2
			slot2 = slot0_1
			slot0_1.wsAtlas = slot2:NewAtlas()
			slot1 = slot0_1.wsAtlas

			slot1:LoadScene(function ()
				slot0_1.wsAtlas:AddListener(WSAtlasWorld.EventUpdateselectEntrance, slot0_1.onModelSelectMap)
				slot0_1.wsAtlas:UpdateAtlas(nowWorld():GetAtlas())

				return slot0_2()
			end)
		end)
	end

	seriesAsync(slot2, slot1)
end

slot0_0.NewAtlas = function(slot0_1)
	local slot1
	slot1 = WSAtlasWorld.New()
	slot1.wsTimer = slot0_1.wsTimer

	slot1.onClickColor = function(slot0_2, slot1)
		if slot0_1.wsAtlas:CheckIsTweening() then
			return
		end

		slot0_1:Op("OpCall", function (slot0)
			slot0()
			slot0_1:ClickAtlas(slot0_2)
		end)
	end

	slot1:Setup()

	return slot1
end

slot0_0.DisposeAtlas = function(slot0)
	if slot0.wsAtlas then
		slot0:HideAtlas()
		slot0.wsAtlas:RemoveListener(WSAtlasWorld.EventUpdateselectEntrance, slot0.onModelSelectMap)
		slot0.wsAtlas:Dispose()

		slot0.wsAtlas = nil
	end
end

slot0_0.DisplayAtlasTop = function(slot0)
	slot0.wsAtlasTop = slot0.wsAtlasTop or slot0:NewAtlasTop(slot0.rtTopAtlas)

	setActive(slot0.rtTopAtlas, true)
	setActive(slot0.rtTopAtlas:Find("print/title_world"), true)
	setActive(slot0.rtTopAtlas:Find("print/title_view"), false)
	setActive(slot0.rtTopAtlas:Find("sairen_warning"), slot0.warningSairen and #nowWorld():GetAtlas().sairenEntranceList > 0)

	slot0.warningSairen = false
end

slot0_0.UpdateDelegateDisplay = function(slot0)
	if slot0.svDelegatePanel:isShowing() then
		slot0:HideSubView("DelegatePanel")
	end

	if slot0.svSingleDelegatePanel:isShowing() then
		slot0:HideSubView("SingleDelegatePanel")
	end

	if slot0.wsAtlasRight then
		slot0.wsAtlasRight:UpdateDelegate()
	end

	if slot0.svFloatPanel:isShowing() then
		slot0.svFloatPanel:UpdatePanel()
	end
end

slot0_0.HideAtlasTop = function(slot0)
	setActive(slot0.rtTopAtlas, false)
end

slot0_0.NewAtlasTop = function(slot0_1, slot1)
	onButton(slot0_1, slot1:Find("back_button"), function ()
		local slot1
		if getProxy(ChapterAutoProxy):HasTypeCommission(ChapterAutoProxy.TYPE.WORLD) then
			slot1 = slot0_1

			slot1:Op("OpCall", function (slot0)
				slot0_1:ExitWorld(slot0)
			end)
		else
			slot1 = slot0_1

			slot1:Op("OpCall", function (slot0)
				slot0()
				slot0_1:BackToMap()
			end)
		end
	end, SFX_CANCEL)

	return {
		transform = slot1
	}
end

slot0_0.DisposeAtlasTop = function(slot0)
	slot0.wsAtlasTop = nil
end

slot0_0.DisplayAtlasRight = function(slot0)
	slot0.wsAtlasRight = slot0.wsAtlasRight or slot0:NewAtlasRight(slot0.rtRightAtlas)

	slot0.wsAtlasRight:SetOverSize(slot0.rtTop:Find("adapt").offsetMax.x)
	setActive(slot0.rtRightAtlas, true)
end

slot0_0.HideAtlasRight = function(slot0)
	setActive(slot0.rtRightAtlas, false)
end

slot0_0.NewAtlasRight = function(slot0_1, slot1, slot2)
	local slot3
	slot3 = WSAtlasRight.New()
	slot3.transform = slot1

	slot3:Setup()
	onButton(slot0_1, slot3.btnSettings, function ()
		slot0_1:Op("OpOpenScene", SCENE.SETTINGS, {
			scroll = "world_settings",
			page = NewSettingsScene.PAGE_OPTION
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot3.btnSwitch, function ()
		if getProxy(ChapterAutoProxy):IsCommissionDoing() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_auto_plan_error_tip1"))

			return
		end

		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldSwitchPlanningMediator,
			viewComponent = WorldSwitchPlanningLayer
		}))
	end, SFX_CONFIRM)
	onButton(slot0_1, slot3.btnDelegate, function ()
		local slot0, slot1
		slot0, slot1 = nowWorld():CanDelegate()

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n(slot1))

			return
		end

		slot0_1.svDelegatePanel:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot3.btnDeleCancel, function ()
		slot0_1:emit(WorldMediator.OnFinishDelegate)
	end, SFX_CANCEL)
	onButton(slot0_1, slot3.btnDeleConfirm, function ()
		slot0_1:emit(WorldMediator.OnFinishDelegate)
	end, SFX_CONFIRM)

	return slot3
end

slot0_0.DisposeAtlasRight = function(slot0)
	if slot0.wsAtlasRight then
		slot0.wsAtlasRight:Dispose()

		slot0.wsAtlasRight = nil
	end
end

slot0_0.DisplayAtlasBottom = function(slot0)
	slot0.wsAtlasBottom = slot0.wsAtlasBottom or slot0:NewAtlasBottom(slot0.rtBottomAtlas)

	slot0.wsAtlasBottom:SetOverSize(slot0.rtTop:Find("adapt").offsetMax.x)
	slot0.wsAtlasBottom:UpdateScale(1)
	setActive(slot0.rtBottomAtlas, true)
	setActive(slot0.wsAtlasBottom.btnDailyTask:Find("tip"), nowWorld():GetTaskProxy():canAcceptDailyTask())
end

slot0_0.HideAtlasBottom = function(slot0)
	setActive(slot0.rtBottomAtlas, false)
end

slot0_0.NewAtlasBottom = function(slot0_1, slot1)
	local slot2
	slot2 = WSAtlasBottom.New()
	slot2.transform = slot1
	slot2.wsTimer = slot0_1.wsTimer

	slot2:Setup()

	if CAMERA_MOVE_OPEN then
		slot2:AddListener(WSAtlasBottom.EventUpdateScale, slot0_1.onUpdateScale)
	end

	onButton(slot0_1, slot2.btnOverview, function ()
		local slot0
		if slot0_1.wsAtlas:CheckIsTweening() then
			return
		end

		slot0 = slot0_1

		slot0:Op("OpCall", function (slot0_3)
			local slot1
			slot1 = slot0_1.wsAtlas

			slot1:LoadModel(function ()
				slot0_3()
				slot0_1:ReturnToModelArea()
			end)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot2.btnBoss, function ()
		if nowWorld():GetBossProxy():IsOpen() then
			slot0_1:Op("OpOpenScene", SCENE.WORLDBOSS)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2.btnShop, function ()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldShopMediator,
			viewComponent = WorldShopLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot2.btnCollection, function ()
		slot0_1:Op("OpOpenScene", SCENE.WORLD_COLLECTION, {
			page = WorldMediaCollectionScene.PAGE_RECORD
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot2.btnDailyTask, function ()
		local slot0, slot1
		slot0 = nowWorld()

		if slot0:IsSystemOpen(WorldConst.SystemDailyTask) then
			slot1 = slot0:GetTaskProxy()

			slot1:checkDailyTask(function ()
				slot0_1:Op("OpOpenLayer", Context.New({
					mediator = WorldDailyTaskMediator,
					viewComponent = WorldDailyTaskLayer
				}))
			end)
		else
			pg.TipsMgr.GetInstance(i18n("world_daily_task_lock"))
		end
	end, SFX_PANEL)

	return slot2
end

slot0_0.DisposeAtlasBottom = function(slot0)
	if slot0.wsAtlasBottom then
		slot0.wsAtlasBottom:Dispose()

		slot0.wsAtlasBottom = nil
	end
end

slot0_0.DisplayAtlasTransport = function(slot0)
	slot0.wsAtlasTransport = slot0.wsAtlasTransport or slot0:NewAtlasTransport(slot0.rtTransportAtlas)

	setActive(slot0.rtTransportAtlas, true)
end

slot0_0.HideAtlasTransport = function(slot0)
	setActive(slot0.rtTransportAtlas, false)
end

slot0_0.NewAtlasTransport = function(slot0_1, slot1)
	local slot2
	slot2 = {
		transform = slot1,
		btnBack = slot1:Find("adapt/btn_back")
	}

	onButton(slot0_1, slot2.btnBack, function ()
		assert(slot0_1.inTransportMode, "this isn't transport mode atlas")
		slot0_1:BackToMap()
	end, SFX_CANCEL)

	return slot2
end

slot0_0.DisposeAtlasTransport = function(slot0)
	slot0.wsAtlasTransport = nil
end

slot0_0.DisplayMapUI = function(slot0)
	slot0:DisplayMapTop()
	slot0:DisplayMapLeft()
	slot0:DisplayMapRight()
	slot0:DisplayMapOut()
	slot0:UpdateSystemOpen()
end

slot0_0.HideMapUI = function(slot0)
	slot0:HideMapTop()
	slot0:HideMapLeft()
	slot0:HideMapRight()
	slot0:HideMapOut()
end

slot0_0.UpdateMapUI = function(slot0)
	slot1 = nowWorld()
	slot2 = slot1:GetActiveEntrance()
	slot3 = slot1:GetActiveMap()

	slot0.wsMapTop:Update(slot2, slot3)
	slot0.wsMapLeft:UpdateMap(slot3)
	slot0.wsMapRight:Update(slot2, slot3)
	slot0.wsMapOut:UpdateMap(slot3)
end

slot0_0.EaseInMapUI = function(slot0_1, slot1_1)
	slot0_1:CancelMapUITween()
	parallelAsync({
		function (slot0)
			setAnchoredPosition(slot0_1.rtTopMap, {
				y = slot0_1.rtTopMap.rect.height
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtTopMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtLeftMap, {
				x = -slot0_1.rtLeftMap.rect.width
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtLeftMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtRightMap, {
				x = slot0_1.rtRightMap.rect.width
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtRightMap, 0, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeInSine):setOnComplete(System.Action(slot0)).uniqueId)
		end
	}, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.EaseOutMapUI = function(slot0_1, slot1_1)
	slot0_1:CancelMapUITween()
	parallelAsync({
		function (slot0)
			setAnchoredPosition(slot0_1.rtTopMap, {
				y = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveY(slot0_1.rtTopMap, slot0_1.rtTopMap.rect.height, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtLeftMap, {
				x = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtLeftMap, -slot0_1.rtLeftMap.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end,
		function (slot0)
			setAnchoredPosition(slot0_1.rtRightMap, {
				x = 0
			})
			slot0_1.wsTimer:AddTween(LeanTween.moveX(slot0_1.rtRightMap, slot0_1.rtRightMap.rect.width, WorldConst.UIEaseFasterDuration):setEase(LeanTweenType.easeOutSine):setOnComplete(System.Action(slot0)).uniqueId)
		end
	}, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.CancelMapUITween = function(slot0)
	LeanTween.cancel(go(slot0.rtTopMap))
	LeanTween.cancel(go(slot0.rtLeftMap))
	LeanTween.cancel(go(slot0.rtRightMap))
end

slot0_0.DisposeMapUI = function(slot0)
	slot0:DisposeMapTop()
	slot0:DisposeMapLeft()
	slot0:DisposeMapRight()
	slot0:DisposeMapOut()
end

slot0_0.DisplayMap = function(slot0)
	setActive(slot0.rtUIMain, true)
end

slot0_0.HideMap = function(slot0)
	setActive(slot0.rtUIMain, false)
end

slot0_0.ShowMargin = function(slot0, slot1)
	if slot0.wsMap then
		slot0.wsMap:UpdateTransportDisplay(slot1)
	end
end

slot0_0.LoadMap = function(slot0_1, slot1_1, slot2_1)
	local slot3
	assert(slot1_1, "target map not exist.")

	slot3 = {}

	if not slot1_1:IsValid() then
		table.insert(slot3, function (slot0)
			slot0_1:emit(WorldMediator.OnMapReq, slot1_1.id, slot0)
		end)
	end

	seriesAsync(slot3, function ()
		local slot0, slot2
		if slot0_1.wsMap then
			return existCall(slot2_1)
		else
			slot0 = slot0_1
			slot2 = slot0_1

			slot0:downloadWorldResList(slot2:getMapResList(slot1_1), function ()
				local slot0, slot1
				slot0 = slot1_1

				slot0:AddListener(WorldMap.EventUpdateActive, slot0_1.onDisposeMap)

				slot0 = slot1_1

				slot0:AddListener(WorldMap.EventUpdateMoveSpeed, slot0_1.onClearMoveQueue)

				slot1 = slot0_1
				slot0_1.wsMap = slot1:NewMap(slot1_1)
				slot0 = slot0_1.wsMap

				slot0:Load(function ()
					slot0_1.wsMap.transform:SetParent(slot0_1.rtDragLayer, false)
					setActive(slot0_1.wsMap.transform, true)
					slot0_1:InitMap()

					return existCall(slot2_1)
				end)
			end)
		end
	end)
end

slot0_0.InitMap = function(slot0_1)
	local slot1, slot2
	for slot4, slot5_1 in ipairs(slot0_1.wsMap.wsMapFleets) do
		onButton(slot0_1, slot5_1.rtRetreat, function ()
			slot0_1:Op("OpReqRetreat", slot5_1.fleet)
		end, SFX_PANEL)
		slot5_1:AddListener(WSMapFleet.EventUpdateSelected, slot0_1.onFleetSelected)
	end

	slot0_1.wsMap:AddListener(WSMap.EventUpdateEventTips, slot0_1.onUpdateEventTips)

	slot1 = nowWorld()

	slot1:AddListener(World.EventUpdateSubmarineSupport, slot0_1.onUpdateSubmarineSupport)
	slot1:AddListener(World.EventAchieved, slot0_1.onAchievementAchieved)

	slot2 = slot0_1.wsMap.map

	slot0_1.wsDragProxy:UpdateMap(slot2)
	slot0_1.wsDragProxy:Focus(slot0_1.wsMap:GetFleet().transform.position)
	slot0_1.wsMapCamera:UpdateMap(slot2)
	slot0_1:OnUpdateSubmarineSupport()
end

slot0_0.NewMap = function(slot0, slot1)
	slot2 = WSMap.New()
	slot2.wsPool = slot0.wsPool
	slot2.wsTimer = slot0.wsTimer

	slot2:Setup(slot1)

	slot0.rtGrid.localEulerAngles = Vector3(slot1.theme.angle, 0, 0)

	return slot2
end

slot0_0.DisposeMap = function(slot0)
	if slot0.wsMap then
		slot0.wsTimer:ClearInMapTimers()
		slot0.wsTimer:ClearInMapTweens()
		slot0:HideMap()

		slot1 = nowWorld()

		slot1:RemoveListener(World.EventUpdateSubmarineSupport, slot0.onUpdateSubmarineSupport)
		slot1:RemoveListener(World.EventAchieved, slot0.onAchievementAchieved)

		slot2 = slot0.wsMap.map

		slot2:RemoveListener(WorldMap.EventUpdateActive, slot0.onDisposeMap)
		slot2:RemoveListener(WorldMap.EventUpdateMoveSpeed, slot0.onClearMoveQueue)
		slot0.wsMap:Dispose()

		slot0.wsMap = nil
	end
end

slot0_0.OnDisposeMap = function(slot0, slot1, slot2)
	slot3 = false

	if slot1 == WorldMap.EventUpdateActive then
		slot3 = not slot2.active
	end

	if slot3 then
		slot0:DisposeMap()
	end
end

slot0_0.DisplayMapTop = function(slot0)
	slot0.wsMapTop = slot0.wsMapTop or slot0:NewMapTop(slot0.rtTopMap)

	setActive(slot0.rtTopMap, true)
end

slot0_0.HideMapTop = function(slot0)
	setActive(slot0.rtTopMap, false)
end

slot0_0.NewMapTop = function(slot0_1, slot1)
	local slot2
	slot2 = WSMapTop.New()
	slot2.transform = slot1

	slot2:Setup()

	slot2.cmdSkillFunc = function(slot0)
		slot0_1:emit(WorldMediator.OnOpenLayer, Context.New({
			mediator = CommanderSkillMediator,
			viewComponent = CommanderSkillLayer,
			data = {
				isWorld = true,
				skill = slot0
			}
		}))
	end

	slot2.poisonFunc = function(slot0)
		slot0_1:ShowSubView("PoisonPanel", {
			slot0
		})
	end

	onButton(slot0_1, slot2.btnBack, function ()
		local slot0
		slot0 = slot0_1

		slot0:Op("OpCall", function (slot0)
			slot0_1:ExitWorld(slot0)
		end)
	end, SFX_CANCEL)

	return slot2
end

slot0_0.DisposeMapTop = function(slot0)
	if slot0.wsMapTop then
		slot0:HideMapTop()
		slot0.wsMapTop:Dispose()

		slot0.wsMapTop = nil
	end
end

slot0_0.DisplayMapLeft = function(slot0)
	slot0.wsMapLeft = slot0.wsMapLeft or slot0:NewMapLeft(slot0.rtLeftMap)

	setActive(slot0.rtLeftMap, true)
end

slot0_0.HideMapLeft = function(slot0)
	setActive(slot0.rtLeftMap, false)
end

slot0_0.NewMapLeft = function(slot0_1, slot1)
	local slot2
	slot2 = WSMapLeft.New()
	slot2.transform = slot1

	slot2:Setup()

	slot2.onAgonyClick = function()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldInventoryMediator,
			viewComponent = WorldInventoryLayer,
			data = {
				currentFleetIndex = nowWorld():GetActiveMap().findex
			}
		}))
	end

	slot2.onLongPress = function(slot0)
		local slot2
		slot2 = nowWorld():GetFleet(slot0.fleetId):GetShipVOs(true)

		slot0_1:Op("OpOpenScene", SCENE.SHIPINFO, {
			shipId = slot0.id,
			shipVOs = slot2
		})
	end

	slot2.onClickSalvage = function(slot0_2)
		slot0_1:Op("OpCall", function (slot0)
			slot0()
			slot0_1:ShowSubView("SalvageResult", {
				slot0_2
			})
		end)
	end

	slot2:AddListener(WSMapLeft.EventSelectFleet, slot0_1.onSelectFleet)

	return slot2
end

slot0_0.DisposeMapLeft = function(slot0)
	if slot0.wsMapLeft then
		slot0:HideMapLeft()
		slot0.wsMapLeft:RemoveListener(WSMapLeft.EventSelectFleet, slot0.onSelectFleet)
		slot0.wsMapLeft:Dispose()

		slot0.wsMapLeft = nil
	end
end

slot0_0.DisplayMapRight = function(slot0)
	slot0.wsMapRight = slot0.wsMapRight or slot0:NewMapRight(slot0.rtRightMap)

	setActive(slot0.rtRightMap, true)
	slot0:UpdateAutoFightDisplay()
	slot0:UpdateAutoSwitchDisplay()
end

slot0_0.HideMapRight = function(slot0)
	setActive(slot0.rtRightMap, false)
end

slot0_0.HideMapRightCompass = function(slot0)
end

slot0_0.HideMapRightMemo = function(slot0)
end

slot0_0.NewMapRight = function(slot0_1, slot1)
	local slot5, slot2_1
	slot2_1 = WSMapRight.New()
	slot2_1.transform = slot1
	slot2_1.wsPool = slot0_1.wsPool
	slot2_1.wsTimer = slot0_1.wsTimer

	slot2_1:Setup()
	slot2_1:OnUpdateInfoBtnTip()
	slot2_1:OnUpdateHelpBtnTip()
	onButton(slot0_1, slot2_1.btnOrder, function ()
		slot0_1:Op("OpShowOrderPanel")
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnScan, function ()
		slot0_1:Op("OpShowScannerPanel")
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnDefeat, function ()
		slot2_1:OnUpdateHelpBtnTip(true)
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldHelpMediator,
			viewComponent = WorldHelpLayer,
			data = {
				titleId = 4,
				pageId = 5
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnDetail, function ()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldDetailMediator,
			viewComponent = WorldDetailLayer,
			data = {
				fleetId = nowWorld():GetActiveMap():GetFleet().id
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnInformation, function ()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldInformationMediator,
			viewComponent = WorldInformationLayer,
			data = {
				fleetId = nowWorld():GetActiveMap():GetFleet().id
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnInventory, function ()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldInventoryMediator,
			viewComponent = WorldInventoryLayer,
			data = {
				currentFleetIndex = nowWorld():GetActiveMap().findex
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnTransport, function ()
		slot0_1:OnClickTransport()
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnPort, function ()
		local slot0, slot1
		slot0 = nowWorld():GetActiveMap()
		slot1 = slot0:GetFleet()

		if slot0:GetCell(slot1.row, slot1.column):ExistEnemy() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_port_inbattle"))

			return
		end

		slot0_1:Op("OpReqEnterPort")
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnExit, function ()
		local slot1, slot0_2
		slot0_2 = nowWorld():GetActiveMap()
		slot1 = {}

		if slot0_2:CheckFleetSalvage(true) then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("world_catsearch_leavemap"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot1, function ()
			slot0_1:Op("OpReqJumpOut", slot0_2.gid)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.btnHelp, function ()
		slot2_1:OnUpdateHelpBtnTip(true)
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldHelpMediator,
			viewComponent = WorldHelpLayer
		}))
	end, SFX_PANEL)

	slot5 = slot2_1.toggleAutoFight

	onButton(slot0_1, slot5:Find("off"), function ()
		local slot0
		slot0 = slot0_1

		slot0:Op("OpCall", function (slot0)
			local slot1, slot2_3
			slot0()

			slot1 = {}

			if PlayerPrefs.GetInt("first_auto_fight_mark", 0) == 0 then
				table.insert(slot1, function (slot0)
					PlayerPrefs.SetInt("first_auto_fight_mark", 1)
					slot0_1:Op("OpOpenLayer", Context.New({
						mediator = WorldHelpMediator,
						viewComponent = WorldHelpLayer,
						data = {
							titleId = 2,
							pageId = 8
						},
						onRemoved = slot0
					}))
				end)
			end

			slot2_3 = nowWorld()

			if slot2_3:IsSystemOpen(WorldConst.SystemOrderSubmarine) and PlayerPrefs.GetInt("world_sub_auto_call", 0) == 1 and slot2_3:GetActiveMap():GetConfig("instruction_available")[1] == 1 and slot2_3:CanCallSubmarineSupport() and not slot2_3:IsSubmarineSupporting() then
				local slot3_3
				slot3_3 = slot2_3:CalcOrderCost(WorldConst.OpReqSub)

				if slot3_3 <= PlayerPrefs.GetInt("world_sub_call_line", 0) and slot3_3 <= slot2_3.staminaMgr:GetTotalStamina() then
					if slot3_3 > 0 then
						table.insert(slot1, function (slot0_4)
							local slot1
							slot1 = pg.MsgboxMgr.GetInstance()

							slot1:ShowMsgBox({
								content = i18n("world_instruction_submarine_2", setColorStr(slot3_3, COLOR_GREEN)),
								onYes = function ()
									PlayerPrefs.SetInt("autoSubIsAcitve" .. AutoSubCommand.GetAutoSubMark(SYSTEM_WORLD), 1)
									slot0_1:Op("OpReqSub", slot0_4)
								end,
								onNo = slot0_4
							})
						end)
					else
						PlayerPrefs.SetInt("autoSubIsAcitve" .. AutoSubCommand.GetAutoSubMark(SYSTEM_WORLD), 1)
						table.insert(slot1, function (slot0)
							slot0_1:Op("OpReqSub", slot0)
						end)
					end
				end
			end

			seriesAsync(slot1, function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_tip_bigworld_begin"))
				getProxy(MetaCharacterProxy):setMetaTacticsInfoOnStart()
				PlayerPrefs.SetInt("world_skip_precombat", 1)
				PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
				slot2_3:TriggerAutoFight(true)
				slot0_1:Op("OpInteractive")
			end)
		end)
	end, SFX_PANEL)

	slot5 = slot2_1.toggleAutoFight

	onButton(slot0_1, slot5:Find("on"), function ()
		local slot0
		slot0 = slot0_1

		slot0:Op("OpCall", function (slot0)
			slot0()
			nowWorld():TriggerAutoFight(false)
			slot0_1:Op("OpInteractive")
		end)
	end, SFX_PANEL)

	slot5 = slot2_1.toggleAutoSwitch

	onButton(slot0_1, slot5:Find("off"), function ()
		slot0_1:Op("OpOpenLayer", Context.New({
			mediator = WorldSwitchPlanningMediator,
			viewComponent = WorldSwitchPlanningLayer
		}))
	end, SFX_PANEL)

	slot5 = slot2_1.toggleAutoSwitch

	onButton(slot0_1, slot5:Find("on"), function ()
		local slot0
		slot0 = slot0_1

		slot0:Op("OpCall", function (slot0)
			slot0()
			nowWorld():TriggerAutoFight(false)
			slot0_1:Op("OpInteractive")
		end)
	end, SFX_PANEL)

	return slot2_1
end

slot0_0.DisposeMapRight = function(slot0)
	if slot0.wsMapRight then
		slot0:HideMapRight()
		slot0.wsMapRight:Dispose()

		slot0.wsMapRight = nil
	end
end

slot0_0.DisplayMapOut = function(slot0)
	slot0.wsMapOut = slot0.wsMapOut or slot0:NewMapOut(slot0.rtOutMap)

	setActive(slot0.rtOutMap, true)
end

slot0_0.HideMapOut = function(slot0)
	setActive(slot0.rtOutMap, false)
end

slot0_0.NewMapOut = function(slot0, slot1)
	slot2 = WSMapOut.New()
	slot2.transform = slot1

	slot2:Setup()

	return slot2
end

slot0_0.DisposeMapOut = function(slot0)
	if slot0.wsMapOut then
		slot0:HideMapOut()
		slot0.wsMapOut:Dispose()

		slot0.wsMapOut = nil
	end
end

slot0_0.OnUpdateProgress = function(slot0, slot1, slot2, slot3, slot4)
	slot0:UpdateSystemOpen()

	if slot0.wsMapRight then
		slot0.wsMapRight:OnUpdateHelpBtnTip()
	end
end

slot0_0.OnUpdateScale = function(slot0, slot1, slot2, slot3)
	if slot0.wsAtlas and not slot0.wsAtlasBottom:CheckIsTweening() then
		slot0.wsAtlas:UpdateScale(slot3)
	end
end

slot0_0.OnModelSelectMap = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if slot3 then
		slot0:ShowSubView("FloatPanel", {
			slot3,
			slot4,
			slot5,
			slot2
		})
	else
		slot0:HideSubView("FloatPanel")
	end
end

slot0_0.OnUpdateSubmarineSupport = function(slot0, slot1)
	slot0.wsMap:UpdateSubmarineSupport()

	if slot0.wsMapLeft then
		slot0.wsMapLeft:OnUpdateSubmarineSupport()
	end
end

slot0_0.OnUpdateDaily = function(slot0)
	if slot0.wsAtlasBottom then
		setActive(slot0.wsAtlasBottom.btnDailyTask:Find("tip"), nowWorld():GetTaskProxy():canAcceptDailyTask())
	end
end

slot0_0.OnFleetSelected = function(slot0, slot1, slot2)
	if slot2.selected then
		slot0.wsDragProxy:Focus(slot2.transform.position, nil, LeanTweenType.easeInOutSine)
	end
end

slot0_0.OnSelectFleet = function(slot0, slot1, slot2, slot3)
	if slot3 == nowWorld():GetActiveMap():GetFleet() then
		slot0:Op("OpMoveCamera", 0, 0.1)
	else
		slot0:Op("OpReqSwitchFleet", slot3)
	end
end

slot0_0.OnClickCell = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = nowWorld():GetActiveMap()
	slot4 = slot3:GetFleet()
	slot5 = slot3:GetCell(slot1, slot2)
	slot6 = slot3:FindFleet(slot5.row, slot5.column)

	if slot6 and slot6 ~= slot4 then
		slot0_1:Op("OpReqSwitchFleet", slot6)
	elseif slot3:CheckInteractive() then
		slot0_1:Op("OpInteractive", true)
	elseif slot3:IsSign(slot1, slot2) and ManhattonDist({
		row = slot4.row,
		column = slot4.column
	}, {
		row = slot5.row,
		column = slot5.column
	}) <= 1 then
		slot0_1:Op("OpTriggerSign", slot4, slot5:GetEventAttachment(), function ()
			slot0_1:Op("OpInteractive")
		end)
	elseif slot3:CanLongMove(slot4) then
		slot0_1:Op("OpLongMoveFleet", slot4, slot5.row, slot5.column)
	else
		slot0_1:Op("OpReqMoveFleet", slot4, slot5.row, slot5.column)
	end
end

slot0_0.OnClickTransport = function(slot0_1)
	if slot0_1.svScannerPanel:isShowing() then
		return
	end

	slot0_1:Op("OpCall", function (slot0)
		local slot1
		slot0()

		slot1 = slot0_1

		slot1:QueryTransport(function ()
			slot0_1:EnterTransportWorld()
		end)
	end)
end

slot0_0.QueryTransport = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6_1_1, slot7_1, slot8_1
	slot2 = nowWorld()
	slot3 = slot2:GetActiveMap()
	slot4 = {}

	if not slot2:IsSystemOpen(WorldConst.SystemOutMap) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("word_systemClose"))

		return
	end

	if slot3:CheckAttachmentTransport() == "story" then
		local slot6_1
		slot6_1 = pg.gameset.world_transfer_eventstory.description[1]

		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpRaw("OpStory", slot6_1, true, true, false, function (slot0)
				if slot0 == 1 then
					slot0_2()
				end
			end)
		end)
	end

	if slot2:IsSubmarineSupporting() and slot3:GetSubmarineFleet():GetAmmo() > 0 then
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("world_instruction_submarine_6"),
				onYes = slot0
			})
		end)
	end

	if slot3:CheckFleetSalvage(true) then
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("world_catsearch_leavemap"),
				onYes = slot0
			})
		end)
	end

	slot6_1_1 = nil

	for slot10, slot11 in ipairs(slot3:GetNormalFleets()) do
		for slot15, slot16 in ipairs(slot11:GetCarries()) do
			if slot16.config.out_story ~= "" then
				slot6_1_1 = slot16.config.out_story
			end
		end
	end

	if slot6_1_1 then
		table.insert(slot4, function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:OpRaw("OpStory", slot6_1_1, true, true, false, function (slot0)
				if slot0 == 1 then
					slot0_2()
				end
			end)
		end)
	end

	slot7_1, slot8_1 = slot3:CkeckTransport()

	if not slot7_1 then
		table.insert(slot4, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = slot8_1,
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot4, function ()
		return slot1_1(slot7_1)
	end)
end

slot0_0.OnUpdateEventTips = function(slot0, slot1, slot2)
	if slot0.wsMapRight then
		slot0.wsMapRight:OnUpdateEventTips()
	end

	if slot0.wsMapTop then
		slot0.wsMapTop:OnUpdatePoison()
	end
end

slot0_0.OnClickMap = function(slot0, slot1, slot2)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

	slot3 = slot0.wsMap.map
	slot5 = slot3.bottom
	slot6 = slot3.left
	slot7 = slot3.right

	if slot1 < slot3.top or slot5 < slot1 or slot2 < slot6 or slot7 < slot2 then
		slot0:OnClickTransport()
	else
		slot0:OnClickCell(slot1, slot2)
	end
end

slot0_0.CheckScannerEnable = function(slot0, slot1, slot2)
	local slot4, slot5
	if nowWorld():IsSystemOpen(WorldConst.SystemScanner) then
		slot4 = slot0.wsMap.map:GetCell(slot1, slot2)

		if slot4 and slot4:GetInFOV() and not slot4:InFog() then
			slot5 = slot4:GetScannerAttachment()

			if slot5 then
				return slot5, slot0.camera:WorldToScreenPoint(slot0.wsMap:GetCell(slot1, slot2).rtAttachments.position)
			end
		end
	end
end

slot0_0.OnLongPressMap = function(slot0, slot1, slot2)
	if not slot0.svScannerPanel:isShowing() then
		slot3, slot4 = slot0:CheckScannerEnable(slot1, slot2)

		if slot3 then
			slot0:Op("OpShowScannerPanel", slot3, slot4)
		end
	end
end

slot0_0.OnAchievementAchieved = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	if slot3 then
		for slot8, slot9 in ipairs(slot3) do
			pg.TipsMgr.GetInstance():ShowTips(slot9)
		end
	end

	if slot4 then
		slot5 = nowWorld()

		if slot5.isAutoFight then
			slot5:AddAutoInfo("message", i18n("autofight_discovery", slot4.config.target_desc))
		else
			table.insert(slot0.achievedList, {
				slot4,
				slot0.wsMapRight.btnInformation.position
			})
		end
	end
end

slot0_0.DoAnim = function(slot0_1, slot1_1, slot2_1)
	slot0_1:downloadWorldResList(slot0_1:getUIAnimResList(slot1_1), function ()
		local slot0
		slot0 = slot0_1.wsAnim

		if not slot0:GetAnim(slot1_1) then
			slot0:SetAnim(slot1_1, slot0_1:NewUIAnim(slot1_1))
		end

		slot0:GetAnim(slot1_1):Play(slot2_1)
	end)
end

slot0_0.NewUIAnim = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = UIAnim.New()

	slot2_1:Setup(slot1)
	slot2_1:AddListener(UIAnim.EventLoaded, function ()
		slot2_1.transform:SetParent(slot0_1.rtTop, false)
	end)
	slot2_1:Load()

	return slot2_1
end

slot0_0.DoStrikeAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:downloadWorldResList(slot0_1:getStrikeAnimResList(slot1_1, slot2_1), function ()
		local slot0
		slot0 = slot0_1.wsAnim

		if not slot0:GetAnim(slot1_1) then
			slot0:SetAnim(slot1_1, slot0_1:NewStrikeAnim(slot1_1, slot2_1))
		else
			slot0:GetAnim(slot1_1):ReloadShip(slot2_1)
		end

		slot0:GetAnim(slot1_1):Play(slot3_1)
	end)
end

slot0_0.NewStrikeAnim = function(slot0_1, slot1, slot2)
	local slot3_1
	slot3_1 = UIStrikeAnim.New()

	slot3_1:Setup(slot1, slot2)
	slot3_1:AddListener(UIStrikeAnim.EventLoaded, function ()
		slot3_1.transform:SetParent(slot0_1.rtTop, false)
	end)
	slot3_1:Load()

	return slot3_1
end

slot0_0.StopAnim = function(slot0)
	slot0.wsAnim:Stop()
end

slot0_0.UpdateSystemOpen = function(slot0)
	local slot1, slot2, slot4, slot6, slot8, slot9
	slot1 = nowWorld()

	if slot0:GetInMap() then
		slot2 = slot1:GetActiveMap()
		slot0.wsMapLeft.onAgonyClickEnabled = slot1:IsSystemOpen(WorldConst.SystemInventory)

		setActive(slot0.wsMapRight.btnInventory, slot1:IsSystemOpen(WorldConst.SystemInventory))
		setActive(slot0.wsMapRight.btnTransport, slot1:IsSystemOpen(WorldConst.SystemOutMap))
		setActive(slot0.wsMapRight.btnDetail, slot1:IsSystemOpen(WorldConst.SystemFleetDetail))
		setActive(slot0.wsMapRight.rtCompassPanel, slot1:IsSystemOpen(WorldConst.SystemCompass))
		setActive(slot0.wsMapRight.toggleAutoFight, slot2:CanAutoFight())
		setActive(slot0.wsMapRight.toggleAutoSwitch, slot1:IsSystemOpen(WorldConst.SystemAutoSwitch))
	else
		setActive(slot0.wsAtlasBottom.btnBoss, slot1:IsSystemOpen(WorldConst.SystemWorldBoss))

		slot4 = WorldBossConst.CanUnlockCurrBoss()
		slot7 = slot0.wsAtlasBottom.btnBoss
		slot8 = slot7

		setActive(slot7.Find(slot8, "tip"), slot1:GetBossProxy():NeedTip() or slot4 or WorldBossConst.AnyArchivesBossCanGetAward())
		setActive(slot0.wsAtlasBottom.btnBoss:Find("sel"), not (not slot1:GetBossProxy():ExistSelfBoss() and not slot4))

		slot6 = slot0.rtTopAtlas:Find("reset_coutdown")

		onButton(slot0, slot6, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = i18n("world_reset_tip")
			})
		end, SFX_PANEL)

		slot7 = slot1:IsSystemOpen(WorldConst.SystemResetCountDown) and slot1:CheckResetProgress()

		setActive(slot6, slot7)

		if slot7 then
			slot9 = math.floor(slot1:GetResetWaitingTime() / 86400)

			if slot9 > 0 then
				setText(slot6:Find("Text"), i18n("world_reset_1", string.format("  %d  ", slot9)))
			elseif slot9 == 0 then
				setText(slot6:Find("Text"), i18n("world_reset_2", string.format("  %d  ", 0)))
			elseif slot9 < 0 then
				setText(slot6:Find("Text"), i18n("world_reset_3"))
			end
		end

		setActive(slot0.wsAtlasBottom.btnShop, slot1:IsSystemOpen(WorldConst.SystemResetShop))
		setActive(slot0.wsAtlasBottom.btnDailyTask:Find("mask"), not slot1:IsSystemOpen(WorldConst.SystemDailyTask))
		setActive(slot0.wsAtlasRight.btnSwitch, slot1:IsSystemOpen(WorldConst.SystemAutoSwitch))
		setActive(slot0.wsAtlasRight.btnDelegate, slot1:IsSystemOpen(WorldConst.SystemAutoSwitch))
	end

	setActive(slot0.resAtlas._tf, slot1:IsSystemOpen(WorldConst.SystemResource))
	setActive(slot0.resMap._tf, slot1:IsSystemOpen(WorldConst.SystemResource))
end

slot0_0.EnterToModelMap = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		setActive(slot0_1.rtTopAtlas:Find("print/title_world"), true)
		setActive(slot0_1.rtTopAtlas:Find("print/title_view"), false)
		slot0_1.wsAtlasBottom:UpdateScale(1, true, slot0)
	end)
	table.insert(slot2, function (slot0)
		slot0_1.wsAtlas:SwitchArea(slot1_1, true, slot0)
	end)
	parallelAsync(slot2, function ()
		local slot0
		slot0 = nowWorld():GetAtlas():GetActiveEntrance()

		if slot1_1 == slot0:GetAreaId() then
			slot0_1.wsAtlas:UpdateSelect(slot0)
		end
	end)
end

slot0_0.ReturnToModelArea = function(slot0_1)
	local slot1
	slot1 = slot0_1.wsAtlas

	slot1:UpdateSelect()

	slot1 = {}

	table.insert(slot1, function (slot0)
		setActive(slot0_1.rtTopAtlas:Find("print/title_world"), false)
		setActive(slot0_1.rtTopAtlas:Find("print/title_view"), true)
		slot0_1.wsAtlasBottom:UpdateScale(0, true, slot0)
	end)
	table.insert(slot1, function (slot0)
		slot0_1.wsAtlas:SwitchArea(nil, true, slot0)
	end)
	parallelAsync(slot1, function ()
	end)
end

slot0_0.EnterTransportWorld = function(slot0_1, slot1_1)
	local slot3, slot2_1
	slot2_1 = nowWorld()
	slot1_1 = slot1_1 or {
		entrance = slot2_1:GetActiveEntrance()
	}
	slot3 = {}

	if slot0_1:GetInMap() then
		table.insert(slot3, function (slot0)
			slot0_1:Op("OpSetInMap", false, slot0)
		end)
	elseif not slot0_1.wsAtlas.nowArea then
		table.insert(slot3, function (slot0)
			slot0_1.wsAtlas:SwitchArea(slot1_1.entrance:GetAreaId(), false, slot0)
		end)
	end

	seriesAsync(slot3, function ()
		local slot0
		slot0_1.wsAtlas:UpdateSelect()
		slot0_1.wsAtlas:UpdateSelect(slot1_1.entrance, slot1_1.mapId, slot1_1.mapTypes)

		slot0 = slot0_1.wsAtlas

		slot0:DisplayTransport(slot0_1.contextData.displayTransDic or {}, function ()
			slot0_1.contextData.displayTransDic = Clone(slot2_1:GetAtlas().transportDic)
		end)
	end)
end

slot0_0.BackToMap = function(slot0)
	if slot0.wsAtlas:CheckIsTweening() then
		return
	end

	slot0:Op("OpSetInMap", true)
end

slot0_0.DisplayEnv = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = checkExist(nowWorld():GetActiveMap(), {
		"config"
	}, {
		"map_bg"
	}, {
		1
	})
	slot2_1 = slot2_1 or "model_bg"
	slot3 = {}

	if slot0_1.rtEnvBG:GetComponent(typeof(Image)).sprite.name ~= slot2_1 then
		table.insert(slot3, function (slot0)
			slot0_1:downloadWorldResList({
				"world/map/" .. slot2_1
			}, slot0)
		end)
		table.insert(slot3, function (slot0_2)
			LoadSpriteAsync("world/map/" .. slot2_1, slot2_1, function (slot0)
				setImageSprite(slot0_1.rtEnvBG, slot0)

				return slot0_2()
			end)
		end)
	end

	seriesAsync(slot3, slot1)
end

slot0_0.ScreenPos2MapPos = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot0.wsMap
	slot3 = slot2.map
	slot4 = slot0.camera:ScreenPointToRay(slot1)
	slot6, slot7 = Plane.New(slot2.rtQuads.forward, -Vector3.Dot(slot2.rtQuads.position, slot2.rtQuads.forward)):Raycast(slot4)

	if slot6 then
		slot9 = slot2.rtQuads:InverseTransformPoint(slot4:GetPoint(slot7))

		return slot3.theme:Y2Row(slot9.y), slot3.theme:X2Column(slot9.x)
	end
end

slot0_0.BuildCutInAnim = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot0_1.tfAnim = slot0_1.rtPanelList:Find(slot1_1 .. "(Clone)")
	slot3 = {}

	if not slot0_1.tfAnim then
		table.insert(slot3, function (slot0)
			slot0_1:downloadWorldResList({
				"ui/" .. slot1_1
			}, slot0)
		end)
		table.insert(slot3, function (slot0_2)
			LoadAnyAsync("ui/" .. slot1_1, "", typeof(GameObject), function (slot0)
				slot0:SetActive(false)

				slot0_1.tfAnim = tf(slot0)

				slot0_1.tfAnim:SetParent(slot0_1.rtPanelList, false)

				return slot0_2()
			end)
		end)
	end

	table.insert(slot3, function (slot0_2)
		slot0_1.inCutIn = true

		slot0_1.tfAnim:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			if not IsNil(slot0_1.tfAnim) then
				slot0_1.inCutIn = false

				slot0_1:UnOverlayPanel(slot0_1.tfAnim, slot0_1.rtPanelList)
				setActive(slot0_1.tfAnim, false)

				return slot0_2()
			end
		end)
		slot0_1:OverlayPanel(slot0_1.tfAnim)
		setActive(slot0_1.tfAnim, true)
	end)
	seriesAsync(slot3, function ()
		return existCall(slot2_1)
	end)
end

slot0_0.PlaySound = function(slot0_1, slot1, slot2)
	local slot3
	if slot0_1.cueName then
		pg.CriMgr.GetInstance():StopSE_V3()

		slot0_1.cueName = nil
	end

	slot3 = pg.CriMgr.GetInstance()

	slot3:PlaySE_V3(slot1, function ()
		slot0_1.cueName = nil
	end)

	return existCall(slot2)
end

slot0_0.ChangeTopRaycasts = function(slot0, slot1)
	GetOrAddComponent(slot0.rtTop, typeof(CanvasGroup)).blocksRaycasts = tobool(slot1)
end

slot0_0.DoTopBlock = function(slot0_1, slot1_1)
	slot0_1:ChangeTopRaycasts(false)

	return function (...)
		slot0_1:ChangeTopRaycasts(true)

		return existCall(slot1_1, ...)
	end
end

slot0_0.SetMoveQueue = function(slot0, slot1)
	slot0:ReContinueMoveQueue()

	slot0.moveQueue = slot1
end

slot0_0.ClearMoveQueue = function(slot0)
	slot0:DisplayMoveStopClick(false)

	slot0.moveQueueInteractive = true

	if #slot0.moveQueue > 0 then
		slot0.moveQueue = {}
	end

	slot0:ShowFleetMoveTurn(false)
end

slot0_0.DoQueueMove = function(slot0_1, slot1)
	local slot2, slot3, slot4
	assert(#slot0_1.moveQueue > 0, "without move queue")
	slot0_1:DisplayMoveStopClick(true)

	slot2 = nowWorld():GetActiveMap()
	slot3 = _.detect(slot0_1.moveQueue, function (slot0)
		return slot0.stay
	end)

	if #slot0_1.moveQueue == 1 and slot2:IsSign(slot3.row, slot3.column) then
		slot0_1:ClearMoveQueue()

		slot4 = slot2:GetCell(slot3.row, slot3.column)

		slot0_1:Op("OpTriggerSign", slot1, slot4:GetEventAttachment(), function ()
			slot0_1:Op("OpInteractive")
		end)
	else
		slot0_1:ReContinueMoveQueue()
		slot0_1:ShowFleetMoveTurn(true)
		slot0_1:Op("OpReqMoveFleet", slot1, slot3.row, slot3.column)
	end
end

slot0_0.CheckMoveQueue = function(slot0, slot1)
	local slot2
	if #slot0.moveQueue < #slot1 or #slot1 == 0 then
		slot0:ClearMoveQueue()
	else
		slot2 = slot1[#slot1]

		if slot0.moveQueue[#slot1].row ~= slot2.row or slot0.moveQueue[#slot1].column ~= slot2.column then
			slot0:ClearMoveQueue()
		else
			for slot6 = 1, #slot1 do
				table.remove(slot0.moveQueue, 1)
			end

			if #slot0.moveQueue == 0 then
				slot0:ResetLostMoveQueueCount()

				slot0.moveQueueInteractive = true
			end
		end
	end
end

slot0_0.InteractiveMoveQueue = function(slot0)
	if slot0.moveQueueInteractive then
		slot0:ClearMoveQueue()
	else
		slot0:DisplayMoveStopClick(false)

		slot0.moveQueueInteractive = true
	end
end

slot0_0.ReContinueMoveQueue = function(slot0)
	slot0.moveQueueInteractive = false
end

slot0_0.CheckLostMoveQueueCount = function(slot0)
	slot0.lostMoveQueueCount = defaultValue(slot0.lostMoveQueueCount, 0) + 1

	return WorldConst.AutoFightLoopCountLimit < slot0.lostMoveQueueCount
end

slot0_0.ResetLostMoveQueueCount = function(slot0, slot1)
	if slot1 then
		slot0.inLoopAutoFight = true
	end

	slot0.lostMoveQueueCount = 0
end

slot0_0.DisplayMoveStopClick = function(slot0, slot1)
	setActive(slot0.rtClickStop, slot1)

	if slot1 then
		slot2 = nowWorld().isAutoFight

		setActive(slot0.rtClickStop:Find("long_move"), not slot2)
		setActive(slot0.rtClickStop:Find("auto_fight"), slot2)
	end
end

slot0_0.ShowFleetMoveTurn = function(slot0, slot1)
	if slot0.wsMap then
		if slot1 then
			slot0.wsMap:GetFleet():PlusMoveTurn()
		else
			slot0.wsMap:GetFleet():ClearMoveTurn()
		end
	end
end

slot0_0.GetAllPessingAward = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot6, slot2_1
	slot2_1 = nowWorld()
	slot3 = slot2_1:GetAtlas()
	slot4 = {}

	for slot8, slot9 in pairs(slot2_1.pressingAwardDic) do
		if slot9.flag then
			local slot10_1, slot11_1
			slot2_1:FlagMapPressingAward(slot8)
			slot3:MarkMapTransport(slot8)

			slot10_1 = pg.world_event_complete[slot9.id]
			slot11_1 = slot10_1.event_reward_slgbuff

			if #slot11_1 > 0 then
				slot4[slot11_1[1]] = defaultValue(slot4[slot11_1[1]], 0) + slot11_1[2]
			end
		end
	end

	slot5 = slot2_1:GetActiveMap()

	if not slot5.visionFlag and slot2_1:IsMapVisioned(slot5.id) then
		slot5:UpdateVisionFlag(true)
	end

	if slot0_1.wsAtlas then
		slot0_1.wsAtlas:OnUpdatePressingAward()
	end

	slot6 = {}

	for slot10_1, slot11_1 in pairs(slot4) do
		table.insert(slot6, function (slot0)
			slot0_1:ShowSubView("GlobalBuff", {
				{
					id = slot10_1,
					floor = slot11_1,
					before = slot2_1:GetGlobalBuff(slot10_1):GetFloor()
				},
				slot0
			})
		end)
		table.insert(slot6, function (slot0)
			slot2_1:AddGlobalBuff(slot10_1, slot11_1)
			slot0()
		end)
	end

	seriesAsync(slot6, function ()
		return existCall(slot1_1)
	end)
end

slot0_0.GetDelegatedAwards = function(slot0_1, slot1, slot2_1, slot3_1, slot4)
	local slot6, slot7, slot8, slot15, slot5_1, slot9_1
	slot5_1 = nowWorld()
	slot6 = slot5_1:GetAtlas()
	slot7 = {}

	for slot11, slot12 in ipairs(slot1) do
		local slot13_1
		slot13_1 = slot5_1.pressingAwardDic[slot12]

		if slot13_1.flag then
			local slot14_1
			slot5_1:FlagMapPressingAward(slot12)
			slot6:MarkMapTransport(slot12)

			slot14_1 = pg.world_event_complete[slot13_1.id]
			slot15 = slot14_1.event_reward_slgbuff

			if #slot15 > 0 then
				slot7[slot15[1]] = defaultValue(slot7[slot15[1]], 0) + slot15[2]
			end
		end
	end

	if slot0_1.wsAtlas then
		slot0_1.wsAtlas:OnUpdatePressingAward()
	end

	slot8 = {}
	slot9_1 = {}

	for slot13_1, slot14_1 in pairs(slot7) do
		table.insert(slot8, function (slot0)
			local slot1
			slot1 = {
				id = slot13_1,
				floor = slot14_1,
				before = slot5_1:GetGlobalBuff(slot13_1):GetFloor()
			}

			table.insert(slot9_1, slot1)
			slot0_1:ShowSubView("GlobalBuff", {
				slot1,
				slot0
			})
		end)
		table.insert(slot8, function (slot0)
			slot5_1:AddGlobalBuff(slot13_1, slot14_1)
			slot0()
		end)
	end

	if #slot2_1 > 0 then
		table.insert(slot8, function (slot0)
			slot0_1:Op("OpOpenLayer", Context.New({
				viewComponent = WorldChapterAutoRewardLayer,
				mediator = WorldChapterAutoRewardMediator,
				data = {
					awards = slot2_1,
					buffInfos = slot9_1,
					proficiency = slot3_1,
					onClose = slot0
				}
			}))
		end)
	end

	seriesAsync(slot8, slot4)
end

slot0_0.CheckGuideSLG = function(slot0, slot1_1, slot2)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = nowWorld()
	slot4 = {}

	table.insert(slot4, {
		"WorldG007",
		function ()
			local slot0, slot1
			slot0 = slot1_1:GetPort()

			if slot0 and not slot0:IsTempPort() then
				slot1 = slot1_1:GetFleet()

				return not slot1_1:GetCell(slot1.row, slot1.column):ExistEnemy()
			end
		end
	})
	table.insert(slot4, {
		"WorldG111",
		function ()
			return slot1_1:canExit()
		end
	})
	table.insert(slot4, {
		"WorldG112",
		function ()
			local slot0
			slot0 = slot3_1:GetActiveEntrance()

			return slot0.becomeSairen and slot0:GetSairenMapId() == slot1_1.id
		end
	})
	table.insert(slot4, {
		"WorldG124",
		function ()
			return slot3_1:IsSystemOpen(WorldConst.SystemOrderSubmarine) and slot1_1:GetConfig("instruction_available")[1] ~= 0 and slot3_1:CanCallSubmarineSupport()
		end
	})
	table.insert(slot4, {
		"WorldG162",
		function ()
			local slot1
			slot1 = slot1_1

			return _.any(slot1:GetNormalFleets(), function (slot0)
				return _.any(slot0:GetShips(true), function (slot0)
					return slot0:IsBroken()
				end)
			end)
		end
	})
	table.insert(slot4, {
		"WorldG163",
		function ()
			local slot0
			slot0 = slot3_1
			slot0 = slot0:GetTaskProxy()

			return underscore.any(slot0:getDoingTaskVOs(), function (slot0)
				return not slot0:IsAutoSubmit() and slot0:isFinished()
			end)
		end
	})
	table.insert(slot4, {
		"WorldG164",
		function ()
			return slot1_1:CheckFleetSalvage(true)
		end
	})
	table.insert(slot4, {
		"WorldG181",
		function ()
			return slot3_1:GetInventoryProxy():GetItemCount(102) > 0
		end
	})
	table.insert(slot4, {
		"WorldG191",
		function ()
			return WorldBossConst.CanUnlockCurrBoss() and nowWorld():IsSystemOpen(WorldConst.SystemWorldBoss)
		end
	})

	slot5_1 = _.filter(slot1_1:FindAttachments(WorldMapAttachment.TypeEvent), function (slot0)
		return slot0:IsAlive()
	end)

	for slot9, slot10_1 in ipairs(pg.gameset.world_guide_event.description) do
		table.insert(slot4, {
			slot10_1[2],
			function ()
				return _.any(slot5_1, function (slot0)
					return slot0.id == slot10_1[1]
				end)
			end
		})
	end

	slot6 = pg.NewStoryMgr.GetInstance()

	for slot10, slot11 in ipairs(slot4) do
		if not slot6:IsPlayed(slot11[1]) and slot11[2]() then
			WorldGuider.GetInstance():PlayGuide(slot11[1])

			return true
		end
	end

	return false
end

slot0_0.CheckEventForMsg = function(slot0, slot1)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0.player.level, "EventMediator") and getProxy(EventProxy).eventForMsg
end

slot0_0.OpenPortLayer = function(slot0, slot1)
	slot0:Op("OpOpenLayer", Context.New({
		mediator = WorldPortMediator,
		viewComponent = WorldPortLayer,
		data = slot1
	}))
end

slot0_0.ShowTransportMarkOverview = function(slot0, slot1, slot2_1)
	if nowWorld():GetActiveMap():CheckFleetSalvage(true) then
		slot0:Op("OpShowMarkOverview", slot1, function ()
			pg.NewStoryMgr.GetInstance():Play(pg.gameset.world_catsearch_special.description[1], slot2_1, true)
		end)
	else
		slot0:Op("OpShowMarkOverview", slot1, slot2_1)
	end
end

slot0_0.UpdateAutoFightDisplay = function(slot0)
	slot0:ClearMoveQueue()

	slot1 = nowWorld().isAutoFight

	if slot0.wsMapRight then
		setActive(slot0.wsMapRight.toggleAutoFight:Find("off"), not slot1)
		setActive(slot0.wsMapRight.toggleAutoFight:Find("on"), slot1)
		setActive(slot0.wsMapRight.toggleSkipPrecombat, not slot1)
		triggerToggle(slot0.wsMapRight.toggleSkipPrecombat, PlayerPrefs.GetInt("world_skip_precombat", 0) == 1)
	end
end

slot0_0.UpdateAutoSwitchDisplay = function(slot0)
	slot1 = nowWorld().isAutoSwitch

	if slot0.wsMapRight then
		setActive(slot0.wsMapRight.toggleAutoSwitch:Find("off"), not slot1)
		setActive(slot0.wsMapRight.toggleAutoSwitch:Find("on"), slot1)
	end
end

slot0_0.GuideShowScannerEvent = function(slot0, slot1)
	local slot2
	assert(slot0.svScannerPanel:isShowing(), "scanner mode is closed")

	slot2 = slot0.wsMap.map:FindAttachments(WorldMapAttachment.TypeEvent, slot1)

	assert(#slot2 == 1, "event number error: " .. #slot2)

	slot3, slot4 = slot0:CheckScannerEnable(slot2[1].row, slot2[1].column)

	assert(slot3, "without scanner attachment")
	slot0.svScannerPanel:ActionInvoke("DisplayWindow", slot3, slot4)
end

slot0_0.DisplayAwards = function(slot0_1, slot1, slot2_1, slot3)
	local slot4_1, slot5_1
	slot4_1 = {}
	slot5_1 = {}

	for slot9, slot10 in ipairs(slot1) do
		if slot10.type == DROP_TYPE_WORLD_COLLECTION then
			table.insert(slot5_1, slot10)
		else
			table.insert(slot4_1, slot10)
		end
	end

	seriesAsync({
		function (slot0)
			if #slot4_1 == 0 then
				return slot0()
			end

			slot2_1.items = slot4_1
			slot2_1.removeFunc = slot0

			slot0_1:emit(BaseUI.ON_WORLD_ACHIEVE, slot2_1)
		end,
		function (slot0)
			local slot1
			slot1 = slot5_1[1]

			if not slot1 then
				slot0()

				return
			end

			assert(WorldCollectionProxy.GetCollectionType(slot1.id) == WorldCollectionProxy.WorldCollectionType.FILE, string.format("collection drop type error#%d", slot1.id))
			slot0_1:emit(WorldMediator.OnOpenLayer, Context.New({
				mediator = WorldMediaCollectionFilePreviewMediator,
				viewComponent = WorldMediaCollectionFilePreviewLayer,
				data = {
					collectionId = slot1.id
				},
				onRemoved = slot0
			}))
		end
	}, slot3)
end

slot0_0.DisplayPhaseAction = function(slot0_1, slot1)
	local slot2
	slot2 = {}

	while #slot1 > 0 do
		local slot3_1, slot4_1
		slot3_1 = nowWorld()
		slot4_1 = table.remove(slot1, 1)

		table.insert(slot2, function (slot0)
			if slot4_1.anim then
				slot0_1:BuildCutInAnim(slot4_1.anim, slot0)
			elseif slot4_1.story then
				if slot3_1.isAutoFight then
					slot0()
				else
					pg.NewStoryMgr.GetInstance():Play(slot4_1.story, slot0, true)
				end
			elseif slot4_1.drops then
				if slot3_1.isAutoFight then
					slot3_1:AddAutoInfo("drops", slot4_1.drops)
					slot0()
				else
					slot0_1:DisplayAwards(slot4_1.drops, {}, slot0)
				end
			end
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:Op("OpInteractive")
	end)
end

slot0_0.StartAutoSwitch = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = nowWorld()
	slot2_1 = slot1:GetActiveEntrance()
	slot3_1 = slot1:GetActiveMap()

	if PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_SAFE and PlayerPrefs.GetString("auto_switch_difficult_safe", "only") == "only" and World.ReplacementMapType(slot2_1, slot3_1) ~= "complete_chapter" then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip3"))

		return
	elseif PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_TREASURE and not slot1:GetGobalFlag("treasure_flag") then
		pg.TipsMgr.GetInstance():ShowTips("without auto switch flag")

		return
	end

	slot0_1:QueryTransport(function (slot0)
		if not slot0 then
			if PlayerPrefs.GetInt("auto_switch_mode", 0) == WorldSwitchPlanningLayer.MODE_TREASURE and World.ReplacementMapType(slot2_1, slot3_1) == "teasure_chapter" then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip5"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_start_tip4"))
			end
		else
			getProxy(MetaCharacterProxy):setMetaTacticsInfoOnStart()
			PlayerPrefs.SetInt("world_skip_precombat", 1)
			PlayerPrefs.SetInt("autoBotIsAcitve" .. AutoBotCommand.GetAutoBotMark(SYSTEM_WORLD), 1)
			slot0_1:Op("OpAutoSwitchMap")
		end
	end)
end

slot0_0.MoveAndOpenLayer = function(slot0_1, slot1_1)
	local slot2
	slot2 = {}

	table.insert(slot2, function (slot0)
		slot0_1:Op("OpSetInMap", slot1_1.inMap, slot0)
	end)
	seriesAsync(slot2, function ()
		slot0_1:Op("OpOpenLayer", slot1_1.context)
	end)
end

slot0_0.GetDepth = function(slot0)
	return #slot0.wsCommands
end

slot0_0.GetCommand = function(slot0, slot1)
	return slot0.wsCommands[slot1 or slot0:GetDepth()]
end

slot0_0.Op = function(slot0, slot1, ...)
	slot0:GetCommand():Op(slot1, ...)
end

slot0_0.OpRaw = function(slot0, slot1, ...)
	slot0:GetCommand():OpRaw(slot1, ...)
end

slot0_0.OpOpen = function(slot0)
	slot1 = slot0:GetDepth()

	WorldConst.Print("open operation stack: " .. slot1 + 1)
	table.insert(slot0.wsCommands, WSCommand.New(slot1 + 1))
end

slot0_0.OpClose = function(slot0)
	local slot1
	slot1 = slot0:GetDepth()

	assert(slot1 > 0)
	WorldConst.Print("close operation stack: " .. slot1)
	slot0.wsCommands[slot1]:Dispose()
	table.remove(slot0.wsCommands, slot1)
end

slot0_0.OpClear = function(slot0)
	for slot4, slot5 in ipairs(slot0.wsCommands) do
		slot5:OpClear()
	end
end

slot0_0.OpDispose = function(slot0)
	for slot4, slot5 in ipairs(slot0.wsCommands) do
		slot5:Dispose()
	end

	slot0.wsCommands = nil
end

slot0_0.NewMapOp = function(slot0, slot1)
	local slot2
	slot2 = WBank:Fetch(WorldMapOp)
	slot2.depth = slot0:GetDepth()

	for slot6, slot7 in pairs(slot1) do
		slot2[slot6] = slot7
	end

	return slot2
end

slot0_0.RegistMapOp = function(slot0_1, slot1_1)
	assert(slot1_1, "mapOp can not be nil.")
	assert(not table.contains(slot0_1.mapOps, slot1_1), "repeated registered mapOp.")
	table.insert(slot0_1.mapOps, slot1_1)
	slot1_1:AddCallbackWhenApplied(function ()
		for slot3 = #slot0_1.mapOps, 1, -1 do
			if slot0_1.mapOps[slot3] == slot1_1 then
				table.remove(slot0_1.mapOps, slot3)
			end
		end
	end)
end

slot0_0.VerifyMapOp = function(slot0)
	local slot5
	for slot4 = #slot0.mapOps, 1, -1 do
		slot5 = table.remove(slot0.mapOps, slot4)

		if not slot5.applied then
			slot5:Apply()
		end
	end

	slot0:OpClear()
end

slot0_0.GetCompassGridPos = function(slot0, slot1, slot2, slot3)
	WorldGuider.GetInstance():SetTempGridPos(slot0.wsMapRight.wsCompass:GetMarkPosition(slot1, slot2), slot3)
end

slot0_0.GetEntranceTrackMark = function(slot0, slot1, slot2)
	WorldGuider.GetInstance():SetTempGridPos(slot0.wsMapRight.wsCompass:GetEntranceTrackMark(slot1), slot2)
end

slot0_0.GetSlgTilePos = function(slot0, slot1, slot2, slot3)
	WorldGuider.GetInstance():SetTempGridPos2(slot0.wsMap:GetCell(slot1, slot2):GetWorldPos(), slot3)
end

slot0_0.GetScannerPos = function(slot0, slot1)
	slot3 = slot0.svScannerPanel.rtWindow.transform

	WorldGuider.GetInstance():SetTempGridPos(slot0.svScannerPanel.rtPanel.transform:TransformPoint(Vector3.New(slot3.localPosition.x + slot3.rect.width * (0.5 - slot3.pivot.x), slot3.localPosition.y + slot3.rect.height * (0.5 - slot3.pivot.y), 0)), slot1)
end

slot0_0.GuideSelectModelMap = function(slot0, slot1)
	local slot2
	slot2 = nowWorld():GetEntrance(slot1)

	assert(slot0.wsAtlas, "didn't enter the world map mode")
	slot0:ClickAtlas(slot2)
end

return slot0_0
