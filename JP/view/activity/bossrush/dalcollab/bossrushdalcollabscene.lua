local slot0_0
slot0_0 = class("BossRushDALCollabScene", import("view.activity.BossRush.BossRushBaseScene"))

slot0_0.getUIName = function(slot0)
	return "BossRushDALCollabUI"
end

slot0_0.getAtalsName = function(slot0)
	return "ui/BossRushDALCollabUI_atlas"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, slot0:getAtalsName())

	return slot1
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.loader = AutoLoader.New()
end

slot0_0.preload = function(slot0, slot1)
	existCall(slot1)
	slot0.loader:LoadBundle(slot0:getAtalsName())
end

slot0_0.OverlayComponent = function(slot0, slot1)
	if slot1 then
		slot0:OverlayPanel(slot0.top)
		slot0:OverlayPanel(slot0.right)
		slot0:OverlayPanel(slot0.pt)
		slot0:OverlayPanel(slot0.battleNodes)
	else
		slot0:UnOverlayPanel(slot0.top, slot0._tf)
		slot0:UnOverlayPanel(slot0.right, slot0._tf)
		slot0:UnOverlayPanel(slot0.pt, slot0._tf)
		slot0:UnOverlayPanel(slot0.battleNodes, slot0._tf)
	end
end

slot0_0.init = function(slot0_1)
	local slot1, slot3, slot4
	slot1 = slot0_1._tf
	slot0_1.top = slot1:Find("Top")
	slot1 = slot0_1._tf
	slot0_1.map = slot1:Find("Map")
	slot1 = slot0_1._tf
	slot0_1.right = slot1:Find("Right")
	slot1 = slot0_1._tf
	slot0_1.pt = slot1:Find("PT")
	slot1 = slot0_1._tf
	slot0_1.battleNodes = slot1:Find("Battle")
	slot3 = slot0_1._tf
	slot4 = slot3
	slot0_1.seriesNodes = _.map(_.range(slot3.Find(slot4, "Battle/Nodes").childCount), function (slot0)
		return slot0_1._tf:Find("Battle/Nodes"):GetChild(slot0 - 1)
	end)

	table.Foreach(slot0_1.seriesNodes, function (slot0, slot1)
		local slot4, slot2_2, slot3_2
		slot2_2 = slot1:Find("ship")
		slot3_2 = slot2_2:GetComponent(typeof(Animation))
		slot4 = slot2_2:GetComponent(typeof(DftAniEvent))

		slot4:SetEndEvent(function ()
			if slot3_2:IsPlaying("anim_BossRushDALCollabUI_ship_out") then
				setActive(slot0_1._currentShip, true)
				setActive(slot0_1._currentShip:Find("vx_teleport_1"), true)
				setActive(slot2_2:Find("vx_teleport_2"), false)
				slot0_1:playAnima(slot0_1._currentShip, "anim_BossRushDALCollabUI_ship_in")
				setActive(slot2_2, false)
			elseif slot3_2:IsPlaying("anim_BossRushDALCollabUI_ship_in") then
				if slot0_1._openSeriesData then
					slot0_1.stageView:ExecuteAction("SetData", slot0_1._openSeriesData)
					slot0_1.stageView:ExecuteAction("Show")

					slot0_1.battleNodes:GetComponent(typeof(CanvasGroup)).interactable = true
					slot0_1._openSeriesData = nil
				end

				setActive(slot2_2:Find("vx_teleport_1"), false)

				slot0_1._lastShip = slot2_2
			end
		end)
	end)

	slot0_1.maps = {}

	for slot4 = 1, 6 do
		slot0_1.maps[slot4] = slot0_1._tf:Find("Map/map_" .. slot4)
	end

	slot0_1.shiftMap = slot0_1._tf:Find("Map/Map_1")
	slot0_1.shiftMapList = {}

	for slot4 = 1, 6 do
		slot0_1.shiftMapList[slot4] = slot0_1.shiftMap:Find("map_" .. slot4)
	end

	slot0_1.mapAnima = slot0_1._tf:Find("Map"):GetComponent(typeof(Animation))
	slot0_1.mapDftEvt = slot0_1._tf:Find("Map"):GetComponent(typeof(DftAniEvent))
	slot0_1.mapFX = slot0_1._tf:Find("Map/state_fx")
	slot0_1.upgradeBtn = slot0_1._tf:Find("Right/Upgrade")
	slot0_1.shopBtn = slot0_1._tf:Find("Right/Store")
	slot0_1.ptLabel = slot0_1._tf:Find("PT/pt_text/icon")
	slot0_1.ptIcon = slot0_1._tf:Find("PT/pt_text/icon/Image")
	slot0_1.ptCount = slot0_1._tf:Find("PT/pt_text/Text")

	setText(slot0_1.ptLabel, i18n("pt_count_tip"))

	slot0_1.ActionSequence = {}
	slot0_1.upgradeView = BossRushDALUpgradeView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)

	slot0_1.upgradeView:RegisterView(slot0_1)

	slot0_1.stageView = BossRushDALCollabStageView.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
