local slot0_0, slot1_0
slot0_0 = class("TechnologyScene", import("..base.BaseUI"))
slot0_0.PageBase = 1
slot0_0.PageQueue = 2
slot0_0.rarityColor = {
	["1"] = {
		"#4B7BC6FF",
		{
			0.06274509803921569,
			0.29411764705882354,
			0.8745098039215686,
			0.6705882352941176
		}
	},
	["2"] = {
		"#776AB0FF",
		{
			0.29411764705882354,
			0.23529411764705882,
			0.5764705882352941,
			0.6705882352941176
		}
	},
	["3"] = {
		"#B76642FF",
		{
			0.7490196078431373,
			0.28627450980392155,
			0.06274509803921569,
			0.6705882352941176
		}
	},
	["4"] = {
		"#368B78FF",
		{
			0.12941176470588237,
			0.4980392156862745,
			0.5019607843137255,
			0.6705882352941176
		}
	}
}

slot0_0.getUIName = function(slot0)
	return "TechnologyUI"
end

slot0_0.getResource = function(slot0)
	return ResPathSupport.MergeLuaArr({
		"ui/technologyui",
		"technologycard",
		"ui/TechnologyUI_atlas",
		"ui/iconcolorful",
		"ui/technologysettingsui_atlas",
		"ui/TechnologySettingsUI"
	}, (function ()
		local slot0
		slot0 = {}

		for slot5, slot6 in ipairs(pg.activity_event_blueprint_catchup.all) do
			table.insert(slot0, "TecCatchup/QChar" .. pg.activity_event_blueprint_catchup[slot6].char_choice)
		end

		return slot0
	end)(), (function ()
		local slot0, slot2, slot4, slot3_2
		slot0 = getProxy(TechnologyProxy)
		slot2 = slot0:getPlanningTechnologys()
		slot3_2 = {}

		slot4 = function(slot0)
			local slot4
			slot4 = "drop_client"

			for slot4, slot5 in ipairs(slot0:getConfig(slot4)) do
				if slot5 ~= nil then
					table.insert(slot3_2, Drop.Create(slot5):getIcon())
				end
			end

			slot4 = "consume"

			for slot4, slot5 in ipairs(slot0:getConfig(slot4)) do
				if slot5 ~= nil then
					table.insert(slot3_2, Drop.Create(slot5):getIcon())
				end
			end
		end

		for slot8, slot9 in ipairs(slot0:getTechnologys()) do
			slot4(slot9)
			table.insert(slot3_2, "technologyshipicon/" .. slot9:getConfig("bg_icon"))
		end

		for slot8, slot9 in ipairs(slot2) do
			slot4(slot9)
			table.insert(slot3_2, "technologyshipicon/" .. slot9:getConfig("bg_icon"))
		end

		return slot3_2
	end)(), technologySetting)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.contextData.selectedIndex then
		slot0:cancelSelected()

		return
	end

	if slot0.contextData.page == slot0_0.PageQueue then
		slot0:setPage(slot0_0.PageBase)

		return
	end

	slot0_0.super.onBackPressed(slot0)
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.setTechnologys = function(slot0, slot1, slot2)
	slot0.technologyVOs = slot1
	slot0.technologyQueue = slot2
end

slot0_0.setRefreshFlag = function(slot0, slot1)
	slot0.flag = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")
	slot0.basePage = slot0._tf:Find("main/base_page")
	slot0.srcollView = slot0.basePage:Find("srcoll_rect/content")
	slot0.srcollViewCG = slot0.srcollView:GetComponent(typeof(CanvasGroup))
	slot0.helpBtn = slot0.basePage:Find("adapt/help_btn")
	slot0.refreshBtn = slot0.basePage:Find("adapt/refresh_btn")

	setText(slot0.refreshBtn:Find("Text"), i18n("technology_daily_refresh"))

	slot0.settingsBtn = slot0.basePage:Find("adapt/settings_btn")
	slot0.selectetPanel = slot0.basePage:Find("selecte_panel")

	setActive(slot0.selectetPanel, false)
	setText(slot0.selectetPanel:Find("consume_panel/bg/label/Text"), i18n("technology_consume"))
	setText(slot0.selectetPanel:Find("consume_panel/bg/task_panel/label/Text"), i18n("technology_request"))

	slot0.arrLeftBtn = slot0.selectetPanel:Find("left_arr_btn")
	slot0.arrRightBtn = slot0.selectetPanel:Find("right_arr_btn")
	slot0.technologyTpl = slot0.selectetPanel:Find("technology_card")
	slot0.descTxt = slot0.selectetPanel:Find("desc/bg/Text"):GetComponent(typeof(Text))
	slot0.timerTxt = slot0.selectetPanel:Find("timer/bg/Text"):GetComponent(typeof(Text))
	slot0.itemContainer = slot0.selectetPanel:Find("consume_panel/bg/container")
	slot0.itemTpl = slot0.itemContainer:Find("item_tpl")
	slot0.emptyTF = slot0.selectetPanel:Find("consume_panel/bg/empty")
	slot0.taskPanel = slot0.selectetPanel:Find("consume_panel/bg/task_panel")
	slot0.taskSlider = slot0.taskPanel:Find("slider"):GetComponent(typeof(Slider))
	slot0.taskDesc = slot0.taskPanel:Find("slider/Text"):GetComponent(typeof(Text))
	slot0.descBG = slot0.selectetPanel:Find("desc/bg"):GetComponent(typeof(Image))
	slot0.queuePage = slot0._tf:Find("main/queue_page")
	slot0.queueView = slot0.queuePage:Find("queue_rect/content")
	slot1 = slot0._tf:Find("blur_panel/adapt/right")
	slot0.btnAwardQueue = slot1:Find("btn_award")

	setText(slot0.btnAwardQueue:Find("Text"), i18n("technology_queue_getaward"))

	slot0.btnAwardQueueDisable = slot1:Find("btn_award_disable")

	setText(slot0.btnAwardQueueDisable:Find("Text"), i18n("technology_queue_getaward"))

	slot0.btnQueue = slot0._tf:Find("blur_panel/adapt/left/btn_queue")
	slot0.cardtimer = {}
	slot0.queueTimer = {}
	slot0.queueCardTimer = {}
