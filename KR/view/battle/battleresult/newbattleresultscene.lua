local slot0_0, slot1_0
slot0_0 = class("NewBattleResultScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewBattleResultEmptyUI"
end

slot0_0.getGroupName = function(slot0)
	return "BattleScene"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ui/battleresult_atlas",
		"battleresultitems/resulteffect",
		"ui/newbattleresultstatisticspage",
		"ui/zhandoujiesuan_xingxing",
		"battleresultitems/ship",
		"battleresultitems/mvpbg",
		"battleresultitems/ship",
		"battleresultitems/mvp",
		"battleresultitems/metabtn",
		"battleresultitems/levelup",
		"battleresultitems/bommander",
		"battleresultitems/failedpainting"
	}

	if NewBattleResultYumiaMaterialPage.NeedShowYumiaMaterailDrop(slot0.contextData.drops) then
		table.insertto(slot1, slot0:GetYumiaMaterialRes())
	else
		table.insertto(slot1, slot0:GetNormalRes())
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.GetYumiaMaterialRes = function(slot0)
	slot1 = {}

	table.insertto(slot1, slot0:GetGradePageRes())
	table.insertto(slot1, slot0:GetDisplayAwardPageRes())
	table.insertto(slot1, slot0:GetDisplayPaintingsPageRes())
	table.insertto(slot1, slot0:GetStatisticsPageRes())
	table.insertto(slot1, slot0:GetYumiaMaterialPageRes())

	return slot1
end

slot0_0.GetNormalRes = function(slot0)
	slot1 = {}

	table.insertto(slot1, slot0:GetGradePageRes())
	table.insertto(slot1, slot0:GetDisplayAwardPageRes())
	table.insertto(slot1, slot0:GetDisplayPaintingsPageRes())
	table.insertto(slot1, slot0:GetStatisticsPageRes())

	return slot1
end

slot0_0.GetGradePageRes = function(slot0)
	local slot1, slot2
	slot1 = {
		"ui/newbattleresultgradepage",
		"battleresultitems/victory",
		"battleresultitems/failed"
	}
	slot2 = {
		"d",
		"c",
		"b",
		"a",
		"s"
	}

	for slot6, slot7 in ipairs(slot2) do
		table.insert(slot1, "battlescore/battle_score_" .. slot7 .. "/letter_" .. slot7)
		table.insert(slot1, "battlescore/battle_score_" .. slot7 .. "/label_" .. slot7)
	end

	table.insert(slot1, "battlescore/battle_score_" .. slot2[2] .. "/label_" .. "flag_destroy")

	return slot1
end

slot0_0.GetDisplayAwardPageRes = function(slot0)
	return {}
end

slot0_0.GetDisplayPaintingsPageRes = function(slot0)
	local slot2
	slot2 = {
		"ui/newbattleresultdisplaypaintingspages"
	}

	for slot7, slot8 in ipairs(slot0.contextData.oldMainShips) do
		slot9 = slot8:getPainting()

		table.insert(slot2, "painting/" .. slot9 .. "_n")
		table.insert(slot2, "paintingface/" .. slot9)
		table.insert(slot2, "squareicon/" .. slot9)
	end

	return slot2
end

slot0_0.GetStatisticsPageRes = function(slot0)
	local slot1, slot2, slot4, slot5
	slot1 = slot0.contextData
	slot2 = {
		"ui/newbattleresultstatisticspage",
		"battleresultitems/commander",
		"ui/BattleResultMetaExpUI"
	}

	for slot7, slot8 in ipairs(slot1.oldMainShips) do
		table.insert(slot2, "herohrzicon/" .. slot8:getPainting())
	end

	slot4 = slot1.commanderExps
	slot4 = slot4 or {}
	slot5 = slot4.surfaceCMD
	slot5 = slot5 or slot4.submarineCMD or {}

	for slot9 = 1, #slot5 do
		table.insert(slot2, "commandericon/" .. getProxy(CommanderProxy):getCommanderById(slot5[slot9].commander_id):getPainting())
	end

	return slot2
end

slot0_0.GetYumiaMaterialPageRes = function(slot0)
	return {
		"ui/newbattleresultyumiarewardpages"
	}
end

slot0_0.didEnter = function(slot0_1)
	slot0_1._parentTf = slot0_1._tf.parent

	slot0_1:InitData()
	slot0_1:Adjustion()
	slot0_1:SetUp(slot0_1.pages)

	if slot0_1.contextData.needVibrate then
		slot0_1:Vibrate()
	end

	slot0_1:BlurPanel(slot0_1._tf, {
		staticBlur = true,
		lockGlobalBlur = true
	})
	onDelayTick(function ()
		if slot0_1.contextData.needCloseCamera then
			slot0_1:CloseCamera()
		end
	end, 0.2)
