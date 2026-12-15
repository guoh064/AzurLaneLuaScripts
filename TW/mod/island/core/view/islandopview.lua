local slot0_0
slot0_0 = class("IslandOpView", import(".IslandBaseOpView"))
slot0_0.OperationType = {
	Plant = 2,
	MiningCollect = 3,
	FellCollect = 6,
	Fishing = 7,
	Harvest = 4,
	Interaction = 1,
	WildGather = 5,
	None = 0
}

slot0_0.GetUIName = function(slot0)
	return "IslandEmptyUI"
end

slot0_0.OnInit = function(slot0_1, slot1)
	slot0_1.opUI = slot0_1:GetPoolMgr():GetOpUI().transform

	setParent(slot0_1.opUI, slot1)

	slot0_1.showBalance = slot0_1:GetView():GetCacheOpCount() or 1
	slot0_1.inputController = IslandCameraMgr.instance.gameObject:GetComponent(typeof(InputController))
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1.opPanel = slot0_1.opUI:Find("op_btns")
	slot0_1.opBtn = slot0_1.opPanel:Find("op_btn")
	slot0_1.opBtnList = {
		slot0_1.opBtn:Find("interaction"),
		slot0_1.opBtn:Find("plant"),
		slot0_1.opBtn:Find("miningCollect"),
		slot0_1.opBtn:Find("harvest"),
		slot0_1.opBtn:Find("wildgather"),
		slot0_1.opBtn:Find("fellCollect"),
		slot0_1.opBtn:Find("fishing")
	}
	slot0_1.morphBtn = slot0_1.opPanel:Find("morph")
	slot0_1.seedBtn = slot0_1.opPanel:Find("seed")
	slot0_1.seedEmpty = slot0_1.seedBtn:Find("seedEmpty")
	slot0_1.areaChangeBtn = slot0_1.opPanel:Find("scope")
	slot0_1.run = slot0_1.opPanel:Find("run")
	slot0_1.moveBtn = slot0_1.opUI:Find("move")
	slot0_1.animationOpBtn = slot0_1.opPanel:Find("aniamtionop")
	slot0_1.animationOpEffect = slot0_1.animationOpBtn:Find("effect")
	slot0_1.animationOpSkillTip = slot0_1.animationOpBtn:Find("tip")
	slot0_1.animationOpSkillEffect = slot0_1.animationOpBtn:Find("effect_skill")
	slot0_1.followerBtn = slot0_1.opPanel:Find("follower")
	slot0_1.lureBtn = slot0_1.opPanel:Find("lure")
	slot0_1.lureEmptyTr = slot0_1.lureBtn:Find("empty")
	slot0_1.lureIconTr = slot0_1.lureBtn:Find("icon")
	slot0_1.lureIconTxt = slot0_1.lureBtn:Find("icon/count"):GetComponent(typeof(Text))
	slot0_1.animationOpEffectCounter = {}
	slot0_1.morphing = false
	slot0_1.uiFollowerPanel = slot0_1.followerBtn:Find("list")
	slot0_1.uiFollowerList = UIItemList.New(slot0_1.uiFollowerPanel, slot0_1.uiFollowerPanel:Find("tpl"))

	setActive(slot0_1.opPanel, true)
	setActive(slot0_1.lureBtn, false)
	onButton(slot0_1, slot0_1.areaChangeBtn, function ()
		slot0_1:NotifiyCore(ISLAND_EVT.AREACHANGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.morphBtn, function ()
		slot0_1:OnMorphBtnClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.animationOpBtn, function ()
		slot0_1:NotifiyCore(ISLAND_EVT.OPEN_ANIMATION_OP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.followerBtn, function ()
		if isActive(slot0_1.uiFollowerPanel) then
			slot0_1:RemoveFollowerListTimer()
			setActive(slot0_1.uiFollowerPanel, false)
		else
			slot0_1:ShowFollowerList()
		end
	end, SFX_PANEL)

	slot0_1.operationType = slot0_0.OperationType.None

	slot0_1:UpdateOperationButtonDisplay()

	slot0_1.playerInputManager = slot0_1.view:GetController().playerInputManager

	slot0_1:InitOpCustumPositon()
	slot0_1:UpdateFollowBtn()
	slot0_1:UpdateAnimationOpBtn()
	slot0_1:UpdateLureBtn()
	slot0_1:UpdateMorphBtn()
end

slot0_0.GetMorphBodyIds = function(slot0)
	local slot1, slot2, slot3
	slot1 = getProxy(IslandProxy):GetIsland()

	if not slot1 then
		return 0, 0
	end

	slot2 = slot1:GetDressUpAgency()

	if not slot2 then
		return 0, 0
	end

	slot3 = slot2:GetDressByType(IslandShipDressHelperNew.DressType.Body)
	slot3 = slot3 or 0

	if slot3 == 0 then
		return 0, 0
	end

	return slot3, slot2:GetMorphTargetId(slot3) or 0
end

slot0_0.CanShowMorphBtn = function(slot0)
	slot1, slot2 = slot0:GetMorphBodyIds()

	return slot0:IsSelfIsland() and slot2 ~= 0
end

slot0_0.IsPlayerIdleForMorph = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetView().player

	if not slot1 then
		return false
	end

	if slot0.morphing then
		return false
	end

	if slot1.cantMove then
		return false
	end

	if slot1.isNavigating then
		return false
	end

	if slot1.targetSpeed and not Mathf.Approximately(slot1.targetSpeed, 0) then
		return false
	end

	if slot1.OnGrouded and not slot1:OnGrouded() then
		return false
	end

	slot2 = slot1.GetAnimator and slot1:GetAnimator()
	slot2 = slot2 or slot1.animator

	if slot2 then
		local slot3_1
		slot3_1 = slot2:GetCurrentAnimatorStateInfo(0)

		if slot2:IsInTransition(0) then
			return false
		end

		if _.any(IslandConst.CANT_SWITCH_TO_MOVEMENT_STATES, function (slot0)
			return slot3_1:IsName(slot0)
		end) then
			return false
		end
	end

	return true
end

slot0_0.UpdateMorphBtn = function(slot0)
	local slot2, slot3, slot4, slot5
	if not slot0.morphBtn then
		return
	end

	slot1 = slot0:CanShowMorphBtn()

	setActive(slot0.morphBtn, slot1)

	if not slot1 then
		return
	end

	slot2 = slot0:IsPlayerIdleForMorph()
	slot3 = slot0.morphBtn:GetComponent(typeof(UnityEngine.UI.Button))

	if slot3 then
		slot3.interactable = slot2
	end

	slot4 = slot0.morphBtn:Find("icon_normal")
	slot5 = slot0.morphBtn:Find("icon_gray")

	if slot4 then
		setActive(slot4, slot2)
	end

	if slot5 then
		setActive(slot5, not slot2)
	end
end

slot0_0.StartMorphFreeze = function(slot0)
	if slot0.morphFreeze then
		return
	end

	slot0.morphFreeze = true

	slot0:NotifiyCore(ISLAND_EVT.DISABLE_INPUT)
	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0_0.StopMorphFreeze = function(slot0)
	if not slot0.morphFreeze then
		return
	end

	slot0.morphFreeze = false

	pg.UIMgr.GetInstance():LoadingOff()
	slot0:NotifiyCore(ISLAND_EVT.ENABLE_INPUT)
end

slot0_0.ResetMorphing = function(slot0)
	slot0.morphing = false
	slot0.morphTargetBodyId = nil

	slot0:StopMorphFreeze()
	slot0:UpdateMorphBtn()
end

slot0_0.OnMorphBtnClick = function(slot0_1)
	local slot1, slot2
	if not slot0_1:CanShowMorphBtn() then
		return
	end

	if not slot0_1:IsPlayerIdleForMorph() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_morph_not_idle"))

		return
	end

	slot1, slot2 = slot0_1:GetMorphBodyIds()

	if slot1 == 0 or slot2 == 0 then
		return
	end

	slot0_1.morphing = true
	slot0_1.morphTargetBodyId = slot2

	slot0_1:StartMorphFreeze()
	slot0_1:UpdateMorphBtn()
	pg.m02:sendNotification(GAME.ISLAND_MORPH_FORM_CHANGE, {
		fromBodyDressId = slot1,
		toBodyDressId = slot2,
		callback = function ()
			slot0_1:ResetMorphing()
		end
	})
end

slot0_0.UpdateLureBtn = function(slot0_1)
	local slot1, slot3, slot5, slot4_1
	slot1 = slot0_1:GetSelfIsland()
	slot3 = slot1:GetFishingAgency():GetBaitId()
	slot4_1 = slot1:GetInventoryAgency()
	slot5 = slot4_1:GetOwnCount(slot3)

	setActive(slot0_1.lureEmptyTr, slot5 <= 0)
	setActive(slot0_1.lureIconTr, slot5 > 0)

	if slot5 > 0 then
		GetImageSpriteFromAtlasAsync("island/" .. slot4_1:GetItemById(slot3):GetIcon(), "", slot0_1.lureIconTr)

		slot0_1.lureIconTxt.text = ""
	end

	onButton(slot0_1, slot0_1.lureBtn, function ()
		if #slot4_1:GetFishingItems() <= 0 then
			return
		end

		slot0_1:CreateSubView(IslandSelectLureOpView):Execute("Show")
	end, SFX_PANEL)
end

slot0_0.LaterInit = function(slot0)
	if slot0.showBalance < 1 then
		slot0:DisablePlayerOp()
	end
end

slot0_0.UpdateAnimationOpBtn = function(slot0)
	setActive(slot0.animationOpBtn, getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(IslandAblityAgency.ANIMATION_OP_ID))
end

slot0_0.Update = function(slot0)
	slot0_0.super.Update(slot0)
	slot0:UpdateMorphBtn()
end

slot0_0.UpdateAnimationOpEffect = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot10
	if slot2 then
		table.insert(slot0_1.animationOpEffectCounter, slot1)
	else
		table.removebyvalue(slot0_1.animationOpEffectCounter, slot1)
	end

	slot4 = _.detect(_.map(slot0_1.animationOpEffectCounter, function (slot0)
		local slot1, slot2
		slot1, slot2 = IslandCalcUtil.GetTypeAndIdByUniqueId(slot0)

		return slot0_1:GetView():GetUnitModuleWithType(slot1, slot2)
	end), function (slot0)
		return slot0 and isa(slot0, IslandStrollNpcUnit) and slot0.data:ExistGreetingActionFeedback()
	end)
	slot5 = slot4 ~= nil

	if slot5 then
		slot6 = slot4.data
		slot7 = slot6
		slot6 = slot6.OnlySkillActionFeedback(slot7)
	end

	slot10 = slot6

	setActive(slot0_1.animationOpSkillEffect, slot10)
	setActive(slot0_1.animationOpEffect, slot5 and not slot6)
	setActive(slot0_1.animationOpSkillTip, slot5 and slot4.data:ExistSkillActionFeedback())
end

slot0_0.UpdateFollowBtn = function(slot0)
	if #getProxy(IslandProxy):GetIsland():GetFollowerAgency():GetFollowers() <= 0 or not slot0:IsSelfIsland() then
		setActive(slot0.followerBtn, false)

		return
	end

	setActive(slot0.followerBtn, true)
end

slot0_0.ShowFollowerList = function(slot0_1)
	local slot1, slot3_1, slot4_1
	slot1 = getProxy(IslandProxy):GetIsland()
	slot3_1 = slot1:GetFollowerAgency():GetFollowers()
	slot4_1 = slot1:GetCharacterAgency()

	if #slot3_1 <= 0 then
		return
	end

	slot0_1.uiFollowerList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot4_2 = slot4_1:GetShipById(slot3_1[slot1 + 1])

			GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. IslandShip.StaticGetPrefab(slot4_2.configId), "", slot2:Find("icon"))
			onButton(slot0_1, slot2, function ()
				slot0_1:NotifiyCore(ISLAND_EVT.WILL_DEL_FOLLOWER, slot4_2.id)
			end, SFX_PANEL)
		end
	end)
	slot0_1.uiFollowerList:align(#slot3_1)
	setActive(slot0_1.uiFollowerPanel, true)
	slot0_1:AddDisableFollowerListTimer()
end

slot0_0.AddDisableFollowerListTimer = function(slot0_1)
	slot0_1:RemoveFollowerListTimer()

	slot0_1.followerTimer = Timer.New(function ()
		slot0_1:RemoveFollowerListTimer()
		setActive(slot0_1.uiFollowerPanel, false)
	end, 5, 1)

	slot0_1.followerTimer:Start()
end

slot0_0.RemoveFollowerListTimer = function(slot0)
	if slot0.followerTimer then
		slot0.followerTimer:Stop()

		slot0.followerTimer = nil
	end
end

slot0_0.FlushFollowerList = function(slot0)
	slot0:UpdateFollowBtn()

	if not slot0.followerTimer then
		return
	end

	slot0:ShowFollowerList()
end

slot0_0.InitOpCustumPositon = function(slot0)
	local slot2, slot3
	slot1 = tf(GameObject.Find("UICamera/Canvas")).sizeDelta
	slot2 = slot1.x / IslandSettingsConst.settingRectSize.x
	slot3 = slot1.y / IslandSettingsConst.settingRectSize.y
	slot4 = IslandSettingsConst.ISLAND_JOY_STICK_DEFAULT_PREFERENCE
	slot0.moveBtn.anchoredPosition = Vector2(PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORX, slot4.x) * slot2, PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_JOYSTICK_ANCHORY, slot4.y) * slot3)

	for slot11, slot12 in ipairs({
		slot0.opBtn,
		slot0.opPanel:Find("jump"),
		slot0.areaChangeBtn,
		slot0.seedBtn
	}) do
		slot13 = IslandSettingsConst.OPERATION_DEFAULT_PREFERENCE[slot11]
		slot12.anchoredPosition = Vector2(PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORX[slot11], slot13.x) * slot2, PlayerPrefs.GetFloat(IslandSettingsConst.ISLAND_KEY_OPERATION_ANCHORY[slot11], slot13.y) * slot3)
	end

	slot0.lureBtn.anchoredPosition = slot0.seedBtn.anchoredPosition
