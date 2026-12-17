local slot0_0, slot1_0, slot2_0
slot0_0 = class("HolidayVillaMapScene", import("view.base.BaseUI"))
slot1_0 = pg.activity_holiday_region
slot2_0 = pg.activity_holiday_site

slot0_0.getUIName = function(slot0)
	return "HolidayVillaMapUI"
end

slot0_0.init = function(slot0)
	slot0.mapScroll = slot0._tf:Find("mapScroll")
	slot0.map = slot0._tf:Find("mapScroll/Viewport/map")
	slot0.regionList = UIItemList.New(slot0.map:Find("regions"), slot0.map:Find("regions/region"))
	slot0.siteList = UIItemList.New(slot0.map:Find("sites"), slot0.map:Find("sites/site"))
	slot0.ani = slot0.map:Find("ani")
	slot0.backBtn = slot0._tf:Find("ui/top/backBtn")
	slot0.homeBtn = slot0._tf:Find("ui/top/homeBtn")
	slot0.helpBtn = slot0._tf:Find("ui/top/helpBtn")
	slot0.res = slot0._tf:Find("ui/top/res")
	slot0.watermelonGameBtn = slot0._tf:Find("ui/left/watermelonGameBtn")
	slot0.minerGameBtn = slot0._tf:Find("ui/left/minerGameBtn")
	slot0.springBtn = slot0._tf:Find("ui/left/springBtn")
	slot0.taskBar = slot0._tf:Find("ui/taskBar")
	slot0.bookBtn = slot0._tf:Find("ui/bookBtn")
	slot0.taskBtn = slot0._tf:Find("ui/taskBtn")
	slot0.shopBtn = slot0._tf:Find("ui/shopBtn")
	slot0.wharfBtn = slot0._tf:Find("ui/wharfBtn")
	slot0.mapScaleSlider = slot0._tf:Find("ui/mapScaleSlider")
	slot0.siteDescPage = slot0._tf:Find("subPages/siteDescPage")
	slot0.allRepairCompletePage = slot0._tf:Find("subPages/allRepairCompletePage")

	setText(slot0._tf:Find("ui/bookBtn/name"), i18n("holiday_tip_collection"))
	setText(slot0._tf:Find("ui/taskBtn/name"), i18n("holiday_tip_task"))
	setText(slot0._tf:Find("ui/shopBtn/name"), i18n("holiday_tip_shop"))
	setText(slot0._tf:Find("ui/wharfBtn/name"), i18n("holiday_tip_trans"))
	setText(slot0._tf:Find("ui/taskBar/title"), i18n("holiday_tip_task_now"))
	setText(slot0.allRepairCompletePage:Find("panel/desc"), i18n("holiday_tip_finish"))
end

slot0_0.didEnter = function(slot0_1)
	local slot4
	slot0_1:InitData()
	slot0_1:RefreshData()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.holiday_tip_gametip.tip
		})
	end, SFX_PANEL)

	slot4 = slot0_1.mapScaleSlider
	slot4:GetComponent(typeof(Slider)).minValue = math.max(slot0_1.mapScroll.rect.width / 4096, slot0_1.mapScroll.rect.height / 2522)
	slot4 = slot0_1.mapScaleSlider
	slot4:GetComponent(typeof(Slider)).value = 1

	onSlider(slot0_1, slot0_1.mapScaleSlider, function (slot0)
		local slot1, slot5
		slot0_1.map.localScale = Vector3(slot0, slot0, 1)
		slot1 = Vector3(1 / slot0, 1 / slot0, 1)
		slot5 = "regions"

		for slot5 = 0, slot0_1.map:Find(slot5).childCount - 1 do
			slot0_1.map:Find("regions"):GetChild(slot5).localScale = slot1
		end

		slot5 = "sites"

		for slot5 = 0, slot0_1.map:Find(slot5).childCount - 1 do
			slot0_1.map:Find("sites"):GetChild(slot5).localScale = slot1
		end

		setActive(slot0_1.map:Find("regions"), slot0 > 0.75)
		setActive(slot0_1.map:Find("sites"), slot0 > 0.75)
	end)
	slot0_1:Show()
	setActive(slot0_1.ani, false)
	setActive(slot0_1.siteDescPage, false)
	setActive(slot0_1.allRepairCompletePage, false)

	slot4 = pg.NewStoryMgr.GetInstance()

	slot4:Play(slot0_1.firstStory, function ()
		if not pg.NewStoryMgr.GetInstance():IsPlayed("HOLIDAY_1") then
			pg.NewGuideMgr.GetInstance():Play("HOLIDAY_1")
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = "HOLIDAY_1"
			})
		end
	end)
