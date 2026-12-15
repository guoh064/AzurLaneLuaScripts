local slot0_0, slot1_0
slot0_0 = class("CourtYardStoreyModule", import("..CourtYardBaseModule"))
slot1_0 = false

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.modules = {}
	slot0.gridAgents = {
		CourtYardGridAgent.New(slot0),
		CourtYardWallGridAgent.New(slot0)
	}
	slot0.effectAgent = CourtYardEffectAgent.New(slot0)
	slot0.soundAgent = CourtYardSoundAgent.New(slot0)
	slot0.bgAgent = CourtYardBGAgent.New(slot0)
	slot0.bgmAgent = CourtYardBGMAgent.New(slot0)
	slot0.factorys = {
		[CourtYardConst.OBJ_TYPE_SHIP] = CourtYardShipFactory.New(slot0:GetView().poolMgr),
		[CourtYardConst.OBJ_TYPE_COMMOM] = CourtYardFurnitureFactory.New(slot0:GetView().poolMgr)
	}
	slot0.descPage = CourtYardFurnitureDescPage.New(slot0)
	slot0.playTheLutePage = CourtyardPlayTheLutePage.New(slot0)
end

slot0_0.GetDefaultBgm = function(slot0)
	return pg.voice_bgm.CourtYardScene.default_bgm
end

slot0_0.OnInit = function(slot0)
	slot0.zoomAgent = slot0._tf:Find("bg"):GetComponent("PinchZoom")
	slot0.scrollrect = slot0._tf:Find("scroll_view")
	slot0.bg = slot0._tf:Find("bg")
	slot0.rectTF = slot0._tf:Find("bg/rect")
	slot0.gridsTF = slot0.rectTF:Find("grids")
	slot0.rootTF = slot0._tf:Find("root")
	slot0.selectedTF = slot0._tf:Find("root/drag")
	slot0.selectedAnimation = slot0.selectedTF:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0.selectedTF:GetComponent(typeof(DftAniEvent))
	slot0.rotationBtn = slot0.selectedTF:Find("panel/animroot/rotation")
	slot0.removeBtn = slot0.selectedTF:Find("panel/animroot/cancel")
	slot0.confirmBtn = slot0.selectedTF:Find("panel/animroot/ok")
	slot0.dragBtn = CourtYardStoreyDragBtn.New(slot0.selectedTF:Find("panel/animroot"), slot0.rectTF)
	slot0.effectContainer = slot0._tf:Find("effects")
	slot0.floor = slot0.rectTF:Find("floor")
	slot0.wall = slot0.rectTF:Find("wall")
	slot1 = slot0.rootTF:Find("white"):GetComponent(typeof(Image)).material
	slot2 = slot0.rootTF:Find("green"):GetComponent(typeof(Image)).material
	slot3 = slot0.rootTF:Find("red"):GetComponent(typeof(Image)).material
	slot0.furnitureStateMgrs = {
		CourtyardFurnitureState.New(slot0._tf:Find("root/furnitureState"), slot0.rectTF, slot1, slot2, slot3),
		CourtyardSpineFurnitureState.New(slot0._tf:Find("root/furnitureSpineState"), slot0.rectTF, slot1, slot2, slot3)
	}

	slot0:InitPedestalModule()

	slot0.bg.localScale = Vector3(1.438, 1.438, 1)
end

slot0_0.GetFurnitureStateMgr = function(slot0, slot1)
	return slot1:IsSpine() and slot0.furnitureStateMgrs[2] or slot0.furnitureStateMgrs[1]
end