end

slot0_0.updateSettingsBtn = function(slot0_1)
	local slot1, slot3, slot4, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot17, slot5_1
	slot1 = slot0_1.settingsBtn:Find("RedPoint")

	setText(slot0_1.settingsBtn:Find("TipText"), i18n("tec_settings_btn_word"))

	slot3 = slot0_1.settingsBtn:Find("TargetCatchup")
	slot4 = slot3:Find("Selected")
	slot5_1 = slot0_1.settingsBtn:Find("ActCatchup")

	slot0_1:updateSettingBtnVersion()

	slot6 = false
	slot7 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)

	if slot7 and not slot7:isEnd() then
		slot8 = slot7.data1
		slot9 = slot7:getConfig("config_id")
		slot10 = pg.activity_event_blueprint_catchup[slot9].char_choice
		slot11 = pg.activity_event_blueprint_catchup[slot9].obtain_max

		if slot8 < slot11 then
			local slot14_1, slot15_1, slot16_1, slot17_1, slot18_1
			setImageSprite(slot5_1:Find("Selected/CharImg"), LoadSprite("TecCatchup/QChar" .. slot10, tostring(slot10)))
			setText(slot5_1:Find("Selected/ProgressText"), slot8 .. "/" .. slot11)

			slot14_1 = slot7.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0_1.actCatchupTimer then
				slot0_1.actCatchupTimer:Stop()

				slot0_1.actCatchupTimer = nil
			end

			slot15_1 = slot5_1:Find("TimeLeft/Day")
			slot16_1 = slot5_1:Find("TimeLeft/Hour")
			slot17_1 = slot5_1:Find("TimeLeft/Min")
			slot18_1 = slot5_1:Find("TimeLeft/NumText")
			slot0_1.actCatchupTimer = Timer.New(function ()
				local slot0, slot1, slot2, slot3
				slot0, slot1, slot2, slot3 = pg.TimeMgr.GetInstance():parseTimeFrom(slot14_1)
				slot14_1 = slot14_1 - 1

				if slot0 >= 1 then
					setActive(slot15_1, true)
					setActive(slot16_1, false)
					setActive(slot17_1, false)
					setText(slot18_1, slot0)
				elseif slot0 <= 0 and slot1 > 0 then
					setActive(slot15_1, false)
					setActive(slot16_1, true)
					setActive(slot17_1, false)
					setText(slot18_1, slot1)
				elseif slot0 <= 0 and slot1 <= 0 and (slot2 > 0 or slot3 > 0) then
					setActive(slot15_1, false)
					setActive(slot16_1, false)
					setActive(slot17_1, true)
					setText(slot18_1, math.max(slot2, 1))
				elseif slot0 <= 0 and slot1 <= 0 and slot2 <= 0 and slot3 <= 0 and slot0_1.actCatchupTimer then
					slot0_1.actCatchupTimer:Stop()

					slot0_1.actCatchupTimer = nil

					setActive(slot5_1, false)
				end
			end, 1, -1, 1)

			slot0_1.actCatchupTimer:Start()
			slot0_1.actCatchupTimer.func()

			slot6 = true
		end
	end

	setActive(slot5_1, slot6)
	setActive(slot3, true)

	slot8 = getProxy(TechnologyProxy)
	slot9 = slot8:isOpenTargetCatchup()
	slot10 = slot8:isOnCatchup()

	print("是抖开启", tostring(slot9), tostring(slot10))

	if slot9 then
		if not slot10 then
			setActive(slot4, false)
			setActive(slot1, true)
		else
			slot11 = slot8:getCurCatchupTecInfo()
			slot12 = slot11.tecID
			slot13 = slot11.groupID
			slot14 = slot11.printNum
			slot17 = slot8:getCatchupData(slot12):isUr(slot13) and pg.technology_catchup_template[slot12].obtain_max_per_ur
			slot17 = slot17 or pg.technology_catchup_template[slot12].obtain_max

			if slot17 <= slot14 then
				setActive(slot4, false)
				setActive(slot1, false)
			else
				setActive(slot4, true)
				setActive(slot1, false)
				setImageSprite(slot4:Find("CharImg"), LoadSprite("TecCatchup/QChar" .. slot13, tostring(slot13)))
				setText(slot4:Find("ProgressText"), slot14 .. "/" .. slot17)
			end
		end
	else
		setActive(slot4, false)
		setActive(slot1, false)
	end
