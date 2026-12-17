local slot0, slot1_0, slot2_0
slot0 = class("ArchivesWorldBossListPage", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2

slot0.getUIName = function(slot0)
	return "ArchivesWorldBossListUI"
end

slot0.Setup = function(slot0, slot1)
	slot0.proxy = slot1
end

slot0.OnSwitchArchives = function(slot0)
	slot0.isInit = false

	if slot0.key then
		slot0:Filter(slot0.key)
	end
end

slot0.OnGetMetaAwards = function(slot0)
	local slot1
	if slot0.prevCard then
		slot1 = slot0.prevCard.data

		slot0:UpdateAwards(slot1)

		if slot0.key and not slot1.progress.metaPtData:CanGetNextAward() then
			slot0:OnSwitchArchives()
		end

		slot0.prevCard:Update(slot0.prevCard.data)
	end
end

slot0.OnLoaded = function(slot0)
	slot0.toggles = {
		[slot2_0] = slot0._tf:Find("filter/finish"),
		[slot1_0] = slot0._tf:Find("filter/parse")
	}
	slot0.filterTr = slot0._tf:Find("filter")
	slot0.mainTr = slot0._tf:Find("main")
	slot0.scrollRect = slot0._tf:Find("main/list/scrollrect"):GetComponent("LScrollRect")
	slot0.paintingTr = slot0._tf:Find("main/paint")
	slot0.openTr = slot0._tf:Find("main/open")
	slot0.simulateBtn = slot0._tf:Find("main/simulate")
	slot0.ptIcon = slot0._tf:Find("main/award/pt/icon")
	slot0.ptTr = slot0._tf:Find("main/award/pt/Text"):GetComponent(typeof(Text))
	slot0.getAllBtn = slot0._tf:Find("main/award/get_all")
	slot0.awardScrollrect = slot0._tf:Find("main/award/scrollrect"):GetComponent("LScrollRect")
	slot0.awardArrTr = slot0._tf:Find("main/award/arr")
	slot0.emptyTr = slot0._tf:Find("empty")
	slot0.emptyFinishTr = slot0._tf:Find("empty_finsih")
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")
	slot0.msgBox = ArchivesWorldBossMsgboxPage.New(slot0._parentTf.parent, slot0.event)

	setText(slot0._tf:Find("main/award/pt/label"), i18n("meta_syn_value_label"))
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(WorldBossScene.ON_QUIT_ARCHIVES_LIST)
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	slot4_1 = function()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_archives_boss_list_help.tip
		})
	end

	slot5 = SFX_CANCEL

	onButton(slot0_1, slot3:Find("help"), slot4_1, slot5)

	slot0_1.cards = {}

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.awardScrollrect.onInitItem = function(slot0)
		slot0_1:OnInitAwardItem(slot0)
	end

	slot0_1.awardScrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateAwardItem(slot0, slot1)
	end

	slot1 = slot0_1.awardScrollrect.onValueChanged

	slot1:AddListener(function (slot0)
		setActive(slot0_1.awardArrTr, slot0.x < 0.97)
	end)

	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			slot0_1.isInit = false

			if slot0 then
				slot0_1:Filter(slot4_1)
			end
		end, SFX_PANEL)
	end

	if slot0_1._tf:Find("empty_finsih") then
		GetComponent(slot0_1._tf:Find("empty_finsih"), typeof(Image)):SetNativeSize()
	end
end

