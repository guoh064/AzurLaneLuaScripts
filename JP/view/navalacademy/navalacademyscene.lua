local slot0_0
slot0_0 = class("NavalAcademyScene", import("..base.BaseUI"))
slot0_0.WARP_TO_TACTIC = "WARP_TO_TACTIC"

slot0_0.getUIName = function(slot0)
	local slot3, slot5
	slot3 = pg.activity_banner[_.filter(pg.activity_banner.get_id_list_by_type[GAMEUI_BANNER_13], function (slot0)
		return pg.TimeMgr.GetInstance():inTime(pg.activity_banner[slot0].time)
	end)[1]]
	slot5 = pg.naval_academy_theme[slot3 and slot3.pic]

	return slot5 and slot5.resource_path or "NavalAcademyUI"
end

slot0_0.getResource = function(slot0)
	return ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), {
		"ui/xueyuan02",
		"ui/resourcefieldui_atlas"
	}, (function ()
		local slot0, slot7
		slot0 = {}

		for slot5, slot6 in ipairs(pg.activity_banner.get_id_list_by_type[GAMEUI_BANNER_13]) do
			slot7 = pg.activity_banner[slot6]
			slot8 = slot7 and slot7.pic

			table.insert(slot0, "ui/" .. (slot7 and slot7.resource_path or "NavalAcademyUI"))
		end

		return slot0
	end)(), NavalAcademyShipsView.GetCharResList())
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.SetOilResField = function(slot0, slot1)
	slot0.oilResField = slot1
end

slot0_0.SetGoldResField = function(slot0, slot1)
	slot0.goldResField = slot1
end

slot0_0.SetClassResField = function(slot0, slot1)
	slot0.classResField = slot1
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.UpdatePlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.onUILoaded = function(slot0, slot1)
	slot1.name = "NavalAcademyUI"

	slot0_0.super.onUILoaded(slot0, slot1)
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_container/adapt/top/title/back")
	slot0._blurLayer = slot0._tf:Find("blur_container")
	slot0._topPanel = slot0._blurLayer:Find("adapt/top")
	slot1 = slot0._tf
	slot0.bg = slot1:Find("academyMap/map")
	slot0.buildings = {
		ShopBuiding.New(slot0),
		CanteenBuiding.New(slot0),
		ClassRoomBuilding.New(slot0),
		FountainBuiding.New(slot0),
		TacticRoomBuilding.New(slot0),
		CommanderBuilding.New(slot0),
		SupplyShopBuilding.New(slot0),
		MinigameHallBuilding.New(slot0)
	}
	slot0.shipsView = NavalAcademyShipsView.New(slot0)
	slot0.resPage = ResourcePage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:ExitAnim()
		slot0_1:emit(slot0_0.ON_BACK, nil, 0.3)
	end, SFX_CANCEL)
	slot0_1:InitBuildings()
	slot0_1.shipsView:BindBuildings(slot0_1.buildings)
	slot0_1:UpdatePlayer(slot0_1.player)
	slot0_1:LoadEffects()
	slot0_1:OpenDefaultLayer()
	slot0_1:EnterAnim()
	slot0_1:InitChars()

	slot0_1.bulinTip = AprilFoolBulinSubView.ShowAprilFoolBulin(slot0_1)
end

slot0_0.InitBuildings = function(slot0)
	for slot4, slot5 in ipairs(slot0.buildings) do
		slot5:Init()
	end
end

slot0_0.EnterAnim = function(slot0)
	setAnchoredPosition(slot0._topPanel, {
		y = 84
	})
	shiftPanel(slot0._topPanel, nil, 0, 0.3, 0, true, true)
end

slot0_0.ExitAnim = function(slot0)
	shiftPanel(slot0._topPanel, nil, slot0._topPanel.rect.height, 0.3, 0, true, true)
end