end

slot0_0.UpdateOperationButton = function(slot0, slot1, slot2)
	if slot1 == slot0_0.OperationType.None then
		if slot0.unitId == slot2 then
			slot0.unitId = nil
			slot0.operationType = slot1
		end
	else
		slot0.unitId = slot2
		slot0.operationType = slot1
	end

	slot0:UpdateOperationButtonDisplay()
end

slot0_0.UpdateOperationButtonDisplay = function(slot0_1)
	local slot1, slot2_1
	setActive(slot0_1.lureBtn, false)

	OptionBtnDisplay = function(slot0)
		for slot4, slot5 in ipairs(slot0_1.opBtnList) do
			setActive(slot5, slot4 == slot0)
		end
	end

	if slot0_1.operationType == slot0_0.OperationType.None then
		setActive(slot0_1.opBtn, false)
		setActive(slot0_1.areaChangeBtn, false)
		setActive(slot0_1.seedBtn, false)
		slot0_1:GetView():GetSubView(IslandSeedOpView):ActiveSeedSelect(false)
		slot0_1:GetView():GetSubView(IslandSeedOpView):ActiveSeedDetals(false)
		OptionBtnDisplay(slot0_1.operationType)

		return
	end

	slot1 = slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot0_1.unitId)

	if slot0_1.operationType ~= slot0_0.OperationType.Fishing and not slot1 then
		setActive(slot0_1.opBtn, false)
		setActive(slot0_1.areaChangeBtn, false)
		setActive(slot0_1.seedBtn, false)
		slot0_1:GetView():GetSubView(IslandSeedOpView):ActiveSeedSelect(false)
		slot0_1:GetView():GetSubView(IslandSeedOpView):ActiveSeedDetals(false)

		return
	end

	setActive(slot0_1.opBtn, true)

	slot2_1 = function()
		OptionBtnDisplay(slot0_1.operationType)
		onButton(slot0_1, slot0_1.opBtn, function ()
			local slot0, slot1, slot2
			slot0 = slot0_1.view:GetCore()
			slot1 = slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot0_1.unitId)
			slot2 = slot1:GetAnimatorTrigger()

			if slot1:CheckCanStartColloct() then
				slot0.controller.playerInputManager:UpdataWorkStateFunc(slot2, slot1)
			end
		end, SFX_PANEL)
		setActive(slot0_1.areaChangeBtn, false)
		setActive(slot0_1.seedBtn, false)
	end

	switch(slot0_1.operationType, {
		[slot0_0.OperationType.Plant] = function ()
			local slot1, slot0_2
			slot0_2 = slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot0_1.unitId)

			if slot0_2:CanHarvest() then
				OptionBtnDisplay(slot0_0.OperationType.Harvest)
				onButton(slot0_1, slot0_1.opBtn, function ()
					local slot1
					slot0_1.view:GetCore().controller.playerInputManager:UpdataWorkStateFunc(IslandConst.GAHTER_FLAG, slot0_2)

					slot1 = {}

					for slot5, slot6 in ipairs(slot0_1.view.detectionSystem:GetAreaList()) do
						table.insert(slot1, slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot6).handDate.configId)
					end

					pg.m02:sendNotification(GAME.ISLAND_START_HANDLE_HARVEST, {
						slot_list = slot1
					})
				end, SFX_PANEL)
				setActive(slot0_1.seedBtn, false)
			elseif slot0_2:CanPlant() then
				IslandGuideChecker.CheckGuide("ISLAND_GUIDE_22")
				OptionBtnDisplay(slot0_0.OperationType.Plant)
				onButton(slot0_1, slot0_1.opBtn, function ()
					local slot0, slot4, slot2_3
					if not slot0_1:GetView():GetSubView(IslandSeedOpView).selectseedItemId then
						pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_seeds_empty"))

						return
					end

					slot0 = pg.island_farm_seed[slot0_1:GetView():GetSubView(IslandSeedOpView).selectseedItemId]
					slot2_3 = #slot0_1.view.detectionSystem:GetAreaList()

					if not (function (slot0)
						local slot1
						slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

						for slot5, slot6 in ipairs(slot0) do
							if slot1:GetItemById(slot6[1]):GetCount() < slot6[2] * slot2_3 then
								return false
							end

							return true
						end
					end)(pg.island_formula[slot0.formulaid].cost) then
						pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_seeds_notenough"))

						return
					end

					slot4 = {}

					for slot8, slot9 in ipairs(slot0_1.view.detectionSystem:GetAreaList()) do
						table.insert(slot4, slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot9).handDate.configId)
					end

					pg.m02:sendNotification(GAME.ISLAND_START_HANDLE_PLANT, {
						slot_list = slot4,
						formula_id = slot0.formulaid
					})
					slot0_1.view:GetCore().controller.playerInputManager:UpdataWorkStateFunc(IslandConst.SOW_FLAG, slot0_2)
				end, SFX_PANEL)

				slot1 = slot0_1:GetView():GetSubView(IslandSeedOpView):CheckSeedEmpty(slot0_2)

				setActive(slot0_1.seedEmpty, slot1)
				setActive(slot0_1.seedBtn, true)
				setActive(slot0_1.seedBtn:Find("seedItem"), not slot1)

				if not slot1 then
					onButton(slot0_1, slot0_1.seedBtn, function ()
						slot0_1:GetView():GetSubView(IslandSeedOpView):ActiveSeedSelect(true)
						slot0_1:GetView():GetSubView(IslandSeedOpView):RefreshSeedPlane(slot0_2)
					end, SFX_PANEL)
					slot0_1:RefreshCurrentSlectSeed()
				end
			else
				OptionBtnDisplay(slot0_0.OperationType.Interaction)
				onButton(slot0_1, slot0_1.opBtn, function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_being_planted"))
				end, SFX_PANEL)
				setActive(slot0_1.seedBtn, false)
			end

			setActive(slot0_1.areaChangeBtn, pg.island_production_slot[slot0_2:GetDataVO().slotData.configId].place == IslandProductConst.FarmlandPlaceId and getProxy(IslandProxy):GetIsland():GetAblityAgency():IsUnlockAreaPlant())
		end,
		[slot0_0.OperationType.MiningCollect] = function ()
			slot2_1()
		end,
		[slot0_0.OperationType.WildGather] = function ()
			local slot0_2, slot1_2
			slot0_2 = slot0_1.view:GetUnitModuleWithType(IslandConst.UNIT_LIST_OBJ, slot0_1.unitId)
			slot1_2 = slot0_1.view:GetIsland()

			if slot1_2.id == getProxy(IslandProxy):GetIsland().id then
				OptionBtnDisplay(slot0_0.OperationType.WildGather)
				onButton(slot0_1, slot0_1.opBtn, function ()
					slot0_1.view:GetCore().controller.playerInputManager:UpdataWorkStateFunc(IslandConst.GAHTERD_FLAG, slot0_2)
					slot0_2:StartGather(slot1_2.id)
				end, SFX_PANEL)
			elseif slot0_2:CheckGatherCanSign() then
				OptionBtnDisplay(slot0_0.OperationType.WildGather)
				onButton(slot0_1, slot0_1.opBtn, function ()
					slot0_2:StartGaherSign(slot1_2.id)
				end, SFX_PANEL)
			else
				setActive(slot0_1.opBtn, false)
			end
		end,
		[slot0_0.OperationType.FellCollect] = function ()
			slot2_1()
		end,
		[slot0_0.OperationType.Fishing] = function ()
			local slot0
			IslandGuideChecker.CheckGuide("ISLAND_GUIDE_33")

			slot0 = slot0_1

			slot0:UpdateLureBtn()
			OptionBtnDisplay(slot0_1.operationType)
			setActive(slot0_1.lureBtn, true)
			onButton(slot0_1, slot0_1.opBtn, function ()
				if slot0_1:GetSelfIsland():GetInventoryAgency():GetOwnCount(slot0_1:GetSelfIsland():GetFishingAgency():GetBaitId()) <= 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_fishing_lure_empty"))
				elseif slot0_1:GetView().player:OnGrouded() then
					slot0_1:CreateSubView(IslandFishingOPView):Execute("Show", slot0_1.unitId, slot0_1.opBtn.localPosition)
				end
			end, SFX_PANEL)
		end
	})
