local slot0_0
slot0_0 = class("ActivityBossBattleScene3", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "ActivityBossUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	LoadAndInstantiateAsync("ui", "cysx", function (slot0)
		slot0_1.effect = slot0

		setActive(slot0, false)
		slot1_1()
	end)
end

slot0_0.init = function(slot0_1)
	local slot4, slot5
	slot0_1.taskProxy = getProxy(TaskProxy)
	slot0_1.mainTF = slot0_1:findTF("adapt")
	slot0_1.bg = slot0_1:findTF("bg")
	slot0_1.bottom = slot0_1:findTF("bottom", slot0_1.mainTF)
	slot4 = slot0_1.bottom
	slot0_1.hpBar = slot0_1:findTF("progress", slot4)
	slot0_1.barList = {}

	for slot4 = 1, 4 do
		slot0_1.barList[slot4] = slot0_1:findTF(slot4, slot0_1.hpBar)
	end

	slot0_1.progressDigit = slot0_1:findTF("digit", slot0_1.bottom)
	slot0_1.digitbig = slot0_1.progressDigit:Find("big")
	slot0_1.digitsmall = slot0_1.progressDigit:Find("small")
	slot0_1.left = slot0_1:findTF("left", slot0_1.mainTF)
	slot0_1.rankTF = slot0_1:findTF("rank", slot0_1.left)

	setText(slot0_1.rankTF:Find("title/Text"), i18n("word_billboard"))

	slot5 = "layout"
	slot4 = 3
	slot0_1.rankList = slot0_1:Clone2Full(slot0_1.rankTF:Find(slot5), slot4)

	for slot4, slot5 in ipairs(slot0_1.rankList) do
		slot5.gameObject:SetActive(false)
	end

	slot0_1.contributionTF = slot0_1:findTF("contribution", slot0_1.left)
	slot5 = "layout"
	slot4 = 3
	slot0_1.contributionList = slot0_1:Clone2Full(slot0_1.contributionTF:Find(slot5), slot4)

	for slot4, slot5 in ipairs(slot0_1.contributionList) do
		slot5.gameObject:SetActive(false)
	end

	slot0_1.msgs = {}
	slot4 = slot0_1.mainTF
	slot0_1.right = slot0_1:findTF("right", slot4)
	slot0_1.stageList = {}

	for slot4 = 1, 4 do
		slot0_1.stageList[slot4] = slot0_1:findTF(slot4, slot0_1.right)
	end

	slot0_1.awardFlash = slot0_1:findTF("ptaward/flash", slot0_1.right)
	slot0_1.awardBtn = slot0_1:findTF("ptaward/button", slot0_1.right)
	slot0_1.ptScoreTxt = slot0_1:findTF("ptaward/Text", slot0_1.right)
	slot0_1.top = slot0_1:findTF("top", slot0_1.mainTF)
	slot0_1.ticketNum = slot0_1:findTF("ticket/Text", slot0_1.top)
	slot0_1.helpBtn = slot0_1:findTF("help", slot0_1.top)

	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)

	slot0_1.backBtn = slot0_1:findTF("back_button", slot0_1.top)

	onButton(slot0_1, slot0_1.top:Find("option"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)

	slot0_1.bonusWindow = ActivityBossPtAwardSubPanel.New(slot0_1)

	slot0_1.bonusWindow:Load()
	slot0_1.bonusWindow.buffer:Hide()

	slot0_1.fleetEditPanel = ActivityBossBattleFleetSelectSubPanel.New(slot0_1)

	slot0_1.fleetEditPanel:Load()
	slot0_1.fleetEditPanel.buffer:Hide()

	slot0_1.commanderFormationPanel = ActivityBossBattleCMDForamtionSubPanel.New(slot0_1)

	slot0_1.commanderFormationPanel:Load()
	slot0_1.commanderFormationPanel.buffer:Hide()

	slot0_1.enterAnim = slot0_1.mainTF:GetComponent("Animation")

	setActive(slot0_1.top, false)
	setActive(slot0_1.left, false)
end

slot0_0.EnterAnim = function(slot0)
	setActive(slot0.top, true)
	setActive(slot0.left, true)
	slot0.enterAnim:Play("Enter_Animation")
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2, slot6, slot4_1
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1:ShowAwards()
	end, SFX_PANEL)

	slot4_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help.tip
		})
	end

	onButton(slot0_1, slot0_1.helpBtn, slot4_1, SFX_PANEL)

	slot1 = ipairs
	slot2 = slot0_1.contextData.DisplayItems or {}

	for slot4_1, slot5 in slot1(slot2) do
		local slot7_1
		slot6 = slot0_1:findTF("milestone/item", slot0_1.barList[slot4_1])
		slot7_1 = {
			type = slot0_1.contextData.DisplayItems[5 - slot4_1][1],
			id = slot0_1.contextData.DisplayItems[5 - slot4_1][2],
			count = slot0_1.contextData.DisplayItems[5 - slot4_1][3]
		}

		updateDrop(slot6, slot7_1)
		setActive(slot6:Find("icon_bg/count"), false)
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot7_1)
		end, SFX_PANEL)
	end

	for slot4_1 = 1, #slot0_1.stageList - 1 do
		onButton(slot0_1, slot0_1.stageList[slot4_1], function ()
			slot0_1.contextData.manulOpen = true

			slot0_1:ShowNormalFleet(slot4_1)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.stageList[#slot0_1.stageList], function ()
		slot0_1:ShowEXFleet()
	end, SFX_PANEL)

	if slot0_1.contextData.editFleet then
		slot1 = slot0_1.contextData.editFleet

		if slot1 <= #slot0_1.contextData.normalStageIDs then
			slot0_1:ShowNormalFleet(slot1)
		else
			slot0_1:ShowEXFleet()
		end
	end

	slot0_1:EnterAnim()
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdatePage()
	slot0:CheckStory()
end

slot0_0.CheckStory = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = pg.NewStoryMgr.GetInstance()
	slot2 = slot0_1.contextData.activity

	table.eachAsync(slot2:getConfig("config_client").story, function (slot0, slot1, slot2)
		if slot0_1.contextData.bossHP < slot1[1] + ((slot0 == 1 or slot1[1] == 0) and 1 or 0) then
			slot1_1:Play(slot1[2], slot2)
		else
			slot2()
		end
	end)
end

slot0_0.UpdatePage = function(slot0)
	local slot1, slot7, slot8, slot20
	slot1 = slot0.contextData.bossHP

	setText(slot0.digitbig, math.floor(slot1 / 100))

	slot6 = slot1 % 100

	setText(slot0.digitsmall, string.format("%02d", slot6))

	slot2 = pg.TimeMgr.GetInstance()

	for slot6 = 1, 4 do
		slot7 = slot0.barList[slot6]

		setSlider(slot0:findTF("Slider", slot7), 0, 2500, math.min(math.max(slot1 - (slot6 - 1) * 2500, 0), 2500))

		slot8 = slot0.contextData.mileStones[5 - slot6]

		setActive(slot0:findTF("milestone/item", slot7), not slot8)
		setActive(slot0:findTF("milestone/time", slot7), slot8)

		if slot8 then
			setText(slot0:findTF("milestone/time/Text", slot7), slot2:CTimeDescC(slot0.contextData.mileStones[5 - slot6], "%m/%d/%H:%M"))
		end
	end

	for slot6 = 1, #slot0.stageList - 1 do
		slot7 = slot0.contextData.normalStageIDs[slot6]
		slot8 = slot0.stageList[slot6]

		for slot12, slot13 in ipairs(slot0.contextData.ticketInitPools) do
			for slot17, slot18 in ipairs(slot13[1]) do
				if slot18 == slot7 then
					slot20 = slot0.contextData.stageTickets[slot7]
					slot20 = slot20 or 0

					setActive(slot8:Find("Text"), slot20 > 0)
					setText(slot8:Find("Text"), string.format("%d/%d", slot20, slot13[2]))
				end
			end
		end
	end

	setText(slot0.ptScoreTxt, slot0.contextData.ptData.count)
	setActive(slot0.awardFlash, slot0.contextData.ptData:CanGetAward())

	if slot0.bonusWindow:GetLoaded() and slot0.bonusWindow:IsShowing() then
		slot0.bonusWindow.buffer:UpdateView(slot0.contextData.ptData)
	end

	setText(slot0.ticketNum, slot0:GetEXTicket())
end

slot0_0.GetEXTicket = function(slot0)
	return getProxy(PlayerProxy):getRawData():getResource(slot0.contextData.TicketID)
end

slot0_0.ShowNormalFleet = function(slot0, slot1)
	local slot2, slot7
	if not slot0.contextData.actFleets[slot1] then
		slot0.contextData.actFleets[slot1] = slot0:CreateNewFleet(slot1)
	end

	if not slot0.contextData.actFleets[slot1 + 10] then
		slot0.contextData.actFleets[slot1 + 10] = slot0:CreateNewFleet(slot1 + 10)
	end

	slot2 = slot0.contextData.actFleets[slot1]

	if slot0.contextData.manulOpen and #slot2.ships <= 0 then
		for slot6 = #slot0.contextData.normalStageIDs, 1, -1 do
			slot7 = slot0.contextData.actFleets[slot6]

			if slot6 ~= slot1 and slot7 and slot7:isLegalToFight() then
				slot2:updateShips(slot7.ships)

				break
			end
		end
	end

	slot0.contextData.manulOpen = nil

	slot0.fleetEditPanel.buffer:SetSettings(1, 1, true, false)
	slot0.fleetEditPanel.buffer:SetFleets({
		slot0.contextData.actFleets[slot1],
		slot0.contextData.actFleets[slot1 + 10]
	})

	slot0.contextData.editFleet = slot1

	slot0.fleetEditPanel.buffer:UpdateView()
	slot0.fleetEditPanel.buffer:Show()
end

slot0_0.ShowEXFleet = function(slot0)
	local slot1
	slot1 = #slot0.contextData.normalStageIDs + 1

	if not slot0.contextData.actFleets[slot1] then
		slot0.contextData.actFleets[slot1] = slot0:CreateNewFleet(slot1)
	end

	if not slot0.contextData.actFleets[slot1 + 10] then
		slot0.contextData.actFleets[slot1 + 10] = slot0:CreateNewFleet(slot1 + 10)
	end

	slot0.fleetEditPanel.buffer:SetSettings(1, 1, true, true)
	slot0.fleetEditPanel.buffer:SetFleets({
		slot0.contextData.actFleets[slot1],
		slot0.contextData.actFleets[slot1 + 10]
	})

	slot0.contextData.editFleet = slot1

	slot0.fleetEditPanel.buffer:UpdateView()
	slot0.fleetEditPanel.buffer:Show()
end

slot0_0.commitEdit = function(slot0)
	slot0:emit(ActivityBossBattleMediator3.ON_COMMIT_FLEET)
end

slot0_0.commitCombat = function(slot0)
	if slot0.contextData.editFleet > #slot0.contextData.normalStageIDs then
		slot0:emit(ActivityBossBattleMediator3.ON_EX_PRECOMBAT, slot0.contextData.editFleet, false)
	else
		slot0:emit(ActivityBossBattleMediator3.ON_PRECOMBAT, slot0.contextData.editFleet)
	end
end

slot0_0.commitTrybat = function(slot0)
	slot0:emit(ActivityBossBattleMediator3.ON_EX_PRECOMBAT, slot0.contextData.editFleet, true)
end

slot0_0.updateEditPanel = function(slot0)
	slot0.fleetEditPanel:UpdateView()
end

slot0_0.hideFleetEdit = function(slot0)
	slot0.fleetEditPanel.buffer:Hide()
	slot0.commanderFormationPanel.buffer:Close()

	slot0.contextData.editFleet = nil
end

slot0_0.openShipInfo = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.contextData.actFleets[slot2]
	slot4 = {}
	slot5 = getProxy(BayProxy)
	slot6 = ipairs
	slot7 = slot3 and slot3.ships or {}

	for slot9, slot10 in slot6(slot7) do
		table.insert(slot4, slot5:getShipById(slot10))
	end

	slot0:emit(ActivityBossBattleMediator3.ON_FLEET_SHIPINFO, {
		shipId = slot1,
		shipVOs = slot4
	})
end

slot0_0.openCommanderPanel = function(slot0, slot1)
	slot0.commanderFormationPanel.buffer:Open()
	slot0.commanderFormationPanel.buffer:Update(slot1)
end

slot0_0.SelectCMD = function(slot0, slot1, slot2)
	slot0:emit(ActivityBossBattleMediator3.ON_SELECT_COMMANDER, slot1, slot2)
end

slot0_0.ShowAwards = function(slot0)
	slot0.bonusWindow.buffer:UpdateView(slot0.contextData.ptData)
	slot0.bonusWindow.buffer:Show()
end

slot0_0.initMsg = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:addMsg(slot6)
	end
end

slot0_0.addMsg = function(slot0, slot1)
	table.insert(slot0.msgs, slot1)

	if #slot0.msgs > 3 then
		table.remove(slot0.msgs, 1)
	end

	for slot5 = 1, #slot0.msgs do
		slot6 = slot0.contributionList[slot5]
		slot7 = slot0.msgs[slot5]

		setActive(slot6, true)
		setText(slot6, i18n("world_boss_tip", slot7.name, slot7.score))
	end

	for slot5 = #slot0.msgs + 1, 3 do
		setActive(slot0.contributionList[slot5], false)
	end
end

slot0_0.CreateNewFleet = function(slot0, slot1)
	return Fleet.New({
		id = slot1,
		ship_list = {},
		commanders = {}
	})
end

slot0_0.UpdateRank = function(slot0, slot1)
	local slot6, slot8
	slot1 = slot1 or {}

	for slot5 = 1, #slot0.rankList do
		slot6 = slot0.rankList[slot5]

		setActive(slot6, slot5 <= #slot1)

		if slot5 <= #slot1 then
			slot8 = slot6:Find("name/Text")

			setText(slot6:Find("num/Text"), "NO." .. tostring(slot1[slot5].rank))
			setText(slot8, tostring(slot1[slot5].name))
		end
	end
end

slot0_0.Clone2Full = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = {}
	slot4 = slot1:GetChild(0)
	slot5 = slot1.childCount

	for slot9 = 0, slot5 - 1 do
		table.insert(slot3, slot1:GetChild(slot9))
	end

	for slot9 = slot5, slot2 - 1 do
		table.insert(slot3, tf(cloneTplTo(slot4, slot1)))
	end

	return slot3
end

slot0_0.willExit = function(slot0)
	slot0.fleetEditPanel:Destroy()
	slot0.commanderFormationPanel:Destroy()
	slot0.bonusWindow:Destroy()
end

return slot0_0
