local slot0_0
slot0_0 = class("FireworkAndSpringScene", import("view.activity.BackHills.TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "FireworkAndSpringUI"
end

slot0_0.edge2area = {
	default = "_SDPlace"
}
slot0_0.EffectPoolCnt = 3
slot0_0.Id2EffectName = {
	[65522.0] = "yanhua_02",
	[65529.0] = "yanhua_xinxin",
	[65521.0] = "yanhua_01",
	[65530.0] = "yanhua_xiaojiajia",
	[65528.0] = "yanhua_jiezhi",
	[70175.0] = "yanhua_2024",
	[65527.0] = "yanhua_huangji",
	[65531.0] = "yanhua_hongbao",
	[65526.0] = "yanhua_chuanmao",
	[65532.0] = "yanhua_she",
	[65525.0] = "yanhua_2025",
	[65524.0] = "yanhua_denglong",
	[65523.0] = "yanhua_maomao",
	[70178.0] = "yanhua_denglong"
}
slot0_0.FireworkRange = Vector2(300, 300)
slot0_0.EffectPosLimit = {
	limitX = {
		-700,
		700
	},
	limitY = {
		250,
		500
	}
}
slot0_0.EffectInterval = 1
slot0_0.DelayPop = 2.5
slot0_0.SFX_LIST = {
	"event:/ui/firework1",
	"event:/ui/firework2",
	"event:/ui/firework3",
	"event:/ui/firework4"
}

slot0_0.init = function(slot0)
	local slot1
	slot0:InitData()
	slot0_0.super.init(slot0)

	slot0._map = slot0._tf:Find("map")
	slot0._shipTpl = slot0._tf:Find("ship")
	slot0.fireworksTF = slot0._tf:Find("fireworks")
	slot1 = slot0._tf
	slot0._SDPlace = slot1:Find("SDPlace")
	slot0.containers = {
		slot0._SDPlace
	}
	slot0.graphPath = GraphPath.New(import("GameCfg.BackHillGraphs.FireworkAndSpringGraph"))
	slot0.backBtn = slot0._tf:Find("panel/btn_back")
	slot0.tipBtn = slot0._tf:Find("panel/btn_tip")
	slot0.ptBtn = slot0._tf:Find("panel/btn_pt")
	slot0.stage = slot0._tf:Find("panel/btn_pt/stage")
	slot0.pt = slot0._tf:Find("panel/btn_pt/pt")
	slot0.taskBtn = slot0._tf:Find("panel/btn_task")
	slot0.fireworkBtn = slot0._tf:Find("panel/btn_firework")
	slot0.springBtn = slot0._tf:Find("panel/btn_spring")
	slot0.subPanel = slot0._tf:Find("subPanel")
	slot0.subPanelPanel = slot0.subPanel:Find("panel")
	slot0.subLeft = slot0.subPanelPanel:Find("left")
	slot0.subRight = slot0.subPanelPanel:Find("right")
	slot0.subPtBtn = slot0.subLeft:Find("ptBtn")
	slot0.subTaskBtn = slot0.subLeft:Find("taskBtn")
	slot0.subFireworkBtn = slot0.subLeft:Find("fireworkBtn")
	slot0.subSpringBtn = slot0.subLeft:Find("springBtn")
	slot0.ptPanel = slot0.subRight:Find("ptPanel")
	slot0.taskPanel = slot0.subRight:Find("taskPanel")
	slot0.fireworkPanel = slot0.subRight:Find("fireworkPanel")
	slot0.springPanel = slot0.subRight:Find("springPanel")
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_1:UpdateMainPt()

	slot0_1.firePools = {}

	slot0_1:PlayFireworks()
	slot0_1:InitStudents()
	slot0_1:SetTips()
	slot0_1:CloseSubPanel()

	slot0_1.hasClonedFireworkArrows = false

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end)
	onButton(slot0_1, slot0_1.tipBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.firework_2025_tip.tip
		})
	end)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:OpenSubPanel(slot0_1.ptPanel)
		slot0_1:SetPtPanel()
	end)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:OpenSubPanel(slot0_1.taskPanel)
		slot0_1:SetTaskPanel()
	end)
	onButton(slot0_1, slot0_1.fireworkBtn, function ()
		slot0_1:OpenSubPanel(slot0_1.fireworkPanel)
		slot0_1:SetFireWorkPanel()
	end)
	onButton(slot0_1, slot0_1.springBtn, function ()
		slot0_1:OpenSubPanel(slot0_1.springPanel)
		slot0_1:SetSpringPanel()
	end)
	onButton(slot0_1, slot0_1.subPanel, function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)

	slot3 = slot0_1.ptPanel

	onButton(slot0_1, slot3:Find("btnClose"), function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)

	slot3 = slot0_1.taskPanel

	onButton(slot0_1, slot3:Find("btnClose"), function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)

	slot3 = slot0_1.fireworkPanel

	onButton(slot0_1, slot3:Find("btnClose"), function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)

	slot3 = slot0_1.springPanel

	onButton(slot0_1, slot3:Find("btnClose"), function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)
	onButton(slot0_1, slot0_1.subPtBtn, function ()
		slot0_1:SetSubPanel(slot0_1.ptPanel)
		slot0_1:SetPtPanel()
	end)
	onButton(slot0_1, slot0_1.subTaskBtn, function ()
		slot0_1:SetSubPanel(slot0_1.taskPanel)
		slot0_1:SetTaskPanel()
	end)
	onButton(slot0_1, slot0_1.subFireworkBtn, function ()
		slot0_1:SetSubPanel(slot0_1.fireworkPanel)
		slot0_1:SetFireWorkPanel()
	end)
	onButton(slot0_1, slot0_1.subSpringBtn, function ()
		slot0_1:SetSubPanel(slot0_1.springPanel)
		slot0_1:SetSpringPanel()
	end)
