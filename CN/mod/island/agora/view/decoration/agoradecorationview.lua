local slot0_0
slot0_0 = class("AgoraDecorationView", import("Mod.Island.Core.View.IslandASynLoadSubView"))

slot0_0.GetUIName = function(slot0)
	return "IslandAgoraDecorationUI"
end

slot0_0.OnInit = function(slot0, slot1)
	slot2 = slot0._tf
	slot2 = slot2:Find("panel/main/scrollrect")
	slot0.scrollRect = slot2:GetComponent("LScrollRect")
	slot2 = slot0._tf
	slot2 = slot2:Find("panel/main/scrollrect_theme")
	slot0.scrollRect4Theme = slot2:GetComponent("LScrollRect")
	slot2 = slot0._tf
	slot0.emptyTr = slot2:Find("panel/main/empty")
	slot2 = slot0._tf
	slot0.agoraSaveBtn = slot2:Find("panel/btns/save")
	slot2 = slot0._tf
	slot0.agoraSaveCdBtn = slot2:Find("panel/btns/save_cd")
	slot2 = slot0._tf
	slot2 = slot2:Find("panel/btns/save_cd/Text")
	slot0.agoraSaveCdTxt = slot2:GetComponent(typeof(Text))
	slot2 = slot0._tf
	slot0.agoraClearBtn = slot2:Find("panel/btns/clear")
	slot2 = slot0._tf
	slot0.agoraRevertBtn = slot2:Find("panel/btns/revert")
	slot2 = slot0._tf
	slot0.topPanel = slot2:Find("top")
	slot2 = slot0._tf
	slot0.agoraShopBtn = slot2:Find("top/shop")
	slot2 = slot0._tf
	slot0.backBtn = slot2:Find("top/back")
	slot2 = slot0._tf
	slot0.capacityBtn = slot2:Find("top/capacity")
	slot2 = slot0._tf
	slot2 = slot2:Find("top/capacity/Text")
	slot0.capacityTxt = slot2:GetComponent(typeof(Text))
	slot2 = slot0._tf
	slot0.themeBtn = slot2:Find("panel/main/bg/theme")
	slot2 = slot0._tf
	slot0.hideBtn = slot2:Find("panel/main/bg/hide")
	slot2 = slot0._tf
	slot0.showBtn = slot2:Find("panel/btns/show")
	slot3 = slot0._tf
	slot4 = slot0._tf
	slot0.tagUIItemList = UIItemList.New(slot3:Find("panel/main/bg/tags"), slot4:Find("panel/main/bg/tags/1_1"))
	slot2 = slot0._tf
	slot0.searchInput = slot2:Find("panel/main/bg/search/search")
	slot2 = slot0._tf
	slot0.searchClearBtn = slot2:Find("panel/main/bg/search/search/clear")
	slot2 = slot0._tf
	slot0.sortBtn = slot2:Find("panel/main/bg/order")
	slot2 = slot0._tf
	slot0.orderBtn = slot2:Find("panel/main/bg/order/icon")
	slot2 = slot0._tf
	slot2 = slot2:Find("panel/main/bg/order/Text_1")
	slot0.orderTxt = slot2:GetComponent(typeof(Text))
	slot0.sortPage = AgoraDecorationSortPage.New(slot0._tf)
	slot0.descPage = AgoraFurnitureDescPage.New(slot0._tf)
	slot3 = slot0._tf
	slot0.shapeSelectPanel = AgoraDecorationShapePage.New(slot3:Find("shapeTpl"))
	slot3 = slot0.agoraClearBtn

	setText(slot3:Find("Text"), i18n("island_agora_btn_label_clear"))

	slot3 = slot0.agoraRevertBtn

	setText(slot3:Find("Text"), i18n("island_agora_btn_label_revert"))

	slot3 = slot0.agoraSaveBtn

	setText(slot3:Find("Text"), i18n("island_agora_btn_label_save"))

	slot3 = slot0._tf

	setText(slot3:Find("top/title/Text"), i18n("island_agora_title"))

	slot3 = slot0._tf

	setText(slot3:Find("panel/main/bg/search/search/holder"), i18n("island_agora_label_search"))

	slot3 = slot0._tf

	setText(slot3:Find("panel/main/bg/theme/unsel/Text"), i18n("island_agora_label_theme"))

	slot3 = slot0._tf

	setText(slot3:Find("panel/main/bg/theme/sel/Text"), i18n("island_agora_label_theme"))

	slot3 = slot0.emptyTr

	setText(slot3:Find("empty_1/Text"), i18n("island_agora_label_empty_tip"))

	slot2 = slot0._tf
	slot0.anim = slot2:GetComponent(typeof(Animation))
	slot2 = slot0.anim
	slot0.dftAniEvent = slot2:GetComponent(typeof(DftAniEvent))
	slot2 = slot0._tf
	slot2 = slot2:Find("panel")
	slot0.panelAnim = slot2:GetComponent(typeof(Animation))
	slot0.cards = {}
	slot0.themeCards = {}
	slot0.indexData = {
		tag = 1,
		sortKey = 1,
		searchKey = "",
		order = 1
	}

	slot0:RegisterEvent()
	slot0:UpdateOrderTxt()
	slot0:InitTags()

	slot4 = slot0._tf

	onButton(slot0, slot4:Find("top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_renovation.tip
		})
	end, SFX_PANEL)