end

slot0_0.SetUpgradeActvity = function(slot0, slot1)
	slot0.upgradeView:SetData(slot1)
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPTActivity = function(slot0, slot1)
	slot0.ptActivity = slot1
end

slot0_0.onBackPressed = function(slot0)
	if slot0.upgradeView:isShowing() then
		slot0.upgradeView:Hide()
	elseif slot0.stageView:isShowing() then
		slot0.stageView:Hide()
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.top:Find("option"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		slot0_1.upgradeView:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.top:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = {
				{
					info = i18n("dal_chapter_tip")
				}
			}
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shopBtn, function ()
		local slot1
		slot1 = getProxy(ActivityProxy):getActivityById(slot0_1.activity:getConfig("config_client").shopID)

		if not slot1 or slot1:isEnd() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		slot0_1:emit(BossRushDALCollabMediator.GO_SHOPS_LAYER, {
			warp = NewShopsScene.TYPE_ACTIVITY,
			actId = slot1 and slot1.id
		})
	end, SFX_PANEL)
	slot0_1:PlayBGM()
	slot0_1:playAnima(slot0_1._tf, "anim_BossRushDALCollabUI_in")
	slot0_1:OverlayComponent(true)
end

slot0_0.getBGM = function(slot0)
	local slot1
	slot1 = pg.voice_bgm[slot0.__cname]

	if not slot1 then
		return nil
	end

	return slot1.bgm
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0.battleNodes, true)
	slot0:UpdateBattle()
	slot0:UpdateMap()
	slot0:updateActivityRes()
end

slot0_0.playAnima = function(slot0, slot1, slot2, slot3_1)
	local slot5
	slot1:GetComponent(typeof(Animation)):Play(slot2)

	if slot3_1 then
		slot5 = slot1:GetComponent(typeof(DftAniEvent))

		slot5:SetEndEvent(function ()
			slot3_1()
		end)
	end
end

slot0_0.PlayMapShiftAnima = function(slot0, slot1, slot2, slot3)
	for slot7, slot8 in pairs(slot0.maps) do
		setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7 .. slot2), true)
	end

	for slot7, slot8 in pairs(slot0.shiftMapList) do
		setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7 .. slot1), true)
	end

	setActive(slot0.shiftMap, true)
	slot0.mapAnima:Play("anim_BossRushDALCollabUI_Map")
end

slot0_0.updateActivityRes = function(slot0)
	setText(slot0.ptCount, "x" .. slot0.ptActivity.data1)
	GetImageSpriteFromAtlasAsync(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = tonumber(slot0.ptActivity:getConfig("config_id"))
	}):getIcon(), "", slot0.ptIcon, true)
end

