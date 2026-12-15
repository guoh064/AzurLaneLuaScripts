local slot0_0, slot1_0
slot0_0 = class("GuildMissionInfoPage", import(".GuildEventBasePage"))
slot1_0 = 10001

slot0_0.AttrCnt2Desc = function(slot0, slot1)
	return i18n("guild_event_info_desc1", pg.attribute_info_by_type[slot0].condition, slot1.total, slot1.goal <= slot1.value and COLOR_GREEN or COLOR_RED, slot1.value, slot1.goal)
end

slot0_0.AttrAcc2Desc = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.attribute_info_by_type[slot0]

	assert(slot2, slot0)

	slot3 = nil

	if slot1.op == 1 then
		slot3 = slot1.goal <= slot1.value and COLOR_GREEN or COLOR_RED
	elseif slot1.op == 2 then
		slot3 = slot1.value <= slot1.goal and COLOR_GREEN or COLOR_RED
	end

	assert(slot3)

	return i18n("guild_event_info_desc2", slot2.condition, slot3, slot1.value, slot1.goal)
end

slot0_0.getUIName = function(slot0)
	return "GuildMissionInfoPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("top/close")
	slot0.sea = slot0._tf:Find("bg/sea"):GetComponent(typeof(RawImage))
	slot0.titleTxt = slot0._tf:Find("top/title/Text"):GetComponent(typeof(Text))
	slot0.logBtn = slot0._tf:Find("bottom/log_btn")
	slot0.formationBtn = slot0._tf:Find("bottom/formationBtn")
	slot0.doingBtn = slot0._tf:Find("bottom/doing_btn")
	slot0.helpBtn = slot0._tf:Find("bottom/help")
	slot0.logPanel = slot0._tf:Find("log_panel")
	slot0.logList = UIItemList.New(slot0.logPanel:Find("scrollrect/content"), slot0.logPanel:Find("scrollrect/content/tpl"))
	slot0.peopleCnt = slot0._tf:Find("bottom/cnt/Text"):GetComponent(typeof(Text))
	slot0.effectCnt = slot0._tf:Find("bottom/effect/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("bottom/cnt"), i18n("guild_join_member_cnt"))
	setText(slot0._tf:Find("bottom/effect"), i18n("guild_total_effect"))

	slot0.areaTxt = slot0._tf:Find("top/title/Text/target/area"):GetComponent(typeof(Text))
	slot0.goalTxt = slot0._tf:Find("top/title/Text/target/goal"):GetComponent(typeof(Text))
	slot0.timeTxt = slot0._tf:Find("bottom/progress/time/Text"):GetComponent(typeof(Text))
	slot0.nodesUIlist = UIItemList.New(slot0._tf:Find("bottom/progress/nodes"), slot0._tf:Find("bottom/progress/nodes/tpl"))
	slot0.progress = slot0._tf:Find("bottom/progress")
	slot0.nodeLength = slot0.progress.rect.width
	slot0.healTF = slot0._tf:Find("resources/heal")
	slot0.nameTF = slot0._tf:Find("resources/name")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1.contextData.mission = nil

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.guild_mission_info_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.logBtn, function ()
		if slot0_1.isShowLogPanel then
			slot0_1:ShowOrHideLogPanel(false)
		else
			slot0_1:ShowOrHideLogPanel(true)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.logPanel, function ()
		slot0_1:ShowOrHideLogPanel(false)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.formationBtn, function ()
		if slot0_1.mission:IsFinish() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_finish"))

			return
		end

		slot0_1:emit(GuildEventLayer.OPEN_MISSION_FORAMTION, slot0_1.mission)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.doingBtn, function ()
		triggerButton(slot0_1.formationBtn)
	end, SFX_PANEL)
end

slot0_0.OnRefreshMission = function(slot0, slot1)
	slot0:Flush(slot1)
end

slot0_0.OnShow = function(slot0)
	slot0:Flush(slot0.extraData.mission)
	slot0:EnterFormation()
	slot0:AddOtherShipMoveTimer()
end

slot0_0.Flush = function(slot0, slot1)
	slot0.mission = slot1

	slot0:InitBattleSea()
	slot0:InitView()
	slot0:AddRefreshProgressTimer()
