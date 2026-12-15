local slot0_0
slot0_0 = class("IslandShipMainPage", import(".IslandBaseShipDisplayPage"))
slot0_0.OPEN_PAGE = "IslandShipMainPage:OPEN_PAGE"
slot0_0.SELECT_SHIP = "IslandShipMainPage:SELECT_SHIP"
slot0_0.CLOSE_DOCK = "IslandShipMainPage:CLOSE_DOCK"
slot0_0.CLEAR_ITEM_ANIMATOR = "IslandShipMainPage:CLEAR_ITEM_ANIMATOR"
slot0_0.PAGE_DRESS = 1
slot0_0.PAGE_INFO = 2
slot0_0.PAGE_STATUS = 3
slot0_0.PAGE_PROFILE = 4

slot0_0.getUIName = function(slot0)
	return "IslandShipMainUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot0_1.backBtn = slot0_1._tf:Find("top/back")
	slot0_1.homeBtn = slot0_1._tf:Find("top/home")
	slot0_1.leftPanel = slot0_1._tf:Find("adapt/left_panel")
	slot0_1.dockBtn = slot0_1._tf:Find("adapt/left_panel/dock_btn")
	slot0_1.togglePanel = slot0_1._tf:Find("top/toggles")
	slot0_1.shipRect = slot0_1._tf:Find("adapt/left_panel/ships"):GetComponent("LScrollRect")
	slot1 = slot0_1._tf
	slot0_1.shipContainer = slot1:Find("adapt/left_panel/ships/content")

	slot0_1.shipRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.shipRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.toggles = {
		[slot0_0.PAGE_INFO] = slot0_1._tf:Find("top/toggles/info"),
		[slot0_0.PAGE_DRESS] = slot0_1._tf:Find("top/toggles/dress"),
		[slot0_0.PAGE_STATUS] = slot0_1._tf:Find("top/toggles/gift"),
		[slot0_0.PAGE_PROFILE] = slot0_1._tf:Find("topapt/toggles/data")
	}
	slot0_1.pages = {
		[slot0_0.PAGE_INFO] = IslandShipInfoPage,
		[slot0_0.PAGE_DRESS] = IslandShipDressUpPageNew,
		[slot0_0.PAGE_STATUS] = IslandShipStatusPage,
		[slot0_0.PAGE_PROFILE] = IslandShipProfilePage
	}
	slot0_1.cards = {}

	setActive(slot0_1.togglePanel, true)
	setText(slot0_1._tf:Find("top/title/Text"), i18n("island_chara_totalname"))
	setText(slot0_1._tf:Find("top/title/Text/en"), i18n("island_chara_totalname_en"))
end

slot0_0.GetSmoothRotateObject = function(slot0)
	return slot0._tf:Find("adapt/char")
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(slot0_0.CLOSE_DOCK, slot0.OnCloseDock)
	slot0:AddListener(slot0_0.OPEN_PAGE, slot0.OnTriggerPage)
	slot0:AddListener(IslandShipMainPage.SELECT_SHIP, slot0.OnSelectShip)
	slot0:AddListener(IslandCharacterAgency.ADD_SHIP, slot0.OnAddShip)
	slot0:AddListener(GAME.ISLAND_UPGRADE_SKILL_DONE, slot0.OnSkillUpgrade)
	slot0:AddListener(slot0_0.CLEAR_ITEM_ANIMATOR, slot0.OnClearItemAnimator)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(slot0_0.CLOSE_DOCK, slot0.OnCloseDock)
	slot0:RemoveListener(slot0_0.OPEN_PAGE, slot0.OnTriggerPage)
	slot0:RemoveListener(IslandShipMainPage.SELECT_SHIP, slot0.OnSelectShip)
	slot0:RemoveListener(IslandCharacterAgency.ADD_SHIP, slot0.OnAddShip)
	slot0:RemoveListener(GAME.ISLAND_UPGRADE_SKILL_DONE, slot0.OnSkillUpgrade)
	slot0:RemoveListener(slot0_0.CLEAR_ITEM_ANIMATOR, slot0.OnClearItemAnimator)