slot0_0.UpdateMap = function(slot0)
	local slot1, slot2, slot3, slot9, slot11
	slot1 = slot0.activity
	slot2 = slot1:GetCollabSeriesDataList()
	slot3 = slot2[6]

	if slot3:IsPass() and slot3:GetDefeated(slot0.activity) then
		setActive(slot0.mapFX:Find("state_3"), true)
		setActive(slot0.mapFX:Find("state_4"), true)

		slot7 = "state_4/6_3"

		setActive(slot0.mapFX:Find(slot7), true)

		for slot7, slot8 in pairs(slot0.maps) do
			if slot7 ~= 1 and slot7 ~= 6 then
				setActive(slot0.mapFX:Find("state_4/" .. slot7), false)
			end

			setActive(slot8, true)
			setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7), true)
		end
	elseif slot3:IsPlayerUnlock(slot1) and (not slot3:IsPass() or not slot3:GetDefeated(slot0.activity)) then
		slot7 = "state_4"

		setActive(slot0.mapFX:Find(slot7), true)

		for slot7, slot8 in pairs(slot0.maps) do
			setActive(slot8, true)

			if slot7 == 6 then
				slot9 = nil

				if slot3:GetBossHpRate() > 0.5 then
					slot9 = "_1"

					setActive(slot0.mapFX:Find("state_4/6_1"), true)
				else
					setActive(slot0.mapFX:Find("state_4/6_2"), true)

					slot9 = "_2"
				end

				setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7 .. slot9), true)
			else
				setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7 .. "_3"), true)
			end
		end
	else
		setActive(slot0.mapFX:Find("state_2"), true)
		setActive(slot0.mapFX:Find("state_1"), true)

		slot7 = "state_3"

		setActive(slot0.mapFX:Find(slot7), true)

		for slot7, slot8 in pairs(slot0.maps) do
			if slot7 == 6 then
				setActive(slot8, false)
			else
				setActive(slot8, true)

				slot9 = slot2[slot7]
				slot11 = nil
				slot11 = not slot9:GetDefeated(slot0.activity) and "_1" or slot9:GetBossTimeStamp() ~= 0 and "" or slot9:GetBossHpRate() > 0.5 and "_1" or "_2"

				setImageSprite(slot8, GetSpriteFromAtlas("ui/dalcollabbossrushsceneui_atlas", "map_" .. slot7 .. slot11), true)

				if slot7 ~= 1 then
					if slot11 == "" then
						setActive(slot0.mapFX:Find("state_3/" .. slot7), true)
					elseif slot11 == "_1" then
						setActive(slot0.mapFX:Find("state_1/" .. slot7), true)
					elseif slot11 == "_2" then
						setActive(slot0.mapFX:Find("state_2/" .. slot7), true)
					end
				end
			end
		end
	end
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1_1, slot2_1, slot4_1
	slot1_1 = slot0_1.activity
	slot2_1 = slot1_1:GetActiveSeriesIds()
	slot4_1 = {}

	for slot8, slot9 in pairs(slot0_1.activity:GetCollabSeriesDataList()) do
		table.insert(slot4_1, slot9)
	end

	table.sort(slot4_1, function (slot0, slot1)
		return slot1:GetTrafficPerH() < slot0:GetTrafficPerH()
	end)
	table.Foreach(slot0_1.seriesNodes, function (slot0_2, slot1)
		local slot2, slot5, slot6, slot8, slot9, slot3_2, slot4_2, slot7_2
		slot2 = slot2_1[slot0_2]
		slot3_2 = slot1_1:GetCollabSeriesData(slot2)
		slot4_2 = slot3_2:IsPlayerUnlock(slot1_1)
		slot5 = slot3_2:IsPass()
		slot6 = slot3_2:GetDefeated(slot0_1.activity)

		if slot2 == 6 and not slot4_2 then
			setActive(slot1, false)
		end

		setActive(slot1:Find("lock"), not slot4_2)

		slot9 = slot1

		setActive(slot1.Find(slot9, "clear"), slot4_2 and slot5 and slot6)

		slot9 = slot1

		setActive(slot1.Find(slot9, "active"), slot4_2 and (not slot5 or not slot6))

		slot7_2 = table.indexof(slot4_1, slot3_2)

		if not slot4_2 then
			setText(slot1:Find("lock/name"), slot3_2:GetSeriesCode())
		elseif slot3_2:IsPass() and slot6 then
			setText(slot1:Find("clear/current/name/text"), slot3_2:GetSeriesCode())
			setText(slot1:Find("clear/common/name"), slot3_2:GetSeriesCode())
			setActive(slot1:Find("clear/common"), true)
			setActive(slot1:Find("clear/current"), false)
		else
			setText(slot1:Find("active/current/name/text"), slot3_2:GetSeriesCode())
			setText(slot1:Find("active/common/name"), slot3_2:GetSeriesCode())

			slot8 = slot3_2:GetBossHpRate() * 100 .. "%"

			setText(slot1:Find("active/common/value"), slot3_2:IsPass() and "HOLD" or slot8)
			setText(slot1:Find("active/current/value"), slot3_2:IsPass() and "HOLD" or slot8)
			setActive(slot1:Find("active/common"), true)
			setActive(slot1:Find("active/current"), false)

			slot1:Find("active/current/progress"):GetComponent(typeof(Image)).fillAmount = slot3_2:IsPass() and 1 or slot3_2:GetBossHpRate()
		end

		slot8 = function(slot0_3)
			if slot7_2 > 3 then
				setActive(slot0_3, false)
			else
				setActive(slot0_3, true)
				table.Foreach(_.map(_.range(slot0_3.childCount), function (slot0)
					return slot0_3:GetChild(slot0 - 1)
				end), function (slot0, slot1)
					setActive(slot1, slot0 <= 4 - slot7_2)
				end)
			end
		end

		slot8(slot1:Find("active/common/bullets"))
		slot8(slot1:Find("clear/common/bullets"))
		onButton(slot0_1, slot1, function ()
			local slot0, slot1, slot2, slot3
			if not slot4_2 then
				slot0 = slot3_2:GetPreSeriesId()
				slot1 = ""
				slot2 = 1
				slot3 = slot3_2:GetPreSeriesId()
				slot1 = CollabrateBossRushSeriesData.New({
					id = slot3[slot2]
				}):GetSeriesCode()

				while slot2 < #slot3 do
					slot1 = slot1 .. "、" .. CollabrateBossRushSeriesData.New({
						id = slot3[slot2 + 1]
					}):GetSeriesCode()
				end

				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", slot1))

				return
			end

			slot0 = function()
				slot0_1._openSeriesData = slot3_2

				PlayerPrefs.SetInt("DAL_ship_position", slot0_2)

				if not slot0_1:updateShipPosition() then
					slot0_1.stageView:ExecuteAction("SetData", slot3_2)
					slot0_1.stageView:ExecuteAction("Show")

					slot0_1.battleNodes:GetComponent(typeof(CanvasGroup)).interactable = true
				end
			end

			slot1 = slot3_2:GetInitStory()

			if slot1 then
				slot0_1:PlayStory(slot1, slot0)
			else
				slot0()
			end
		end, SFX_PANEL)
	end)
	slot0_1:updateShipPosition()
	slot0_1:addbubbleMsgBoxList({
		function (slot0)
			slot0_1:checkAllStory()
			slot0()
		end,
		function (slot0_2)
			local slot1, slot2_2
			slot1 = slot0_1.activity:getConfig("config_client").first_story
			slot2_2 = slot0_1.activity:getConfig("config_client").first_guide

			if first_guide then
				slot0_1:PlayStory(slot1, function ()
					pg.SystemGuideMgr.GetInstance():PlayByGuideId(slot2_2, nil, slot0_2)
				end)
			else
				slot0_1:PlayStory(slot1, slot0_2)
			end
		end
	})