end

slot0_0.InitData = function(slot0)
	slot0.activityId = ActivityConst.HOLIDAY_ACT_ID
	slot0.taskActivityId = ActivityConst.HOLIDAY_TASK_ID
	slot0.activityProxy = getProxy(ActivityProxy)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.activity = slot0.activityProxy:getActivityById(slot0.activityId)
	slot0.exchangeTaskId = slot0.activity:getConfig("config_data")[1][1]
	slot1 = slot0.activity:getConfig("config_client")
	slot0.taskIdAndPositions = slot1.task
	slot0.mapTimes = slot1.endingtime
	slot0.funtionIds = slot1.function_id
	slot0.firstStory = slot1.first_story
end

slot0_0.RefreshData = function(slot0)
	slot0.activity = slot0.activityProxy:getActivityById(slot0.activityId)
	slot0.hasExchanged = slot0.activity.data1 == 1
	slot0.clickedSiteIds = slot0.activity:getData1List()
end

slot0_0.Show = function(slot0)
	slot0:ExchangeAndSiteClick()
	slot0:ShowMap()
	slot0:ShowUI()
end

slot0_0.ExchangeAndSiteClick = function(slot0)
	local slot1, slot7
	slot1 = slot0.taskProxy:getFinishTaskById(slot0.exchangeTaskId)

	if slot0.activity:getData1() == 0 and slot1 and not slot0.doingExchange then
		slot0.beforeExchangeResList = {
			{
				66001,
				slot0.activity:getVitemNumber(66001)
			},
			{
				66002,
				slot0.activity:getVitemNumber(66002)
			},
			{
				66003,
				slot0.activity:getVitemNumber(66003)
			},
			{
				66004,
				slot0.activity:getVitemNumber(66004)
			},
			{
				66005,
				slot0.activity:getVitemNumber(66005)
			}
		}

		slot0:emit(HolidayVillaMapMediator.EXCHANGE_RESOURCES, slot0.activityId)

		slot0.doingExchange = true
	end

	for slot5, slot6 in ipairs(slot1_0.all) do
		slot7 = slot1_0[slot6]

		if slot0.taskProxy:getTaskVO(slot7.task_id):getTaskStatus() == 2 and not table.contains(slot0.clickedSiteIds, slot7.site_id) then
			slot0:emit(HolidayVillaMapMediator.SITE_CLICKED, slot0.activityId, slot7.site_id)
		end
	end

	for slot5, slot6 in ipairs(slot2_0.all) do
		slot7 = slot2_0[slot6]

		if slot7.type == 1 and table.contains(slot0.clickedSiteIds, slot7.id) and not pg.NewStoryMgr.GetInstance():IsPlayed(slot7.jumpto) then
			pg.m02:sendNotification(GAME.STORY_UPDATE, {
				storyId = slot7.jumpto
			})
		end
	end
end