end

slot0_0.updateSettingBtnVersion = function(slot0)
	local slot1, slot2
	slot1 = getProxy(TechnologyProxy):getTendency(2)
	slot2 = slot0.settingsBtn:Find("tag")

	setActive(slot2, slot1 > 0)

	if slot1 > 0 then
		GetImageSpriteFromAtlasAsync("technologycard", "version_" .. slot1, slot2:Find("Image"), true)
	end
end

slot0_0.setPage = function(slot0_1, slot1)
	local slot5_1
	slot0_1.contextData.page = slot1

	setActive(slot0_1.basePage, slot1 == slot0_0.PageBase)
	setActive(slot0_1.queuePage, slot1 == slot0_0.PageQueue)
	setActive(slot0_1._tf:Find("blur_panel/adapt/top/title"), slot1 == slot0_0.PageBase)
	setActive(slot0_1._tf:Find("blur_panel/adapt/left"), slot1 == slot0_0.PageBase)
	setActive(slot0_1._tf:Find("blur_panel/adapt/top/title_queue"), slot1 == slot0_0.PageQueue)

	slot5_1 = "blur_panel/adapt/right"

	setActive(slot0_1._tf:Find(slot5_1), slot1 == slot0_0.PageQueue)

	if slot1 == slot0_0.PageBase then
		for slot5_1, slot6 in ipairs(slot0_1.technologyVOs) do
			if slot6:isActivate() then
				if slot0_1.enhancelTimer then
					slot0_1.enhancelTimer:Stop()
				end

				slot0_1.enhancelTimer = Timer.New(function ()
					slot0_1.srcollView:GetComponent("EnhancelScrollView"):SetHorizontalTargetItemIndex(slot0_1.technologyCards[slot5_1]:GetComponent("EnhanceItem").scrollViewItemIndex)

					slot0_1.enhancelTimer = nil
				end, 0.35, 1)

				slot0_1.enhancelTimer:Start()

				break
			end
		end
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1:initTechnologys()
	slot0_1:initQueue()
	slot0_1:setPage(slot0_1.contextData.page or slot0_0.PageBase)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.technology_help_text.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.refreshBtn, function ()
		local slot0
		if tobool(getProxy(TechnologyProxy):getActivateTechnology()) then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("technology_canot_refresh")
			})

			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("technology_refresh_tip"),
			onYes = function ()
				slot0_1:emit(TechnologyMediator.ON_REFRESH)
			end
		})
	end, SFX_PANEL)

	slot1 = getProxy(TechnologyProxy):getConfigMaxVersion()

	onButton(slot0_1, slot0_1.settingsBtn, function ()
		slot0_1:emit(TechnologyMediator.ON_CLICK_SETTINGS_BTN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.selectetPanel, function ()
		slot0_1:cancelSelected()
	end, SFX_PANEL)
	slot0_1:updateRefreshBtn(slot0_1.flag)
	slot0_1:updateSettingsBtn()
end

slot0_0.initTechnologys = function(slot0_1)
	local slot1, slot3
	slot0_1.technologyCards = {}
	slot0_1.lastButtonListener = slot0_1.lastButtonListener or {}

	if not slot0_1.itemList then
		slot3 = slot0_1.srcollView
		slot0_1.itemList = UIItemList.New(slot0_1.srcollView, slot3:GetChild(0))
		slot1 = slot0_1.itemList

		slot1:make(function (slot0, slot1_2, slot2_2)
			local slot3
			slot1_2 = slot1_2 + 1

			if slot0 == UIItemList.EventUpdate then
				slot2_2.name = slot1_2
				slot0_1.technologyCards[slot1_2] = slot2_2

				slot0_1:updateTechnologyTF(slot2_2, slot1_2, "base")

				slot3 = GetOrAddComponent(slot2_2, typeof(Button)).onClick

				if slot0_1.lastButtonListener[slot2_2] then
					slot3:RemoveListener(slot0_1.lastButtonListener[slot2_2])
				end

				slot0_1.lastButtonListener[slot2_2] = function ()
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

					if slot0_1.technologyVOs[slot1_2]:isCompleted() then
						slot0_1:emit(TechnologyMediator.ON_FINISHED, {
							id = slot0_1.technologyVOs[slot1_2].id,
							pool_id = slot0_1.technologyVOs[slot1_2].poolId
						})
					else
						slot0_1:onSelected(slot2_2, slot1_2)
					end
				end

				slot3:AddListener(slot0_1.lastButtonListener[slot2_2])
			end
		end)
	end

	slot0_1.itemList:align(#slot0_1.technologyVOs)
	setActive(slot0_1.srcollView, true)
end

slot0_0.initQueue = function(slot0_1)
	local slot1, slot3
	if not slot0_1.queueItemList then
		slot3 = slot0_1.btnQueue
		slot0_1.queueItemList = UIItemList.New(slot0_1.btnQueue, slot3:GetChild(0))
		slot1 = slot0_1.queueItemList

		slot1:make(function (slot0, slot1, slot2_2)
			local slot4, slot5
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot2_2.name = slot1

				if slot0_1.queueTimer[slot1] then
					slot0_1.queueTimer[slot1]:Stop()

					slot0_1.queueTimer[slot1] = nil
				end

				slot3_2 = {}
				slot4 = slot0_1.technologyQueue[slot1]

				if not slot4 then
					slot3_2.empty = true
				else
					local slot6_2, slot7_2
					slot5 = pg.TimeMgr.GetInstance():GetServerTime()
					slot6_2 = slot4.time
					slot7_2 = slot4:getConfig("time")

					if slot5 < slot6_2 - slot7_2 then
						slot3_2.waiting = true
					elseif slot5 < slot6_2 then
						slot3_2.doing = true
						slot0_1.queueTimer[slot1] = Timer.New(function ()
							local slot0
							slot0 = pg.TimeMgr.GetInstance():GetServerTime()

							if slot0 < slot6_2 then
								setSlider(slot2_2:Find("doing"), 0, slot7_2, slot7_2 - slot6_2 + slot0)
							else
								slot0_1:updateQueueChange()
							end
						end, 1, -1)

						slot0_1.queueTimer[slot1]:Start()
						slot0_1.queueTimer[slot1].func()
					else
						slot3_2.complete = true
					end
				end

				eachChild(slot2_2, function (slot0)
					setActive(slot0, slot3_2[slot0.name])
				end)
			end
		end)
	end

	slot1 = slot0_1.queueItemList

	slot1:align(TechnologyConst.QUEUE_TOTAL_COUNT)
	onButton(slot0_1, slot0_1.btnQueue, function ()
		slot0_1:setPage(slot0_0.PageQueue)
	end, SFX_PANEL)

	if not slot0_1.queueCardItemList then
		slot3 = slot0_1.queueView
		slot0_1.queueCardItemList = UIItemList.New(slot0_1.queueView, slot3:GetChild(0))
		slot1 = slot0_1.queueCardItemList

		slot1:make(function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot2.name = slot1

				slot0_1:updateTechnologyTF(slot2, slot1, "queue")
			end
		end)
	end

	slot0_1.queueCardItemList:align(TechnologyConst.QUEUE_TOTAL_COUNT)
	onButton(slot0_1, slot0_1.btnAwardQueue, function ()
		if slot0_1.technologyQueue[1] and slot0_1.technologyQueue[1]:isCompleted() then
			slot0_1:emit(TechnologyMediator.ON_FINISH_QUEUE)
		end
	end, SFX_CONFIRM)
	setActive(slot0_1.btnAwardQueue, slot0_1.technologyQueue[1] and slot0_1.technologyQueue[1]:isCompleted())
	setActive(slot0_1.btnAwardQueueDisable, not isActive(slot0_1.btnAwardQueue))
end

slot0_0.updateRefreshBtn = function(slot0, slot1)
	setButtonEnabled(slot0.refreshBtn, slot1 == 0)
end

slot0_0.onSelected = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1
	if not slot2_1 then
		return
	end

	if not slot0_1.technologyVOs[slot2_1] then
		return
	end

	slot0_1.contextData.selectedIndex = slot2_1

	slot0_1:updateTechnologyTF(slot0_1.technologyTpl, slot2_1, "desc")

	slot0_1.srcollViewCG.alpha = 0.3

	setActive(slot1, false)
	setActive(slot0_1.selectetPanel, true)

	slot3_1 = {}

	eachChild(slot0_1.srcollView, function (slot0)
		slot3_1[tonumber(slot0.name)] = slot0
	end)

	slot4_1 = function(slot0, slot1)
		local slot2, slot3, slot4
		slot2 = {}
		slot3 = slot0
		slot4 = slot3_1[slot0].localPosition.x

		for slot8, slot9 in ipairs(slot3_1) do
			slot2[slot8] = slot3_1[slot8].localPosition.x - slot4
		end

		for slot8, slot9 in ipairs(slot2) do
			if slot9 ~= 0 and (slot2[slot3] == 0 or slot1 and (slot9 > 0 and slot2[slot3] > 0 and slot2[slot3] < slot9 or slot9 < 0 and (slot2[slot3] > 0 or slot2[slot3] < slot9)) or not slot1 and (slot9 < 0 and slot2[slot3] < 0 and slot9 < slot2[slot3] or slot9 > 0 and (slot2[slot3] < 0 or slot9 < slot2[slot3]))) then
				slot3 = slot8
			end
		end

		return slot3_1[slot3]
	end

	onButton(slot0_1, slot0_1.arrLeftBtn, function ()
		if slot0_1.inAnim then
			return
		end

		slot0_1:cancelSelected()
		triggerButton(slot4_1(slot2_1, true))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.arrRightBtn, function ()
		if slot0_1.inAnim then
			return
		end

		slot0_1:cancelSelected()
		triggerButton(slot4_1(slot2_1, false))
	end, SFX_PANEL)
end

slot0_0.cancelSelected = function(slot0_1)
	if not slot0_1.technologyVOs[slot0_1.contextData.selectedIndex or 0] then
		return
	end

	slot0_1.contextData.selectedIndex = nil

	setActive(slot0_1.technologyCards[slot0_1.contextData.selectedIndex], true)
	removeOnButton(slot0_1.arrLeftBtn)
	removeOnButton(slot0_1.arrRightBtn)
	setActive(slot0_1.selectetPanel, false)

	slot0_1.srcollViewCG.alpha = 1
	slot0_1.inAnim = true

	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1.inAnim = nil
	end, 0.2, 1)

	slot0_1.timer:Start()

	if slot0_1.extraTimer then
		slot0_1.extraTimer:Stop()

		slot0_1.extraTimer = nil
	end
end

slot0_0.updateTechnology = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.technologyVOs) do
		if slot7.id == slot1.id then
			slot0.technologyVOs[slot6] = slot1
			slot2 = slot6

			break
		end
	end

	slot0:updateTechnologyTF(slot0.technologyCards[slot2], slot2, "base")

	if slot0.contextData.selectedIndex and slot0.technologyVOs[slot0.contextData.selectedIndex].id == slot1.id then
		slot0:updateTechnologyTF(slot0.technologyTpl, slot2, "desc")
	end