end

slot0_0.updateCurrent = function(slot0_1, slot1_1)
	table.Foreach(slot0_1.seriesNodes, function (slot0, slot1)
		setActive(slot1:Find("clear/common"), slot1_1 ~= slot1)
		setActive(slot1:Find("clear/current"), slot1_1 == slot1)
		setActive(slot1:Find("active/common"), slot1_1 ~= slot1)
		setActive(slot1:Find("active/current"), slot1_1 == slot1)

		if slot1_1 == slot1 then
			slot0_1:playAnima(slot1_1, "anim_BossRushDALCollabUI_battle_in")
		end
	end)
end

slot0_0.updateShipPosition = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = PlayerPrefs.GetInt("DAL_ship_position", 1)
	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:GetActiveSeriesIds()

	table.Foreach(slot0_1.seriesNodes, function (slot0, slot1)
		local slot3
		slot3 = slot1:Find("ship")

		slot3:GetComponent(typeof(Animation)):Stop()

		if slot1_1 == slot2_1[slot0] then
			slot0_1:updateCurrent(slot1)

			slot0_1._currentShip = slot3
		elseif slot3 ~= slot0_1._lastShip then
			setActive(slot1:Find("ship"), false)
		end
	end)

	if slot0_1._lastShip then
		if slot0_1._lastShip ~= slot0_1._currentShip then
			slot0_1:playAnima(slot0_1._lastShip, "anim_BossRushDALCollabUI_ship_out")
			setActive(slot0_1._lastShip:Find("vx_teleport_2"), true)

			slot0_1.battleNodes:GetComponent(typeof(CanvasGroup)).interactable = false
		end
	else
		setActive(slot0_1._currentShip, true)
		setActive(slot0_1._currentShip:Find("vx_teleport_1"), true)
		slot0_1:playAnima(slot0_1._currentShip, "anim_BossRushDALCollabUI_ship_in")
	end

	return slot0_1._lastShip ~= slot0_1._currentShip