end

slot0_0.RefreshCurrentSlectSeed = function(slot0)
	local slot1, slot2, slot5
	slot1 = slot0.seedBtn:Find("seedItem")
	slot2 = slot0:GetView():GetSubView(IslandSeedOpView).selectseedItemId

	if not slot2 then
		setActive(slot1, false)

		return
	end

	setActive(slot1, true)

	slot5 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetItemById(pg.island_farm_seed[slot2].itemid)

	if not slot5 then
		slot2 = nil

		setActive(slot1, false)

		return
	end

	setText(slot1:Find("count"), slot5:GetCount())
	GetImageSpriteFromAtlasAsync("island/" .. slot5:GetIcon(), "", slot1:Find("icon"))
end

slot0_0.GetSeedBtnWorldPos = function(slot0)
	return slot0.seedBtn.position
end

slot0_0.TryDisablePlayerOp = function(slot0)
	slot0.showBalance = slot0.showBalance - 1

	if slot0.showBalance == 0 then
		slot0:DisablePlayerOp()
	end
end

slot0_0.TryEnablePlayerOp = function(slot0)
	slot0.showBalance = slot0.showBalance + 1

	if slot0.showBalance == 1 then
		slot0:EnablePlayerOp()
	end
end

slot0_0.ResetShowBalance = function(slot0)
	if slot0.showBalance ~= 1 then
		slot0.showBalance = 1

		slot0:EnablePlayerOp()
	end