end

slot0_0.updateQueueChange = function(slot0)
	local slot1
	slot0.queueItemList:align(#slot0.technologyQueue)
	slot0.queueCardItemList:align(TechnologyConst.QUEUE_TOTAL_COUNT)
	setActive(slot0.btnAwardQueue, slot0.technologyQueue[1] and slot0.technologyQueue[1]:isCompleted())
	setActive(slot0.btnAwardQueueDisable, not isActive(slot0.btnAwardQueue))

	slot1 = getProxy(TechnologyProxy):getActivateTechnology()

	if slot1 then
		slot0:updateTechnology(slot1)
	end
end

slot0_0.updateTechnologyTF = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4_1, slot5_1, slot6_1, slot7_1
	slot4_1 = nil

	if slot3 == "queue" then
		slot4_1 = slot0_1.technologyQueue[slot2_1]
		slot5_1 = not tobool(slot4_1)

		setActive(slot1_1:Find("frame"), not slot5_1)
		setActive(slot1_1:Find("empty"), slot5_1)

		if slot5_1 then
			return
		end
	else
		slot4_1 = slot0_1.technologyVOs[slot2_1]
	end

	slot0_1:updateInfo(slot1_1, slot4_1, slot3)
	slot0_1:updateInfoVersionPickUp(slot1_1, slot4_1)

	slot5_1 = slot4_1:getConfig("time")
	slot6_1 = pg.TimeMgr.GetInstance()
	slot6_1 = slot6_1:GetServerTime()
	slot7_1 = slot4_1.time

	switch(slot3, {
		base = function ()
			local slot1, slot2, slot6, slot0_2, slot4_2
			if slot0_1.cardtimer[slot2_1] then
				slot0_1.cardtimer[slot2_1]:Stop()

				slot0_1.cardtimer[slot2_1] = nil
			end

			slot0_2 = slot1_1:Find("frame/marks/time")
			slot1 = slot1_1:Find("frame/marks/Text")
			slot2 = slot0_0.rarityColor[slot4_1:getConfig("bg")]
			GetComponent(slot0_2, "Shadow").effectColor = Color.New(unpack(slot2[2]))
			slot4_2 = {}

			if slot7_1 <= 0 then
				slot4_2.blue = true

				setText(slot1, setColorStr(i18n("technology_detail"), slot2[1]))
				setText(slot0_2, pg.TimeMgr.GetInstance():DescCDTime(slot4_1:getConfig("time")))
			elseif slot6_1 < slot7_1 - slot5_1 then
				slot4_2.blue = true

				setText(slot1, setColorStr(i18n("technology_queue_waiting"), slot2[1]))
				setText(slot0_2, pg.TimeMgr.GetInstance():DescCDTime(slot4_1:getConfig("time")))

				slot0_1.cardtimer[slot2_1] = Timer.New(function ()
					slot0_1:updateTechnology(slot4_1)
				end, slot7_1 - slot5_1 - slot6_1)

				slot0_1.cardtimer[slot2_1]:Start()
			elseif slot6_1 < slot7_1 then
				slot4_2.blue = true

				setText(slot1, setColorStr(i18n("technology_queue_processing"), slot2[1]))

				slot0_1.cardtimer[slot2_1] = Timer.New(function ()
					local slot0, slot1
					slot0 = slot4_1.time
					slot1 = pg.TimeMgr.GetInstance():GetServerTime()

					if slot1 < slot0 then
						setText(slot0_2, pg.TimeMgr.GetInstance():DescCDTime(slot0 - slot1))
					else
						slot0_1:updateTechnology(slot4_1)
					end
				end, 1, -1)

				slot0_1.cardtimer[slot2_1]:Start()
				slot0_1.cardtimer[slot2_1].func()
			else
				slot4_2.green = true

				if slot4_1:isCompleted() then
					setText(slot1, setColorStr(i18n("technology_queue_complete"), slot2[1]))
				else
					setText(slot1, setColorStr(i18n("technology_mission_unfinish"), slot2[1]))
				end

				setText(slot0_2, "00:00:00")
			end

			slot6 = slot1_1

			eachChild(slot6:Find("frame/marks/line"), function (slot0)
				setActive(slot0, slot4_2[slot0.name])
			end)
		end,
		queue = function ()
			local slot1, slot2, slot0_2, slot4_2
			if slot0_1.queueCardTimer[slot2_1] then
				slot0_1.queueCardTimer[slot2_1]:Stop()

				slot0_1.queueCardTimer[slot2_1] = nil
			end

			slot0_2 = slot1_1:Find("frame/marks/time")
			slot1 = slot1_1:Find("frame/marks/Text")
			slot2 = slot0_0.rarityColor[slot4_1:getConfig("bg")]
			GetComponent(slot0_2, "Shadow").effectColor = Color.New(unpack(slot2[2]))
			slot4_2 = {}

			if slot7_1 <= 0 then
				assert(false, "error queue")
			elseif slot6_1 < slot7_1 - slot5_1 then
				slot4_2.blue = true

				setText(slot1, setColorStr(i18n("technology_queue_waiting"), slot2[1]))
				setText(slot0_2, pg.TimeMgr.GetInstance():DescCDTime(slot4_1:getConfig("time")))
			elseif slot6_1 < slot7_1 then
				slot4_2.blue = true

				setText(slot1, setColorStr(i18n("technology_queue_processing"), slot2[1]))

				slot0_1.queueCardTimer[slot2_1] = Timer.New(function ()
					local slot0, slot1
					slot0 = slot4_1.time
					slot1 = pg.TimeMgr.GetInstance():GetServerTime()

					if slot1 < slot0 then
						setText(slot0_2, pg.TimeMgr.GetInstance():DescCDTime(slot0 - slot1))
					end
				end, 1, -1)

				slot0_1.queueCardTimer[slot2_1]:Start()
				slot0_1.queueCardTimer[slot2_1].func()
			else
				slot4_2.green = true

				setText(slot1, setColorStr(i18n("technology_queue_complete"), slot2[1]))
				setText(slot0_2, "00:00:00")
			end

			eachChild(slot1_1:Find("frame/marks/line"), function (slot0)
				setActive(slot0, slot4_2[slot0.name])
			end)
			setActive(slot1_1:Find("frame/mask"), slot7_1 > 0 and slot6_1 < slot7_1 - slot5_1)
		end,
		desc = function ()
			local slot1, slot2, slot4, slot5, slot6, slot7, slot8, slot0_2, slot3_2
			slot0_1.descTxt.text = slot4_1:getConfig("desc")
			slot0_1.descBG.sprite = LoadSprite("ui/TechnologyUI_atlas", slot4_1:getConfig("rarity"))
			slot0_2 = slot4_1:getConfig("consume")
			slot1 = UIItemList.New(slot0_1.itemContainer, slot0_1.itemTpl)

			slot1:make(function (slot0, slot1, slot2)
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					slot0_1:updateItem(slot2, slot4_1, slot0_2[slot1])
					setActive(slot2:Find("check"), slot4_1:isActivate())
					setActive(slot2:Find("icon_bg/count"), not slot4_1:isActivate())
				end
			end)
			slot1:align(#slot0_2)
			setActive(slot0_1.emptyTF, not slot0_2 or #slot0_2 <= 0)

			slot2 = slot4_1:getConfig("condition")

			if slot2 > 0 then
				slot3_2 = getProxy(TaskProxy):getTaskById(slot2)
				slot3_2 = slot3_2 or Task.New({
					id = slot2
				})
				slot0_1.taskSlider.value = slot3_2.progress / slot3_2:getConfig("target_num")
				slot0_1.taskDesc.text = slot3_2:getConfig("desc") .. "(" .. slot3_2.progress .. "/" .. slot3_2:getConfig("target_num") .. ")"
			else
				slot0_1.taskDesc.text = i18n("technology_task_none_tip")
				slot0_1.taskSlider.value = 0
			end

			if slot0_1.extraTimer then
				slot0_1.extraTimer:Stop()

				slot0_1.extraTimer = nil
			end

			slot3_2 = {}

			if slot7_1 <= 0 then
				slot3_2.start_btn = true
				slot0_1.timerTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot5_1)
			elseif slot6_1 < slot7_1 - slot5_1 then
				slot3_2.stop_btn = true
				slot3_2.join_btn = slot4_1:finishCondition()
				slot3_2.lock_join_btn = not slot3_2.join_btn
				slot0_1.timerTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot5_1)
			elseif slot6_1 < slot7_1 then
				slot3_2.stop_btn = true
				slot3_2.join_btn = slot4_1:finishCondition()
				slot3_2.lock_join_btn = not slot3_2.join_btn
				slot0_1.extraTimer = Timer.New(function ()
					local slot0
					slot0 = pg.TimeMgr.GetInstance():GetServerTime()

					if slot0 < slot7_1 then
						slot0_1.timerTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot7_1 - slot0)
					end
				end, 1, -1)

				slot0_1.extraTimer:Start()
				slot0_1.extraTimer.func()
			else
				if slot4_1:isCompleted() then
					slot3_2.finish_btn = true
				else
					slot3_2.stop_btn = true
					slot3_2.lock_join_btn = true
				end

				slot0_1.timerTxt.text = "00:00:00"
			end

			slot5 = slot1_1

			eachChild(slot5:Find("frame/btns"), function (slot0)
				setActive(slot0, slot3_2[slot0.name])
			end)

			slot4 = slot1_1
			slot4 = slot4:Find("frame/btns/start_btn")

			onButton(slot0_1, slot4, function ()
				local slot0, slot2
				if getProxy(TechnologyProxy):getActivateTechnology() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("technology_is_actived"))

					return
				end

				slot0 = slot4_1:getConfig("consume")

				if #slot0 > 0 then
					slot2 = pg.MsgboxMgr.GetInstance()

					slot2:ShowMsgBox({
						content = i18n("technology_task_build_tip", getDropInfo(slot0)),
						onYes = function ()
							slot0_1:emit(TechnologyMediator.ON_START, {
								id = slot4_1.id,
								pool_id = slot4_1.poolId
							})
						end
					})
				else
					slot0_1:emit(TechnologyMediator.ON_START, {
						id = slot4_1.id,
						pool_id = slot4_1.poolId
					})
				end
			end, SFX_PANEL)

			slot7 = slot4_1

			setButtonEnabled(slot4, slot7:hasResToStart())

			slot5 = slot1_1

			onButton(slot0_1, slot5:Find("frame/btns/stop_btn"), function ()
				local slot0
				if not slot4_1:isActivate() then
					return
				end

				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("technology_stop_tip"),
					onYes = function ()
						slot0_1:emit(TechnologyMediator.ON_STOP, {
							id = slot4_1.id,
							pool_id = slot4_1.poolId
						})
					end
				})
			end, SFX_PANEL)

			slot6 = slot1_1

			onButton(slot0_1, slot6:Find("frame/btns/join_btn"), function ()
				local slot0
				if #slot0_1.technologyQueue == TechnologyConst.QUEUE_TOTAL_COUNT then
					pg.TipsMgr.GetInstance():ShowTips(i18n("technology_queue_full"))

					return
				end

				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = i18n("technology_queue_in_doublecheck"),
					onYes = function ()
						slot0_1:emit(TechnologyMediator.ON_JOIN_QUEUE, {
							id = slot4_1.id,
							pool_id = slot4_1.poolId
						})
					end
				})
			end, SFX_PANEL)

			slot7 = slot1_1

			onButton(slot0_1, slot7:Find("frame/btns/lock_join_btn"), function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("technology_queue_in_mission_incomplete"))
			end, SFX_PANEL)

			slot8 = slot1_1

			onButton(slot0_1, slot8:Find("frame/btns/finish_btn"), function ()
				slot0_1:emit(TechnologyMediator.ON_FINISHED, {
					id = slot4_1.id,
					pool_id = slot4_1.poolId
				})
			end, SFX_PANEL)
		end
	})