end

slot0_0.OnShow = function(slot0)
	IslandGuideChecker.CheckGuide("ISLAND_GUIDE_27")
end

slot0_0.PlayExitAnim = function(slot0_1, slot1_1)
	if slot0_1.isAniming then
		return
	end

	slot0_1.isAniming = true

	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1.isAniming = false

		slot0_0.super.Hide(slot0_1)
		slot1_1()
	end)
	slot0_1.anim:Play("anim_IslandAgoraDecorationUI_Out")
end

slot0_0.OnSelectedItem = function(slot0, slot1, slot2, slot3_1)
	local slot4, slot5
	slot4 = slot0.selectedId
	slot0.selectedId = slot1

	for slot8, slot9 in pairs(slot0.cards) do
		slot9:UpdateSelected(slot0.selectedId)
	end

	if not slot2 then
		slot0:TriggerTag(slot1)

		return
	end

	if slot0.selectedId > 0 and not slot0.isHideState then
		triggerButton(slot0.hideBtn)
		slot0:FoldBtnsAndTop()
	elseif slot3_1 then
		slot5 = _.detect(slot0.displays, function (slot0)
			return slot0:Contains(slot3_1)
		end)

		if slot5 and slot5:GetAvailableCnt() > 0 then
			return
		end

		if slot1 < 0 then
			triggerButton(slot0.showBtn)
		end
	elseif slot1 < 0 then
		triggerButton(slot0.showBtn)
	end
end

slot0_0.TriggerTag = function(slot0, slot1)
	local slot3, slot4
	if slot1 <= 0 then
		return
	end

	slot3 = slot0:GetView().agora:GetPlaceableItem(slot1)

	if not slot3 then
		return
	end

	slot4 = table.indexof(AgoraFurnitureType.PLACEMENT_TYPE, slot3:GetType())

	if slot4 > 0 then
		triggerToggle(slot0.toggles[slot4], true)
	end
end

slot0_0.OnCreateSameItem = function(slot0, slot1_1)
	local slot2
	slot2 = _.detect(slot0.displays, function (slot0)
		return slot0:Contains(slot1_1)
	end)

	if slot2 and slot2:GetAvailableCnt() > 0 then
		slot0:Op("PlaceItemRandonPosition", slot2:GetAvailableItem().id)
	end
end