end

slot0_0.DisablePlayerOp = function(slot0)
	slot0:ShowOrHideGameObject(slot0.opPanel, false)
	slot0:ShowOrHideGameObject(slot0.moveBtn, false)
	slot0:GetView():GetSubView(IslandInteractionView):DisableInteraction()
	slot0.playerInputManager:DisableInput()
	slot0:GetView():GetSubView(IslandDistanceView):TryDisable()
	slot0:GetView().player:ActiveOrDisactive(false)
end

slot0_0.EnablePlayerOp = function(slot0)
	slot0:ShowOrHideGameObject(slot0.opPanel, true)
	slot0:ShowOrHideGameObject(slot0.moveBtn, true)
	slot0:GetView():GetSubView(IslandInteractionView):EnableInteraction()
	slot0.playerInputManager:EnableInput()
	slot0:GetView():GetSubView(IslandDistanceView):TryEnable()
	slot0:GetView().player:ActiveOrDisactive(true)

	if slot0.inInteraction then
		slot0:StartInteraction()
	end
end

slot0_0.StartInteraction = function(slot0)
	slot0.inInteraction = true

	slot0:ShowOrHideGameObject(slot0.moveBtn, false)
	slot0:ShowOrHideGameObject(slot0.opPanel, false)
	slot0.playerInputManager:DisablePlayerHandle()
	slot0:GetView().player:StopMoveHandle()