slot0_0.OpenDefaultLayer = function(slot0)
	slot0.warp = slot0.contextData.warp
	slot0.contextData.warp = nil

	if slot0.warp == slot0_0.WARP_TO_TACTIC then
		slot0:emit(NavalAcademyMediator.ON_OPEN_TACTICROOM)
	end
end

slot0_0.LoadEffects = function(slot0)
	slot0:LoadWaveEffect()
	slot0:LoadMainEffect()
end

slot0_0.LoadWaveEffect = function(slot0_1)
	slot0_1:GetEffect("xueyuan02", function (slot0)
		setParent(slot0, slot0_1.bg)

		slot0_1.waveEffect = slot0
	end)
end

slot0_0.LoadMainEffect = function(slot0)
end

slot0_0.InitChars = function(slot0)
	slot0.shipsView:Init()
end

slot0_0.OpenGoldResField = function(slot0)
	slot0.resPage:ExecuteAction("Flush", slot0.goldResField)
end

slot0_0.OpenOilResField = function(slot0)
	slot0.resPage:ExecuteAction("Flush", slot0.oilResField)
end

slot0_0.OnAddLayer = function(slot0)
	slot0.layerCnt = (slot0.layerCnt or 0) + 1

	if slot0.layerCnt == 1 then
		slot0:EnableEffects(false)
	end
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
	slot0.layerCnt = (slot0.layerCnt or 0) - 1

	if slot0.layerCnt <= 0 then
		slot0.layerCnt = 0

		slot0:EnableEffects(true)
	end

	if slot1.context.mediator == NewNavalTacticsMediator then
		slot0.buildings[5]:RefreshTip()
	end
end

slot0_0.EnableEffects = function(slot0, slot1)
	if slot0.waveEffect then
		setActive(slot0.waveEffect, slot1)
	end

	if slot0.mainEffect then
		setActive(slot0.mainEffect, slot1)
	end
end

slot0_0.OnGetRes = function(slot0, slot1, slot2)
	if slot0.buildings[slot1] then
		slot0.buildings[slot1]:PlayGetResAnim(slot2)
	end
end

slot0_0.OnStartUpgradeResField = function(slot0, slot1)
	local slot2
	slot2 = nil

	if isa(slot1, OilResourceField) then
		slot2 = slot0.buildings[2]
		page = slot0.resPage
	elseif isa(slot1, GoldResourceField) then
		slot2 = slot0.buildings[1]
		page = slot0.resPage
	elseif isa(slot1, ClassResourceField) then
		slot2 = slot0.buildings[3]
	end

	if slot2 then
		slot2:UpdateResField()
	end

	if page and page:GetLoaded() and page:isShowing() and page.resourceField and page.resourceField:GetKeyWord() == slot1:GetKeyWord() then
		page:Update(slot1)
	end
end

slot0_0.OnResFieldLevelUp = function(slot0, slot1)
	slot0:OnStartUpgradeResField(slot1)
end

slot0_0.OnCollectionUpdate = function(slot0)
	slot0.buildings[4]:RefreshTip()
end

slot0_0.RefreshChars = function(slot0)
	slot0.shipsView:Refresh()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.buildings) do
		slot5:Dispose()
	end

	slot0.buildings = nil

	if slot0.resPage then
		slot0.resPage:Destroy()

		slot0.resPage = nil
	end

	if slot0.mainEffect then
		Destroy(slot0.mainEffect)

		slot0.mainEffect = nil
	end

	if slot0.waveEffect then
		Destroy(slot0.waveEffect)

		slot0.waveEffect = nil
	end

	if slot0.bulinTip then
		slot0.bulinTip:Destroy()

		slot0.bulinTip = nil
	end

	if slot0.shipsView then
		slot0.shipsView:Dispose()

		slot0.shipsView = nil
	end
end

slot0_0.GetEffect = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		if slot0_1.exited then
			return
		end

		slot2_1(Instantiate(slot0))
	end), true, true)
end

return slot0_0