end

slot0_0.dfs = function(slot0, slot1, slot2)
	if slot1.name ~= "item_tpl" then
		for slot6 = 1, slot1.childCount do
			slot0:dfs(slot1:GetChild(slot6 - 1), slot2)
		end
	else
		slot2(slot1)
	end
end

slot1_0 = {
	tag_red = "F15F34FF",
	tag_blue = "2541E3FF"
}

slot0_0.updateInfo = function(slot0_1, slot1, slot2_1, slot3)
	local slot4_1, slot5_1, slot6_1
	setImageSprite(slot1:Find("frame"), LoadSprite("technologycard", slot2_1:getConfig("bg") .. (slot3 == "desc" and "_l" or "")))
	setImageSprite(slot1:Find("frame/icon_mask/icon"), LoadSprite("technologyshipicon/" .. slot2_1:getConfig("bg_icon"), slot2_1:getConfig("bg_icon")), true)
	setImageSprite(slot1:Find("frame/top/label"), LoadSprite("technologycard", slot2_1:getConfig("label")))
	setImageSprite(slot1:Find("frame/top/label/text"), LoadSprite("technologycard", slot2_1:getConfig("label_color")), true)
	setImageSprite(slot1:Find("frame/top/label/version"), LoadSprite("technologycard", "version_" .. slot2_1:getConfig("blueprint_version")), true)
	setImageColor(slot1:Find("frame/top/pick_up"), Color.NewHex(slot1_0[slot2_1:getConfig("label")]))
	setText(slot1:Find("frame/name_bg/Text"), slot2_1:getConfig("name"))
	setText(slot1:Find("frame/sub_name"), slot2_1:getConfig("sub_name") or "")

	slot4_1 = slot2_1:getConfig("drop_client")
	slot5_1 = slot1:Find("frame/item_container")
	slot6_1 = 0

	slot0_1:dfs(slot5_1, function (slot0)
		slot6_1 = slot6_1 + 1

		setActive(slot0, slot6_1 <= #slot4_1)

		if slot6_1 <= #slot4_1 then
			slot0_1:updateItem(slot0, slot2_1, slot4_1[slot6_1])
		end
	end)
	switch(slot3, {
		desc = function ()
		end
	}, function ()
		setActive(slot5_1:GetChild(1), #slot4_1 > 2)

		slot5_1:GetChild(0):GetComponent("HorizontalLayoutGroup").padding.right = #slot4_1 == 4 and 25 or 0
		slot5_1:GetChild(1):GetComponent("HorizontalLayoutGroup").padding.left = #slot4_1 == 4 and 25 or 0
	end)
end

slot0_0.updateInfoVersionPickUp = function(slot0, slot1, slot2)
	setActive(slot1:Find("frame/top/pick_up"), getProxy(TechnologyProxy):getTendency(2) == slot2:getConfig("blueprint_version"))
end

slot0_0.updateItem = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot4_1
	slot4_1 = Drop.Create(slot3)

	updateDrop(slot1, setmetatable({
		count = 0
	}, {
		__index = slot4_1
	}))

	slot5 = slot1:Find("icon_bg/count")

	if not IsNil(slot5) then
		setColorCount(slot5, slot4_1:getOwnedCount(), slot4_1.count)
	end

	onButton(slot0_1, slot1, function ()
		local slot0
		slot0 = slot4_1:getConfig("display_icon")
		slot0 = slot0 or {}

		if #slot0 > 0 then
			local slot1_2
			slot1_2 = {
				type = MSGBOX_TYPE_ITEM_BOX,
				items = _.map(slot0, function (slot0)
					return {
						type = slot0[1],
						id = slot0[2]
					}
				end),
				content = slot4_1:getConfig("display")
			}

			slot1_2.itemFunc = function(slot0)
				slot0_1:emit(slot0_0.ON_DROP, slot0, function ()
					pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1_2)
				end)
			end

			pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1_2)

			return
		end

		slot0_1:emit(slot0_0.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.updatePickUpVersionChange = function(slot0)
	slot0:updateSettingBtnVersion()

	for slot4, slot5 in ipairs(slot0.technologyCards) do
		slot0:updateInfoVersionPickUp(slot5, slot0.technologyVOs[slot4])
	end

	for slot4, slot5 in ipairs(slot0.technologyQueue) do
		slot0:updateInfoVersionPickUp(slot0.queueCardItemList.container:GetChild(slot4 - 1), slot5)
	end
end

slot0_0.clearTimer = function(slot0, ...)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	if slot0.extraTimer then
		slot0.extraTimer:Stop()

		slot0.extraTimer = nil
	end

	if slot0.enhancelTimer then
		slot0.enhancelTimer:Stop()

		slot0.enhancelTimer = nil
	end

	for slot4, slot5 in pairs(slot0.cardtimer) do
		slot5:Stop()
	end

	slot0.cardtimer = {}

	for slot4, slot5 in pairs(slot0.queueTimer) do
		slot5:Stop()
	end

	slot0.queueTimer = {}

	for slot4, slot5 in pairs(slot0.queueCardTimer) do
		slot5:Stop()
	end

	slot0.queueCardTimer = {}

	if slot0.actCatchupTimer then
		slot0.actCatchupTimer:Stop()

		slot0.actCatchupTimer = nil
	end
end

slot0_0.willExit = function(slot0)
	slot0:clearTimer()

	slot0.cardtimer = nil
	slot0.queueTimer = nil
	slot0.queueCardTimer = nil
end

return slot0_0