slot0_0.InitPedestalModule = function(slot0)
	slot0.pedestalModule = CourtYardPedestalModule.New(slot0.data, slot0.bg)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(CourtYardEvent.INITED, slot0.OnInited)
	slot0:AddListener(CourtYardEvent.CREATE_ITEM, slot0.OnCreateItem)
	slot0:AddListener(CourtYardEvent.REMOVE_ITEM, slot0.OnRemoveItem)
	slot0:AddListener(CourtYardEvent.ADD_MAT_ITEM, slot0.OnAddMatItem)
	slot0:AddListener(CourtYardEvent.REMOVE_MAT_ITEM, slot0.OnRemoveMatItem)
	slot0:AddListener(CourtYardEvent.ADD_ITEM, slot0.OnAddItem)
	slot0:AddListener(CourtYardEvent.DRAG_ITEM, slot0.OnDragItem)
	slot0:AddListener(CourtYardEvent.DRAGING_ITEM, slot0.OnDragingItem)
	slot0:AddListener(CourtYardEvent.DRAG_ITEM_END, slot0.OnDragItemEnd)
	slot0:AddListener(CourtYardEvent.SELETED_ITEM, slot0.OnSelectedItem)
	slot0:AddListener(CourtYardEvent.UNSELETED_ITEM, slot0.OnUnSelectedItem)
	slot0:AddListener(CourtYardEvent.ENTER_EDIT_MODE, slot0.OnEnterEidtMode)
	slot0:AddListener(CourtYardEvent.EXIT_EDIT_MODE, slot0.OnExitEidtMode)
	slot0:AddListener(CourtYardEvent.ROTATE_ITEM, slot0.OnItemDirChange)
	slot0:AddListener(CourtYardEvent.ROTATE_ITEM_FAILED, slot0.OnRotateItemFailed)
	slot0:AddListener(CourtYardEvent.DETORY_ITEM, slot0.OnDestoryItem)
	slot0:AddListener(CourtYardEvent.CHILD_ITEM, slot0.OnChildItem)
	slot0:AddListener(CourtYardEvent.UN_CHILD_ITEM, slot0.OnUnChildItem)
	slot0:AddListener(CourtYardEvent.REMIND_SAVE, slot0.OnRemindSave)
	slot0:AddListener(CourtYardEvent.ADD_ITEM_FAILED, slot0.OnAddItemFailed)
	slot0:AddListener(CourtYardEvent.SHOW_FURNITURE_DESC, slot0.OnShowFurnitureDesc)
	slot0:AddListener(CourtYardEvent.ITEM_INTERACTION, slot0.OnItemInterAction)
	slot0:AddListener(CourtYardEvent.CLEAR_ITEM_INTERACTION, slot0.OnClearItemInterAction)
	slot0:AddListener(CourtYardEvent.ON_TOUCH_ITEM, slot0.OnTouchItem)
	slot0:AddListener(CourtYardEvent.ON_CANCEL_TOUCH_ITEM, slot0.OnCancelTouchItem)
	slot0:AddListener(CourtYardEvent.ON_ITEM_PLAY_MUSIC, slot0.OnItemPlayMusic)
	slot0:AddListener(CourtYardEvent.ON_ITEM_STOP_MUSIC, slot0.OnItemStopMusic)
	slot0:AddListener(CourtYardEvent.ON_ADD_EFFECT, slot0.OnAddEffect)
	slot0:AddListener(CourtYardEvent.ON_REMOVE_EFFECT, slot0.OnRemoveEffect)
	slot0:AddListener(CourtYardEvent.DISABLE_ROTATE_ITEM, slot0.OnDisableRotation)
	slot0:AddListener(CourtYardEvent.TAKE_PHOTO, slot0.OnTakePhoto)
	slot0:AddListener(CourtYardEvent.END_TAKE_PHOTO, slot0.OnEndTakePhoto)
	slot0:AddListener(CourtYardEvent.ENTER_ARCH, slot0.OnEnterArch)
	slot0:AddListener(CourtYardEvent.EXIT_ARCH, slot0.OnExitArch)
	slot0:AddListener(CourtYardEvent.REMOVE_ILLEGALITY_ITEM, slot0.OnRemoveIllegalityItem)
	slot0:AddListener(CourtYardEvent.OPEN_LAYER, slot0.OnOpenLayer)
	slot0:AddListener(CourtYardEvent.FURNITURE_PLAY_MUSICALINSTRUMENTS, slot0.OnPlayMusicalInstruments)
	slot0:AddListener(CourtYardEvent.FURNITURE_STOP_PLAY_MUSICALINSTRUMENTS, slot0.OnStopPlayMusicalInstruments)
	slot0:AddListener(CourtYardEvent.FURNITURE_MUTE_ALL, slot0.OnMuteAll)
	slot0:AddListener(CourtYardEvent.BACK_PRESSED, slot0.OnBackPressed)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(CourtYardEvent.INITED, slot0.OnInited)
	slot0:RemoveListener(CourtYardEvent.CREATE_ITEM, slot0.OnCreateItem)
	slot0:RemoveListener(CourtYardEvent.REMOVE_ITEM, slot0.OnRemoveItem)
	slot0:RemoveListener(CourtYardEvent.ADD_MAT_ITEM, slot0.OnAddMatItem)
	slot0:RemoveListener(CourtYardEvent.REMOVE_MAT_ITEM, slot0.OnRemoveMatItem)
	slot0:RemoveListener(CourtYardEvent.ADD_ITEM, slot0.OnAddItem)
	slot0:RemoveListener(CourtYardEvent.DRAG_ITEM, slot0.OnDragItem)
	slot0:RemoveListener(CourtYardEvent.DRAGING_ITEM, slot0.OnDragingItem)
	slot0:RemoveListener(CourtYardEvent.DRAG_ITEM_END, slot0.OnDragItemEnd)
	slot0:RemoveListener(CourtYardEvent.SELETED_ITEM, slot0.OnSelectedItem)
	slot0:RemoveListener(CourtYardEvent.UNSELETED_ITEM, slot0.OnUnSelectedItem)
	slot0:RemoveListener(CourtYardEvent.ENTER_EDIT_MODE, slot0.OnEnterEidtMode)
	slot0:RemoveListener(CourtYardEvent.EXIT_EDIT_MODE, slot0.OnExitEidtMode)
	slot0:RemoveListener(CourtYardEvent.ROTATE_ITEM, slot0.OnItemDirChange)
	slot0:RemoveListener(CourtYardEvent.ROTATE_ITEM_FAILED, slot0.OnRotateItemFailed)
	slot0:RemoveListener(CourtYardEvent.DETORY_ITEM, slot0.OnDestoryItem)
	slot0:RemoveListener(CourtYardEvent.CHILD_ITEM, slot0.OnChildItem)
	slot0:RemoveListener(CourtYardEvent.UN_CHILD_ITEM, slot0.OnUnChildItem)
	slot0:RemoveListener(CourtYardEvent.REMIND_SAVE, slot0.OnRemindSave)
	slot0:RemoveListener(CourtYardEvent.ADD_ITEM_FAILED, slot0.OnAddItemFailed)
	slot0:RemoveListener(CourtYardEvent.SHOW_FURNITURE_DESC, slot0.OnShowFurnitureDesc)
	slot0:RemoveListener(CourtYardEvent.ITEM_INTERACTION, slot0.OnItemInterAction)
	slot0:RemoveListener(CourtYardEvent.CLEAR_ITEM_INTERACTION, slot0.OnClearItemInterAction)
	slot0:RemoveListener(CourtYardEvent.ON_TOUCH_ITEM, slot0.OnTouchItem)
	slot0:RemoveListener(CourtYardEvent.ON_CANCEL_TOUCH_ITEM, slot0.OnCancelTouchItem)
	slot0:RemoveListener(CourtYardEvent.ON_ITEM_PLAY_MUSIC, slot0.OnItemPlayMusic)
	slot0:RemoveListener(CourtYardEvent.ON_ITEM_STOP_MUSIC, slot0.OnItemStopMusic)
	slot0:RemoveListener(CourtYardEvent.ON_ADD_EFFECT, slot0.OnAddEffect)
	slot0:RemoveListener(CourtYardEvent.ON_REMOVE_EFFECT, slot0.OnRemoveEffect)
	slot0:RemoveListener(CourtYardEvent.DISABLE_ROTATE_ITEM, slot0.OnDisableRotation)
	slot0:RemoveListener(CourtYardEvent.TAKE_PHOTO, slot0.OnTakePhoto)
	slot0:RemoveListener(CourtYardEvent.END_TAKE_PHOTO, slot0.OnEndTakePhoto)
	slot0:RemoveListener(CourtYardEvent.ENTER_ARCH, slot0.OnEnterArch)
	slot0:RemoveListener(CourtYardEvent.EXIT_ARCH, slot0.OnExitArch)
	slot0:RemoveListener(CourtYardEvent.REMOVE_ILLEGALITY_ITEM, slot0.OnRemoveIllegalityItem)
	slot0:RemoveListener(CourtYardEvent.OPEN_LAYER, slot0.OnOpenLayer)
	slot0:RemoveListener(CourtYardEvent.FURNITURE_PLAY_MUSICALINSTRUMENTS, slot0.OnPlayMusicalInstruments)
	slot0:RemoveListener(CourtYardEvent.FURNITURE_STOP_PLAY_MUSICALINSTRUMENTS, slot0.OnStopPlayMusicalInstruments)
	slot0:RemoveListener(CourtYardEvent.FURNITURE_MUTE_ALL, slot0.OnMuteAll)
	slot0:RemoveListener(CourtYardEvent.BACK_PRESSED, slot0.OnBackPressed)
