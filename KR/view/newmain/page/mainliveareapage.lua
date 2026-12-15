local slot0_0
slot0_0 = class("MainLiveAreaPage", import("view.base.BaseSubView"))

slot0_0.Ctor = function(slot0_1, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0_1, slot1, slot2, slot3)
	slot0_1:bind(NewMainScene.UPDATE_COVER, function (slot0)
		slot0_1:ExecuteAction("UpdateCover")
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = getProxy(LivingAreaCoverProxy):GetCurCover()

	table.insert(slot1, slot2:GetBg(LivingAreaCover.TYPE_DAY))
	table.insert(slot1, slot2:GetBg(LivingAreaCover.TYPE_NIGHT))

	if HXSet.isHx() then
		table.insert(slot1, slot2:GetBg(LivingAreaCover.TYPE_DAY) .. "_hx")
		table.insert(slot1, slot2:GetBg(LivingAreaCover.TYPE_NIGHT) .. "_hx")
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "MainLiveAreaUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1._bg = slot1:Find("bg")
	slot2 = slot0_1._bg

	setText(slot2:Find("day/Text"), i18n("word_harbour"))

	slot2 = slot0_1._bg

	setText(slot2:Find("night/Text"), i18n("word_harbour"))

	slot0_1.timeCfg = pg.gameset.main_live_area_time.description
	slot1 = slot0_1._tf
	slot0_1._coverBtn = slot1:Find("cover_btn")
	slot1 = slot0_1._tf
	slot0_1._academyBtn = slot1:Find("school_btn")
	slot1 = slot0_1._tf
	slot0_1._haremBtn = slot1:Find("backyard_btn")
	slot1 = slot0_1._tf
	slot0_1._commanderBtn = slot1:Find("commander_btn")
	slot1 = slot0_1._tf
	slot0_1._educateBtn = slot1:Find("educate_btn")
	slot1 = slot0_1._tf
	slot0_1._islandBtn = slot1:Find("island_btn")
	slot1 = slot0_1._islandBtn
	slot0_1.islandAwardTF = slot1:Find("banners/award")
	slot2 = slot0_1.islandAwardTF

	setText(slot2:Find("Text"), i18n("island_post_acceptable"))

	slot1 = slot0_1._islandBtn
	slot0_1.islandEmptyTF = slot1:Find("banners/empty")
	slot2 = slot0_1.islandEmptyTF

	setText(slot2:Find("Text"), i18n("island_post_vacant"))

	slot1 = slot0_1._tf
	slot0_1._dormBtn = slot1:Find("dorm_btn")
	slot1 = slot0_1._islandBtn
	slot0_1._islandBtnEffect = slot1:Find("VX")
	slot0_1.coverPage = LivingAreaCoverPage.New(slot0_1._tf, slot0_1.event, {
		onHide = function ()
			slot0_1:UpdateCoverTip()
		end,
		onSelected = function (slot0)
			slot0_1:UpdateCoverTemp(slot0)
		end
	})
	slot1 = pg.EasyRedDotMgr.GetInstance()
	slot3 = slot0_1._haremBtn
	slot3 = slot0_1._academyBtn
	slot3 = slot0_1._commanderBtn
	slot0_1.redDotUIList = {
		slot3:Find("tip"),
		slot3:Find("tip"),
		slot3:Find("tip")
	}

	slot1:RegisterRedDot(slot0_1.redDotUIList[1], {
		"COURTYARD"
	}, function (slot0)
		setActive(slot0, getProxy(DormProxy):IsShowRedDot())
	end)
	slot1:RegisterRedDot(slot0_1.redDotUIList[2], {
		"SCHOOL"
	}, function (slot0)
		setActive(slot0, getProxy(NavalAcademyProxy):IsShowTip())
	end)
	slot1:RegisterRedDot(slot0_1.redDotUIList[3], {
		"COMMANDER"
	}, function (slot0)
		local slot1
		if getProxy(PlayerProxy):getRawData().level < 40 then
			setActive(slot0, false)

			return
		end

		slot1 = getProxy(CommanderProxy):IsFinishAllBox()

		if not LOCK_CATTERY then
			setActive(slot0, slot1 or getProxy(CommanderProxy):AnyCatteryExistOP() or getProxy(CommanderProxy):AnyCatteryCanUse())
		else
			setActive(slot0, slot1)
		end
	end)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.mediator = MainLiveAreaPageMediator.New()

	onButton(slot0_1, slot0_1._coverBtn, function ()
		slot0_1.coverPage:ExecuteAction("Show")
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._commanderBtn, function ()
		slot0_1.mediator:GoScene(SCENE.COMMANDERCAT, {
			fromMain = true,
			fleetType = CommanderCatScene.FLEET_TYPE_COMMON
		})
		slot0_1:Hide()
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._haremBtn, function ()
		slot0_1.mediator:GoScene(SCENE.COURTYARD)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._academyBtn, function ()
		slot0_1.mediator:GoScene(SCENE.NAVALACADEMYSCENE)
		slot0_1:Hide()
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._educateBtn, function ()
		if LOCK_EDUCATE_SYSTEM then
			return
		end

		if LOCK_NEW_EDUCATE_SYSTEM then
			slot0_1.mediator:GoScene(SCENE.EDUCATE, {
				isMainEnter = true
			})
		else
			slot0_1.mediator:GoScene(SCENE.NEW_EDUCATE_SELECT)
		end

		slot0_1:Hide()
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._islandBtn, function ()
		local slot0, slot2, slot1_2, slot2_2
		if LOCK_ISLAND_DISPLAY then
			return
		end

		slot0 = {}
		slot1_2 = "MAP"

		if not Application.isEditor and not GroupHelper.IsGroupVerLastest(slot1_2) then
			if GroupHelper.IsGroupWaitToUpdate(slot1_2) then
				local slot3_2
				slot2 = GroupHelper.GetGroupSize(slot1_2)
				slot3_2 = HashUtil.BytesToString(slot2)

				if slot2 > 0 then
					table.insert(slot0, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							modal = true,
							locked = true,
							type = MSGBOX_TYPE_FILE_DOWNLOAD,
							content = string.format(i18n("group_download_tip", slot3_2)),
							onYes = slot0
						})
					end)
				end

				table.insert(slot0, function (slot0)
					local slot1, slot2
					slot1 = {}
					slot2 = GroupHelper.GetGroupMgrByName(slot1_2)

					if slot2.toUpdate then
						for slot7 = 0, slot2.toUpdate.Count - 1 do
							table.insert(slot1, slot2.toUpdate[slot7][0])
						end
					end

					pg.FileDownloadMgr.GetInstance():Main({
						dataList = {
							{
								groupName = slot1_2,
								fileNameList = slot1
							}
						},
						onFinish = slot0
					})
				end)
			end
		end

		slot2_2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d", true)

		if not LOCK_ISLAND_ENTER_TIP_WINDOW and PlayerPrefs.GetString("ISLAND_ENTER_TIP_WINDOW", "") ~= slot2_2 then
			table.insert(slot0, function (slot0_3)
				local slot1, slot2
				slot1 = function()
					if pg.MsgboxMgr.GetInstance().stopRemindToggle.isOn then
						PlayerPrefs.SetString("ISLAND_ENTER_TIP_WINDOW", slot2_2)
					end

					slot0_3()
				end

				slot2 = pg.MsgboxMgr.GetInstance()

				slot2:ShowMsgBox({
					showStopRemind = true,
					toggleStatus = true,
					type = MSGBOX_TYPE_HELP,
					helps = i18n("island_urgent_notice"),
					onYes = slot1,
					onNo = slot1
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1.mediator:GoIsland(getProxy(PlayerProxy):getRawData().id)
			slot0_1:Hide()
		end)
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._dormBtn, function ()
		slot0_1.mediator:OpenDormSelectLayer()
		slot0_1:Hide()
	end, SFX_MAIN)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	local slot3, slot8_1
	slot0_0.super.Show(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		staticBlur = true
	})

	slot3 = getProxy(PlayerProxy):getRawData()

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot3.level, "CommanderCatMediator") then
		slot0_1._commanderBtn:GetComponent(typeof(Image)).color = Color(0.5, 0.5, 0.5, 1)
	else
		slot0_1._commanderBtn:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot3.level, "CourtYardMediator") then
		slot0_1._haremBtn:GetComponent(typeof(Image)).color = Color(0.5, 0.5, 0.5, 1)
	else
		slot0_1._haremBtn:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot3.level, LOCK_NEW_EDUCATE_SYSTEM and "EducateMediator" or "NewEducateSelectMediator") then
		slot0_1._educateBtn:GetComponent(typeof(Image)).color = Color(0.5, 0.5, 0.5, 1)
	else
		slot0_1._educateBtn:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	setActive(slot0_1._educateBtn:Find("tip"), NewEducateHelper.IsShowNewChildTip())

	slot8_1 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot3.level, "SelectDorm3DMediator")

	if not slot8_1 then
		slot0_1._dormBtn:GetComponent(typeof(Image)).color = Color(0.5, 0.5, 0.5, 1)
	else
		slot0_1._dormBtn:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	(function ()
		local slot1, slot3, slot4
		slot1 = slot8_1
		slot3 = slot0_1._dormBtn
		slot4 = slot3

		setActive(slot3.Find(slot4, "tip"), slot8_1 and Dorm3dShopUI.ShouldShowAllTip() or getProxy(ApartmentProxy):HasGiftExpireSoon())
		setActive(slot0_1._dormBtn:Find("tagFurniture"), slot1 and Dorm3dFurniture.IsTimelimitShopTip())
	end)()

	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot3.level, "IslandMediator") then
		slot0_1._islandBtn:GetComponent(typeof(Image)).color = Color(0.5, 0.5, 0.5, 1)
	else
		slot0_1._islandBtn:GetComponent(typeof(Image)).color = Color(1, 1, 1, 1)
	end

	slot0_1:UpdataIslandTip()
	slot0_1:UpdateCover()
	slot0_1:UpdateCoverTip()
	slot0_1:UpdateTime()

	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 60, -1)

	slot0_1.timer:Start()
	setActive(slot0_1._islandBtnEffect, tobool(slot1))

	if slot2 then
		slot2()
	end