end

slot0_0.OnCloseDock = function(slot0)
	slot0:SetVisible(slot0.leftPanel, true)
end

slot0_0.OnSkillUpgrade = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:FlushRedDot()
	end
end

slot0_0.OnGotExtra = function(slot0)
	if not slot0.contextData.selectedId then
		return
	end

	slot0:FlushExtraAward(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0.contextData.selectedId))
end

slot0_0.OnAddShip = function(slot0)
	slot0:Flush()

	if not slot0.contextData.selectedId then
		-- Nothing
	end
end

slot0_0.OnSelectShip = function(slot0, slot1)
	slot0:ClickCard(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1), slot1)
end

slot0_0.OnTriggerPage = function(slot0, slot1)
	slot0:TriggerPage(slot1)
end

slot0_0.OnInit = function(slot0_1)
	local slot3, slot5, slot4_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_character_info.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:OnHome()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		local slot0
		if slot0_1.childPage then
			slot0 = slot0_1.childPage

			slot0:CheckInReturn(function ()
				slot0_1:Hide()

				slot0_1.childPage = nil
			end)
		else
			slot0_1:Hide()
		end
	end, SFX_PANEL)

	slot4_1 = function()
		slot0_1:OpenPage(IslandDockPage, slot0_1:GetNeedHideUnlockShipFlag())
		slot0_1:SetVisible(slot0_1.leftPanel, false)
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.dockBtn, slot4_1, slot5)

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			local slot1
			if slot0 then
				if slot0_1.childPage then
					slot1 = slot0_1.childPage

					slot1:CheckInReturn(function ()
						slot0_1:SwitchPage(slot4_1)
					end)
				else
					slot0_1:SwitchPage(slot4_1)
				end
			end
		end, SFX_PANEL)
	end
end

slot0_0.SwitchPage = function(slot0_1, slot1)
	local slot2
	if not slot0_1.contextData.selectedId then
		return
	end

	if slot0_1.page then
		slot0_1:ClosePage(slot0_1.page)

		slot0_1.page = nil
	end

	slot2 = slot0_1.pages[slot1]

	if slot1 == 1 then
		slot0_1.childPage = slot0_1:OpenPage(slot2, slot0_1.contextData.selectedId, false, slot0_1.shipDressHelper, function (slot0)
			slot0_1:SetObjInitRotaion(slot0)
		end)
	else
		slot0_1:OpenPage(slot2, slot0_1.contextData.selectedId)

		slot0_1.childPage = nil
	end

	slot0_1.page = slot2
end

slot0_0.TriggerPage = function(slot0, slot1)
	triggerToggle(slot0.toggles[slot1], true)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
	setActive(slot0.togglePanel, true)
end

slot0_0.Flush = function(slot0)
	slot0:FlushShips(getProxy(IslandProxy):GetIsland():GetCharacterAgency())
	slot0:ActiveDefaultCard()
end

slot0_0.ActiveDefaultCard = function(slot0)
	local slot2
	if slot0.contextData.selectedId then
		slot2 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0.contextData.selectedId)
		slot0.contextData.selectedId = nil

		slot0:UpdateMainView(slot2)
		setActive(slot0.togglePanel, true)
	end
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandMiniShipCard.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		local slot0
		if slot0_1.childPage then
			slot0 = slot0_1.childPage

			slot0:CheckInReturn(function ()
				slot0_1.childPage = nil

				slot0_1:ClickCard(slot2_1.ship, slot2_1.configId)
			end)
		else
			slot0_1:ClickCard(slot2_1.ship, slot2_1.configId)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.ClickCard = function(slot0, slot1, slot2)
	if slot1 then
		slot0:ClearSelected(slot0.contextData.selectedId)
		slot0:UpdateMainView(slot1)
		slot0:MarkSelected(slot2)
	else
		slot0:UpdateUnlockView(slot2)
	end
end

slot0_0.ClearSelected = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.configId == slot1 then
			slot6:UpdateSelected(nil)

			break
		end
	end
end