end

slot0_0.InitData = function(slot0)
	slot0.ptActId = ActivityConst.FireworkAndSpring_PT_ID
	slot0.taskActId = ActivityConst.FireworkAndSpring_TASK_ID
	slot0.fireworkActId = ActivityConst.FireworkAndSpring_ACT_ID
	slot0.springActId = ActivityConst.FireworkAndSpring_EMO_ID

	slot0:UpdatePtData()
	slot0:UpdateTaskData()
	slot0:UpdateFireworkData()
	slot0:UpdateSpringData()
end

slot0_0.UpdatePtData = function(slot0)
	slot0.ptActivity = getProxy(ActivityProxy):getActivityById(slot0.ptActId)
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
end

slot0_0.UpdateTaskData = function(slot0)
	slot0.taskActivity = getProxy(ActivityProxy):getActivityById(slot0.taskActId)
	slot0.taskVOs = {}

	for slot6, slot7 in pairs(slot0.taskActivity:getConfig("config_data")) do
		table.insert(slot0.taskVOs, getProxy(TaskProxy):getTaskVO(slot7))
	end

	slot0.canGetTaskVOs = {}
	slot0.canGetTaskIds = {}

	slot0:sort(slot0.taskVOs)
end

slot0_0.sort = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot0.canGetTaskAward = false

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 1 then
			table.insert(slot2, slot7)
			table.insert(slot0.canGetTaskVOs, slot7)
			table.insert(slot0.canGetTaskIds, slot7.id)

			slot0.canGetTaskAward = true
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 0 then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 2 then
			table.insert(slot2, slot7)
		end
	end

	slot0.taskVOs = slot2
end

slot0_0.UpdateFireworkData = function(slot0)
	slot0.fireworkActivity = getProxy(ActivityProxy):getActivityById(slot0.fireworkActId)
	slot0.fireworkUnlockIds = slot0.fireworkActivity.data1_list
	slot0.fireworkGotIds = slot0.fireworkActivity.data2_list
	slot0.fireworkAllIds = slot0.fireworkActivity:GetPicturePuzzleIds()
	slot0.playerId = getProxy(PlayerProxy):getData().id
	slot0.fireworkOrderIds = slot0:GetFireWorkLocalData()
end

slot0_0.GetFireWorkLocalData = function(slot0)
	local slot1, slot6
	slot1 = {}

	for slot5 = 1, #slot0.fireworkAllIds do
		slot6 = PlayerPrefs.GetInt("fireworks_" .. slot0.fireworkActId .. "_" .. slot0.playerId .. "_pos_" .. slot5)

		if slot6 ~= 0 then
			table.insert(slot1, slot6)
		end
	end

	return slot1
end

slot0_0.SetFireWorkLocalData = function(slot0)
	for slot4 = 1, #slot0.fireworkAllIds do
		PlayerPrefs.SetInt("fireworks_" .. slot0.fireworkActId .. "_" .. slot0.playerId .. "_pos_" .. slot4, slot0.fireworkOrderIds[slot4] or 0)
	end
end

slot0_0.UpdateSpringData = function(slot0)
	slot0.springActivity = getProxy(ActivityProxy):getActivityById(slot0.springActId)
	slot0.springShipIds = _.map(slot0.springActivity:GetShipIds(), function (slot0)
		if getProxy(BayProxy):RawGetShipById(slot0) then
			return slot0
		else
			return 0
		end
	end)
	slot0.springMaxCnt = slot0.springActivity:GetSlotCount()
	slot0.springSlotLockList = {}
	slot0.springUnlockSlotCount = slot0.springActivity:getConfig("config_client").initialCount
	slot5 = "config_client"

	for slot5, slot6 in ipairs(slot0.springActivity:getConfig(slot5).unlockPt) do
		if slot6 <= slot0.ptData.count then
			slot0.springUnlockSlotCount = slot0.springUnlockSlotCount + 1
		end
	end

	for slot5 = 1, slot0.springMaxCnt do
		slot0.springSlotLockList[slot5] = slot0.springUnlockSlotCount < slot5
	end

	slot0.energyRecoverAddition = slot0.springActivity:GetEnergyRecoverAddition() * 10