end

slot0_0.UpdateTime = function(slot0)
	local slot1, slot2, slot4
	slot1 = pg.TimeMgr.GetInstance()
	slot2 = slot1:GetServerHour()
	slot3 = slot2 < 12

	setActive(slot0._bg:Find("AM"), slot3)
	setActive(slot0._bg:Find("PM"), not slot3)

	slot4 = slot0:getCoverType(slot2)

	setActive(slot0._bg:Find("day"), slot4 == LivingAreaCover.TYPE_DAY)
	setActive(slot0._bg:Find("night"), slot4 == LivingAreaCover.TYPE_NIGHT)
	setActive(slot0._islandBtn:Find("lock/day"), slot4 == LivingAreaCover.TYPE_DAY)
	setActive(slot0._islandBtn:Find("lock/night"), slot4 ~= LivingAreaCover.TYPE_DAY)
	setText(slot0._bg:Find("date"), slot1:CurrentSTimeDesc("%Y/%m/%d", true))

	slot6 = slot1:CurrentSTimeDesc(":%M", true)

	if slot2 > 12 then
		slot2 = slot2 - 12
	end

	setText(slot0._bg:Find("time"), slot2 .. slot6)
	setText(slot0._bg:Find("date/week"), EducateHelper.GetWeekStrByNumber(slot1:GetServerWeek()))