end

slot0_0.Adjustion = function(slot0)
	local slot2, slot1_1
	slot1_1 = GetComponent(slot0._tf, typeof(AspectRatioFitter))
	slot1_1.enabled = true
	slot1_1.aspectRatio = pg.CameraFixMgr.GetInstance().targetRatio
	slot2 = pg.CameraFixMgr.GetInstance()
	slot0.camEventId = slot2:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot1_1.aspectRatio = slot1
	end)
end

slot1_0 = function(slot0)
	if SettingsConst.GetConfigSettingsActivate(SettingsConst.DisplayBattleResultPainting) then
		return
	end

	for slot5 = #slot0, 1, -1 do
		if slot0[slot5] == NewBattleResultDisplayPaintingsPage then
			table.remove(slot0, slot5)
		end
	end
end

slot0_0.InitData = function(slot0)
	local slot1
	slot1 = NewBattleResultYumiaMaterialPage.NeedShowYumiaMaterailDrop(slot0.contextData.drops) and {
		NewBattleResultGradePage,
		NewBattleResultDisplayAwardPage,
		NewBattleResultYumiaMaterialPage,
		NewBattleResultDisplayPaintingsPage,
		NewBattleResultStatisticsPage
	}
	slot0.pages = NewBattleResultSystem2Pages[slot0.contextData.system] or (slot1 or {
		NewBattleResultGradePage,
		NewBattleResultDisplayAwardPage,
		NewBattleResultDisplayPaintingsPage,
		NewBattleResultStatisticsPage
	})

	slot1_0(slot0.pages)

	slot0.contextData.oldMainShips = NewBattleResultUtil.RemoveNonStatisticShips(slot0.contextData.oldMainShips, slot0.contextData.statistics)
	slot0.contextData.newMainShips = NewBattleResultDataExtender.GetNewMainShips(slot0.contextData)
	slot0.contextData.autoSkipFlag = NewBattleResultDataExtender.GetAutoSkipFlag(slot0.contextData, slot0.contextData.system)
	slot0.contextData.needVibrate = NewBattleResultDataExtender.NeedVibrate(slot0.contextData.autoSkipFlag)
	slot0.contextData.needCloseCamera = NewBattleResultDataExtender.NeedCloseCamera(slot0.contextData.system)
	slot0.contextData.needHelpMessage = NewBattleResultDataExtender.NeedHelpMessage(slot0.contextData.system, slot0.contextData.score)
	slot0.contextData.expBuff = NewBattleResultDataExtender.GetExpBuffs(slot0.contextData.system)
	slot0.contextData.buffShips = NewBattleResultDataExtender.GetShipBuffs(slot0.contextData.system)
end

slot0_0.CloseCamera = function(slot0)
	ys.Battle.BattleCameraUtil.GetInstance().ActiveMainCamera(false)
end

slot0_0.Vibrate = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_AUTO_BATTLE)
	LuaHelper.Vibrate()
end

slot0_0.SetUp = function(slot0_1, slot1)
	local slot2
	slot2 = {}
	slot0_1.history = {}

	for slot6, slot7_1 in ipairs(slot1) do
		table.insert(slot2, function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot1 = slot7_1.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

			slot1:ExecuteAction("SetUp", slot0, function ()
				slot0_1:DestroyHistory()
			end)
			table.insert(slot0_1.history, slot1)
		end)
	end

	seriesAsync(slot2, function ()
		slot0_1:GoBack()
	end)
end

slot0_0.DestroyHistory = function(slot0)
	for slot4, slot5 in ipairs(slot0.history) do
		if not isa(slot5, NewBattleResultStatisticsPage) then
			slot5:Destroy()
		end
	end
end

slot0_0.GoBack = function(slot0_1)
	local slot1
	slot1 = function()
		slot0_1.backSceneHandler = NewBattleResultBackSceneHandler.New(slot0_1.contextData)

		slot0_1.backSceneHandler:Execute()
	end

	if slot0_1.contextData.needHelpMessage then
		slot0_1:emit(NewBattleResultMediator.OPEN_FIALED_HELP, slot1)
	else
		slot1()
	end
end

slot0_0.onBackPressed = function(slot0)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end

	if slot0.backSceneHandler then
		slot0.backSceneHandler:Dispose()

		slot0.backSceneHandler = nil
	end

	if slot0.history then
		for slot4, slot5 in ipairs(slot0.history) do
			slot5:Destroy()
		end

		slot0.history = nil
	end
end

return slot0_0