end

slot0_0.OnInited = function(slot0)
	slot0.isInit = true

	if slot1_0 then
		slot0.mapDebug = CourtYardMapDebug.New(slot0.data)
	end

	slot0:RefreshDepth()
	slot0:RefreshMatDepth()
end

slot0_0.AllModulesAreCompletion = function(slot0)
	for slot4, slot5 in pairs(slot0.modules) do
		if not slot5:IsCompletion() then
			return false
		end
	end

	return true
end

slot0_0.OnRemindSave = function(slot0_1)
	_BackyardMsgBoxMgr:Show({
		content = i18n("backyard_backyardScene_quest_saveFurniture"),
		onYes = function ()
			slot0_1:Emit("SaveFurnitures")
		end,
		yesSound = SFX_FURNITRUE_SAVE,
		onNo = function ()
			slot0_1:Emit("RestoreFurnitures")
		end
	})
end

slot0_0.OnEnterEidtMode = function(slot0)
	for slot4, slot5 in pairs(slot0.modules) do
		if isa(slot5, CourtYardShipModule) then
			slot5:SetActive(false)
		else
			slot5:BlocksRaycasts(true)
		end
	end

	slot0.bg.localScale = Vector3(0.95, 0.95, 1)
end

slot0_0.OnExitEidtMode = function(slot0)
	for slot4, slot5 in pairs(slot0.modules) do
		if isa(slot5, CourtYardShipModule) then
			slot5:SetActive(true)
		else
			slot5:BlocksRaycasts(false)
		end
	end