slot0_0.ShowMap = function(slot0_1)
	local slot2, slot9, slot10, slot11, slot1_1, slot3_1
	slot1_1 = 0

	slot0_1.regionList:make(function (slot0, slot1, slot2)
		local slot6, slot7, slot10, slot11, slot12
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2, slot5_2
			slot3_2 = slot1_0.all[slot1 + 1]
			slot4_2 = slot1_0[slot3_2]
			slot5_2 = slot2_0[slot4_2.site_id]
			slot6 = slot0_1.taskProxy:getTaskVO(slot4_2.task_id)
			slot7 = slot6:getTaskStatus()

			if slot5_2.task_id == 0 then
				setActive(slot2, slot7 ~= 2)
			else
				slot10 = setActive
				slot11 = slot2
				slot12 = slot0_1.taskProxy:getTaskVO(slot5_2.task_id):getTaskStatus() == 2 and slot7 ~= 2

				slot10(slot11, slot12)
			end

			if slot7 ~= 2 then
				local slot8_2
				slot2.anchoredPosition = Vector2(slot4_2.locate[1], slot4_2.locate[2])

				setText(slot2:Find("name"), slot5_2.name)

				slot8_2 = slot6:getConfig("target_id_2")

				slot0_1:SetRes(slot2:Find("res"), slot8_2)
				onButton(slot0_1, slot2, function ()
					for slot3, slot4 in ipairs(slot8_2) do
						if slot0_1.activity:getVitemNumber(slot4[1]) < slot4[2] then
							pg.TipsMgr.GetInstance():ShowTips(i18n("holiday_tip_rebuild_not"))

							return
						end
					end

					setActive(slot0_1.ani, true)

					slot0_1.ani.anchoredPosition = Vector2(slot4_2.rebuild_ani[1], slot4_2.rebuild_ani[2])

					SetActionCallback(slot0_1.ani, function (slot0)
						if slot0 == "finish" then
							setActive(slot0_1.ani, false)
							slot0_1:emit(HolidayVillaMapMediator.ON_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityId, {
								slot4_2.task_id
							}, function (slot0)
								if slot0 then
									local slot1_5
									slot1_5 = nil

									if slot3_2 == 1 then
										slot1_5 = "HOLIDAY_2"
									elseif slot3_2 == 3 then
										slot1_5 = "HOLIDAY_3"
									elseif slot3_2 == 4 then
										slot1_5 = "HOLIDAY_4"
									elseif slot3_2 == 5 then
										slot1_5 = "HOLIDAY_5"
									elseif slot3_2 == 6 then
										slot1_5 = "HOLIDAY_6"
									end

									slot0_1:ShowSiteDescPage(slot5_2, true, function ()
										if slot1_5 and not pg.NewStoryMgr.GetInstance():IsPlayed(slot1_5) then
											pg.NewGuideMgr.GetInstance():Play(slot1_5)
											pg.m02:sendNotification(GAME.STORY_UPDATE, {
												storyId = slot1_5
											})
										end
									end)
									slot0_1:emit(HolidayVillaMapMediator.SITE_CLICKED, slot0_1.activityId, slot4_2.site_id)
								end
							end)
						end
					end)
					SetAction(slot0_1.ani, "normal", false)
				end, SFX_PANEL)
			else
				slot1_1 = slot1_1 + 1
			end
		end
	end)
	slot0_1.regionList:align(#slot1_0.all)

	for slot5 = 0, 8 do
		setActive(slot0_1.map:GetChild(slot5), false)
	end

	if slot1_1 ~= 6 then
		setActive(slot0_1.map:Find("bg" .. slot1_1), true)
	else
		slot2 = pg.TimeMgr.GetInstance():GetServerHour()

		for slot6, slot7 in ipairs(slot0_1.mapTimes) do
			slot9 = slot7[1][2]
			slot10 = slot7[2]
			slot11 = slot7[3]

			if slot7[1][1] <= slot2 and slot2 < slot9 then
				setActive(slot0_1.map:Find("bg" .. slot1_1 .. "_" .. slot10), true)

				if slot0_1.bgm ~= slot11 then
					slot0_1.bgm = slot11

					pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot11)
				end

				break
			end
		end
	end

	slot2 = {
		1,
		2,
		3
	}
	slot3_1 = Clone(slot2_0.all)

	for slot7 = #slot3_1, 1, -1 do
		if not table.contains(slot2, slot2_0[slot3_1[slot7]].type) then
			table.remove(slot3_1, slot7)
		end
	end

	slot0_1.siteList:make(function (slot0, slot1, slot2)
		local slot5, slot10, slot11
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot3_1[slot1 + 1]
			slot4_2 = slot2_0[slot3_2]
			slot5 = slot4_2.type

			setActive(slot2:Find("1"), slot5 == 2)
			setActive(slot2:Find("2"), slot5 == 1 or slot5 == 3)

			if slot0_1.taskProxy:getFinishTaskById(slot4_2.task_id) and not table.contains(slot0_1.clickedSiteIds, slot3_2) then
				slot2.anchoredPosition = Vector2(slot4_2.locate[1], slot4_2.locate[2])

				if slot5 == 1 then
					slot10 = "2"

					for slot10 = 0, slot2:Find(slot10).childCount - 1 do
						slot11 = slot2:Find("2"):GetChild(slot10)

						setActive(slot11, slot11.name == slot4_2.icon)
					end

					onButton(slot0_1, slot2, function ()
						pg.NewStoryMgr.GetInstance():Play(slot4_2.jumpto)
						slot0_1:emit(HolidayVillaMapMediator.SITE_CLICKED, slot0_1.activityId, slot3_2)
					end, SFX_PANEL)
				elseif slot5 == 2 then
					setText(slot2:Find("1/name"), slot4_2.name)
					onButton(slot0_1, slot2, function ()
						if slot3_2 == slot0_1.funtionIds[1] then
							triggerButton(slot0_1.watermelonGameBtn)
						elseif slot3_2 == slot0_1.funtionIds[2] then
							triggerButton(slot0_1.minerGameBtn)
						elseif slot3_2 == slot0_1.funtionIds[3] then
							triggerButton(slot0_1.springBtn)
						elseif slot3_2 == slot0_1.funtionIds[4] then
							triggerButton(slot0_1.wharfBtn)
						end
					end, SFX_PANEL)
				elseif slot5 == 3 then
					slot10 = "2"

					for slot10 = 0, slot2:Find(slot10).childCount - 1 do
						slot11 = slot2:Find("2"):GetChild(slot10)

						setActive(slot11, slot11.name == slot4_2.icon)
					end

					onButton(slot0_1, slot2, function ()
						slot0_1:ShowSiteDescPage(slot4_2, false)
						slot0_1:emit(HolidayVillaMapMediator.SITE_CLICKED, slot0_1.activityId, slot3_2)
					end, SFX_PANEL)
				end
			else
				setActive(slot2, false)
			end
		end
	end)
	slot0_1.siteList:align(#slot3_1)
end

slot0_0.ShowUI = function(slot0_1)
	local slot3, slot5, slot6, slot7, slot8, slot9, slot11, slot12
	slot0_1:SetRes(slot0_1.res, {
		{
			66001,
			slot0_1.activity:getVitemNumber(66001)
		},
		{
			66002,
			slot0_1.activity:getVitemNumber(66002)
		},
		{
			66003,
			slot0_1.activity:getVitemNumber(66003)
		},
		{
			66004,
			slot0_1.activity:getVitemNumber(66004)
		}
	})

	slot3 = slot0_1.taskProxy:getFinishTaskById(slot2_0[slot0_1.funtionIds[1]].task_id)

	setActive(slot0_1.watermelonGameBtn:Find("lock"), not slot3)
	setActive(slot0_1.watermelonGameBtn:Find("remain"), slot3)

	if slot3 then
		slot5 = slot0_1.watermelonGameBtn
		slot6 = getProxy(MiniGameProxy)

		setText(slot5:Find("remain/Text"), slot6:GetHubByGameId(76).count)
		onButton(slot0_1, slot0_1.watermelonGameBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.OPEN_MINI_GAME, 76)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot0_1.watermelonGameBtn, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("activity_holiday_function_lock"))
		end, SFX_PANEL)
	end

	slot5 = slot0_1.taskProxy:getFinishTaskById(slot2_0[slot0_1.funtionIds[2]].task_id)

	setActive(slot0_1.minerGameBtn:Find("lock"), not slot5)
	setActive(slot0_1.minerGameBtn:Find("remain"), slot5)

	if slot5 then
		slot7 = slot0_1.minerGameBtn
		slot8 = getProxy(MiniGameProxy)

		setText(slot7:Find("remain/Text"), slot8:GetHubByGameId(77).count)
		onButton(slot0_1, slot0_1.minerGameBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.OPEN_MINI_GAME, 77)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot0_1.minerGameBtn, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("activity_holiday_function_lock"))
		end, SFX_PANEL)
	end

	slot7 = slot0_1.taskProxy:getFinishTaskById(slot2_0[slot0_1.funtionIds[3]].task_id)

	setActive(slot0_1.springBtn:Find("lock"), not slot7)
	setActive(slot0_1.springBtn:Find("tip"), slot7)

	if slot7 then
		slot9 = slot0_1.springBtn

		setActive(slot9:Find("tip"), false)
		onButton(slot0_1, slot0_1.springBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.GO_HOTSPRING)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot0_1.springBtn, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("activity_holiday_function_lock"))
		end, SFX_PANEL)
	end

	slot9 = slot0_1.taskProxy:getFinishTaskById(slot0_1.taskIdAndPositions[1][1])

	setActive(slot0_1.bookBtn, slot9)
	setActive(slot0_1.taskBtn, slot9)
	setActive(slot0_1.shopBtn, slot9)
	setActive(slot0_1.wharfBtn, slot9)

	if slot9 then
		slot11 = slot0_1.bookBtn

		setActive(slot11:Find("tip"), CollectionBookMediator.GetCollectionBookTip())
		onButton(slot0_1, slot0_1.bookBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.ON_BOOK)
		end, SFX_PANEL)

		slot11 = slot0_1.taskBtn

		setActive(slot11:Find("tip"), HolidayVillaTasksLayer.ShouldShowTip())
		onButton(slot0_1, slot0_1.taskBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.OPEN_HolidayVilla_TASk)
		end, SFX_PANEL)

		slot11 = slot0_1.shopBtn
		slot12 = slot0_1.activity

		setText(slot11:Find("res/Text"), slot12:getVitemNumber(66005))
		onButton(slot0_1, slot0_1.shopBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.ON_SHOP)
		end, SFX_PANEL)

		slot11 = slot0_1.wharfBtn
		slot12 = slot0_1.activity

		setText(slot11:Find("res/Text"), slot12:getVitemNumber(66006))
		onButton(slot0_1, slot0_1.wharfBtn, function ()
			slot0_1:emit(HolidayVillaMapMediator.OPEN_WHARF)
		end, SFX_PANEL)
	end

	slot0_1:SetTaskBar()
