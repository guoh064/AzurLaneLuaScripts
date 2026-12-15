local slot0, slot1_0, slot2_0
slot0 = class("IslandRoleDelegationPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandRoleDelegationUI"
end

slot1_0 = 0.6

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_GET_DELEGATION_AWARD_DONE, slot0.OnGetDelegationAwardDone)
	slot0:AddListener(GAME.ISLAND_FINISH_DELEGATION_DONE, slot0.OnFinishDelegationDone)
	slot0:AddListener(GAME.ISLAND_START_DELEGATION_DONE, slot0.OnDelegationStartDone)
	slot0:AddListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_GET_DELEGATION_AWARD_DONE, slot0.OnGetDelegationAwardDone)
	slot0:RemoveListener(GAME.ISLAND_FINISH_DELEGATION_DONE, slot0.OnFinishDelegationDone)
	slot0:RemoveListener(GAME.ISLAND_START_DELEGATION_DONE, slot0.OnDelegationStartDone)
	slot0:RemoveListener(GAME.ISLAND_USE_TICKET_DONE, slot0.OnUseTicketDone)
end

slot2_0 = Vector3(0, 0, 0)

slot0.OnLoaded = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1._tf
	slot0_1.backBtn = slot1:Find("adapt/top/back")
	slot1 = slot0_1._tf
	slot0_1.title = slot1:Find("adapt/top/title")
	slot1 = slot0_1._tf
	slot0_1.content = slot1:Find("content")
	slot3 = slot0_1.content
	slot0_1.delegationList = UIItemList.New(slot0_1.content, slot3:Find("tpl"))
	slot1 = slot0_1.delegationList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitDelegationItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateDelegationItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1._tf
	slot0_1.leftcontent = slot1:Find("left/left_content")
	slot3 = slot0_1.leftcontent
	slot0_1.delegationTabList = UIItemList.New(slot0_1.leftcontent, slot3:Find("tpl"))
	slot1 = slot0_1.delegationTabList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitDelegationTabItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateDelegationTabItem(slot1, slot2)
		end
	end)

	slot0_1.selectPanel = IslandDelegationSelectPanel.New(slot0_1._tf, slot0_1.event, setmetatable({
		alignRight = true,
		isPermanent = true,
		ShowMsgBox = function (slot0, slot1)
			slot0_1:ShowMsgBox(slot1)
		end
	}, {
		__index = slot0_1.contextData
	}))
	slot0_1.awardDisplayPanel = IslandAwardDisplayInMainPanel.New(slot0_1._tf, slot0_1.event)
end

slot0.OnInit = function(slot0_1)
	local slot3
	slot0_1:InitPlaceCfg()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
		IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_commission.tip
		})
	end, SFX_PANEL)
end

slot0.InitPlaceCfg = function(slot0)
	local slot6
	slot0.npcToPlaceCfg = {}

	for slot4, slot5 in ipairs(pg.island_production_place.all) do
		slot6 = pg.island_production_place[slot5]

		if not slot0.npcToPlaceCfg[slot6.npc_birthplace] then
			slot0.npcToPlaceCfg[slot6.npc_birthplace] = {}
		end

		table.insert(slot0.npcToPlaceCfg[slot6.npc_birthplace], slot5)
	end
end

slot0.InitDelegationTabItem = function(slot0_1, slot1_1, slot2)
	onButton(slot0_1, slot2, function ()
		slot0_1:OnSelectTargetIndexCommission(slot1_1)
	end, SFX_PANEL)
end

slot0.InitDelegationItem = function(slot0_1, slot1_1, slot2)
	onButton(slot0_1, slot2, function ()
		slot0_1:OnSelectTargetIndexCommission(slot1_1)
	end, SFX_PANEL)
end