end

slot0_0.OpenSubPanel = function(slot0, slot1)
	setActive(slot0.subPanel, true)
	slot0:SetSubPanel(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0.subPanelPanel)
end

slot0_0.CloseSubPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.subPanelPanel, slot0.subPanel)
	setActive(slot0.subPanel, false)
end

slot0_0.SetSubPanel = function(slot0, slot1)
	setActive(slot0.ptPanel, false)
	setActive(slot0.taskPanel, false)
	setActive(slot0.fireworkPanel, false)
	setActive(slot0.springPanel, false)
	setActive(slot1, true)
	setActive(slot0.subPtBtn:Find("selected"), slot1 == slot0.ptPanel)
	setActive(slot0.subTaskBtn:Find("selected"), slot1 == slot0.taskPanel)
	setActive(slot0.subFireworkBtn:Find("selected"), slot1 == slot0.fireworkPanel)
	setActive(slot0.subSpringBtn:Find("selected"), slot1 == slot0.springPanel)
end

slot0_0.UpdateMainPt = function(slot0)
	setText(slot0.stage, "Lv." .. slot0.ptData:GetCurrLevel())

	if not slot0.ptData:IsMaxLevel() then
		setText(slot0.pt, slot0.ptData.count .. "/" .. slot0.ptData:GetNextLevelTarget())
	else
		setText(slot0.pt, "MAX")
	end
end