end

slot0_0.SetRes = function(slot0, slot1, slot2)
	local slot14
	for slot6 = 0, slot1.childCount - 1 do
		setActive(slot1:GetChild(slot6), false)
	end

	for slot6, slot7 in ipairs(slot2) do
		slot8 = slot7[1]
		slot9 = slot7[2]

		for slot13 = 0, slot1.childCount - 1 do
			slot14 = slot1:GetChild(slot13)

			if slot14.name == tostring(slot8) then
				setActive(slot14, true)
				setText(slot14:Find("Text"), slot9)

				break
			end
		end
	end
end

slot0_0.SetTaskBar = function(slot0_1)
	local slot1, slot3, slot7, slot9, slot12
	slot1 = false

	for slot5, slot6 in ipairs(slot0_1.taskIdAndPositions) do
		local slot8_1
		slot7 = slot6[1]
		slot8_1 = slot6[2]
		slot9 = slot0_1.taskProxy:getTaskVO(slot7)

		if slot9:getTaskStatus() ~= 2 then
			slot1 = true

			if slot0_1.nowTaskId ~= slot7 then
				slot0_1.nowTaskId = slot7
				slot0_1.initTaskPosition = false
			end

			slot12 = slot0_1.taskBar

			setText(slot12:Find("desc"), slot9:getConfig("desc"))
			onButton(slot0_1, slot0_1.taskBar, function ()
				local slot0, slot1
				slot0_1.mapScaleSlider:GetComponent(typeof(Slider)).value = 1
				slot0 = slot0_1.mapScroll.rect.width
				slot1 = slot0_1.mapScroll.rect.height

				scrollTo(slot0_1.mapScroll, ((4096 - slot0) / 2 - slot8_1[1]) / (4096 - slot0), ((2522 - slot1) / 2 - slot8_1[2]) / (2522 - slot1))
			end, SFX_PANEL)

			break
		end
	end

	if not slot1 then
		slot3 = slot0_1.taskBar

		setText(slot3:Find("desc"), i18n("holiday_tip_task_finish"))
		onButton(slot0_1, slot0_1.taskBar, function ()
			slot0_1.mapScaleSlider:GetComponent(typeof(Slider)).value = 1

			scrollTo(slot0_1.mapScroll, 0.5, 0.5)
		end, SFX_PANEL)
	end

	if not slot0_1.initTaskPosition then
		slot0_1.initTaskPosition = true

		triggerButton(slot0_1.taskBar)
	end