end

slot0_0.checkAllStory = function(slot0_1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot2_1 = {}
	slot3_1, slot4_1, slot5 = pairs(slot0_1.activity:GetCollabSeriesDataList())

	for slot6, slot7 in slot3_1, slot4_1, slot5 do
		if table.contains(slot0_1.activity:GetPassCounts(), slot6) then
			for slot12, slot13 in ipairs(slot7:GetStorys()) do
				table.insert(slot2_1, slot13)
			end
		end
	end

	slot3_1 = 1

	slot4_1 = function()
		local slot0, slot1, slot2, slot3
		slot3_1 = slot3_1 + 1
		slot0 = slot2_1[slot3_1]
		slot1 = nil
		slot2 = slot0_1.activity:getConfig("config_client").storys_unlock_story

		if slot0 == nil and slot2 then
			slot3 = pg.NewStoryMgr.GetInstance()
			slot1 = true

			for slot7, slot8 in ipairs(slot2[2]) do
				slot1 = slot1 and slot3:IsPlayed(slot8)
			end

			slot1 = slot1 and not slot3:IsPlayed(slot2[1])
		end

		if slot1 then
			slot0_1:PlayStory(slot2[1], function ()
				setActive(slot0_1.shiftMap:Find("map_6"), false)
				slot0_1:PlayMapShiftAnima("", "_3")
			end)
		else
			slot0_1:PlayStory(slot0, slot4_1)
		end
	end

	slot0_1:PlayStory(slot2_1[slot3_1], slot4_1)
end

slot0_0.GetFinalStoryName = function(slot0)
	slot1 = slot0.activity
	slot2 = slot1:GetCollabSeriesDataList()[6]
	slot3 = Clone(slot2:getConfig("story_worldboss"))

	table.sort(slot3, function (slot0, slot1)
		return slot0[2] < slot1[2]
	end)

	return slot3[1][1]
end

slot0_0.PlayStory = function(slot0_1, slot1, slot2)
	local slot3
	if not slot1 then
		return
	end

	slot3 = pg.NewStoryMgr.GetInstance()

	if slot3:IsPlayed(slot1) then
		return existCall(slot2)
	end

	if slot1 == slot0_1:GetFinalStoryName() then
		slot3:Play(slot1, function ()
			slot0_1:PlayMapShiftAnima("_3", "")
		end)
	else
		slot3:Play(slot1, slot2)
	end
end

slot0_0.UpdateTasks = function(slot0_1, slot1)
	if _.any(slot1, function (slot0)
		return slot0_1.storyTask and slot0_1.storyTask.id == slot0
	end) then
		slot0_1.storyTask.submitTime = 1

		slot0_1:UpdateView()
	end
end

slot0_0.addbubbleMsgBoxList = function(slot0, slot1)
	table.insertto(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.addbubbleMsgBox = function(slot0, slot1)
	table.insert(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.resumeBubble = function(slot0_1)
	local slot1_1
	if #slot0_1.ActionSequence == 0 then
		return
	end

	slot1_1 = nil

	slot1_1 = function()
		local slot0
		slot0 = slot0_1.ActionSequence[1]

		if slot0 then
			slot0(function ()
				table.remove(slot0_1.ActionSequence, 1)
				slot1_1()
			end)
		end
	end

	slot1_1()
end

slot0_0.CleanBubbleMsgbox = function(slot0)
	table.clean(slot0.ActionSequence)
end

slot0_0.willExit = function(slot0)
	slot0:OverlayComponent(false)
	slot0.stageView:Destroy()
	slot0.upgradeView:Destroy()
	slot0.loader:Clear()
	slot0_0.super.willExit(slot0)
end

return slot0_0