slot0_0.RegisterEvent = function(slot0_1)
	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.scrollRect4Theme.onInitItem = function(slot0)
		slot0_1:OnInitItem4Theme(slot0)
	end

	slot0_1.scrollRect4Theme.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem4Theme(slot0, slot1)
	end

	onButton(slot0_1, slot0_1.agoraSaveBtn, function ()
		if slot0_1:TrySave() then
			slot0_1:Op("Save")
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.agoraClearBtn, function ()
		slot0_1:ShowMsgbox({
			content = i18n("island_agora_clear_tip"),
			onYes = function ()
				slot0_1:Op("ClearAll")
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.agoraRevertBtn, function ()
		slot0_1:ShowMsgbox({
			content = i18n("island_agora_revert_tip"),
			onYes = function ()
				slot0_1:Op("Revert")
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.capacityBtn, function ()
		local slot0, slot1, slot2
		slot0 = slot0_1:GetView()
		slot1 = slot0.agora:GetPlacedInfoList()
		slot2 = slot0.agora:GetMaxCapacity()

		slot0_1:ShowMsgbox({
			type = IslandMsgBox.TYPE_AGORA_PLACED_LIST,
			list = slot1,
			totalCnt = slot2
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.agoraShopBtn, function ()
		local slot0
		if slot0_1:GetView():GetController():CheckChange() then
			slot0_1:Save()
		else
			slot0 = slot0_1

			slot0:PlayExitAnim(function ()
				slot0_1:Op("ExitEditMode")
				slot0_1:NotifiyIsland(ISLAND_EX_EVT.OPEN_PAGE, IslandShopPage, {
					1,
					2,
					3,
					4,
					5
				}, {
					10111,
					40111,
					50111,
					10122
				})
			end)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		local slot0
		if slot0_1:GetView():GetController():CheckChange() then
			slot0_1:Save()
		else
			slot0 = slot0_1

			slot0:PlayExitAnim(function ()
				slot0_1:Op("ExitEditMode")
			end)
		end
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.searchInput, function ()
		local slot0
		slot0 = getInputText(slot0_1.searchInput)

		setActive(slot0_1.searchClearBtn, slot0 ~= "")
		slot0_1:OnSearch(slot0)
	end)
	onButton(slot0_1, slot0_1.searchClearBtn, function ()
		setInputText(slot0_1.searchInput, "")

		slot0_1.indexData.searchKey = ""
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sortBtn, function ()
		local slot0
		slot0 = slot0_1.sortPage

		slot0:ExecuteAction("Show", slot0_1.indexData, function (slot0)
			slot0_1:OnSort(slot0)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1:OnOrder(1 - slot0_1.indexData.order)
	end, SFX_PANEL)

	slot0_1.isHideState = false
	slot0_1.isHideBtnAndTop = false

	onButton(slot0_1, slot0_1.hideBtn, function ()
		slot0_1.isHideState = true

		slot0_1.panelAnim:Play("fold")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.showBtn, function ()
		slot0_1.isHideState = false

		slot0_1.panelAnim:Play("unfold")

		if slot0_1.isHideBtnAndTop then
			slot0_1:UnFoldBtnsAndTop()
		end
	end, SFX_PANEL)
end

slot0_0.TrySave = function(slot0_1)
	local slot1
	slot1 = slot0_1:GetView():GetController():CanEnterEditMode()

	if not slot1 then
		slot0_1:ShowMsgbox({
			type = IslandMsgBox.TYPE_AOGRA_SAVE_CD,
			duetime = slot0_1:GetView():GetController().editCdTime,
			onNo = function ()
				slot0_1:Op("RevertAndExit")
			end
		})
	end

	return slot1
end

slot0_0.Save = function(slot0_1)
	if slot0_1:TrySave() then
		slot0_1:ShowMsgbox({
			content = i18n("island_agora_save_or_exit_tip"),
			noText = i18n("island_agora_exit_and_unsave"),
			yesText = i18n("island_agora_exit_and_save"),
			onYes = function ()
				slot0_1:Op("SaveAndExit")
			end,
			onNo = function ()
				slot0_1:Op("RevertAndExit")
			end
		})
	end
end

slot0_0.FoldBtnsAndTop = function(slot0)
	setActive(slot0.agoraSaveBtn, false)
	setActive(slot0.agoraClearBtn, false)
	setActive(slot0.agoraRevertBtn, false)
	setActive(slot0.topPanel, false)

	slot0.isHideBtnAndTop = true
end

slot0_0.UnFoldBtnsAndTop = function(slot0)
	setActive(slot0.agoraSaveBtn, true)
	setActive(slot0.agoraClearBtn, true)
	setActive(slot0.agoraRevertBtn, true)
	setActive(slot0.topPanel, true)

	slot0.isHideBtnAndTop = false
end

slot0_0.InitTags = function(slot0_1)
	local slot1
	slot0_1.toggles = {}
	slot1 = slot0_1.tagUIItemList

	slot1:make(function (slot0, slot1_2, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = AgoraFurnitureType.PLACEMENT_TYPE[slot1_2 + 1]

			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					slot0_1.selectedTagIndex = slot1_2 + 1

					slot0_1:Op("NotifiyAgora", ISLAND_AGORA_EVT.TAG_CHANGE, slot3_2)
					slot0_1:OnFliter(slot3_2)
				end
			end, SFX_PANEL)
			setText(slot2:Find("sel/Text"), AgoraFurnitureType.Type2CN(slot3_2))
			table.insert(slot0_1.toggles, slot2)
		end
	end)

	slot1 = slot0_1.tagUIItemList

	slot1:align(#AgoraFurnitureType.PLACEMENT_TYPE)
	onToggle(slot0_1, slot0_1.themeBtn, function (slot0)
		if slot0 then
			slot0_1.selectedTagIndex = nil

			slot0_1:FlushThemeList()
		end
	end, SFX_PANEL)
end

slot0_0.OnInitItem4Theme = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = AgoraDecorationThemeCard.New(slot1)

	onButton(slot0_1, slot2_1.mainTr, function ()
		local slot0_2
		slot0_2 = isa(slot2_1.theme, AgoraSystemTheme)

		slot0_1:ShowMsgbox({
			type = slot0_2 and IslandMsgBox.TYPE_SYSTEM_THEME or IslandMsgBox.TYPE_THEME,
			theme = slot2_1.theme,
			onYes = function ()
				slot0_1:Op("ApplyTheme", slot2_1.theme.id, slot0_2)
			end,
			onDel = function ()
				slot0_1:Op("DeleteTheme", slot2_1.theme.id)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.addTr, function ()
		local slot1_2
		slot1_2 = slot0_1:GetView().agora:GetUseableThemeId()

		if not slot1_2 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_agora_no_pos_place"))

			return
		end

		seriesAsync({
			function (slot0)
				slot0_1:PrepareToTakeScreenshot()
				slot0_1:ShootScreen(slot1_2, slot0)
			end,
			function ()
				slot0_1:RevertTakeScreenshot()
				slot0_1:ShowMsgbox({
					type = IslandMsgBox.TYPE_SAVE_THEME,
					id = slot1_2,
					onYes = function (slot0)
						slot0_1:Op("SaveTheme", slot1_2, slot0)
					end
				})
			end
		})
	end, SFX_PANEL)

	slot0_1.themeCards[slot1] = slot2_1
end

slot0_0.PrepareToTakeScreenshot = function(slot0)
	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.AGORA_CAMERA_SHOOTSCREEN_NAME)
	slot0:GetView():ShowOrHideContainer(false)
end

slot0_0.ShootScreen = function(slot0, slot1_1, slot2_1)
	local slot4_1, slot5_1
	slot4_1 = 426
	slot5_1 = 320

	BLHX.Rendering.HotUpdate.ScreenShooterPass.TakePhoto(IslandCameraMgr.instance._mainCamera, function (slot0)
		local slot1, slot2, slot3
		slot1 = nil

		if slot0.width < slot4_1 or slot0.height < slot5_1 then
			slot1 = slot0
		else
			slot1 = UnityEngine.Texture2D.New(slot4_1, slot5_1)

			slot1:SetPixels(slot0:GetPixels(slot0.width * 0.5 - slot4_1 * 0.5, slot0.height * 0.5 - slot5_1 * 0.5, slot4_1, slot5_1))
			slot1:Apply()
		end

		slot2 = Tex2DExtension.EncodeToJPG(slot1)
		slot3 = AgoraCalc.BuildScreenShootSavePath(slot1_1)

		if PathMgr.FileExists(slot3) then
			System.IO.File.Delete(slot3)
		end

		System.IO.File.WriteAllBytes(slot3, slot2)
		slot2_1()
	end)
end

slot0_0.RevertTakeScreenshot = function(slot0)
	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.AGORA_CAMERA_NAME)
	slot0:GetView():ShowOrHideContainer(true)
end

slot0_0.OnUpdateItem4Theme = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.themeCards[slot2]

	if not slot3 then
		slot0:OnInitItem4Theme(slot2)

		slot3 = slot0.themeCards[slot2]
	end

	slot3:Update(slot0.displayThemes[slot1 + 1])
end

slot0_0.GetDisplayThemes = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetView()
	slot2 = slot1.agora:GetThemes()
	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		table.insert(slot3, slot8)
	end

	if slot1.agora:GetMaxCustomThemeCnt() > #slot2 then
		table.insert(slot3, 1, {
			id = -1
		})
	end

	return slot3
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = AgoraDecorationCard.New(slot1)
	slot3_1 = false

	slot4_1 = function()
		if slot3_1 then
			slot0_1.descPage:ExecuteAction("Hide")

			slot3_1 = false
		end
	end

	slot2_1.onClickEvent:RemoveAllListeners()
	slot2_1.onClickEvent:AddListener(function ()
		local slot0_2
		if slot3_1 then
			slot4_1()

			return
		end

		slot0_2 = slot2_1.valueObject:GetAvailableItem()

		if slot0_2 then
			slot0_1:Op("ClearNew", slot0_2.id)
		end

		if slot2_1.valueObject:IsOptionalShapeType() then
			slot0_1.shapeSelectPanel:Show(slot2_1, function (slot0)
				slot0_1:GetView():EnterPaveTileMode(slot0_2, slot0)
			end)
		elseif slot2_1.valueObject:IsBuilding() then
			if slot0_2 then
				slot0_1:Op("ReplaceBuilding", slot0_2.id)
			end
		elseif slot2_1.valueObject:IsFoundation() then
			if slot0_2 then
				slot0_1:Op("ReplaceFoundation", slot0_2.id)
			end
		else
			if slot2_1.valueObject:IsUsing() then
				slot0_1:Op("TrySelectItemById", slot2_1.valueObject:GetFirstItem().id)

				return
			end

			if slot0_2 then
				slot0_1:Op("PlaceItemRandonPosition", slot0_2.id)
			end
		end
	end)
	slot2_1.longPressTriggerEvent:RemoveAllListeners()
	slot2_1.longPressTriggerEvent:AddListener(function ()
		slot3_1 = true

		slot0_1.descPage:ExecuteAction("Show", slot2_1.valueObject, slot2_1._go.transform.position)
	end)
	slot2_1.onReleasedEvent:RemoveAllListeners()
	slot2_1.onReleasedEvent:AddListener(slot4_1)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1], slot0.selectedId)
end

slot0_0.OnFliter = function(slot0, slot1)
	slot0.indexData.tag = slot1

	slot0.shapeSelectPanel:Hide()
	slot0:FlushList()
end

slot0_0.OnSort = function(slot0, slot1)
	slot0.indexData.sortKey = slot1

	slot0:UpdateOrderTxt()
	slot0:FlushList()
end

slot0_0.OnSearch = function(slot0, slot1)
	slot0.indexData.searchKey = slot1

	slot0:FlushList()
end

slot0_0.OnOrder = function(slot0, slot1)
	slot0.indexData.order = slot1
	slot0.orderBtn.localScale = Vector3(1, slot1 == 1 and 1 or -1, 1)

	slot0:FlushList()
end

slot0_0.UpdateOrderTxt = function(slot0)
	slot0.orderTxt.text = AgoraFurnitureType.Sort2CN(slot0.indexData.sortKey)
end

slot0_0.GetDisplays = function(slot0_1)
	local slot1, slot3, slot4, slot5
	slot1 = slot0_1:GetView()
	slot3 = {}

	for slot7, slot8 in pairs(slot1.agora:GetPlaceableList()) do
		if not slot3[slot8.configId] then
			slot3[slot8.configId] = AgoraDecorationVO.New(slot8.configId, slot1)
		end

		slot3[slot8.configId]:AddItem(slot8)
	end

	slot4 = {}

	for slot8, slot9 in pairs(slot3) do
		if slot9:IsType(slot0_1.indexData.tag) and slot9:IsMatchSearch(slot0_1.indexData.searchKey) then
			table.insert(slot4, slot9)
		end
	end

	slot5 = nil

	table.sort(slot4, CompareFuncs((slot0_1.indexData.sortKey ~= AgoraFurnitureType.SORT_DEFAULT or {
		function (slot0)
			return slot0:IsUsing() and 0 or 1
		end,
		function (slot0)
			return slot0:IsNew() and 0 or 1
		end,
		function (slot0)
			return -1 * slot0:GetRarity()
		end,
		function (slot0)
			return -1 * slot0.id
		end
	}) and {
		function (slot0)
			return slot0:IsUsing() and 0 or 1
		end,
		function (slot0)
			return slot0:IsNew() and 0 or 1
		end,
		function (slot0)
			return -1 * slot0:GetSortValue(slot0_1.indexData.sortKey, slot0_1.indexData.order)
		end,
		function (slot0)
			return -1 * slot0.id
		end
	}))

	return slot4
end

slot0_0.Flush = function(slot0)
	triggerToggle(slot0.toggles[slot0.selectedTagIndex or 1], true)
	slot0:FlushCapacity()
	slot0:FlushSaveBtn()
	slot0.anim:Play("anim_IslandAgoraDecorationUI_In")
end

slot0_0.FlushCard = function(slot0, slot1)
	slot2 = pairs
	slot3 = slot0.cards or {}

	for slot5, slot6 in slot2(slot3) do
		if slot6.valueObject:Contains(slot1) then
			slot6:Update(slot6.valueObject, slot0.selectedId)

			break
		end
	end
end

slot0_0.FlushList = function(slot0)
	if not isActive(slot0.scrollRect) then
		return
	end

	slot0.displays = slot0:GetDisplays()

	slot0.scrollRect:SetTotalCount(#slot0.displays)
	setActive(slot0.emptyTr, #slot0.displays == 0)
end

slot0_0.FlushThemeList = function(slot0)
	if not isActive(slot0.scrollRect4Theme) then
		return
	end

	slot0.displayThemes = slot0:GetDisplayThemes()

	slot0.scrollRect4Theme:SetTotalCount(#slot0.displayThemes)
	setActive(slot0.emptyTr, false)
end

slot0_0.FlushCapacity = function(slot0)
	slot0.capacityTxt.text = i18n("island_agora_capacity") .. ":<color=#a0ff9d>" .. slot0:GetView().agora:GetCapacity() .. "</color>/" .. slot0:GetView().agora:GetMaxCapacity()
end

slot0_0.FlushSaveBtn = function(slot0)
	slot0:AddSaveCdTimer(slot0:GetView():GetController().editCdTime)
end

slot0_0.AddSaveCdTimer = function(slot0_1, slot1_1)
	slot0_1:RemoveSaveCdTimer()

	if slot1_1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
		slot0_1.agoraSaveCdTxt.text = ""

		setActive(slot0_1.agoraSaveBtn, true)
		setActive(slot0_1.agoraSaveCdBtn, false)

		return
	end

	setActive(slot0_1.agoraSaveBtn, false)
	setActive(slot0_1.agoraSaveCdBtn, true)

	slot0_1.saveCdTimer = Timer.New(function ()
		local slot0
		slot0 = pg.TimeMgr.GetInstance():GetServerTime()

		if slot1_1 - slot0 <= 0 then
			slot0_1:RemoveSaveCdTimer()
			slot0_1:FlushSaveBtn()
		else
			slot0_1.agoraSaveCdTxt.text = pg.TimeMgr.GetInstance():DescCDTimeForMinute(slot1_1 - slot0)
		end
	end, 1, -1)

	slot0_1.saveCdTimer:Start()
	slot0_1.saveCdTimer.func()
end

slot0_0.RemoveSaveCdTimer = function(slot0)
	if slot0.saveCdTimer then
		slot0.saveCdTimer:Stop()

		slot0.saveCdTimer = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)
	ClearLScrollrect(slot0.scrollRect4Theme)

	if slot0.dftAniEvent then
		slot0.dftAniEvent:SetEndEvent(nil)
	end

	slot0:RemoveSaveCdTimer()

	if slot0.sortPage then
		slot0.sortPage:Destroy()

		slot0.sortPage = nil
	end

	if slot0.descPage then
		slot0.descPage:Destroy()

		slot0.descPage = nil
	end

	if slot0.shapeSelectPanel then
		slot0.shapeSelectPanel:Destroy()

		slot0.shapeSelectPanel = nil
	end

	slot1 = pairs
	slot2 = slot0.cards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.cards = nil
	slot1 = pairs
	slot2 = slot0.themeCards or {}

	for slot4, slot5 in slot1(slot2) do
		slot5:Dispose()
	end

	slot0.themeCards = nil
end

return slot0_0