end

slot0_0.ShowSiteDescPage = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7
	setActive(slot0_1.siteDescPage, true)

	slot4 = pg.UIMgr.GetInstance()

	slot4:BlurPanel(slot0_1.siteDescPage)

	slot5 = slot0_1.siteDescPage

	setActive(slot5:Find("repairComplete"), slot2)

	slot5 = slot0_1.siteDescPage

	setText(slot5:Find("panel/name"), slot1.jumpto[1][1])

	slot5 = slot0_1.siteDescPage

	setText(slot5:Find("panel/desc"), slot1.jumpto[2][1])

	slot7 = slot0_1.siteDescPage

	LoadImageSpriteAsync(slot1.jumpto[3][1], "", slot7:Find("panel/picBg/mask/picture"))

	slot6 = slot0_1.siteDescPage

	onButton(slot0_1, slot6:Find("bg"), function ()
		setActive(slot0_1.siteDescPage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.siteDescPage, slot0_1._tf:Find("subPages"))

		if slot3_1 then
			slot3_1()
		end
	end, SFX_CANCEL)

	slot6 = slot0_1.siteDescPage

	onButton(slot0_1, slot6:Find("closeBtn"), function ()
		setActive(slot0_1.siteDescPage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.siteDescPage, slot0_1._tf:Find("subPages"))

		if slot3_1 then
			slot3_1()
		end
	end, SFX_CANCEL)