end

slot0_0.OnCreateItem = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0.factorys[slot1:GetObjType()]:Make(slot1)

	if slot2 then
		slot4:CreateWhenStoreyInit()
	end

	slot0.modules[slot1:GetDeathType() .. slot1.id] = slot4

	slot0:UpdateAttachment()
end

slot0_0.OnAddItem = function(slot0)
	if not slot0.isInit then
		return
	end

	slot0:RefreshDepth()

	if slot1_0 then
		slot0.mapDebug:Flush()
	end
end

slot0_0.OnRemoveItem = function(slot0, slot1)
	slot0:Item2Module(slot1):SetAsLastSibling()

	if slot1_0 then
		slot0.mapDebug:Flush()
	end
end

slot0_0.OnSelectedItem = function(slot0, slot1, slot2)
	slot0.selectedModule = slot0:Item2Module(slot1)
	slot0.gridAgent = slot0:GetGridAgent(slot1, slot2)

	if isa(slot1, CourtYardFurniture) then
		slot0.selectedAnimation:Play("anim_courtyard_dragin")

		slot3 = slot0:Item2Module(slot1)

		slot0:InitFurnitureState(slot3, slot1)
		setParent(slot0.selectedTF, slot0.rectTF)

		slot0.selectedTF.sizeDelta = slot3._tf.sizeDelta

		slot0:UpdateSelectedPosition(slot1)
		slot0:RegisterOp(slot1)
	end