slot0.Filter = function(slot0, slot1)
	local slot2, slot5, slot8, slot9, slot10, slot11, slot3_1, slot4_1
	slot2 = WorldBossConst.GetAchieveBossList()
	slot0.displays = {}
	slot3_1 = {}

	for slot7, slot8 in pairs(slot2) do
		slot9 = getProxy(MetaCharacterProxy):getMetaProgressVOByID(slot8.meta_id)
		slot10 = slot9:getMetaProgressPTState()
		slot11 = not slot9.metaPtData:CanGetNextAward()

		if slot1 == slot2_0 and slot11 then
			table.insert(slot0.displays, {
				id = slot8.id,
				progress = slot9
			})
		elseif slot1 == slot1_0 and not slot11 then
			table.insert(slot0.displays, {
				id = slot8.id,
				progress = slot9
			})
		end

		slot3_1[slot8.id] = slot10
	end

	slot4_1 = WorldBossConst.GetArchivesId()

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0.id == slot4_1 and 1 or 0
		slot3 = slot1.id == slot4_1 and 1 or 0

		if slot2 == slot3 then
			slot4 = slot3_1[slot0.id]
			slot5 = slot3_1[slot1.id]

			if slot4 == slot5 then
				return slot0.progress.configId < slot1.progress.configId
			else
				return slot5 < slot4
			end
		else
			return slot3 < slot2
		end
	end)

	slot0.key = slot1
	slot5 = #slot0.displays <= 0
	slot8 = slot5 and slot1 == slot1_0

	setActive(slot0.emptyTr, slot8)
	setActive(slot0.emptyFinishTr, slot5 and slot1 == slot2_0)
	setActive(slot0.mainTr, not slot5)
	slot0.scrollRect:SetTotalCount(#slot0.displays)
end

slot0.Update = function(slot0)
	slot0:Show()
	triggerToggle(slot0.toggles[slot1_0], true)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ArchivesWorldBossCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		if slot0_1.prevCard == slot2_1 and slot0_1.isInit then
			return
		end

		if slot0_1.prevCard then
			slot0_1.prevCard:UnSelect()
		end

		slot2_1:Select()
		slot0_1:ClickCard(slot2_1.data)

		slot0_1.prevCard = slot2_1
		slot0_1.prevBossId = slot2_1.bossId
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])

	if slot0.prevBossId and slot0.prevBossId == slot3.bossId then
		slot3:Select()
	else
		slot3:UnSelect()
	end

	if slot1 == 0 and not slot0.isInit then
		triggerButton(slot3._tf)

		slot0.isInit = true
	end
end

slot0.ClickCard = function(slot0, slot1)
	slot0:UpdateMain(slot1)
	slot0:UpdateAwards(slot1)
end

slot0.UpdateMain = function(slot0_1, slot1_1)
	local slot4, slot5
	slot0_1._loader:GetPaintingPrefab({
		slot0_1.paintingTr,
		slot1_1.progress.id,
		"archives",
		nil,
		"metapainting/"
	}, true, nil)

	slot4 = slot1_1.progress.metaPtData:IsMaxPt()
	slot5 = slot1_1.id == WorldBossConst.GetArchivesId() or slot4

	setActive(slot0_1.openTr, not slot5)
	setActive(slot0_1.simulateBtn, not slot1_1.progress.metaPtData:CanGetNextAward())

	if slot5 then
		removeOnButton(slot0_1.openTr)
	else
		onButton(slot0_1, slot0_1.openTr, function ()
			slot0_1:Switch(slot1_1)
		end, SFX_PANEL)
	end

	if slot4 then
		onButton(slot0_1, slot0_1.simulateBtn, function ()
			slot0_1:Simulate(slot1_1)
		end)
	else
		removeOnButton(slot0_1.simulateBtn)
	end
end

slot0.Switch = function(slot0_1, slot1_1)
	local slot2
	slot2 = WorldBossConst.GetAchieveState()

	if slot2 == WorldBossConst.ACHIEVE_STATE_NOSTART then
		slot0_1:emit(WorldBossMediator.ON_SWITCH_ARCHIVES, slot1_1.id)
	elseif slot2 == WorldBossConst.ACHIEVE_STATE_STARTING then
		slot0_1.msgBox:ExecuteAction("Show", {
			content = i18n("world_boss_switch_archives", pg.ship_data_statistics[pg.ship_strengthen_meta[WorldBossConst.BossId2MetaId(WorldBossConst.GetArchivesId())].ship_id].name),
			onYes = function ()
				slot0_1:emit(WorldBossMediator.ON_SWITCH_ARCHIVES, slot1_1.id)
			end
		})
	end