end

slot0_0.EnterFormation = function(slot0)
	if slot0.contextData.missionShips then
		triggerButton(slot0.formationBtn)
	end
end

slot0_0.InitView = function(slot0)
	local slot6, slot1_1
	slot1_1 = slot0.mission
	slot0.titleTxt.text = slot1_1:GetName()
	slot0.peopleCnt.text = slot1_1:GetJoinMemberCnt() .. "/" .. slot0.guild.memberCount .. i18n("guild_word_people")
	slot0.effectCnt.text = slot1_1:GetEfficiency() .. "(" .. slot1_1:GetMyEffect() .. ")"
	slot0.areaTxt.text = i18n("guild_word_battle_area") .. table.concat(_.map(slot1_1:GetNations(), function (slot0)
		return i18n("guild_event_info_desc3", Nation.Nation2Name(slot0), #slot1_1:GetShipsByNation(slot0))
	end), " 、")
	slot6 = table.concat(slot0_0.GetBattleTarget(slot1_1), " 、")

	if slot6 ~= "" then
		slot0.goalTxt.text = i18n("guild_wrod_battle_target") .. slot6
	end

	setActive(slot0.goalTxt.gameObject, slot6 ~= "")
	slot0:UpdateNodes()
	slot0:UpdateFormationBtn()
end

slot0_0.UpdateFormationBtn = function(slot0)
	slot2 = slot0.mission:CanFormation()

	setActive(slot0.formationBtn, slot2)
	setActive(slot0.doingBtn, not slot2)
end

slot0_0.GetBattleTarget = function(slot0)
	local slot2, slot3
	slot2 = slot0:GetAttrAcc()
	slot3 = {}

	for slot7, slot8 in pairs(slot0:GetAttrCntAcc()) do
		table.insert(slot3, slot0_0.AttrCnt2Desc(slot7, slot8))
	end

	for slot7, slot8 in pairs(slot2) do
		table.insert(slot3, slot0_0.AttrAcc2Desc(slot7, slot8))
	end

	return slot3
end

slot0_0.UpdateNodes = function(slot0_1)
	local slot1, slot3, slot2_1
	slot0_1.nodes = {}
	slot1 = slot0_1.mission
	slot2_1 = slot1:GetNodes()
	slot3 = 1

	if not slot1:IsFinish() then
		slot0_1.nodesUIlist:make(function (slot0, slot1, slot2)
			local slot3, slot4
			if slot0 == UIItemList.EventUpdate then
				slot3 = slot2_1[slot1 + 1]
				slot4 = slot3:GetPosition()
				slot2:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/GuildMissionInfoUI_atlas", slot4)

				setAnchoredPosition(slot2, {
					x = slot0_1.nodeLength * slot4 / 100
				})

				slot2:Find("item"):GetComponent(typeof(Image)).sprite = LoadSprite("GuildNode/" .. slot3:GetIcon())

				table.insert(slot0_1.nodes, slot2)
			end
		end)
		slot0_1.nodesUIlist:align(#slot2_1)

		slot3 = slot1:GetProgress()
	end

	setSlider(slot0_1.progress, 0, 100, slot3 * 100)
end

slot0_0.InitBattleSea = function(slot0_1)
	local slot1, slot2, slot3, slot7, slot12, slot13, slot4_1, slot5_1, slot6_1
	if slot0_1.loading then
		return
	end

	slot0_1.loading = true
	slot1 = {}

	if not slot0_1.battleView then
		slot0_1.battleView = GuildMissionBattleView.New(slot0_1.sea)
		slot2 = slot0_1.battleView

		slot2:configUI(slot0_1.healTF, slot0_1.nameTF)
		table.insert(slot1, function (slot0)
			slot0_1.battleView:load(slot1_0, slot0)
		end)
	end

	slot3 = slot0_1.mission:GetMyFlagShip()
	slot4_1 = nil
	slot5_1 = {}
	slot6_1 = ""

	if slot3 then
		slot4_1 = getProxy(BayProxy):getShipById(slot3) or Ship.New({
			id = 9999,
			configId = 101171
		})
		slot7 = math.floor(slot4_1.configId / 10)

		for slot11 = 1, 4 do
			slot12 = pg.ship_data_breakout[tonumber(slot7 .. slot11)]
			slot13 = slot12 and slot12.weapon_ids or {}

			for slot17, slot18 in ipairs(slot13) do
				if not table.contains(slot5_1, slot18) then
					table.insert(slot5_1, slot18)
				end
			end
		end

		slot6_1 = getProxy(PlayerProxy):getRawData().name
	end

	table.insert(slot1, function (slot0)
		slot0_1:downloadBattleShipResList(slot4_1, slot5_1, slot0)
	end)
	table.insert(slot1, function (slot0_2)
		local slot1
		slot1 = slot0_1.battleView

		slot1:LoadShip(slot4_1, slot5_1, slot6_1, function ()
			if slot4_1 then
				slot0_1:CheckNodesState()
			end

			slot0_2()
		end)
	end)
	seriesAsync(slot1, function ()
		slot0_1.loading = false
	end)
end

slot0_0.AddOtherShipMoveTimer = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = function(slot0)
		local slot1, slot3
		slot1 = {}
		slot3 = slot0_1.mission:GetOtherShips()

		if #slot3 == 0 then
			return slot1
		end

		if slot0 >= #slot3 then
			return slot3
		end

		shuffle(slot3)

		for slot7 = 1, slot0 do
			table.insert(slot1, slot3[slot7])
		end

		return slot1
	end

	slot2_1 = nil

	slot2_1 = function()
		if slot0_1.timer then
			slot0_1.timer:Stop()

			slot0_1.timer = nil
		end

		slot0_1.timer = Timer.New(function ()
			slot0_1.battleView:PlayOtherShipAnim(slot1_1(math.random(1, 2)), slot2_1)
		end, math.random(30, 150), 1)

		slot0_1.timer:Start()
	end

	slot2_1()
end

slot0_0.CheckNodesState = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot1 = function(slot0)
		if slot0:IsItemType() then
			slot0_1.battleView:PlayItemAnim()
		elseif slot0:IsBattleType() then
			slot0_1.battleView:PlayAttackAnim()
		end
	end

	slot2 = slot0_1.mission
	slot3 = slot2:GetNewestSuccessNode()

	if slot3 then
		slot5 = slot3:GetPosition()

		if slot2:GetNodeAnimPosistion() < slot5 then
			slot1(slot3)
			slot0_1:emit(GuildEventMediator.ON_UPDATE_NODE_ANIM_FLAG, slot2.id, slot5)
		end
	end
end

slot0_0.AddRefreshProgressTimer = function(slot0_1)
	local slot2, slot3, slot1_1
	slot0_1:RemoveCdTimer()
	slot0_1:RemoveRefreshTimer()

	slot1_1 = slot0_1.mission
	slot2 = slot1_1:GetTotalTimeCost()
	slot3 = not slot1_1:IsFinish() and slot2 > 0

	if slot3 then
		local slot5_1
		assert(slot2 > 900, slot2)

		slot0_1.refreshTimer = Timer.New(function ()
			slot0_1:RemoveRefreshTimer()
			slot0_1:emit(GuildEventMediator.FORCE_REFRESH_MISSION, slot1_1.id)
		end, slot2 * 0.01, 1)

		slot0_1.refreshTimer:Start()

		slot5_1 = slot1_1:GetRemainingTime()

		if slot5_1 > 0 then
			slot0_1.cdTimer = Timer.New(function ()
				slot5_1 = slot5_1 - 1

				if slot5_1 <= 0 then
					slot0_1:RemoveCdTimer()
					setActive(slot0_1.timeTxt.gameObject.transform.parent, false)
				else
					slot0_1.timeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot5_1)
				end
			end, 1, -1)

			slot0_1.cdTimer:Start()
			slot0_1.cdTimer.func()
		else
			setActive(slot0_1.timeTxt.gameObject.transform.parent, false)
		end
	end

	setActive(slot0_1.timeTxt.gameObject.transform.parent, slot3)
end

slot0_0.RemoveCdTimer = function(slot0)
	if slot0.cdTimer then
		slot0.cdTimer:Stop()

		slot0.cdTimer = nil
	end
end

slot0_0.getResource = function(slot0)
	local slot2, slot3, slot25, slot26, slot1_1
	slot1_1 = slot0_0.super.getResource(slot0)

	slot2 = function(slot0)
		if not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot2("guildnode/box")
	slot2("guildnode/battle")
	slot2("ui/guildmissioninfoui_atlas")
	slot2("ui/guildformationui_atlas")

	slot3 = ys.Battle.BattleResourceManager

	table.insertto(slot1_1, slot3.GetDisplayCommonResource())
	table.insertto(slot1_1, slot3.GetMapResource(slot1_0))
	slot2(slot3.GetCharacterPath(pg.enemy_data_statistics[10].prefab))
	slot2(slot3.GetCharacterPath(pg.enemy_data_statistics[1028].prefab))

	for slot12, slot13 in ipairs(getProxy(GuildProxy):getData():GetActiveEvent():GetMissions()) do
		for slot17, slot18 in ipairs(slot13) do
			for slot23, slot24 in ipairs(slot18:GetMyShips()) do
				slot25 = getProxy(BayProxy):getShipById(slot24)

				if slot25 then
					slot26 = slot25:getPrefab()

					table.insert(slot1_1, "char/" .. slot26)
					table.insert(slot1_1, "herohrzicon/" .. slot26)
				end
			end
		end
	end

	return slot1_1
end

slot0_0.downloadBattleShipResList = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5
	slot4 = ys.Battle.BattleResourceManager
	slot5 = {}

	if slot1 then
		table.insert(slot5, slot4.GetCharacterPath(slot1:getPrefab()))

		if slot1:getShipType() ~= ShipType.WeiXiu then
			for slot9, slot10 in ipairs(slot2) do
				if slot10 ~= 0 then
					for slot15, slot16 in ipairs(ys.Battle.BattleDataFunction.GetWeaponDataFromID(slot10).weapon_id) do
						for slot21, slot22 in ipairs(slot4.GetWeaponResource(slot16)) do
							if not table.contains(slot5, slot22) and string.sub(slot22, -(#"/")) ~= "/" then
								table.insert(slot5, slot22)
							end
						end
					end
				end
			end
		end
	end

	if #slot5 == 0 then
		slot3_1()

		return
	end

	SplitPackConst.DownloadByLuaArr(slot5, function ()
		if not slot0_1.loading then
			return
		end

		slot3_1()
	end)
end

slot0_0.ShowOrHideLogPanel = function(slot0_1, slot1_1, slot2)
	local slot3
	slot2 = slot2 or 0.3

	if LeanTween.isTweening(slot0_1.logPanel) then
		return
	end

	slot3 = slot0_1.logPanel.rect.width + 300

	LeanTween.value(slot0_1.logPanel.gameObject, slot1_1 and slot3 or 0, slot1_1 and 0 or slot3, slot2):setOnUpdate(System.Action_float(function (slot0)
		setAnchoredPosition(slot0_1.logPanel, {
			x = slot0
		})
	end)):setOnComplete(System.Action(function ()
		if not slot1_1 then
			setActive(slot0_1.logPanel, false)
		end
	end))

	slot0_1.isShowLogPanel = slot1_1

	if slot1_1 then
		setActive(slot0_1.logPanel, true)
		slot0_1:InitLogs()
	end
end

slot0_0.InitLogs = function(slot0)
	local slot2_1
	slot2_1 = slot0.mission:GetLogs()

	slot0.logList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0.logList:align(#slot2_1)
end

slot0_0.RemoveRefreshTimer = function(slot0)
	if slot0.refreshTimer then
		slot0.refreshTimer:Stop()

		refreshTimer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0:ShowOrHideLogPanel(false, 0)
	slot0_0.super.Hide(slot0)

	if slot0.battleView then
		slot0.battleView:clear()

		slot0.battleView = nil
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0:RemoveRefreshTimer()
	slot0:RemoveCdTimer()
end

return slot0_0