slot0.UpdateDelegationItem = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = pg.island_production_commission[slot0.placeCommissionList[slot1 + 1]]
	slot5 = pg.island_world_objects[slot4.birthplace].param.position
	slot6 = Vector3(slot5[1], slot5[2], slot5[3])
	slot7 = pg.island_world_objects[slot4.birthplace].param.rotation
	slot8 = Vector3(slot7[1], slot7[2], slot7[3])
	slot2.transform.localPosition = IslandCalcUtil.WorldPosition2LocalPosition(slot0.content, slot6) + slot2_0

	setActive(slot2:Find("select"), false)
	setActive(slot2:Find("unselect"), false)
	setButtonEnabled(slot2, getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0.placeId):GetDelegationSlotData(pg.island_production_commission[slot0.placeCommissionList[slot1 + 1]].slot) ~= nil)
	slot0:emitCore(ISLAND_EVT.SELECTDELEEFFECT_SHOW, slot1 + 1, slot0.selectedIdx, slot6, slot8)
end

slot0.OnSelectTargetIndexCommission = function(slot0_1, slot1, slot2)
	if slot0_1.selectedIdx == slot1 + 1 and not slot2 then
		return
	end

	if not slot2 then
		slot0_1.selectedShip = nil

		slot0_1:UnloadPreconcenCharacter()
	end

	slot0_1.selectedIdx = slot1 + 1
	slot0_1.contextData.selectedIdx = slot0_1.selectedIdx

	slot0_1.selectPanel:ExecuteAction("Show", slot0_1.placeCommissionList[slot0_1.selectedIdx], slot0_1.selectedShip, function (slot0)
		slot0_1.contextData.selectedShip = slot0
		slot0_1.selectedShip = slot0

		slot0_1:LoadPreconcenCharacter(slot0)
	end, function ()
		slot0_1.contextData.selectedShip = nil
		slot0_1.selectedShip = nil

		slot0_1:UnloadPreconcenCharacter()
	end)
	slot0_1.delegationTabList:align(#slot0_1.placeCommissionList)
	slot0_1.delegationList:align(#slot0_1.placeCommissionList)
end

slot0.UpdateDelegationTabItem = function(slot0, slot1, slot2)
	local slot3, slot9, slot10, slot11, slot13
	slot3 = slot1 + 1

	setActive(slot2:Find("select"), slot0.selectedIdx == slot3)
	setActive(slot2:Find("unselect"), slot0.selectedIdx ~= slot3)

	slot9 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0.placeId):GetDelegationSlotData(pg.island_production_commission[slot0.placeCommissionList[slot3]].slot)

	setActive(slot2:Find("lock"), not slot9)
	setActive(slot2:Find("slotName"), slot9)
	setButtonEnabled(slot2, slot9 ~= nil)

	if slot0.selectedIdx == slot3 then
		slot0.selectPanel:ExecuteAction("Flush")
	end

	if not slot9 then
		setActive(slot2:Find("complete "), false)
		setActive(slot2:Find("product_icon"), false)

		return
	end

	slot10 = slot9:GetSlotRoleData()
	slot11 = slot9:GetSlotRewardData()

	setActive(slot2:Find("complete "), slot10 == nil and slot11 ~= nil)

	slot13 = slot10 and slot10.formula_id
	slot13 = slot13 or nil
	slot13 = slot13 or slot11 and slot11.formula_id or nil

	if slot13 then
		setActive(slot2:Find("product_icon"), true)
		GetImageSpriteFromAtlasAsync("island/" .. pg.island_item_data_template[pg.island_formula[slot13].item_id].icon, "", slot2:Find("product_icon"))
	else
		setActive(slot2:Find("product_icon"), false)
	end
end

slot0.Flush = function(slot0)
	slot0.delegationList:align(#slot0.placeCommissionList)
	slot0.delegationTabList:align(#slot0.placeCommissionList)
end

slot0.OnShow = function(slot0, slot1, slot2)
	if slot1 then
		slot0.placeId = slot1
	else
		slot0.placeId = slot0.npcToPlaceCfg[slot2][1]
	end

	slot0.placeCfg = pg.island_production_place[slot0.placeId]
	slot0.placeCommissionList = slot0.placeCfg.commission_slot

	if slot0.placeCfg.delegationCamera then
		IslandCameraMgr.instance:ActiveVirtualCamera(slot0.placeCfg.delegationCamera)
	end

	slot0.timeMgr = pg.TimeMgr.GetInstance()
	slot0.selectedShip = slot0.contextData.selectedShip

	slot0:DefaultTargetTabIndex()

	if slot0.selectedShip then
		slot0:LoadPreconcenCharacter(slot0.selectedShip)
	end

	slot0:StopTimer()
	slot0:StartTimer()
	setText(slot0._tf:Find("adapt/top/title/Text"), slot0.placeCfg.name)
	setText(slot0._tf:Find("adapt/top/title/Text/en"), "PRODUCTING")
end

slot0.DefaultTargetTabIndex = function(slot0)
	slot0:OnSelectTargetIndexCommission((slot0.contextData.selectedIdx or 1) - 1, true)
end

slot0.OnHide = function(slot0)
	slot0:StopTimer()
	slot0:emitCore(ISLAND_EVT.RECYCLE_ALL_SLOTDELEEFFECT)
	slot0:UnloadPreconcenCharacter()

	if slot0.awardDisplayPanel then
		slot0.awardDisplayPanel:Hide()
	end
end

slot0.OnExit = function(slot0)
	slot0.contextData.selectedIdx = nil
	slot0.contextData.selectedShip = nil

	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
end

slot0.StartTimer = function(slot0_1)
	setActive(slot0_1.content, false)

	slot0_1.timer = Timer.New(function ()
		setActive(slot0_1.content, true)
		slot0_1:Flush()
	end, slot1_0, 0)

	slot0_1.timer:Start()
end

slot0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnDestroy = function(slot0)
	slot0:StopTimer()

	if slot0.selectPanel then
		slot0.selectPanel:Destroy()

		slot0.selectPanel = nil
	end

	if slot0.awardDisplayPanel then
		slot0.awardDisplayPanel:Destroy()

		slot0.awardDisplayPanel = nil
	end
end

slot0.OnGetDelegationAwardDone = function(slot0, slot1)
	if slot1.addShipExpData then
		slot2 = {}

		slot0:UpdateMainAwardReward({
			shipExp = true,
			icon = "island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot1.addShipExpData.addShipId),
			num = slot1.addShipExpData.addExp
		})
	end

	slot0.delegationTabList:align(#slot0.placeCommissionList)
end

slot0.OnFinishDelegationDone = function(slot0, slot1)
	if slot1.addShipExpData then
		slot2 = {}

		slot0:UpdateMainAwardReward({
			shipExp = true,
			icon = "island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot1.addShipExpData.addShipId),
			num = slot1.addShipExpData.addExp
		})
	end

	slot0.delegationTabList:align(#slot0.placeCommissionList)
end

slot0.OnUseTicketDone = function(slot0, slot1)
	if slot1.type == IslandUseTicketCommand.TYPES.APPOINT then
		slot0.delegationTabList:align(#slot0.placeCommissionList)
	end
end

slot0.OnDelegationStartDone = function(slot0)
	slot0.delegationTabList:align(#slot0.placeCommissionList)
end

slot0.LoadPreconcenCharacter = function(slot0, slot1)
	slot0:UnloadPreconcenCharacter()
	slot0:emitCore(ISLAND_EVT.LOAD_DELEGATE_PREVIEW_ROLE, getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1):GetModel(), pg.island_production_commission[slot0.placeCommissionList[slot0.selectedIdx]].birthplace)
end

slot0.UnloadPreconcenCharacter = function(slot0)
	slot0:emitCore(ISLAND_EVT.UN_LOAD_DELEGATE_PREVIEW_ROLE)
end

slot0.UpdateMainAwardReward = function(slot0, slot1)
	slot0.awardDisplayPanel:ExecuteAction("ShowAwards", slot1)
end

return slot0