end

slot0_0.InitFurnitureState = function(slot0, slot1, slot2)
	slot0:GetFurnitureStateMgr(slot2):OnInit(slot1, slot2)
end

slot0_0.UpdateFurnitureState = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:GetFurnitureStateMgr(slot3)

	if _.any(slot2, function (slot0)
		return slot0.flag == 2
	end) then
		slot4:OnCantPlace()
	else
		slot4:OnCanPlace()
	end

	slot4:OnUpdateScale(slot1)
end

slot0_0.ResetFurnitureSelectedState = function(slot0, slot1)
	slot0:GetFurnitureStateMgr(slot1):OnReset(slot0:Item2Module(slot1))
end

slot0_0.ClearFurnitureSelectedState = function(slot0, slot1)
	slot0:GetFurnitureStateMgr(slot1):OnClear()
end

slot0_0.OnDragItem = function(slot0, slot1)
	slot0:EnableZoom(false)
end

slot0_0.OnDragingItem = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot0:Item2Module(slot1)

	slot5:UpdatePosition(slot3, slot4)
	slot0.gridAgent:Flush(slot2)

	if isa(slot1, CourtYardFurniture) then
		slot0:UpdateSelectedPosition(slot1)
		slot0:UpdateFurnitureState(slot5, slot2, slot1)
	end
end

slot0_0.OnDragItemEnd = function(slot0, slot1, slot2)
	slot0:EnableZoom(true)

	if isa(slot1, CourtYardFurniture) then
		slot0.gridAgent:Flush(slot2)
		slot0:UpdateSelectedPosition(slot1)
		slot0:ResetFurnitureSelectedState(slot1)
	end
end

slot0_0.OnUnSelectedItem = function(slot0_1, slot1)
	slot0_1.selectedModule = nil

	slot0_1.gridAgent:Clear()

	slot0_1.gridAgent = nil

	if isa(slot1, CourtYardFurniture) then
		slot0_1.dftAniEvent:SetEndEvent(function ()
			slot0_1.dftAniEvent:SetEndEvent(nil)
			setParent(slot0_1.selectedTF, slot0_1.rootTF)
		end)
		slot0_1:ClearFurnitureSelectedState(slot1)
		slot0_1.selectedAnimation:Play("anim_courtyard_dragout")
		slot0_1:UnRegisterOp()
	end
end

slot0_0.OnRemoveIllegalityItem = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips("Remove illegal Item")
end

slot0_0.OnOpenLayer = function(slot0, slot1)
	if not slot0._layerCount then
		slot0._layerCount = 0
	end

	slot0._layerCount = slot0._layerCount + (slot1 and 1 or -1)

	slot0:UpdateAttachment()
end

slot0_0.UpdateAttachment = function(slot0)
	for slot4, slot5 in pairs(slot0.modules) do
		if isa(slot5, CourtYardShipModule) then
			slot5:HideAttachment(slot0._layerCount and slot0._layerCount ~= 0)
		end
	end
end

slot0_0.EnableZoom = function(slot0, slot1)
	slot0.zoomAgent.enabled = slot1
end