end

slot0_0.EndInteraction = function(slot0)
	slot0.inInteraction = false

	slot0:ShowOrHideGameObject(slot0.moveBtn, true)
	slot0:ShowOrHideGameObject(slot0.opPanel, true)
	slot0.playerInputManager:EnablePlayerHandle()
end

slot0_0.DisableInput = function(slot0)
	slot0.playerInputManager:DisableInput()
end

slot0_0.EnableInput = function(slot0)
	slot0.playerInputManager:EnableInput()
end

slot0_0.ChangeTakePhotoModel = function(slot0, slot1, slot2)
	if slot1 == IslandConst.TakePhotoModel.None then
		if not slot2 then
			slot0:ShowOrHideMoveBtn(false)
			slot0.playerInputManager:DisableInput()
			slot0:GetView().player:ActiveOrDisactive(false)
		end
	elseif slot1 == IslandConst.TakePhotoModel.First then
		slot0:ShowOrHideMoveBtn(true)
		slot0.playerInputManager:EnableInput()
		slot0:GetView().player:ActiveOrDisactive(true)
	else
		slot0:ShowOrHideMoveBtn(true)
		slot0.playerInputManager:EnableInput()
		slot0:GetView().player:ActiveOrDisactive(true)
	end
end

slot0_0.ShowOrHideMoveBtn = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = GetOrAddComponent(slot0.moveBtn, typeof(CanvasGroup))
	slot4 = slot1 and 1 or 0
	slot3.alpha = slot4
	slot3.blocksRaycasts = slot1 or slot2
end

slot0_0.OnDestroy = function(slot0)
	slot0:StopMorphFreeze()

	if slot0.opUI then
		slot0:GetPoolMgr():ReturnOpUI(slot0.opUI.gameObject)

		slot0.opUI = nil
	end

	slot0:RemoveFollowerListTimer()

	slot0.animationOpEffectCounter = {}
end

return slot0_0