end

slot0_0.getCoverType = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot0.timeCfg) do
		slot7 = slot6[1]

		if slot7[1] <= slot1 and slot1 < slot7[2] then
			return slot6[2]
		end
	end

	return LivingAreaCover.TYPE_DAY
end

slot0_0.UpdateCover = function(slot0)
	local slot1
	slot1 = getProxy(LivingAreaCoverProxy):GetCurCover()

	if slot0.cover and slot0.cover.id == slot1.id then
		return
	end

	slot0.cover = slot1

	slot0:_loadBg()
end

slot0_0.UpdateCoverTemp = function(slot0, slot1)
	if slot0.cover and slot0.cover.id == slot1.id then
		return
	end

	slot0.cover = slot1

	slot0:_loadBg()
end

slot0_0._loadBg = function(slot0)
	setImageSprite(slot0._bg:Find("day"), GetSpriteFromAtlas(slot0.cover:GetBg(LivingAreaCover.TYPE_DAY), ""), true)
	setImageSprite(slot0._bg:Find("night"), GetSpriteFromAtlas(slot0.cover:GetBg(LivingAreaCover.TYPE_NIGHT), ""), true)
end

slot0_0.UpdateCoverTip = function(slot0)
	setActive(slot0._coverBtn:Find("tip"), getProxy(LivingAreaCoverProxy):IsTip())
end

slot0_0.UpdataIslandTip = function(slot0)
	setActive(slot0._islandBtn:Find("banners"), not LOCK_ISLAND_DISPLAY)

	if LOCK_ISLAND_DISPLAY then
		return
	end

	slot1, slot2 = getProxy(SystemTipProxy):GetIslandTipInfos()

	setActive(slot0.islandAwardTF, slot1 > 0)
	setActive(slot0.islandEmptyTF, slot2 > 0)
end

slot0_0.Hide = function(slot0)
	if slot0.coverPage and slot0.coverPage:GetLoaded() and slot0.coverPage:isShowing() then
		slot0.coverPage:Hide()

		return
	end

	if slot0:isShowing() then
		slot0_0.super.Hide(slot0)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end

	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot1 = pg.EasyRedDotMgr.GetInstance()

	for slot5, slot6 in ipairs(slot0.redDotUIList) do
		slot1:UnRegisterRedDot(slot6)
	end

	slot0.redDotUIList = nil

	slot0.mediator:Dispose()

	slot0.mediator = nil

	slot0:Hide()
	slot0.coverPage:Destroy()

	slot0.coverPage = nil
	slot0.cover = nil
end

return slot0_0