slot0_0.SetPtPanel = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot9
	setText(slot0_1.ptPanel:Find("lvText"), slot0_1.ptData:GetCurrLevel())

	if not slot0_1.ptData:IsMaxLevel() then
		setText(slot0_1.ptPanel:Find("pt"), slot0_1.ptData.count .. "/" .. slot0_1.ptData:GetNextLevelTarget())
		setSlider(slot0_1.ptPanel:Find("slider"), 0, slot0_1.ptData:GetNextLevelTarget(), slot0_1.ptData.count)
	else
		setText(slot0_1.ptPanel:Find("pt"), "MAX")
		setSlider(slot0_1.ptPanel:Find("slider"), 0, 1, 1)
	end

	setText(slot0_1.ptPanel:Find("ptScroll/Viewport/Content/tpl/get/Text"), i18n("firework_2025_get"))
	setText(slot0_1.ptPanel:Find("ptScroll/Viewport/Content/tpl/got/Text"), i18n("firework_2025_got"))

	slot1 = UIItemList.New(slot0_1.ptPanel:Find("ptScroll/Viewport/Content"), slot0_1.ptPanel:Find("ptScroll/Viewport/Content/tpl"))

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot6
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot4 = slot0_1.ptData.targets[slot1 + 1]

			setText(slot2:Find("level"), i18n("firework_2025_level", slot1 + 1))

			slot5_2 = Drop.Create(slot0_1.ptData.dropList[slot1 + 1])

			updateDrop(slot2:Find("award"), slot5_2)
			onButton(slot0_1, slot2:Find("award"), function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)

			slot6 = slot0_1.ptData:GetDroptItemState(slot1 + 1)

			if slot6 == ActivityPtData.STATE_LOCK then
				setActive(slot2:Find("lock"), true)
				setActive(slot2:Find("get"), false)
				setActive(slot2:Find("got"), false)
			elseif slot6 == ActivityPtData.STATE_CAN_GET then
				setActive(slot2:Find("lock"), false)
				setActive(slot2:Find("get"), true)
				setActive(slot2:Find("got"), false)
			else
				setActive(slot2:Find("lock"), false)
				setActive(slot2:Find("get"), false)
				setActive(slot2:Find("got"), true)
			end
		end
	end)
	slot1:align(#slot0_1.ptData.dropList)

	slot2 = rtf(slot0_1.ptPanel:Find("ptScroll/Viewport/Content/tpl")).rect.width
	slot3 = slot0_1.ptPanel:Find("ptScroll/Viewport/Content"):GetComponent(typeof(HorizontalLayoutGroup)).spacing
	slot4 = rtf(slot0_1.ptPanel:Find("ptScroll/Viewport")).rect.width
	slot9 = slot2 + slot3

	scrollTo(slot0_1.ptPanel:Find("ptScroll"), slot0_1.ptData.level * (slot2 + slot3) / (#slot0_1.ptData.targets * slot9 - slot3 - slot4), 0)

	slot5 = 6
	slot0_1.importants = slot0_1.ptActivity:getConfig("config_client").highValueItemSort
	slot0_1.importantsPos = {}

	for slot9, slot10 in ipairs(slot0_1.importants) do
		table.insert(slot0_1.importantsPos, (slot10 - slot5 - 1) * (slot2 + slot3) / (#slot0_1.ptData.targets * (slot2 + slot3) - slot3 - slot4))
	end

	slot0_1:PtScrollToDo(slot0_1.ptData.level * (slot2 + slot3) / (#slot0_1.ptData.targets * (slot2 + slot3) - slot3 - slot4))
	onScroll(slot0_1, slot0_1.ptPanel:Find("ptScroll"), function (slot0)
		slot0_1:PtScrollToDo(slot0.x)
	end)

	if slot0_1.ptData:CanGetAward() then
		slot7 = slot0_1.ptPanel

		setActive(slot7:Find("btn_get"), true)

		slot8 = slot0_1.ptPanel

		onButton(slot0_1, slot8:Find("btn_get"), function ()
			local slot0, slot3, slot6, slot7_2
			slot0 = {}
			slot3 = getProxy(PlayerProxy):getRawData()
			slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot0_1.ptData:GetAllAvailableAwards())

			if slot6 then
				table.insert(slot0, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot7_2,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot0, function ()
				local slot0
				slot0 = slot0_1.ptData:GetCurrTarget()

				slot0_1:emit(FireworkAndSpringMediator.EVENT_PT_OPERATION, {
					cmd = 4,
					activity_id = slot0_1.ptData:GetId(),
					arg1 = slot0
				})
			end)
		end, SFX_PANEL)
	else
		setActive(slot0_1.ptPanel:Find("btn_get"), false)
		removeOnButton(slot0_1.ptPanel:Find("btn_get"))
	end

	setText(slot0_1.ptPanel:Find("ptName"), i18n("firework_2025_pt"))
end

slot0_0.PtScrollToDo = function(slot0_1, slot1)
	local slot2, slot3_1
	slot2 = 0

	for slot6, slot7 in ipairs(slot0_1.importantsPos) do
		if slot1 < slot7 or slot6 == #slot0_1.importants then
			slot2 = slot0_1.importants[slot6]

			break
		end
	end

	slot3_1 = Drop.Create(slot0_1.ptData.dropList[slot2])

	updateDrop(slot0_1.ptPanel:Find("award"), slot3_1)
	onButton(slot0_1, slot0_1.ptPanel:Find("award"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)
	setText(slot0_1.ptPanel:Find("awardInfo/Text"), i18n("firework_2025_level", slot2))
	setActive(slot0_1.ptPanel:Find("award/got"), slot2 <= slot0_1.ptData.level)
end

slot0_0.SetTaskPanel = function(slot0_1)
	local slot1, slot3, slot4
	setText(slot0_1.taskPanel:Find("lvText"), slot0_1.ptData:GetCurrLevel())

	if not slot0_1.ptData:IsMaxLevel() then
		setText(slot0_1.taskPanel:Find("pt"), slot0_1.ptData.count .. "/" .. slot0_1.ptData:GetNextLevelTarget())
		setSlider(slot0_1.taskPanel:Find("slider"), 0, slot0_1.ptData:GetNextLevelTarget(), slot0_1.ptData.count)
	else
		setText(slot0_1.taskPanel:Find("pt"), "MAX")
		setSlider(slot0_1.taskPanel:Find("slider"), 0, 1, 1)
	end

	slot1 = UIItemList.New(slot0_1.taskPanel:Find("taskScroll/Viewport/Content"), slot0_1.taskPanel:Find("taskScroll/Viewport/Content/Tasktpl"))

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.taskVOs[slot1 + 1]

			setText(slot2:Find("frame/name"), slot3_2:getConfig("name"))
			setText(slot2:Find("frame/desc"), slot3_2:getConfig("desc"))

			slot5 = slot3_2:getConfig("target_num")
			slot4 = math.min(slot3_2:getProgress(), slot5)

			setText(slot2:Find("frame/progress"), slot4 .. "/" .. slot5)

			slot2:Find("frame/slider"):GetComponent(typeof(Slider)).value = slot4 / slot5
			slot7 = slot2:Find("frame/awards")

			slot0_1:updateTaskAwards(slot3_2:getConfig("award_display"), slot7, slot7:GetChild(0))

			slot9 = slot2:Find("frame/go_btn")
			slot10 = slot2:Find("frame/get_btn")
			slot11 = slot2:Find("frame/got_btn")

			if slot3_2:getTaskStatus() == 0 then
				setActive(slot9, true)
				setActive(slot10, false)
				setActive(slot11, false)
			elseif slot3_2:getTaskStatus() == 1 then
				setActive(slot9, false)
				setActive(slot10, true)
				setActive(slot11, false)
			elseif slot3_2:getTaskStatus() == 2 then
				setActive(slot9, false)
				setActive(slot10, false)
				setActive(slot11, true)
			end

			onButton(slot0_1, slot9, function ()
				slot0_1:emit(FireworkAndSpringMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot10, function ()
				slot0_1:emit(FireworkAndSpringMediator.ON_TASK_SUBMIT, slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot1:align(#slot0_1.taskVOs)

	if slot0_1.canGetTaskAward then
		slot3 = slot0_1.taskPanel

		setActive(slot3:Find("btn_get"), true)

		slot4 = slot0_1.taskPanel

		onButton(slot0_1, slot4:Find("btn_get"), function ()
			local slot0, slot1, slot3, slot6, slot13, slot14, slot7_2
			slot0 = {}
			slot1 = {}

			for slot5, slot6 in pairs(slot0_1.canGetTaskVOs) do
				for slot11, slot12 in ipairs(slot6:getConfig("award_display")) do
					slot13 = slot12
					slot14 = false

					for slot18, slot19 in pairs(slot1) do
						if slot19[1] == slot13[1] and slot19[2] == slot13[2] then
							slot14 = true
							slot19[3] = slot19[3] + slot13[3]

							break
						end
					end

					if not slot14 then
						table.insert(slot1, slot13)
					end
				end
			end

			slot3 = getProxy(PlayerProxy):getRawData()
			slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot1)

			if slot6 then
				table.insert(slot0, function (slot0)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_ITEM_BOX,
						content = i18n("award_max_warning"),
						items = slot7_2,
						onYes = slot0
					})
				end)
			end

			seriesAsync(slot0, function ()
				slot0_1:emit(FireworkAndSpringMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActId, slot0_1.canGetTaskIds)
			end)
		end, SFX_PANEL)
	else
		setActive(slot0_1.taskPanel:Find("btn_get"), false)
		removeOnButton(slot0_1.taskPanel:Find("btn_get"))
	end

	setText(slot0_1.taskPanel:Find("ptName"), i18n("firework_2025_pt"))
end

slot0_0.updateTaskAwards = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12
	slot4 = _.slice(slot1, 1, 3)
	slot5 = slot2.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot3, slot2)
	end

	slot5 = slot2.childCount

	for slot9 = 1, slot5 do
		slot10 = slot2:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4

		setActive(slot10, slot11)

		if slot11 then
			local slot13_1
			slot12 = slot4[slot9]
			slot13_1 = {
				type = slot12[1],
				id = slot12[2],
				count = slot12[3]
			}

			updateDrop(slot10, slot13_1)
			onButton(slot0_1, slot10, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
		end
	end
end

slot0_0.SetFireWorkPanel = function(slot0_1)
	local slot1, slot2, slot3, slot8
	slot1 = slot0_1.fireworkPanel:Find("left_panel")
	slot2 = slot0_1.fireworkPanel:Find("right_panel")
	slot3 = slot2:Find("fire_btn")
	slot0_1.leftUIList = UIItemList.New(slot1:Find("scrollrect/content"), slot1:Find("scrollrect/content/item_tpl"))
	slot0_1.rightUIList = UIItemList.New(slot2:Find("content"), slot2:Find("content/item_tpl"))
	slot8 = slot2:Find("arrows")

	onButton(slot0_1, slot3, function ()
		slot0_1:CloseSubPanel()
		slot0_1:PlayFireworks()
	end)
	setText(slot2:Find("tip"), i18n("activity_yanhua_tip7"))
	setText(slot1:Find("tip"), i18n("firework_2025_tip1"))
	slot0_1.leftUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot6_2
			slot3_2 = slot0_1.fireworkAllIds[slot1 + 1]

			GetImageSpriteFromAtlasAsync(Item.getConfigData(slot3_2).icon, "", slot2:Find("firework/icon"))

			slot6_2 = table.contains(slot0_1.fireworkOrderIds, slot3_2)

			setActive(slot2:Find("firework/selected"), slot6_2)

			if not table.contains(slot0_1.fireworkUnlockIds, slot3_2) then
				setActive(slot2:Find("firework/lock"), true)
				setActive(slot2:Find("firework/get"), false)
			elseif not table.contains(slot0_1.fireworkGotIds, slot3_2) then
				setActive(slot2:Find("firework/lock"), false)
				setActive(slot2:Find("firework/get"), true)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(FireworkAndSpringMediator.ACTIVITY_OPERATION, slot0_1.fireworkActId, slot3_2)
				end, SFX_PANEL)
			else
				setActive(slot2:Find("firework/lock"), false)
				setActive(slot2:Find("firework/get"), false)
				onButton(slot0_1, slot2, function ()
					slot0_1:FireworkLeftClick(slot3_2, slot6_2)
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.leftUIList:align(#slot0_1.fireworkAllIds)

	if not slot0_1.hasClonedFireworkArrows then
		slot0_1.hasClonedFireworkArrows = true

		for slot12 = 1, #slot0_1.fireworkAllIds - 2 do
			cloneTplTo(slot8:Find("tpl"), slot8)
		end
	end

	slot0_1.rightUIList:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1
			slot4 = slot2:Find("icon")

			setActive(slot2:Find("add"), slot3 > #slot0_1.fireworkOrderIds)

			if slot3 > #slot0_1.fireworkOrderIds then
				setActive(slot4, false)
			else
				local slot5_2
				slot5_2 = slot0_1.fireworkOrderIds[slot3]

				setActive(slot4, true)
				GetImageSpriteFromAtlasAsync(Item.getConfigData(slot5_2).icon, "", slot4)
				onButton(slot0_1, slot4, function ()
					slot0_1:FireworkRightClick(slot5_2)
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.rightUIList:align(#slot0_1.fireworkAllIds)
end

slot0_0.FireworkLeftClick = function(slot0, slot1, slot2)
	if slot2 then
		table.removebyvalue(slot0.fireworkOrderIds, slot1)
	else
		table.insert(slot0.fireworkOrderIds, slot1)
	end

	slot0:SetFireWorkLocalData()
	slot0.leftUIList:align(#slot0.fireworkAllIds)
	slot0.rightUIList:align(#slot0.fireworkAllIds)
end

slot0_0.FireworkRightClick = function(slot0, slot1)
	table.removebyvalue(slot0.fireworkOrderIds, slot1)
	slot0:SetFireWorkLocalData()
	slot0.leftUIList:align(#slot0.fireworkAllIds)
	slot0.rightUIList:align(#slot0.fireworkAllIds)
end

slot0_0.SetSpringPanel = function(slot0)
	slot0:CreateSpringUI()
	slot0:UpdateSpringUI()
end

slot0_0.CreateSpringUI = function(slot0_1)
	setText(slot0_1.springPanel:Find("list/iconTpl/lock/Text"), i18n("firework_2025_unlock_tip1"))

	slot0_1.springList = UIItemList.New(slot0_1.springPanel:Find("list"), slot0_1.springPanel:Find("list/iconTpl"))

	slot0_1.springList:make(function (slot0, slot1_2, slot2)
		local slot6
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2, slot4_2
			slot3_2 = slot0_1.springShipIds[slot1_2 + 1]
			slot5_2 = slot1_2 + 1
			slot4_2 = slot0_1.springSlotLockList[slot5_2]
			slot5_2 = slot3_2 and slot3_2 > 0

			setActive(slot2:Find("lock"), slot4_2)
			setActive(slot2:Find("add"), not slot4_2 and not slot5_2)
			setActive(slot2:Find("ship"), not slot4_2 and slot5_2)

			if slot4_2 then
				setText(slot2:Find("lock/taskText"), i18n("firework_2025_unlock_tip2", slot0_1.springActivity:getConfig("config_client").unlockPt[slot1_2 + 1 - slot0_1.springActivity:getConfig("config_client").initialCount]))
			end

			onButton(slot0_1, slot2, function ()
				local slot0, slot1
				if slot4_2 then
					return
				end

				slot0 = nil

				if slot5_2 then
					slot0 = getProxy(BayProxy):getShipById(slot3_2)
				end

				slot1 = slot0_1.springUnlockSlotCount

				slot0_1:StopPlayFireworks()
				slot0_1:emit(FireworkAndSpringMediator.OPEN_CHUANWU, slot0_1.springActId, slot1_2 + 1, slot0, slot0_1.springUnlockSlotCount)
			end, SFX_PANEL)

			if not slot5_2 then
				return
			end

			slot6 = getProxy(BayProxy):RawGetShipById(slot3_2)

			setImageSprite(slot2:Find("ship/mask/icon"), LoadSprite("shipyardicon/" .. slot6:getPainting()))
			setText(slot2:Find("ship/name/Text"), slot6:getName())
		end
	end)
	setText(slot0_1.springPanel:Find("tipText1"), i18n("firework_2025_tip2"))
	setText(slot0_1.springPanel:Find("tipText2"), "+" .. slot0_1.energyRecoverAddition .. "/h")
end

slot0_0.UpdateSpringUI = function(slot0)
	slot0.springList:align(slot0.springMaxCnt)
end

slot0_0.UpdateSpringActivityAndUI = function(slot0)
	slot0:UpdateSpringData()
	slot0:UpdateSpringUI()
	slot0:clearStudents()
	slot0:InitStudents()
end

slot0_0.PlayFireworks = function(slot0_1)
	slot0_1.fireworks = Clone(slot0_1.fireworkOrderIds)

	if #slot0_1.fireworks == 0 then
		return
	end

	eachChild(slot0_1.fireworksTF, function (slot0)
		setActive(slot0, false)
	end)
	setActive(slot0_1.fireworksTF, true)
	slot0_1:StopFireworksTimer()

	slot0_1.fireworkIndex = 1
	slot0_1.fireworksTimer = Timer.New(function ()
		slot0_1:PlayerOneFirework()
	end, slot0_0.EffectInterval, #slot0_1.fireworks)

	slot0_1.fireworksTimer:Start()
end

slot0_0.PlayerOneFirework = function(slot0_1)
	local slot3, slot1_1, slot2_1
	if slot0_1.fireworkIndex == #slot0_1.fireworks then
		slot0_1:managedTween(LeanTween.delayedCall, function ()
			if slot0_1.fireworks then
				slot0_1:StopPlayFireworks()
				slot0_1:PlayFireworks()
			end
		end, slot0_0.DelayPop, nil)
	end

	slot1_1 = slot0_1.fireworks[slot0_1.fireworkIndex]
	slot2_1 = math.random(#slot0_0.SFX_LIST)

	if slot0_1.firePools[slot1_1] and slot0_0.EffectPoolCnt <= #slot0_1.firePools[slot1_1] then
		slot3 = slot0_1.firePools[slot1_1][1]

		setLocalPosition(slot3, slot0_1:GetFireworkPos())
		setActive(slot3, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot2_1])
		table.removebyvalue(slot0_1.firePools[slot1_1], slot3)
		table.insert(slot0_1.firePools[slot1_1], slot3)
	else
		slot3 = slot0_1._loader

		slot3:GetPrefab("ui/" .. slot0_0.Id2EffectName[slot1_1], "", true, function (slot0)
			pg.ViewUtils.SetSortingOrder(slot0, 1)
			setParent(slot0, slot0_1.fireworksTF)
			setLocalPosition(slot0, slot0_1:GetFireworkPos())
			setActive(slot0, true)
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot0_0.SFX_LIST[slot2_1])

			if not slot0_1.firePools[slot1_1] then
				slot0_1.firePools[slot1_1] = {}
			end

			table.insert(slot0_1.firePools[slot1_1], slot0)
		end)
	end

	slot0_1.fireworkIndex = slot0_1.fireworkIndex + 1
end

slot0_0.GetFireworkPos = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = Vector2(0, 0)

	if slot0.lastPos then
		slot2 = Vector2(slot0.lastPos.x, slot0.lastPos.y)
		slot3 = math.abs(slot2.x - slot0.lastPos.x)
		slot4 = math.abs(slot2.y - slot0.lastPos.y)

		while slot3 < slot0_0.FireworkRange.x / 2 and slot4 < slot0_0.FireworkRange.y or slot4 < slot0_0.FireworkRange.y / 2 and slot3 < slot0_0.FireworkRange.x do
			slot2.x = math.random(slot0_0.EffectPosLimit.limitX[1], slot0_0.EffectPosLimit.limitX[2])
			slot2.y = math.random(slot0_0.EffectPosLimit.limitY[1], slot0_0.EffectPosLimit.limitY[2])
			slot3 = math.abs(slot2.x - slot0.lastPos.x)
			slot4 = math.abs(slot2.y - slot0.lastPos.y)
		end

		slot1 = slot2
	else
		slot1.x = math.random(slot0_0.EffectPosLimit.limitX[1], slot0_0.EffectPosLimit.limitX[2])
		slot1.y = math.random(slot0_0.EffectPosLimit.limitY[1], slot0_0.EffectPosLimit.limitY[2])
	end

	slot0.lastPos = slot1

	return slot1
end

slot0_0.StopFireworksTimer = function(slot0)
	if slot0.fireworksTimer then
		slot0.fireworksTimer:Stop()

		slot0.fireworksTimer = nil
	end
end

slot0_0.StopPlayFireworks = function(slot0)
	slot0:StopFireworksTimer()

	slot0.fireworks = nil
	slot0.fireworkIndex = nil

	setActive(slot0.fireworksTF, false)
end

slot0_0.getStudents = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot10
	slot3 = {}
	slot4 = {}

	if not slot0.springActivity then
		return slot3
	end

	slot5 = slot0.springActivity:GetShipIds()

	for slot9 = 1, slot0.springMaxCnt do
		if slot5[slot9] and slot5[slot9] ~= 0 then
			slot10 = getProxy(BayProxy):RawGetShipById(slot5[slot9])

			if slot10 then
				table.insert(slot4, slot10)
			end
		end
	end

	if not slot1 or not slot2 then
		slot1 = #slot4
		slot2 = #slot4
	end

	slot6 = math.random(slot1, slot2)
	slot7 = #slot4

	while slot6 > 0 and slot7 > 0 do
		slot8 = math.random(1, slot7)

		table.insert(slot3, slot4[slot8]:getPrefab())

		slot4[slot8] = slot4[slot7]
		slot7 = slot7 - 1
		slot6 = slot6 - 1
	end

	return slot3
end

slot0_0.InitStudents = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot12, slot13, slot14, slot17
	slot3 = slot0_1:getStudents(slot1, slot2)
	slot4 = {}

	for slot8, slot9 in pairs(slot0_1.graphPath.points) do
		if not slot9.outRandom then
			table.insert(slot4, slot9)
		end
	end

	slot5 = #slot4
	slot0_1.academyStudents = {}
	slot6 = {}

	for slot10, slot11 in pairs(slot3) do
		if not slot0_1.academyStudents[slot10] then
			slot12 = cloneTplTo(slot0_1._shipTpl, slot0_1._map)
			slot12.gameObject.name = slot10
			slot13 = slot0_1:ChooseRandomPos(slot4, slot5)
			slot5 = (slot5 - 2) % #slot4 + 1
			slot14 = SummerFeastNavigationAgent.New(slot12.gameObject)
			slot14.normalSpeed = 100

			slot14:attach()
			slot14:setPathFinder(slot0_1.graphPath)

			slot17 = slot6

			slot14:SetPositionTable(slot17)
			slot14:setCurrentIndex(slot13 and slot13.id)
			slot14:SetOnTransEdge(function (slot0, slot1, slot2)
				slot0._tf:SetParent(slot0_1[slot0_1.edge2area[math.min(slot1, slot2) .. "_" .. math.max(slot1, slot2)] or slot0_1.edge2area.default])
			end)
			slot14:updateStudent(slot11)

			slot0_1.academyStudents[slot10] = slot14
		end
	end

	if #slot3 > 0 then
		slot0_1.sortTimer = Timer.New(function ()
			slot0_1:sortStudents()
		end, 0.2, -1)

		slot0_1.sortTimer:Start()
		slot0_1.sortTimer.func()
	end
end

slot0_0.ChooseRandomPos = function(slot0, slot1, slot2)
	local slot3
	slot3 = math.random(1, slot2)

	if not slot3 then
		return nil
	end

	pg.Tool.Swap(slot1, slot3, slot2)

	return slot1[slot2]
end

slot0_0.SetTips = function(slot0)
	slot0:SetPtTip()
	slot0:SetTaskTip()
	slot0:SetFireworkTip()
	slot0:SetSpringTip()
end

slot0_0.SetPtTip = function(slot0)
	slot1 = slot0.ptData:CanGetAward()

	setActive(slot0.ptBtn:Find("tip"), slot1)
	setActive(slot0.subPtBtn:Find("tip"), slot1)
end

slot0_0.SetTaskTip = function(slot0)
	slot1 = slot0.canGetTaskAward

	setActive(slot0.taskBtn:Find("tip"), slot1)
	setActive(slot0.subTaskBtn:Find("tip"), slot1)
end

slot0_0.SetFireworkTip = function(slot0)
	local slot1
	slot1 = #slot0.fireworkUnlockIds ~= #slot0.fireworkGotIds

	setActive(slot0.fireworkBtn:Find("tip"), slot1)
	setActive(slot0.subFireworkBtn:Find("tip"), slot1)
end

slot0_0.SetSpringTip = function(slot0)
	local slot1
	slot1 = false

	for slot5 = 1, slot0.springUnlockSlotCount do
		if slot0.springShipIds[slot5] == 0 then
			slot1 = true

			break
		end
	end

	setActive(slot0.springBtn:Find("tip"), slot1)
	setActive(slot0.subSpringBtn:Find("tip"), slot1)
end

slot0_0.willExit = function(slot0)
	slot0:CloseSubPanel()
	slot0:StopPlayFireworks()
	slot0:clearStudents()
	slot0_0.super.willExit(slot0)
end

slot0_0.IsShowMainTip = function(slot0)
	local slot5, slot7, slot10, slot21, slot23
	slot3 = ActivityConst.FireworkAndSpring_ACT_ID
	slot4 = ActivityConst.FireworkAndSpring_EMO_ID
	slot5 = getProxy(ActivityProxy)
	slot7 = ActivityPtData.New(slot5:getActivityById(ActivityConst.FireworkAndSpring_PT_ID))
	slot8 = slot7:CanGetAward()
	slot10 = {}

	for slot15, slot16 in pairs(slot5:getActivityById(ActivityConst.FireworkAndSpring_TASK_ID):getConfig("config_data")) do
		table.insert(slot10, getProxy(TaskProxy):getTaskVO(slot16))
	end

	slot12 = false

	for slot16, slot17 in pairs(slot10) do
		if slot17:getTaskStatus() == 1 then
			slot12 = true

			break
		end
	end

	slot13 = slot5:getActivityById(slot3)
	slot16 = #slot13.data1_list ~= #slot13.data2_list
	slot17 = slot5:getActivityById(slot4)
	slot18 = _.map(slot17:GetShipIds(), function (slot0)
		if getProxy(BayProxy):RawGetShipById(slot0) then
			return slot0
		else
			return 0
		end
	end)
	slot19 = slot17:GetSlotCount()
	slot20 = {}
	slot21 = slot17:getConfig("config_client").initialCount
	slot25 = "config_client"

	for slot25, slot26 in ipairs(slot17:getConfig(slot25).unlockPt) do
		if slot26 <= slot7.count then
			slot21 = slot21 + 1
		end
	end

	for slot25 = 1, slot19 do
		slot20[slot25] = slot21 < slot25
	end

	slot22 = false
	slot23 = 1

	for slot26 = slot23, slot21 do
		if slot18[slot26] == 0 then
			slot22 = true

			break
		end
	end

	return slot8 or slot12 or slot16 or slot22
end

return slot0_0
