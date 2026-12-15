local slot0_0
slot0_0 = class("IslandDevicePage", import("...base.IslandBasePage"))
slot0_0.SPECIAL_BTN = {
	ship_order = "IslandDeviceShipOrderBtn",
	order = "IslandDeviceOrderBtn"
}

slot0_0.getUIName = function(slot0)
	return "IslandDeviceUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.exitBtn = slot0._tf:Find("panel/exit")
	slot0.timeTxt = slot0._tf:Find("panel/top/time"):GetComponent(typeof(Text))
	slot0.electricTF = slot0._tf:Find("panel/top/battery/electric")
	slot0.bannerTF = slot0._tf:Find("panel/banner")
	slot0.bannerEmptyTF = slot0._tf:Find("panel/banner_empty")
	slot0.scrollSnap = IslandBannerScrollRect.New(slot0.bannerTF:Find("mask/content"), slot0.bannerTF:Find("dots"))
	slot0.btnContainer = slot0._tf:Find("panel/btn_container")
	slot0.systemTimeUtil = LocalSystemTimeUtil.New()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.exitBtn, function ()
		slot0_1:emit(IslandMediator.PLAY_ROOM_MATCH_STOP)
		slot0_1:emit(BaseUI.ON_HOME)
	end, SFX_PANEL)
	setActive(slot0_1.exitBtn, not ISLAND_PLAYER_TESTING)
	slot0_1:InitBtns()
	slot0_1:InitBanner()
end

slot0_0.InitBtns = function(slot0_1)
	local slot2_1
	slot0_1.btns = {}
	slot2_1 = {}

	for slot6, slot7 in ipairs(pg.island_main_btns.get_id_list_by_main_type[2]) do
		slot2_1[pg.island_main_btns[slot7].btn_name] = slot7
	end

	eachChild(slot0_1.btnContainer, function (slot0)
		local slot1, slot2
		slot1 = slot0.name
		slot2 = slot2_1[slot1]

		if slot2 then
			if slot0_0.SPECIAL_BTN[slot1] then
				slot0_1.btns[slot1] = _G[slot0_0.SPECIAL_BTN[slot1]].New(slot0, slot0_1.event, slot2)
			else
				slot0_1.btns[slot1] = IslandDeviceBaseBtn.New(slot0, slot0_1.event, slot2)
			end
		end
	end)
end

slot0_0.InitBanner = function(slot0_1)
	local slot1, slot7
	slot1 = slot0_1:GetBannerDisplays()
	slot0_1.banners = slot1

	for slot5 = 0, #slot1 - 1 do
		local slot6_1
		slot6_1 = slot1[slot5 + 1]
		slot7 = slot0_1.scrollSnap:AddChild()

		if slot6_1.id == 3 then
			LoadImageSpriteAsync("activitybanner/island_temp4", "", slot7)
		else
			LoadImageSpriteAsync("island/islandbanner/" .. slot6_1.pic, "", slot7)
		end

		onButton(slot0_1, slot7, function ()
			slot0_1:BannerSkip(slot6_1)
		end, SFX_MAIN)
	end

	slot0_1.scrollSnap:SetUp()
end

slot0_0.OnShow = function(slot0)
	slot0:AddTimer()
	slot0:Flush()
	slot0:FlushBattery()
	slot0:FlushTime()
	slot0:emitCore(ISLAND_EVT.DEVIEE_STATE_CHANGE, true)

	if IslandCameraMgr.instance then
		IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOCUS_CAMERA_NAME)
	end
end

slot0_0.Flush = function(slot0)
	local slot1, slot2
	for slot4, slot5 in pairs(slot0.btns) do
		slot5:Flush()
	end

	slot1 = slot0:GetBannerDisplays()
	slot2 = #slot1 ~= 0

	setActive(slot0.bannerEmptyTF, not slot2)
	setActive(slot0.bannerTF, slot2)

	if slot2 then
		if #slot0.banners ~= #slot1 then
			slot0.scrollSnap:Reset()
			slot0:InitBanner()
		else
			slot0.scrollSnap:Resume()
		end
	end
end

slot0_0.FlushBattery = function(slot0)
	if SystemInfo.batteryLevel < 0 then
		slot1 = 1
	end

	setFillAmount(slot0.electricTF, slot1)
end

slot0_0.FlushTime = function(slot0_1)
	local slot1
	slot1 = slot0_1.systemTimeUtil

	slot1:SetUp(function (slot0, slot1, slot2)
		slot0_1.timeTxt.text = slot0 .. ":" .. slot1
	end)
end

slot0_0.AddTimer = function(slot0_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:FlushBattery()
		slot0_1:FlushTime()
	end, 60, -1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnHide = function(slot0)
	slot0:RemoveTimer()
	slot0:emitCore(ISLAND_EVT.DEVIEE_STATE_CHANGE, false)

	if IslandCameraMgr.instance then
		IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
	end
end

slot0_0.OnEnable = function(slot0)
	slot0:OnShow()
end

slot0_0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0_0.OnDestroy = function(slot0)
	slot0:OnHide()
	slot0:RemoveTimer()
	slot0.systemTimeUtil:Dispose()

	slot0.systemTimeUtil = nil

	slot0.scrollSnap:Dispose()

	slot0.scrollSnap = nil

	for slot4, slot5 in pairs(slot0.btns) do
		slot5:Dispose()
	end

	slot0.btns = nil
end

slot0_0.GetBannerDisplays = function(slot0)
	return underscore(pg.island_banner.all):chain():map(function (slot0)
		return pg.island_banner[slot0]
	end):select(function (slot0)
		slot2 = slot0.type == IslandConst.BANNER_TYPE_SURVEY

		if PLATFORM == PLATFORM_OPENHARMONY and slot2 then
			return false
		end

		return pg.TimeMgr.GetInstance():inTime(slot0.time)
	end):value()
end

slot0_0.BannerSkip = function(slot0, slot1)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandDeviceBanner(slot1.id))

	if slot1.type == IslandConst.BANNER_TYPE_OPEN_URL then
		Application.OpenURL(slot1.param)
	elseif slot1.type == IslandConst.BANNER_TYPE_SWITCH_MAP then
		slot0:Hide()
		slot0:emit(IslandBaseMediator.SWITCH_MAP, unpack(slot1.param))
	elseif slot1.type == IslandConst.BANNER_TYPE_OPEN_PAGE then
		slot0:Hide()
		slot0:emit(IslandMediator.OPEN_PAGE, slot1.param[1], slot1.param[2])
	elseif slot1.type == IslandConst.BANNER_TYPE_SURVEY then
		slot2, slot3 = getProxy(ActivityProxy):isSurveyOpen()
		slot4 = getProxy(ActivityProxy):isSurveyDone()

		if slot2 and not isFinish then
			slot0:Hide()
			slot0:emit(IslandMediator.OPEN_PAGE, slot1.param[1], slot1.param[2])
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
		end
	end
end

return slot0_0