slot0_0.MarkSelected = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.configId == slot1 then
			slot6:UpdateSelected(slot6.configId)

			break
		end
	end
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	if not slot4 then
		return
	end

	slot3:Update(slot4, slot0.contextData.selectedId)
end

slot0_0.FlushShips = function(slot0, slot1)
	local slot2
	slot0.displays = {}
	slot0.displays = slot1:GetUnlockOrCanUnlockShipConfigIds()
	slot2 = nil

	if #slot0.displays > 0 then
		slot2 = slot1:GetShipById(slot0.displays[1])
	end

	slot0.contextData.selectedId = slot0.contextData.selectedId or slot2 and slot2.configId

	slot0.shipRect:SetTotalCount(#slot0.displays)
end

slot0_0.CalcShipLayout = function(slot0)
	local slot1, slot2
	slot1 = slot0.shipContainer.rect.height
	slot2 = slot0.shipRect.gameObject.transform

	if slot1 < slot2.rect.height then
		slot4 = (slot0._tf.rect.height - slot1) * 0.5
		slot2.offsetMax = Vector2(slot2.offsetMax.x, -slot4)
		slot2.offsetMin = Vector2(slot2.offsetMin.x, slot4)
	end
end

slot0_0.UpdateMainView = function(slot0, slot1)
	if slot0.contextData.selectedId == slot1.configId then
		return
	end

	if not slot0.shipDressHelper then
		slot0.shipDressHelper = IslandShipDressHelperNew.New()
	end

	slot0.shipDressHelper:SetShipId(slot1.configId)
	slot0:LoadCharacter(slot1:GetModel())

	slot0.contextData.selectedId = slot1.configId

	slot0:TriggerPage(slot0_0.PAGE_INFO)
end

slot0_0.UpdateUnlockView = function(slot0_1, slot1)
	local slot2
	slot2 = pg.island_chara_template[slot1].name

	slot0_1:ShowMsgBox({
		content = i18n("island_open_ship_tip"),
		onYes = function ()
			slot0_1:Hide()
			slot0_1:emit(IslandBaseMediator.SWITCH_MAP, IslandConst.LABORATORY_MAP_ID, IslandConst.LETTEROFINVITATION_SP)
		end
	})
end

slot0_0.OnDestroy = function(slot0)
	local slot1, slot2
	slot0_0.super.OnDestroy(slot0)
	ClearLScrollrect(slot0.shipRect)

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil

	if slot0.timer then
		slot0.timer:Stop()
	end

	if slot0.shipDressHelper then
		slot0.shipDressHelper:Destroy()
	end
end

slot0_0.OnHide = function(slot0)
	slot0:ClosePage(IslandDockPage)
	slot0:OnCloseDock()

	if slot0.shipDressHelper then
		slot0.shipDressHelper:Destroy()
	end
end

slot0_0.CanEsc = function(slot0_1)
	local slot1
	if slot0_1.childPage then
		slot1 = slot0_1.childPage

		slot1:CheckInReturn(function ()
			slot0_1:Hide()

			slot0_1.childPage = nil
		end)

		return false
	else
		return true
	end
end

slot0_0.OnCharLoaded = function(slot0, slot1)
	if slot0.shipDressHelper then
		slot0.shipDressHelper:OnRoleLoaded(slot0.role.transform, slot1)
	end
end

slot0_0.SetObjInitRotaion = function(slot0, slot1)
	local slot3_1
	slot3_1 = GetOrAddComponent(slot0:GetSmoothRotateObject(), typeof(SmoothRotateObject))
	slot3_1.rotationSpeed = 5

	ReflectionHelp.RefSetProperty(typeof(SmoothRotateObject), "targetRotation", slot3_1, slot1)

	if slot0.timer then
		slot0.timer:Stop()
	end

	slot0.timer = Timer.New(function ()
		slot3_1.rotationSpeed = pg.island_set.character_detail_camera_speed.key_value_int
	end, 0.5, 1)

	slot0.timer:Start()
end

slot0_0.GetNeedHideUnlockShipFlag = function(slot0)
	return false
end

return slot0_0