slot0_0.RegisterOp = function(slot0_1, slot1_1)
	local slot5
	setActive(slot0_1.rotationBtn, not slot1_1:DisableRotation())
	onButton(slot0_1, slot0_1.rotationBtn, function ()
		slot0_1:Emit("RotateFurniture", slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Emit("UnSelectFurniture", slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.removeBtn, function ()
		slot0_1:Emit("RemoveFurniture", slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.scrollrect, function ()
		slot0_1:Emit("UnSelectFurniture", slot1_1.id)
	end, SFX_PANEL)

	slot5 = slot0_1.dragBtn

	slot5:Active(function ()
		slot0_1:Emit("BeginDragFurniture", slot1_1.id)
	end, function (slot0)
		slot0_1:Emit("DragingFurniture", slot1_1.id, slot0)
	end, function (slot0)
		slot0_1:Emit("DragFurnitureEnd", slot1_1.id, slot0)
	end)
end

slot0_0.UnRegisterOp = function(slot0)
	removeOnButton(slot0.rotationBtn)
	removeOnButton(slot0.confirmBtn)
	removeOnButton(slot0.removeBtn)
	removeOnButton(slot0.scrollrect)
	slot0.dragBtn:DeActive(false)
end

slot0_0.OnItemDirChange = function(slot0, slot1, slot2)
	if isa(slot1, CourtYardFurniture) then
		slot0:UpdateSelectedPosition(slot1)

		if slot0.data:InEidtMode() and slot0.gridAgent then
			slot0.gridAgent:Flush(slot2)
		end

		slot0:GetFurnitureStateMgr(slot1):OnUpdateScale(slot0:Item2Module(slot1))
	else
		slot0.gridAgent:Flush(slot2)
	end
end

slot0_0.OnRotateItemFailed = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardScene_error_canNotRotate"))
end

slot0_0.OnDisableRotation = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardScene_Disable_Rotation"))
end

slot0_0.OnAddItemFailed = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("backyard_backyardScene_error_noPosPutFurniture"))
end

slot0_0.OnDestoryItem = function(slot0, slot1)
	slot0:Item2Module(slot1):Dispose()

	slot0.modules[slot1:GetDeathType() .. slot1.id] = nil
end

slot0_0.OnChildItem = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0:Item2Module(slot2)

	slot4:AddChild(slot0:Item2Module(slot1))

	if isa(slot1, CourtYardShip) then
		slot4:BlocksRaycasts(true)
	end
end

slot0_0.OnUnChildItem = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0:Item2Module(slot2)

	slot4:RemoveChild(slot0:Item2Module(slot1))

	if isa(slot1, CourtYardShip) then
		slot4:BlocksRaycasts(false)
	end
end

slot0_0.OnEnterArch = function(slot0, slot1, slot2)
end

slot0_0.OnExitArch = function(slot0, slot1, slot2)
end

slot0_0.OnAddMatItem = function(slot0)
	if not slot0.isInit then
		return
	end

	slot0:RefreshMatDepth()
end

slot0_0.OnRemoveMatItem = function(slot0, slot1)
	slot0:Item2Module(slot1):SetAsLastSibling()
end

slot0_0.OnShowFurnitureDesc = function(slot0, slot1)
	slot0.descPage:ExecuteAction("Show", slot1)
end

slot0_0.OnItemInterAction = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot9
	slot4 = slot0:Item2Module(slot1)
	slot5 = slot0:Item2Module(slot2)

	slot5:BlocksRaycasts(true)

	slot6 = {}

	if slot3:GetBodyMask() then
		table.insert(slot6, slot5:GetBodyMask(slot3.id))
	end

	slot7 = slot3:GetUsingAnimator()

	if slot7 then
		table.insert(slot6, slot5:GetAnimator(slot7.key))
	end

	slot8 = nil

	if #slot6 == 0 then
		slot4._tf:SetParent(slot5.interactionTF)

		slot8 = slot4._tf
	else
		slot9 = slot4._tf

		for slot13, slot14 in ipairs(slot6) do
			slot9:SetParent(slot14, false)

			slot9 = slot14
		end

		slot8 = slot9
		slot11 = slot4._tf.localScale
		slot4._tf.localScale = Vector3(CourtYardCalcUtil.GetSign(slot5._tf.localScale.x) * slot11.x, slot11.y, 1)
	end

	slot4:SetSiblingIndex(slot3.id - 1)
	slot0.bgmAgent:Play(slot2:GetInterActionBgm())
	slot0:AddInteractionFollower(slot3, slot8, slot5)
end

slot0_0.OnClearItemInterAction = function(slot0, slot1, slot2, slot3)
	local slot5
	slot4 = slot0:Item2Module(slot1)
	slot5 = slot0:Item2Module(slot2)

	if isa(slot5, CourtYardFurnitureModule) and #slot2:GetUsingSlots() == 0 then
		slot5:BlocksRaycasts(false)
	end

	slot6 = slot0:Item2Module(slot2)

	if slot3:GetBodyMask() then
		slot7 = slot5:GetBodyMask(slot3.id)

		slot7:SetParent(slot5.interactionTF)

		slot9 = slot2:GetBodyMasks()[slot3.id]
		slot7.sizeDelta = slot9.size
		slot7.anchoredPosition = slot9.offset
	end

	slot4._tf:SetParent(slot4:GetParentTF())
	slot0.bgmAgent:Stop(slot2:GetInterActionBgm())
	slot0:ClearInteractionFollower(slot3, slot4, slot5)
end

slot0_0.AddInteractionFollower = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = slot1:GetFollower()

	if not slot4 or not slot2 then
		return
	end

	slot5 = slot4.bone
	slot6 = slot3:FindBoneFollower(slot5)

	if IsNil(slot6) then
		slot6 = slot3:NewBoneFollower(slot5)
	else
		setActive(slot6, true)
	end

	slot6.localScale = Vector3(1, 1, 1)

	slot2:SetParent(slot6, false)
end

slot0_0.ClearInteractionFollower = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot1:GetFollower()

	if not slot4 then
		return
	end

	slot6 = slot3:FindBoneFollower(slot4.bone)

	if not IsNil(slot6) then
		setActive(slot6, false)
	end
end

slot0_0.OnTouchItem = function(slot0, slot1)
	if isa(slot1, CourtYardFurniture) then
		slot0.effectAgent:EnableEffect(slot1:GetTouchEffect())
		slot0.soundAgent:Play(slot1:GetTouchSound())
		slot0.bgAgent:Switch(true, slot1:GetTouchBg())
	end
end

slot0_0.OnCancelTouchItem = function(slot0, slot1)
	if isa(slot1, CourtYardFurniture) then
		slot0.effectAgent:DisableEffect(slot1:GetTouchEffect())
		slot0.bgAgent:Switch(false, slot1:GetTouchBg())
	end
end

slot0_0.OnItemPlayMusic = function(slot0, slot1, slot2)
	if slot2 == 1 then
		slot0.soundAgent:Play(slot1)
	elseif slot2 == 2 then
		slot0.bgmAgent:Play(slot1)
	end
end

slot0_0.OnItemStopMusic = function(slot0, slot1, slot2)
	if slot2 == 2 then
		slot0.bgmAgent:Reset()
	elseif slot2 == 1 then
		slot0.soundAgent:Stop()
	end
end

slot0_0.OnMuteAll = function(slot0)
	slot0.bgmAgent:Clear()
	slot0.soundAgent:Clear()
end

slot0_0.OnPlayMusicalInstruments = function(slot0, slot1)
	if slot0.descPage and slot0.descPage:GetLoaded() and slot0.descPage:isShowing() then
		slot0.descPage:Close()
	end

	if slot1:GetType() == Furniture.TYPE_LUTE then
		slot0.playTheLutePage:ExecuteAction("Show", slot1)
	end
end

slot0_0.OnStopPlayMusicalInstruments = function(slot0, slot1)
	slot0.bgmAgent:Reset()

	if slot0.descPage and slot0.descPage:GetLoaded() then
		slot0.descPage:ExecuteAction("Show", slot1)
	end
end

slot0_0.OnAddEffect = function(slot0, slot1)
	slot0.effectAgent:EnableEffect(slot1)
end

slot0_0.OnRemoveEffect = function(slot0, slot1)
	slot0.effectAgent:DisableEffect(slot1)
end

slot0_0.OnBackPressed = function(slot0)
	if slot0.playTheLutePage and slot0.playTheLutePage:GetLoaded() and slot0.playTheLutePage:isShowing() then
		slot0.playTheLutePage:Hide()

		return
	end

	if slot0.descPage and slot0.descPage:GetLoaded() and slot0.descPage:isShowing() then
		slot0.descPage:Close()

		return
	end

	slot0:Emit("Quit")
end

slot0_0.UpdateSelectedPosition = function(slot0, slot1)
	slot2 = slot0:Item2Module(slot1)
	slot0.selectedTF.localPosition = slot2:GetCenterPoint()

	slot0:GetFurnitureStateMgr(slot1):OnUpdate(slot2)
end

slot0_0.GetGridAgent = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil
	slot3 = (not isa(slot1, CourtYardWallFurniture) or slot0.gridAgents[2]) and slot0.gridAgents[1]

	if slot0.gridAgent and slot3 ~= slot0.gridAgent then
		slot0.gridAgent:Clear()
	end

	slot3:Reset(slot2)

	return slot3
end

slot0_0.ItemsIsLoaded = function(slot0)
	if table.getCount(slot0.modules) == 0 then
		return false
	end

	for slot4, slot5 in pairs(slot0.modules) do
		if not slot5:IsInit() then
			return false
		end
	end

	return true
end

slot0_0.Item2Module = function(slot0, slot1)
	return slot0.modules[slot1:GetDeathType() .. slot1.id]
end

slot0_0.RefreshDepth = function(slot0_1)
	local slot1, slot7
	eachChild(slot0_1.wall, function (slot0)
		setParent(slot0, slot0_1.floor)
	end)

	slot1 = {}

	for slot5, slot6 in ipairs(slot0_1.data:GetItems()) do
		slot7 = slot0_1:Item2Module(slot6)

		if isa(slot6, CourtYardWallFurniture) then
			table.insert(slot1, slot7)
		end

		slot7:SetSiblingIndex(slot5 - 1)
	end

	for slot5, slot6 in pairs(slot1) do
		setParent(slot6._tf, slot0_1.wall)
	end
end

slot0_0.RefreshMatDepth = function(slot0)
	for slot4, slot5 in ipairs(slot0.data:GetMatItems()) do
		slot0:Item2Module(slot5):SetSiblingIndex(slot4 - 1)
	end
end

slot0_0.OnTakePhoto = function(slot0)
	local slot1
	GetOrAddComponent(slot0.selectedTF, typeof(CanvasGroup)).alpha = 0
	slot1 = Vector3(0.6, 0.6, 1)
	slot0.bgScale = slot0.bg.localScale
	slot0.bg.localScale = slot1

	if slot0.bg.localPosition ~= Vector3(0, -100, 0) then
		slot0.bgPos = slot0.bg.localPosition
		slot0.bg.localPosition = Vector3(0, -100, 0)
	end
end

slot0_0.OnEndTakePhoto = function(slot0)
	GetOrAddComponent(slot0.selectedTF, typeof(CanvasGroup)).alpha = 1

	if slot0.bgScale then
		slot0.bg.localScale = slot0.bgScale
	end

	if slot0.bgPos then
		slot0.bg.localPosition = slot0.bgPos
	end
end

slot0_0.OnDispose = function(slot0)
	slot0.exited = true

	slot0.dftAniEvent:SetEndEvent(nil)

	for slot4, slot5 in pairs(slot0.modules) do
		slot5:Dispose()
	end

	slot0.modules = nil

	for slot4, slot5 in pairs(slot0.factorys) do
		slot5:Dispose()
	end

	slot0.factorys = nil

	slot0.dragBtn:Dispose()

	slot0.dragBtn = nil

	for slot4, slot5 in pairs(slot0.gridAgents) do
		slot5:Dispose()
	end

	slot0.gridAgents = nil

	if slot1_0 then
		slot0.mapDebug:Dispose()
	end

	if slot0.pedestalModule then
		slot0.pedestalModule:Dispose()

		slot0.pedestalModule = nil
	end

	slot0.effectAgent:Dispose()

	slot0.effectAgent = nil

	slot0.soundAgent:Dispose()

	slot0.soundAgent = nil

	slot0.bgAgent:Dispose()

	slot0.bgAgent = nil

	slot0.bgmAgent:Dispose()

	slot0.bgmAgent = nil

	slot0.descPage:Destroy()

	slot0.descPage = nil

	slot0.playTheLutePage:Destroy()

	slot0.playTheLutePage = nil

	if not IsNil(slot0._go) then
		Object.Destroy(slot0._go)
	end
end

return slot0_0
