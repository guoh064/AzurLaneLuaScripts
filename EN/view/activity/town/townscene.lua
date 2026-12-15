local slot0_0
slot0_0 = class("TownScene", import("view.base.BaseUI"))
slot0_0.RANDOM_POS = {
	Vector2.New(111.3, 150),
	Vector2.New(-235.9, 113.2),
	Vector2.New(570, 424.5),
	Vector2.New(-790.3, 569.9),
	Vector2.New(-440.7, -26.8),
	Vector2.New(-1206.2, 2),
	Vector2.New(-705.8, -379),
	Vector2.New(-1021.7, -153.9),
	Vector2.New(-385.6, -479.7),
	Vector2.New(367.1, -749),
	Vector2.New(107.6, -684.9),
	Vector2.New(338.7, 150)
}
slot0_0.STATIC_POS = Vector2.New(-440.7, -26.8)
slot0_0.SDScale = 0.5

slot0_0.getUIName = function(slot0)
	return "TownUI"
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
	slot0.shipIds = slot0.activity:GetShipIds()
end

slot0_0.init = function(slot0)
	slot0.mapTF = slot0._tf:Find("map")
	slot0.bgTFs = slot0._tf:Find("map/bg")
	slot0.slotTFs = slot0._tf:Find("map/content")
	slot0.slotTpl = slot0._tf:Find("map/content/tpl")

	setActive(slot0.slotTpl, false)

	slot1 = slot0._tf:Find("ui")
	slot0.topUI = slot1:Find("top")
	slot0.goldText = slot0.topUI:Find("gold/Text"):GetComponent(typeof(Text))
	slot0.infoPage = TownInfoPage.New(slot1, slot0)

	slot0.infoPage:ExecuteAction("Flush")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.topUI:Find("back"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.town_help.tip
		})
	end, SFX_PANEL)
	onScroll(slot0_1, slot0_1.mapTF, function (slot0)
	end)

	slot0_1.timeCfg = slot0_1.activity:getConfig("config_client").endingtime
	slot0_1.spineRoles = {}

	slot0_1:UpdateShips()

	slot0_1.timer = Timer.New(function ()
		slot0_1:OnUpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1:OnUpdateTime()
	seriesAsync({
		function (slot0)
			local slot1
			slot1 = pg.activity_town_level[slot0_1.activity:GetTownLevel()].unlock_story

			if slot1 ~= "" and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
				pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			local slot1
			slot1 = slot0_1.activity:getConfig("config_client").story[1][1]

			if (function ()
				return underscore.all(slot0_1.activity:getConfig("config_client").beforestory, function (slot0)
					return pg.NewStoryMgr.GetInstance():IsPlayed(slot0[1])
				end)
			end)() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
				pg.NewStoryMgr.GetInstance():Play(slot1, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			if not pg.NewStoryMgr.GetInstance():IsPlayed("NG0046") then
				pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0046")
			end
		end
	}, function ()
	end)
	slot0_1.activity:SetBubbleTipTag(true)
end

slot0_0.GetRandomPos = function(slot0)
	local slot1, slot2
	slot1 = {}

	for slot5 = 1, #slot0_0.RANDOM_POS do
		table.insert(slot1, slot5)
	end

	shuffle(slot1)

	slot2 = {}

	for slot6 = 1, 8 do
		table.insert(slot2, slot0_0.RANDOM_POS[slot1[slot6]])
	end

	return slot2
end

slot0_0.OnUpdateTime = function(slot0)
	slot0:UpdateBg()
	slot0:UpdateGold()
	slot0:UpdateBubbles()
	slot0.infoPage:ExecuteAction("OnUpdateTime")
end

slot0_0.GetBgName = function(slot0, slot1)
	local slot2, slot8
	slot2 = pg.TimeMgr.GetInstance():GetServerHour()

	for slot6, slot7 in ipairs(slot0.timeCfg) do
		slot8 = slot7[1]

		if slot8[1] <= slot2 and slot2 < slot8[2] then
			return slot7[2]
		end
	end

	return "day"
end

slot0_0.UpdateBg = function(slot0)
	local slot1_1
	slot1_1 = slot0:GetBgName()

	eachChild(slot0.bgTFs, function (slot0)
		setActive(slot0, slot0.name == slot1_1)
	end)
end

slot0_0.UpdateGold = function(slot0)
	slot0.gold = slot0.activity:GetTotalGold()
	slot0.goldText.text = TownActivity.GoldToShow(slot0.gold)
end

slot0_0.UpdateBubbles = function(slot0)
	local slot7
	slot0.bubblesPosList = {}

	for slot4, slot5 in ipairs(slot0.shipIds) do
		if slot5 > 0 and getProxy(BayProxy):RawGetShipById(slot5) then
			local slot6_1
			slot6_1 = slot0.activity:GetBubbleCntByPos(slot4)
			slot7 = slot0.slotTFs:Find(slot4 .. "/bubble")

			setActive(slot7, slot6_1 > 0)

			if slot6_1 > 0 then
				table.insert(slot0.bubblesPosList, slot4)
				eachChild(slot7, function (slot0)
					setActive(slot0, tonumber(slot0.name) == slot6_1)
				end)
			end
		end
	end
end

slot0_0.UpdateShips = function(slot0)
	slot0:CleanSpines()

	slot0.randomPos = Clone(slot0_0.RANDOM_POS)

	for slot4, slot5 in ipairs(slot0.shipIds) do
		slot0:UpdateShip(slot4, slot5)
	end

	slot0:UpdateBubbles()
end

slot0_0.UpdateShip = function(slot0_1, slot1, slot2)
	local slot4, slot3_1, slot6_1
	slot3_1 = slot0_1.slotTFs:Find(slot1)

	if slot3_1 then
		setActive(slot3_1, false)
	end

	slot4 = slot2 > 0 and getProxy(BayProxy):RawGetShipById(slot2)

	if not slot4 then
		return
	end

	slot3_1 = slot3_1 or cloneTplTo(slot0_1.slotTpl, slot0_1.slotTFs, slot1)

	if slot0_1.activity:GetBubbleCntByPos(slot1) > 0 and table.contains(slot0_1.randomPos, slot0_0.STATIC_POS) then
		setAnchoredPosition(slot3_1, slot0_0.STATIC_POS)
		table.removebyvalue(slot0_1.randomPos, slot0_0.STATIC_POS)
	else
		slot6_1 = slot0_1.randomPos[#slot0_1.randomPos]

		setAnchoredPosition(slot3_1, slot6_1)
		table.removebyvalue(slot0_1.randomPos, slot6_1)
	end

	onButton(slot0_1, slot3_1:Find("bubble"), function ()
		local slot0
		if not slot0_1.bubblesPosList or #slot0_1.bubblesPosList <= 0 then
			return
		end

		if slot0_1.activity:HasMaxGold() then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("town_gold_tip"),
				onYes = function ()
					slot0_1:emit(TownMediator.CLICK_BUBBLE, slot0_1.bubblesPosList)
				end
			})
		else
			slot0_1:emit(TownMediator.CLICK_BUBBLE, slot0_1.bubblesPosList)
		end
	end, SFX_PANEL)

	slot6_1 = SpineRole.New()

	slot6_1:SetData(slot4:getPrefab())
	slot6_1:Load(function ()
		slot6_1:SetName("model")
		slot6_1:SetLocalScale(Vector2.New(slot0_0.SDScale, slot0_0.SDScale))
		slot6_1:SetSizeDelta(Vector2.New(200, 500))
		slot6_1:SetParent(slot3_1)
		slot6_1:SetAction("stand")
		go.transform:SetAsFirstSibling()
		setActive(slot3_1, true)
	end, true)

	slot0_1.spineRoles[slot1] = slot6_1
end

slot0_0.CleanSpines = function(slot0)
	table.Foreach(slot0.spineRoles, function (slot0, slot1)
		slot1:Dispose()
	end)

	slot0.spineRoles = {}
end

slot0_0.UpdateInfoPage = function(slot0)
	slot0.infoPage:ExecuteAction("SetActivity", slot0.activity)
	slot0.infoPage:ExecuteAction("Flush")
end

slot0_0.OnExpUpdate = function(slot0)
	slot0.infoPage:ExecuteAction("SetActivity", slot0.activity)
	slot0.infoPage:ExecuteAction("OnExpUpdate")
end

slot0_0.OnTownUpgrade = function(slot0, slot1)
	slot0.infoPage:ExecuteAction("OnTownUpgrade", slot1)
end

slot0_0.OnPlaceUpgrade = function(slot0, slot1)
	slot0.infoPage:ExecuteAction("OnPlaceUpgrade", slot1)
end

slot0_0.willExit = function(slot0)
	slot0.infoPage:Destroy()

	slot0.infoPage = nil

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0:CleanSpines()
end

slot0_0.ShowEntranceTip = function(slot0)
	local slot1
	slot1 = slot0 or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

	if not slot1 or slot1:isEnd() then
		return false
	end

	return slot0_0.ShowMainTip(slot1) or slot1:ShowBubbleTip()
end

slot0_0.ShowMainTip = function(slot0)
	local slot1
	slot1 = slot0 or getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_TOWN)

	if not slot1 or slot1:isEnd() then
		return false
	end

	return slot1:CanCostGold() or slot1:HasEmptySlot()
end

return slot0_0
