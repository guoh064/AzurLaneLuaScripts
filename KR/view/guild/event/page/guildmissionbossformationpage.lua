local slot0_0
slot0_0 = class("GuildMissionBossFormationPage", import(".GuildEventBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildBossFormationPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.descTxt = slot0._tf:Find("frame/bottom/target/scrollrect/Text"):GetComponent(typeof(Text))
	slot0.awardList = UIItemList.New(slot0._tf:Find("frame/bottom/award/list"), slot0._tf:Find("frame/bottom/award/list/item"))
	slot0.titleTxt = slot0._tf:Find("frame/title"):GetComponent(typeof(Text))
	slot0.goBtn = slot0._tf:Find("frame/bottom/go")
	slot0.consumeTxt = slot0.goBtn:Find("oil/Text"):GetComponent(typeof(Text))
	slot0.recomBtn = slot0._tf:Find("frame/recom")
	slot0.clearBtn = slot0._tf:Find("frame/clear")
	slot0.grids = slot0._tf:Find("frame/double")
	slot0.subGrids = slot0._tf:Find("frame/single")
	slot0.nextBtn = slot0._tf:Find("frame/next")
	slot0.prevBtn = slot0._tf:Find("frame/prev")
	slot0._autoToggle = slot0._tf:Find("frame/auto_toggle")
	slot0._autoSubToggle = slot0._tf:Find("frame/sub_toggle")
	slot0.commanderPage = GuildCommanderFormationPage.New(slot0._tf:Find("frame/commanders"), slot0.event, slot0.contextData)

	setText(slot0.goBtn:Find("oil/label"), i18n("text_consume"))

	slot0.flag = slot0._tf:Find("frame/double/1/flag")
	slot0.subFlag = slot0._tf:Find("frame/single/1/flag")
	slot0.shipCards = {}
end

slot0_0.Show = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Show(slot0, slot1, slot2, slot3)

	Input.multiTouchEnabled = false
end

slot0_0.Hide = function(slot0, slot1)
	slot0_0.super.Hide(slot0, slot1)

	Input.multiTouchEnabled = true
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:UpdateFleet(GuildBossMission.SUB_FLEET_ID)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, function ()
		slot0_1:UpdateFleet(GuildBossMission.MAIN_FLEET_ID)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		local slot0
		if slot0_1.contextData.editBossFleet then
			slot0 = slot0_1

			slot0:emit(GuildEventMediator.ON_SAVE_FORMATION, function ()
				slot0_1:Hide()
			end)
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goBtn, function ()
		slot0_1:emit(GuildEventMediator.ON_UPDATE_BOSS_FLEET)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.recomBtn, function ()
		slot0_1:emit(GuildEventMediator.ON_RECOMM_BOSS_BATTLE_SHIPS, slot0_1.fleet.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.clearBtn, function ()
		local slot0, slot1
		if not slot0_1.contextData.editBossFleet then
			slot0_1.contextData.editBossFleet = {}
		end

		slot0 = slot0_1.contextData.bossFormationIndex
		slot0 = slot0 or GuildBossMission.MAIN_FLEET_ID
		slot1 = Clone(slot0_1.fleet)

		slot1:RemoveAll()

		slot0_1.contextData.editBossFleet[slot0] = slot1

		slot0_1:UpdateFleet(slot0)
	end, SFX_PANEL)
end

slot0_0.UpdateMission = function(slot0, slot1, slot2)
	slot0.bossMission = slot1

	if slot2 then
		slot0:UpdateFleet(slot0.contextData.bossFormationIndex or GuildBossMission.MAIN_FLEET_ID)
	end
end

slot0_0.OnBossCommanderFormationChange = function(slot0)
	slot0.fleet = slot0.contextData.editBossFleet[slot0.fleet.id]

	slot0:UpdateCommanders(slot0.fleet)
end

slot0_0.OnBossCommanderPrefabFormationChange = function(slot0)
	slot0:UpdateCommanders(slot0.fleet)
end

slot0_0.OnShow = function(slot0_1)
	local slot2, slot3, slot5_1, slot7_1
	slot0_1.isOpenCommander = slot0_1:CheckCommanderPanel()
	slot0_1.guild = slot0_1.guild

	slot0_1:UpdateMission(slot0_1.extraData.mission, true)
	slot0_1:UpdateDesc()

	slot2 = pg.guildset.use_oil.key_value
	slot3 = getProxy(PlayerProxy):getRawData():getResource(2)
	slot0_1.consumeTxt.text = string.format("<color=%s>%d</color>/%d", slot2 <= slot3 and COLOR_GREEN or COLOR_RED, slot3, slot2)
	slot0_1.isOpenAuto = ys.Battle.BattleState.IsAutoBotActive(SYSTEM_GUILD)
	slot5_1 = AutoBotCommand.GetAutoBotMark(SYSTEM_GUILD)

	slot0_1:OnSwitch(slot0_1._autoToggle, slot0_1.isOpenAuto, function (slot0)
		slot0_1.isOpenAuto = slot0

		slot0_1:UpdateSubToggle()
		PlayerPrefs.SetInt("autoBotIsAcitve" .. slot5_1, slot0 and 1 or 0)
		PlayerPrefs.Save()
	end)

	slot7_1 = AutoSubCommand.GetAutoSubMark(SYSTEM_GUILD)

	slot0_1:OnSwitch(slot0_1._autoSubToggle, ys.Battle.BattleState.IsAutoSubActive(SYSTEM_GUILD), function (slot0)
		PlayerPrefs.SetInt("autoSubIsAcitve" .. slot7_1, slot0 and 1 or 0)
		PlayerPrefs.Save()
	end)
	slot0_1:UpdateSubToggle()
end

slot0_0.GetFleet = function(slot0, slot1)
	slot2 = nil

	if slot0.contextData.editBossFleet then
		slot2 = slot0.contextData.editBossFleet[slot1]
	end

	return slot2 or slot0.bossMission:GetFleetByIndex(slot1)
end

slot0_0.UpdateSubToggle = function(slot0)
	local slot1, slot3
	slot1 = slot0:GetFleet(GuildBossMission.SUB_FLEET_ID)
	slot3 = slot0:GetFleet(GuildBossMission.MAIN_FLEET_ID):IsLegal()

	setActive(slot0._autoSubToggle, slot0.isOpenAuto and slot3 and slot1 and slot1:ExistSubShip())
	setActive(slot0._autoToggle, AutoBotCommand.autoBotSatisfied() and slot3)
end

slot0_0.OnSwitch = function(slot0, slot1, slot2, slot3_1)
	local slot4_1, slot5_1, slot6_1
	slot4_1 = slot1:Find("on")
	slot5_1 = slot1:Find("off")

	slot6_1 = function(slot0)
		setActive(slot4_1, slot0)
		setActive(slot5_1, not slot0)
	end

	removeOnToggle(slot1)
	slot6_1(slot2)
	triggerToggle(slot1, slot2)
	onToggle(slot0, slot1, function (slot0)
		slot6_1(slot0)
		slot3_1(slot0)
	end, SFX_PANEL)
end

slot0_0.CheckCommanderPanel = function(slot0)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0.player.level, "CommanderCatMediator") and not LOCK_COMMANDER
end

slot0_0.UpdateDesc = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.bossMission
	slot0_1.descTxt.text = i18n("guild_boss_fleet_desc")
	slot2_1 = slot1:GetAwards()

	slot0_1.awardList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot2_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.awardList:align(#slot2_1)

	slot0_1.titleTxt.text = slot1:GetName()
end

slot0_0.UpdateFleet = function(slot0, slot1)
	local slot3
	slot3 = nil
	slot3 = (not slot0.contextData.editBossFleet or not slot0.contextData.editBossFleet[slot1] or slot0.contextData.editBossFleet[slot1]) and slot0.bossMission:GetFleetByIndex(slot1)
	slot0.fleet = slot3

	slot0:UpdateShips(slot3)
	slot0:UpdateCommanders(slot3)

	slot0.contextData.bossFormationIndex = slot1

	setActive(slot0.nextBtn, slot1 == GuildBossMission.MAIN_FLEET_ID)
	setActive(slot0.prevBtn, slot1 == GuildBossMission.SUB_FLEET_ID)
	slot0:UpdateSubToggle()
end

slot0_0.UpdateCommanders = function(slot0, slot1)
	if slot0.isOpenCommander then
		slot0.commanderPage:ExecuteAction("Update", slot1, getProxy(CommanderProxy):getPrefabFleet())
	end
end

slot0_0.UpdateShips = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot9, slot11
	slot0:ClearShips()

	slot3 = {}
	slot4 = {}
	slot5 = {}

	for slot9, slot10 in ipairs(slot1:GetShips()) do
		if slot10 and slot10.ship then
			slot11 = slot10.ship:getTeamType()

			if slot11 == TeamType.Vanguard then
				table.insert(slot4, slot10)
			elseif slot11 == TeamType.Main then
				table.insert(slot3, slot10)
			elseif slot11 == TeamType.Submarine then
				table.insert(slot5, slot10)
			end
		end
	end

	slot6 = slot1:IsMainFleet()

	if slot6 then
		slot9 = slot3

		slot0:UpdateMainFleetShips(slot9, slot4)
	else
		slot9 = slot5

		slot0:UpdateSubFleetShips(slot9)
	end

	setActive(slot0.flag, slot6 and #slot3 > 0)
	setActive(slot0.subFlag, not slot6 and #slot5 > 0)
	setActive(slot0.grids, slot6)
	setActive(slot0.subGrids, not slot6)
end

slot0_0.UpdateMainFleetShips = function(slot0, slot1, slot2)
	for slot6 = 1, 3 do
		slot0:UpdateShip(slot6, slot0.grids:Find(slot6), TeamType.Main, slot1[slot6])
	end

	for slot6 = 4, 6 do
		slot0:UpdateShip(slot6, slot0.grids:Find(slot6), TeamType.Vanguard, slot2[slot6 - 3])
	end
end

slot0_0.UpdateSubFleetShips = function(slot0, slot1)
	for slot5 = 1, 3 do
		slot0:UpdateShip(slot5, slot0.subGrids:Find(slot5), TeamType.Submarine, slot1[slot5])
	end
end

slot0_0.UpdateShip = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5, slot8
	slot5 = slot2_1:Find("Image")

	if slot4_1 then
		local slot6_1, slot7_1
		slot6_1 = slot4_1.ship
		slot7_1 = slot6_1:getPrefab()
		slot8 = SpineAnimChar.New()

		slot8:SetPaint(slot7_1)
		slot8:Load(true, function (slot0_2)
			local slot2, slot1_2
			slot0_2:SetName(slot7_1)
			slot0_2:SetParent(slot2_1.parent)

			slot1_2 = GuildBossFormationShipCard.New(slot0_2)

			slot1_2:Update(slot6_1, slot1_1)
			slot0_2:SetAction("stand", 0)

			slot2 = GetOrAddComponent(slot0_2:GetModel(), "EventTriggerListener")

			slot2:AddPointClickFunc(function (slot0, slot1)
				if slot0_1.dragging then
					return
				end

				slot0_1:emit(GuildEventMediator.ON_SELECT_BOSS_SHIP, slot3_1, slot0_1.fleet.id, slot4_1)
			end)
			slot2:AddBeginDragFunc(function (slot0, slot1)
				slot0_1.dragging = true

				slot0.transform:SetAsLastSibling()
				slot0_2:SetAction("tuozhuai", 0)
			end)
			slot2:AddDragFunc(function (slot0, slot1)
				local slot3
				slot1_2:SetLocalPosition(slot0_0.Scr2Lpos(slot2_1.parent, slot1.position))

				slot3 = slot0_1:GetNearestCard(slot1_2)

				if slot3 then
					slot0_1:SwopCardSolt(slot3, slot1_2)
				end
			end)
			slot2:AddDragEndFunc(function (slot0, slot1)
				slot0_1.dragging = false

				slot1_2:RefreshPosition(slot1_2:GetSoltIndex(), true)
				slot0_2:SetAction("stand", 0)
				slot0_1:RefreshFleet()
			end)
			table.insert(slot0_1.shipCards, slot1_2)
		end)
	else
		onButton(slot0_1, slot5, function ()
			slot0_1:emit(GuildEventMediator.ON_SELECT_BOSS_SHIP, slot3_1, slot0_1.fleet.id)
		end, SFX_PANEL)
	end

	setActive(slot5, not slot4_1)
end

slot0_0.GetNearestCard = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.shipCards) do
		if slot6:GetSoltIndex() ~= slot1:GetSoltIndex() and slot6.teamType == slot1.teamType and Vector2.Distance(slot1:GetLocalPosition(), slot6:GetLocalPosition()) <= 50 then
			return slot6
		end
	end

	return nil
end

slot0_0.SwopCardSolt = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot1:GetSoltIndex()

	slot1:RefreshPosition(slot2:GetSoltIndex(), true)
	slot2:RefreshPosition(slot3, false)
end

slot0_0.RefreshFleet = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.shipCards) do
		table.insert(slot1, {
			index = slot6:GetSoltIndex(),
			shipId = slot6.shipId
		})
	end

	table.sort(slot1, function (slot0, slot1)
		return slot0.index < slot1.index
	end)

	if not slot0.contextData.editBossFleet then
		slot0.contextData.editBossFleet = {}
	end

	if not slot0.contextData.editBossFleet[slot0.fleet.id] then
		slot0.contextData.editBossFleet[slot0.fleet.id] = Clone(slot0.fleet)
		slot0.fleet = slot0.contextData.editBossFleet[slot0.fleet.id]
	end

	slot0.fleet:ResortShips(slot1)
end

slot0_0.ClearShips = function(slot0)
	for slot4, slot5 in ipairs(slot0.shipCards) do
		slot5:Dispose()
	end

	slot0.shipCards = {}
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	slot0:ClearShips()
	slot0.commanderPage:Destroy()
end

slot0_0.Scr2Lpos = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("OverlayCamera"):GetComponent("Camera"))
end

return slot0_0