end

slot0_0.ShowAllRepairPage = function(slot0_1)
	local slot1, slot2, slot3
	setActive(slot0_1.allRepairCompletePage, true)

	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1.allRepairCompletePage)

	slot3 = slot0_1.allRepairCompletePage

	slot0_1:SetRes(slot3:Find("panel/source/res"), slot0_1.beforeExchangeResList)

	slot2 = slot0_1.allRepairCompletePage
	slot3 = slot0_1.activity

	setText(slot2:Find("panel/destination/res/Text"), slot3:getVitemNumber(66005) - slot0_1.beforeExchangeResList[5][2])

	slot3 = slot0_1.allRepairCompletePage

	onButton(slot0_1, slot3:Find("bg"), function ()
		setActive(slot0_1.allRepairCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.allRepairCompletePage, slot0_1._tf:Find("subPages"))
	end, SFX_CANCEL)

	slot3 = slot0_1.allRepairCompletePage

	onButton(slot0_1, slot3:Find("closeBtn"), function ()
		setActive(slot0_1.allRepairCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.allRepairCompletePage, slot0_1._tf:Find("subPages"))
	end, SFX_CANCEL)
end

slot0_0.willExit = function(slot0)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.siteDescPage) then
		setActive(slot0.siteDescPage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.siteDescPage, slot0._tf:Find("subPages"))

		return
	end

	if isActive(slot0.allRepairCompletePage) then
		setActive(slot0.allRepairCompletePage, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.allRepairCompletePage, slot0._tf:Find("subPages"))

		return
	end

	slot0:closeView()
end

slot0_0.IsShowMainTip = function(slot0)
	local slot2, slot6, slot8, slot9
	slot2 = slot0:getConfig("config_client").function_id
	slot6 = getProxy(TaskProxy):getFinishTaskById(slot2_0[slot2[2]].task_id)
	slot8 = getProxy(TaskProxy)
	slot9 = slot8
	slot8 = slot8.getFinishTaskById(slot9, slot0:getConfig("config_client").task[1][1])

	if getProxy(TaskProxy):getFinishTaskById(slot2_0[slot2[1]].task_id) then
		slot9 = getProxy(MiniGameProxy):GetHubByGameId(76).count

		if slot9 <= 0 then
			if slot6 then
				slot9 = getProxy(MiniGameProxy):GetHubByGameId(77).count

				if slot9 <= 0 and (not slot8 or not CollectionBookMediator.GetCollectionBookTip()) and slot8 then
					slot9 = HolidayVillaTasksLayer.ShouldShowTip()

					if HolidayVillaTasksLayer.ShouldShowTip() then
						slot9 = false
					end
				end
			end
		else
			slot9 = true
		end
	end

	return slot9
end

return slot0_0