end

slot0.Simulate = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.MsgboxMgr.GetInstance()

	slot2:ShowMsgBox({
		content = i18n("meta_reproduce_btn"),
		onYes = function ()
			slot0_1:emit(WorldBossMediator.ON_BATTLE, slot1_1.id, false, 1, true)
		end
	})
end

slot0.UpdateAwards = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1_1.progress.metaPtData
	slot3 = slot2.dropList
	slot4 = slot2.targets

	setImageSprite(slot0_1.ptIcon, LoadSprite(slot1_1.progress:getPtIconPath()))

	slot0_1.ptTr.text = slot2.count
	slot5 = slot1_1.progress.metaPtData:CanGetAward()

	setActive(slot0_1.getAllBtn, slot5)

	if not slot5 then
		removeOnButton(slot0_1.getAllBtn)
	else
		onButton(slot0_1, slot0_1.getAllBtn, function ()
			local slot0, slot1
			slot0, slot1 = slot0_1:getOneStepPTAwardLevelAndCount(slot1_1.progress)

			pg.m02:sendNotification(GAME.GET_META_PT_AWARD, {
				groupID = slot1_1.progress.id,
				targetCount = slot1
			})
		end, SFX_PANEL)
	end

	slot0_1.awardCards = {}
	slot0_1.awardDisplays = {}

	for slot9, slot10 in ipairs(slot3) do
		table.insert(slot0_1.awardDisplays, {
			itemInfo = slot10,
			target = slot4[slot9],
			level = slot2.level,
			count = slot2.count,
			unlockPTNum = slot1_1.progress.unlockPTNum
		})
	end

	slot0_1.awardScrollrect:SetTotalCount(#slot0_1.awardDisplays)
	slot0_1.awardScrollrect:ScrollTo(slot0_1.awardScrollrect:HeadIndexToValue(math.min(slot2.level, #slot4 - 5)))
end

slot0.getOneStepPTAwardLevelAndCount = function(slot0, slot1)
	local slot3, slot14
	slot2 = slot1.metaPtData:GetResProgress()
	slot3 = slot1.metaPtData.targets
	slot4 = slot1:getStoryIndexList()
	slot5 = slot1.unlockPTLevel
	slot6 = 0

	for slot10 = 1, #slot3 do
		slot11 = false
		slot12 = false

		if slot3[slot10] <= slot2 then
			slot11 = true
		end

		slot14 = slot4[slot10]

		if slot14 == 0 then
			slot12 = true
		elseif pg.NewStoryMgr.GetInstance():IsPlayed(slot14) then
			slot12 = true
		end

		if slot11 and slot12 then
			slot6 = slot10
		else
			break
		end
	end

	print("calc max level", slot6, slot3[slot6])

	return slot6, slot3[slot6]
end

slot0.OnInitAwardItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ArchivesWorldBossAwardCard.New(slot1)

	onButton(slot0_1, slot2_1.itemTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1.dropInfo)
	end, SFX_PANEL)

	slot0_1.awardCards[slot1] = slot2_1
end

slot0.OnUpdateAwardItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.awardCards[slot2]

	if not slot3 then
		slot0:OnInitAwardItem(slot2)

		slot3 = slot0.awardCards[slot2]
	end

	slot3:Update(slot0.awardDisplays[slot1 + 1], slot1 + 1)
end

slot0.OnDestroy = function(slot0)
	slot0.scrollRect.onInitItem = nil
	slot0.scrollRect.onUpdateItem = nil
	slot0.awardScrollrect.onInitItem = nil
	slot0.awardScrollrect.onUpdateItem = nil

	slot0.awardScrollrect.onValueChanged:RemoveAllListeners()

	if slot0.msgBox then
		slot0.msgBox:Destroy()

		slot0.msgBox = nil
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
	slot1 = pairs
	slot2 = slot0.awardCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.awardCards = nil
end

return slot0
